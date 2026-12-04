#!/usr/bin/env bash
# ==============================================================================
# split_chapters.sh
#
# Splits the book PDF in this folder into one PDF per chapter inside a new
# folder called "chapters/".
#
# Requirement: qpdf (install with: sudo pacman -S qpdf  or  sudo apt install qpdf)
# Usage:       bash split_chapters.sh [optional_book.pdf]
# ==============================================================================

# 1. Check that qpdf is installed
if ! command -v qpdf >/dev/null 2>&1; then
    echo "Error: 'qpdf' is not installed. Please install it first."
    exit 1
fi

# 2. Output folder for the chapter PDFs
OUT_DIR="chapters"

# 3. Find the book PDF in this directory (or use the file passed as an argument)
BOOK="$1"
if [ -z "$BOOK" ]; then
    for file in *.pdf; do
        # Pick the first PDF that is not the generated practice questions file
        if [ -f "$file" ] && [ "$file" != "practice_questions.pdf" ]; then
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

# 5. Create the output folder if it does not already exist
mkdir -p "$OUT_DIR"

# 6. Chapter list: "start_page|end_page|output_filename" (printed book page numbers)
CHAPTERS=(
    "3|29|01_Origins_of_Data"
    "30|57|02_Preparing_Data_for_Analysis"
    "58|95|03_Exploratory_Data_Analysis"
    "96|117|04_Comparison_and_Correlation"
    "118|142|05_Generalizing_from_Data"
    "143|168|06_Testing_Hypotheses"
    "171|199|07_Simple_Regression"
    "200|235|08_Complicated_Patterns_and_Messy_Data"
    "236|265|09_Generalizing_Results_of_a_Regression"
    "266|296|10_Multiple_Linear_Regression"
    "297|328|11_Modeling_Probabilities"
    "329|362|12_Regression_with_Time_Series_Data"
    "365|390|13_A_Framework_for_Prediction"
    "391|416|14_Model_Building_for_Prediction"
    "417|437|15_Regression_Trees"
    "438|456|16_Random_Forest_and_Boosting"
    "457|486|17_Probability_Prediction_and_Classification"
    "487|516|18_Forecasting_from_Time_Series_Data"
    "519|554|19_A_Framework_for_Causal_Analysis"
    "555|587|20_Designing_and_Analyzing_Experiments"
    "588|619|21_Regression_and_Matching_with_Observational_Data"
    "620|648|22_Difference_in_Differences"
    "649|680|23_Methods_for_Panel_Data"
    "681|703|24_Appropriate_Control_Groups_for_Panel_Data"
)

# 7. Loop through each chapter and save its page range as its own PDF
echo "Book:   $BOOK"
echo "Offset: $OFFSET"
echo "Folder: $OUT_DIR/"

for chapter in "${CHAPTERS[@]}"; do
    # Split each line on "|" into start page, end page, and filename
    IFS="|" read -r start end name <<< "$chapter"

    # Convert printed page numbers to actual PDF page numbers
    pdf_start=$((start + OFFSET))
    pdf_end=$((end + OFFSET))

    # Extract this chapter into its own PDF file
    echo "Creating ${OUT_DIR}/${name}.pdf (PDF pages ${pdf_start}-${pdf_end})..."
    qpdf --empty --pages "$BOOK" "${pdf_start}-${pdf_end}" -- "${OUT_DIR}/${name}.pdf"
done

echo "Done! All 24 chapters saved in ${OUT_DIR}/"
