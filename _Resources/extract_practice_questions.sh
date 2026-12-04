#!/usr/bin/env bash
# ==============================================================================
# extract_practice_questions.sh
#
# Extracts only the "Practice Questions" pages from the book PDF in this folder
# and merges them into a single PDF file (practice_questions.pdf).
#
# Requirement: qpdf (install with: sudo pacman -S qpdf  or  sudo apt install qpdf)
# Usage:       bash extract_practice_questions.sh [optional_book.pdf]
# ==============================================================================

# 1. Check that qpdf is installed
if ! command -v qpdf >/dev/null 2>&1; then
    echo "Error: 'qpdf' is not installed. Please install it first."
    exit 1
fi

# 2. Output file name
OUTPUT="practice_questions.pdf"

# 3. Find the book PDF in this directory (or use the file passed as an argument)
BOOK="$1"
if [ -z "$BOOK" ]; then
    for file in *.pdf; do
        # Pick the first PDF that is not our output file
        if [ -f "$file" ] && [ "$file" != "$OUTPUT" ]; then
            BOOK="$file"
            break
        fi
    done
fi

# Stop if no PDF was found
if [ -z "$BOOK" ] || [ ! -f "$BOOK" ]; then
    echo "Error: Could not find a book PDF in this directory."
    exit 1
fi

# 4. Page offset between printed book page numbers and actual PDF page numbers.
#    How to find it: open the PDF, check which PDF page has printed page 1,
#    then subtract 1. Example: if book page 1 is PDF page 25, set OFFSET=24.
OFFSET=28

# 5. Practice Questions page ranges (printed book page numbers from the TOC).
#    Each range runs from "Practice Questions" to the start of "Data Exercises"
#    so no questions spilling onto the next page get cut off.
RANGES=(
    "27 28"   # Ch 01: Origins of Data
    "54 55"   # Ch 02: Preparing Data for Analysis
    "88 89"   # Ch 03: Exploratory Data Analysis
    "115 115" # Ch 04: Comparison and Correlation
    "138 139" # Ch 05: Generalizing from Data
    "165 166" # Ch 06: Testing Hypotheses
    "193 193" # Ch 07: Simple Regression
    "231 232" # Ch 08: Complicated Patterns and Messy Data
    "261 261" # Ch 09: Generalizing Results of a Regression
    "294 295" # Ch 10: Multiple Linear Regression
    "323 324" # Ch 11: Modeling Probabilities
    "360 361" # Ch 12: Regression with Time Series Data
    "389 390" # Ch 13: A Framework for Prediction
    "414 415" # Ch 14: Model Building for Prediction
    "435 436" # Ch 15: Regression Trees
    "454 455" # Ch 16: Random Forest and Boosting
    "482 483" # Ch 17: Probability Prediction and Classification
    "512 513" # Ch 18: Forecasting from Time Series Data
    "552 553" # Ch 19: A Framework for Causal Analysis
    "584 585" # Ch 20: Designing and Analyzing Experiments
    "614 615" # Ch 21: Regression and Matching with Observational Data
    "646 647" # Ch 22: Difference-in-Differences
    "678 680" # Ch 23: Methods for Panel Data
    "701 702" # Ch 24: Appropriate Control Groups for Panel Data
)

# 6. Apply the offset and build a comma-separated list of page ranges for qpdf
PAGE_LIST=""
for entry in "${RANGES[@]}"; do
    read -r start end <<< "$entry"

    # Convert printed page numbers to actual PDF page numbers
    pdf_start=$((start + OFFSET))
    pdf_end=$((end + OFFSET))

    # Format as a single page or a start-end range
    if [ "$pdf_start" -eq "$pdf_end" ]; then
        range="$pdf_start"
    else
        range="${pdf_start}-${pdf_end}"
    fi

    # Append to the comma-separated list
    if [ -z "$PAGE_LIST" ]; then
        PAGE_LIST="$range"
    else
        PAGE_LIST="${PAGE_LIST},${range}"
    fi
done

# 7. Extract all Practice Questions pages into one PDF
echo "Book:   $BOOK"
echo "Offset: $OFFSET"
echo "Saving: $OUTPUT"
qpdf --empty --pages "$BOOK" "$PAGE_LIST" -- "$OUTPUT"

echo "Done!"
