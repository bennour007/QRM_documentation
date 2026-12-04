# **3 Exploratory Data Analysis**

## **How to describe the information contained in variables**

#### **Motivation**

You want to identify hotels in a city that are underpriced for their location and quality. You have scraped the web for data on all hotels in the city, including prices for a particular date, and many features of the hotels. How can you check whether the data you have is clean enough for further analysis? And how should you start the analysis itself?

You want to learn the extent of home advantage in football (soccer): how much more likely it is that a team wins if it plays in its home stadium, and how many more goals it scores. You have data from all games from a league, including who won, the score difference, and which team played in their home stadium. How should you summarize the data in a graph or a number that best describes the extent of home advantage? What additional graphs or numbers could help you understand this phenomenon?

After collecting the data, assessing its quality, cleaning it, and structuring it, the next step is exploratory data analysis (EDA). Exploratory data analysis aims to describe variables in a dataset. EDA is important for understanding potential problems with the data and making analysts and their audiences familiar with the most important variables. The results of EDA help additional data cleaning, decisions for further steps of the analysis, and giving context to the results of subsequent analysis.

The chapter starts with why we use exploratory data analysis. It then discusses some basic concepts such as frequencies, probabilities, distributions, and extreme values. It includes guidelines for producing informative graphs and tables for presentation and describes the most important summary statistics. The chapter, and its appendix, also cover some of the most important theoretical distributions and their uses.

There are four case studies in this chapter. The first one, **Finding a good deal among hotels: data exploration**, continues using the hotels-vienna dataset to illustrate the description of distributions and their use in identifying problems in the data. The second case study, **Comparing hotel prices in Europe: Vienna vs. London**, uses the hotels-europe dataset which contains hotels from several European cities, to illustrate the comparison of distributions. The third case study, **Measuring home team advantage in football**, examines whether and to what extent football (soccer) teams tend to perform better if they play in their home stadium, using the football dataset. It illustrates the use of exploratory data analysis to answer a substantive question. The last one, **Distributions of body height and income**, uses data from a large survey to illustrate theoretical distributions, using the height-income-distributions dataset.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* understand the importance and uses of exploratory data analysis;
- *•* understand distributions, visualize them, and describe their most important features;
- *•* identify situations when extreme values matter and make conscious decisions about extreme values;
- *•* produce graphs and tables of presentation that are focused, informative, and easy to read;
- *•* know the main features of the most important theoretical distributions and assess whether they are good approximations of distributions of variables in actual data.

### **3.1 Why Do Exploratory Data Analysis?**

Informative description of variables is an essential first step of data analysis. It is called **exploratory data analysis**, abbreviated as **EDA**, also called **descriptive analysis**. There are five important reasons to do EDA.

First, to know if our data is clean and ready for analysis. EDA is part of the iterative process of data cleaning that we discussed previously, in Chapter 2. Informative description of variables tells us about problems that we need to address in the data cleaning process. Results of EDA may show too few observations because we discarded too many by mistake; they may suggest that the true units of measurement are different from what we thought; or they may tell us that there are values that a variable should not have because of mistakes or because such values are used to signify missing data. These are mundane but surprisingly common issues that could result in the nonsensical outcome of an analysis if not addressed. Therefore, the results of EDA may make data analysts go back to the cleaning process and start over.

Second, to guide subsequent analysis. Some features of variables, such as how spread the values are or whether there are extreme values, have important consequences for further analysis. They may suggest that data analysts transform a variable, or what method may be best suited to analyze patterns related to a variable. This is a little cryptic for now, but we'll see many instances of this in the subsequent chapters. The results of EDA may also help in getting a sense of what we can expect from future analysis. For example, we can't expect to understand what may cause differences in a variable if that variable has little spread in the data – i.e., if most observations have the same value.

Third, to give context. Describing the most important variables in our data is an important part of presenting the results of data analysis. Decision makers who will use those results need to know what is contained in key variables and how their characteristics affect the interpretation of the main results. For example, when our results show the effect of one variable on another variable, we want to know if that effect is large or small. Exploratory data analysis helps in answering that question by uncovering typical values, or typical differences, in variables, which we can use as benchmarks to compare our results to.

Fourth, sometimes, we can answer our question with very simple tools that are used as parts of exploratory data analysis. That's quite rare, but when that's the case, EDA is the end of our analysis.

Fifth, to ask more questions. Quite often, exploratory data analysis uncovers an interesting phenomenon for a variable of interest. This should lead to asking questions that further analysis with more data and more sophisticated methods may answer.

In the remainder of this chapter we discuss what features of variables data analysts need to uncover, what methods they have to do that, and how they can produce graphs and tables that summarize the most important information in an accessible way.

#### **Review Box 3.1 The use of exploratory data analysis (EDA)**

- *•* Exploratory data analysis (EDA) describes the features of the most important variables in the data.
- *•* We may use EDA for five purposes:
  - *◦* To check data cleaning
  - *◦* To guide subsequent analysis
  - *◦* To give context of the results of subsequent analysis
  - *◦* To answer simple questions
  - *◦* To ask additional questions.

## **3.2 Frequencies and Probabilities**

Let's start with the most basic property of variables: what values they can take and how often they take each of those values. We first introduce the concept of frequency that makes sense from the viewpoint of the data we have. Then we generalize frequencies to the concept of probability that makes sense in more abstract settings.

The **absolute frequency**, or count, of a value of a variable is simply the number of observations with that particular value in the data. The **relative frequency** is the frequency expressed in relative, or percentage, terms: the proportion of observations with that particular value among all observations in the data. If a variable has missing values, this proportion can be relative to all observationsincluding the missing values or only to observations with non-missing values. Most often we express proportions excluding observations with missing values. When our goal is to check the data cleaning process, absolute frequencies including missing values is the better option.

**Probability** is a general concept that is closely related to relative frequency. Probability is a measure of the likelihood of an event. An event is something that may or may not happen.

In the context of data, an event is the occurrence of a particular value of a variable. For example, an event in a data table is that the manager of the firm is female. This event may occur various times in the data. The probability of the event is its relative frequency: the proportion of firms with a female manager among all firms in the data. Considering a more abstract example, whether there is pasta for lunch at the canteen today is an event, and the probability of pasta for lunch today is a measure of its likelihood.

Probabilities are always between zero and one. We denote the probability of an event as *P*(*event*), so that <sup>0</sup> *≤ <sup>P</sup>*(*event*) *≤* <sup>1</sup>. Sometimes they are expressed in percentage terms so they are between 0% and 100%: <sup>0</sup>% *≤ <sup>P</sup>*(*event*) *≤* <sup>100</sup>%.

Considering a single event, it either happens or does not. These two are mutually exclusive: the probability of an event happening and it also not happening is zero. We denote an event not happening as *∼event* so *<sup>P</sup>*(*event* & *∼event*) <sup>=</sup> <sup>0</sup>.

Probabilities are more general than relative frequencies as they can describe events without data. However, with some creative thinking, we can often think of potential data that contains the event so that its probability is a proportion. Data on what's for lunch at our canteen for many days is an example. If we had such data, the frequency of the event (pasta served for lunch) would give its probability.

But not always. Sometimes probabilities may be defined for events for which no data can be imagined. These include **subjective probabilities** that describe the degree of uncertainty an individual feels about events that may happen in the future but have no precedents. Examples include the probability that you, the reader, will like this textbook enough to keep it for future reference, or the probability that rising sea levels will flood the underground system of Singapore within 20 years.

Abstract probabilities are interesting and important from various points of view. But data analysts work with actual data. For most of them, probabilities and frequencies are closely related. Thus, most data analysts tend to think of probabilities as relative frequencies in actual data or data they can imagine.

#### **Review Box 3.2 Frequencies and probabilities**

- *•* Frequencies describe the occurrence of specific values (or groups of values) of a variable.
  - *◦* Absolute frequency is the number of observations (count).
  - *◦* Relative frequency is the percentage, or proportion.
- *•* Probability is a measure of the likelihood of an event; its value is always between 0 and 1 (<sup>0</sup> *≤ <sup>P</sup>*(*event*) *≤* <sup>1</sup>).
- *•* In data, probabilities are relative frequencies; the "events" are the specific values of the variable.

### **3.3 Visualizing Distributions**

Frequencies are summarized by distributions. The **distribution** of a variable gives the frequency of each value of the variable in the data, either in terms of absolute frequency (number of observations), or relative frequency (proportion or percent). The distribution of a variable completely describes the variable as it occurs in the data. It does so focusing on the variable itself, without considering the values of other variables in the data.

It is good practice to examine distributions of all important variables as the first step of exploratory data analysis.

The simplest and most popular way to visualize a distribution is the **histogram**. The histogram is a bar chart that shows the frequency (absolute or relative) of each value. The bars can be presented horizontally; that's more common in business presentations and when there are few bars. The more traditional presentation is vertical bars.

For binary variables, the distribution is the frequency of the two possible values and thus the histogram consists of two bars. For variables that take on a few values, the histogram shows as many bars as the number of possible values.

For variables with many potential values, showing bars for each value is usually uninformative. Instead, it's better to group the many values in fewer groupings or bins. The histogram with binned variablesshows bars with the number or percentage of observations within each bin. It is good practice to create bins of equal width so each bin covers the same range of values. As the case study will illustrate, the size of bins can have important consequences for how histograms look and how much they reveal about the properties of distributions.

For any histogram, we need to decide on the bin size, either by setting the number of bins or the bin width. (Letting our statistical software set the bin size is also one such decision.) Very wide bins may lump together multiple modes. But very narrow bins may show a lot of ups and downs for random reasons and thus can blur important properties of a distribution. It is good practice to experiment with a few alternative bin sizes to make sure that important features of the distribution don't remain hidden.

Visual inspection of a histogram reveals many important properties of a distribution. It can inform us about the number and location of **modes**: these are the peaks in the distribution that stand out from their immediate neighborhood. Most distributions with many values have a center and tails, and the histogram shows the approximate regions for the center and the tails. Some distributions are more symmetric than others. Asymmetric distributions, also called **skewed distributions**, have a long left tail or a long right tail; histograms visualize those. Histograms also show if there are **extreme values** in a distribution: values that are very different from the rest. We'll discuss extreme values in detail in Section 3.5.

**Density plots** – also called **kernel density estimates** – are an alternative to histograms for variables with many values. Instead of bars, density plots show continuous curves. We may think of them as curves that wrap around the corresponding histograms. Similarly to histograms, there are details to set for density plots, and those details may make them look very different. The most important detail to specify is the bandwidth, the closest thing to bin size for histograms. Density plots are less precise than histograms, and hence we advise you to rely on histograms when possible.

#### **Review Box 3.3 Distributions and their visualization**

- *•* <sup>A</sup> distribution of a variable shows the frequency, absolute or relative, of each potential value of the variable in the data.
- *•* The histogram is a bar graph showing the frequency of each value of a variable if the variable has few potential values.
- *•* Density plots (also known as kernel density estimates) are continuous curves; they can be viewed as wrapped around corresponding histograms.

## **3.A1 CASE STUDY – Finding a Good Deal among Hotels: Data Exploration**

#### *Describing distributions*

The broader question on hotels we will be discussing in chapters to come is how to find a good deal among hotels. Here, we explore the most important variables we'll use in that analysis, with a focus on location – asking where hotels are located and what is the share of hotels close to the city center. Describing the distribution of hotels in quality or distance can help business decisions on hotel development.

This case study uses the hotels-vienna dataset. We introduced this data in Chapter 1, Section 1.A1. We will keep focusing on the data from Vienna for a particular night. The data we work with contains proper hotels only, without apartment houses, and so on. We have *N* = 264 hotels.

Let us start with stars, a measure of hotel quality. Stars are determined by the services hotels offer, according to detailed criteria. Hotel stars can take on a few distinct values; thus a histogram becomes a set of bars – one for each value.

Figures 3.1a and 3.1b show the histogram of stars in our data. The horizontal axis shows the potential values of this variable such as 3 stars, 4 stars, and also 3.5 stars (3 stars plus). In Figure 3.1b, the vertical axis shows absolute frequencies: the number of observations corresponding to each value. In Figure 3.1a, we show relative frequency (percent).

According to the histogram, there are 88 hotels with 3 stars, 14 with 3.5 stars, and 116 hotels with 4 stars. In relative terms this means 33% (88/264 = 0.33) with 3 stars, 5% with 3.5 stars, and 44% with 4 stars. Indeed, most properties are either 3 or 4 star hotels.

![](_page_5_Figure_4.jpeg)

**Figure 3.1** Histogram of hotel stars

**Note:** Histogram for a qualitative variable.

**Source:** hotels-vienna dataset. Vienna, hotels only, for a November 2017 weekday. N=264.

From now on we will focus on proper hotels and the mid-quality segment: our data will consist of hotels in Vienna with three to four stars. This is a subset of the hotels-vienna dataset described in Chapter 1, excluding non-hotel accommodation, hotels with fewer than three stars or more than four stars. We have *N* = 218 such hotels in Vienna.

The next variable we explore is hotel room price. The distribution of prices may be visualized in multiple ways. In this data, prices range from 50 dollars to 383 dollars plus a single hotel offering a room for 1012 dollars. Let us disregard that extreme value for the rest of the section; we'll come back to that decision soon. We will work with *N* = 217 observations in this section.

A histogram with a bar for each value is not a particularly informative visualization, but we show it for educational purposes in Figure 3.2a. Most values occur once, with some values (like 110 dollars) occurring several times. This histogram shows more bars, thus more hotels, with room price below 200 dollars, with most values between 80 and 150 dollars.

Figure 3.2b shows a histogram with 10-dollar bins. This graph is far more informative. Most of the distribution is between 60 and 180 dollars, with few observations above 180 dollars. It suggests a distribution with a mode at 80 dollars. The distribution is skewed, with a long right tail. A long right tail means that there are several values on the right end of the histogram that are a lot further away from its center than the values on the left end of the histogram. There is one extreme value at 380 dollars.

![](_page_6_Figure_2.jpeg)

**Figure 3.2** Histogram of hotel price

**Note:** Panel (a): bars at each value; panel (b): bars for 10-dollar bins; excluding extreme value.

**Source:** hotels-vienna dataset. Vienna, 3–4 stars hotels only, for a November 2017 weekday. N=217.

We can increase bin width further, lumping together more values in a bin and thus reducing the number of bars. Figure 3.3 shows histograms of the same price distribution with wider bins, first of 40 dollars, second of 80 dollars. The wider the bin, the fewer details of the distribution are revealed by the histogram. All show the same long right tail, but the 80-dollar bin puts the mode in the leftmost bin, whereas it was in the second bin earlier. The histograms with the wider bins suggest a more gradual decline in frequency.

![](_page_6_Figure_9.jpeg)

**Figure 3.3** The distribution of hotel price: Histograms with wide bins

**Note:** Panel (a): 40-dollar bins; panel (b): 80-dollar bins; excluding extreme value.

**Source:** hotels-vienna dataset. Vienna, 3-4 stars hotels only, for a November 2017 weekday. N=217.

These graphs (Figures 3.2a, 3.2b, 3.3a, and 3.3b) taken together suggest a trade-off. Narrower bins give you a more detailed view but make it harder to focus on the really important properties of the distribution. Finding a good compromise may depend on the purpose. To design further analytic work, a 20-dollar bin is very useful. For presenting to a more generalist audience, a 40-dollar bin may be better. Designing bin size is a necessary task, and requires practice.

### **3.4 Extreme Values**

Some quantitative variables have **extreme values**: substantially larger or smaller values for one or a handful of observations than the rest.

Sometimes extreme values don't belong in the distribution because they are errors. Most frequently, such errors are due to mistakes in digits or units of measurement, such as company revenues in dollars instead of millions of dollars or number of visits to a supermarket per year instead of per week. In addition, extreme values may not belong in the distribution because they represent patterns that we aren't interested in.

But other times extreme values are an integral part of the distribution. Indeed, they may be the most important observations. For example, in investment decisions extreme future returns and their frequencies are among the most important things to know as they may lead to huge losses or huge gains. The overall gain or loss of such an investment may be determined by a few extreme events as opposed to the cumulative result of many small gains or losses. Similarly, when the question is about what damages to expect from floods or earthquakes, it's the largest of damages that we should care about.

Some data analysts call extreme values **outliers**. We prefer not using that term as it implies that they do not belong in the distribution, which may or may not be the case.

The most worrying problem with extreme values is that they may not show up in a dataset even if they are an inherent characteristic of a variable. Extreme values, by nature, are indeed rare. For example, data spanning a few years may not have instances of the most extreme losses on an asset that may come in the future.

When extreme values are included in our data, we need to identify them. Visualizing the distribution via a histogram is a good way to catch extreme values. What to do, if anything, with extreme values is a more difficult question. It depends both on why extreme values occur and what the ultimate question of the analysis is.

Extreme values that occur due to error should be replaced by a missing value marker or, in the rare case when one can infer the correct value, by that correct value. Error-caused extreme values are rare but are often straightforward to catch. For example, earnings a thousand times higher than the average in low-skilled occupations are surely an error and so are more than 168 working hours a week.

More often, extreme values are an inherent part of the distribution. The size of the largest countries or firms, the salaries of chief executives in a firm, the best-paid actors among all actors, or a large drop in asset prices on the day of a stock-market crash are not errors in the data. What we do in such cases depends on the question of our analysis.

If the question is more relevant for the rest of the observations, we may discard the observations with extreme values and restrict the analysis to the rest. When we look into how salaries and other incentives may keep employees at a firm, it makes sense not to focus on chief executives but restrict the analysis to the other employees. When we want to know how distance to main highways affects the price of commercial real estate, we may discard the largest cities and focus on smaller towns. It is good practice to be explicit about such decisions when presenting the results of the analysis, saying that the analysis is relevant for some kinds of observations but not for others.

In fact, what, if anything, we should do with observations with extreme values of a variable depends also on the role of the variable in our analysis. Starting with Chapter 4, Section 3.U1, we will distinguish a *y* variable and one or more *x* variables in the analysis. Typically, our analysis will aim to uncover patterns in how values of *y* tend to differ for observations that have different values of *x*: hotel price differences by how far they are from the city center, differences in the quality of management by firm size, and so on.

Data analysts tend to be conservative when discarding observations with extreme *y* values: they usually keep them unless they are errors. However, data analysts tend to be less conservative when discarding observations with extreme *x* values: they often discard them even if they are parts of the distribution. The reason is in the different roles *y* and *x* play in the analysis.

Discarding observations with extreme *x* values narrows the scope of the comparisons. That's a transparent decision, because it defines what kinds of comparisons we want to make. In contrast, discarding observations with extreme *y* values changes the result of the comparisons. The consequences of this decision are not straightforward, and it's often safer to avoid those consequences. We'll discuss this issue in more detail in Chapter 8, Section 7.U1.

#### **Review Box 3.4 Extreme values**

- *•* Some variables have extreme values: substantially larger or smaller values for a few observations than the values for the rest of the observations.
- *•* Extreme values may be genuine or they may be an error.
  - *◦* When errors, extreme values should be corrected or treated as missing values.
  - *◦* When genuine, extreme values should be kept, unless we have a substantive reason to restrict the analysis to the subset of observations without extreme values.

## **3.A2 CASE STUDY – Finding a Good Deal among Hotels: Data Exploration**

#### *Identifying and managing extreme values*

Both price and distance to the city center have extreme values in the hotels-vienna dataset. In subsequent chapters, we will use this data to find hotels that are underpriced for their location and quality. Hotel price will be our *y* variable, and so we drop extreme values only if they are errors. In contrast, distance will be an *x* variable, so we can drop extreme values even if they are parts of the distribution if we want to narrow our analysis.

We first look at distance. The data here includes all hotels in Vienna with 3 to 4 stars, regardless of their distance to the city center. Figure 3.4 shows the histogram of distance.

![](_page_9_Figure_2.jpeg)

**Figure 3.4** Histogram of distance to the city center.

**Source:** hotels-vienna dataset. Vienna, all hotels with 3 to 4 stars. N=217.

For this histogram we used 0.5-mile-wide bins. This way we can see the extreme values in more detail even though the rest of the histogram looks a bit less nice (too uneven). The *y* axis shows the frequency. The histogram shows three hotels above 8 miles: two at around 11 miles and one at close to 13 miles. We see another group of hotels between 6 and 8 miles that are a little separated from the rest of the distribution (no value between 8 and 11 miles).

We decided to drop the three hotels that are more than 8 miles away from the city center and keep the ones at 6 to 8 miles. The extreme values we dropped are not errors. But they are values that would not be relevant for the main question of the analysis: finding hotels that are underpriced relative to their distance to the city center (and their quality). Eleven and 13 miles are far enough from the city center that we think we wouldn't choose these hotels if our aim was to stay in Vienna to explore the city. At the same time we didn't discard the hotels at 6 to 8 miles, thinking that maybe some of them are so inexpensive that they could be good deals even factoring in their distance. Note that this decision is arbitrary, but one such decision is necessary. In a thorough analysis, we would see if including the 8+ miles hotels, or excluding the 6–8 miles hotels, changes the answer to our question.

To better understand the features of hotels far from the center, we investigated our "city\_actual" variable. It turns out that even within the 8-mile radius, a few hotels are in villages (such as Voesendorf) that are related to Vienna but are not Vienna proper. Hence, we decided to drop these hotels, too. The result is a sample of 208 hotels.

Next we looked at prices, using the data of the 208 hotels that are within 8 miles from the city center and are in Vienna proper. Earlier, we pointed out a single observation with a price of 1012 dollars. This is an extreme value indeed. We dropped it because we decided that it is almost surely an error. It's a room in a 3 star hotel and is unlikely to cost over a thousand dollars. Moreover, in the hotels-europe dataset that contains prices for several dates for these same hotels, and many more, the price of this hotel is around 100 dollars on all other dates not 1000 dollars.

We have identified, in Figure 3.2b, an additional observation with an extreme value, close to 400 dollars. We decided to keep this observation. This is a high price for this kind of a hotel (3 stars). At the same time, inspecting the hotels-europe dataset reveals another date with a similarly high price, and the prices on the rest of the dates, while considerably lower, are not lower by an order of magnitude that would indicate a digit error. Thus, we can't conclude that this extreme value is an error.

To summarize, our exploratory analysis led us to focus our sample. Our key steps were:

- 1. We started with full data, *N* = 428.
- 2. We inspected the histograms of the qualitative variables.
  - *•* Accommodation type could be apartment, house and so on; kept hotels only, *<sup>N</sup>* = 264.
  - *•* Stars kept only: 3, 3.5, 4 stars, *<sup>N</sup>* = 218.
- 3. We looked at quantitative variables, focusing on extreme values.
  - *•* Price: the extreme value of 1012 dollars is a likely error, dropped it; kept all others, *N* = 217.
  - *•* Distance: some hotels are far away; defined cutoff; dropped beyond 8 miles, *<sup>N</sup>* <sup>=</sup> 214.
  - *•* Distance, one more step: looked at variable city\_actual, realized that some hotels are not in Vienna proper; dropped them, *N* = 207.
- 4. The final sample is hotels with 3 to 4 stars, below 400 dollars, less than 8 miles from center, in Vienna proper, *N* = 207.

### **3.5 Good Graphs: Guidelines for Data Visualization**

Now that we have introduced visualization of distributions, let's pause and spend some time on how to produce good graphs in general. These thoughts are meant to guide all decisions that go into producing graphs. They correspond to the practice of data visualization professionals; see some important references at the end of the chapter.

Before we begin, let us point out that our principles and suggestions are aimed at data analysts not visual designers. Typically, data analysts want to spend less time designing graphs than visual designers. As a result, they are more likely to use ready-made graph types and templates, and they benefit more from following a few simple rules instead of engaging in a creative process each and every time. Just like with any of our advice, this is not a must do list. Instead it shows how to think about decisions data analysts must take. You may take other decisions, of course. But those decisions should be conscious instead of letting default settings determine the look of your graphs.

The starting principle is that all of our decisions should be guided by the usage of the graph. The **usage of a graph** is a summary concept to capture what we want to show and to whom. Its main elements are purpose, focus, and audience. Table 3.1 explains these concepts and gives some examples. Note that some of the examples use graphs that we haven't introduced yet; this is because we want the advice to serve as reference later on.

Once usage is clear, the first set of decisions to make are about how we convey information: how to show what we want to show. For those decisions it is helpful to understand the entire graph as the overlay of three graphical objects:

- 1. Geometric object: the geometric visualization of the information we want to convey, such as a set of bars, a set of points, a line; multiple geometric objects may be combined.
- 2. Scaffolding: elements that support understanding the geometric object, such as axes, labels, and legends.
- 3. Annotation: adding anything else to emphasize specific values or explain more detail.

**Table 3.1** Usage of a graph

| Concept Explanation Typical           | cases Examples                       |
|---------------------------------------|--------------------------------------|
| Purpose The message that the          |                                      |
| graph should convey                   |                                      |
| Main                                  | conclusion of the                    |
| An                                    | important feature of                 |
| the data                              |                                      |
| Documenting                           | many                                 |
| features                              | of a variable                        |
|                                       | y and x are positively associated    |
|                                       | There are extreme values of y at     |
|                                       | the right tail of the distribution   |
|                                       | All potentially important properties |
|                                       | of the distribution of y             |
| Focus One graph, one message Multiple | related graphs                       |
| for                                   | multiple messages                    |
|                                       | A histogram of y that identifies     |
|                                       | extreme values, plus a box plot of   |
|                                       | y that summarizes many other         |
|                                       | features of its distribution         |
| Audience To whom the graph            |                                      |
| wants to convey its                   |                                      |
| Wide                                  | audience                             |
|                                       | Non-data-analysts with               |
| domain                                | knowledge                            |
|                                       | Decision makers                      |
|                                       | Fellow data analysts, or our future  |
|                                       | selves when we want to reproduce     |
|                                       | the analysis                         |

When we design a graph, there are many decisions to make. In particular, we need to decide how the information is conveyed: we need to choose a **geometric object**, which is the main object of our graph that visualizes the information we want to show. The geometric object is often abbreviated as a geom. The same information may be conveyed with the help of different geometric objects, such as bar charts for a histogram or a curved line for a density plot. In practice, a graph may contain more than one geometric object, such as a set of points together with a line, or multiple lines.

Choosing the details of the geometric object, or objects, is called **encoding**. Encoding is about how we convey the information we want using the data we have, and it means choosing elements such as height, position, color shade. For a graph with a set of bars as the geometric object, the information may be encoded in the height of these bars. But we need to make additional choices, too. These include general ones such as color and shade as well as choices specific to the geometric object, such as width of the bars or lines, or size of the dots.

In principle, a graph can be built up freely from all kinds of graphical objects. Data visualization experts and designers tend to follow this bottom-up approach. In contrast, most data analysts start with choosing a predefined **type of graph**: a single geometric object or a set of some geometric objects and a scaffolding, possibly some annotation. One graph type is the histogram that we introduced earlier in this chapter. Histograms are made of a set of bars as a geometric object, with the information in the data (frequency) encoded in the height of the bar. The scaffolding includes an *x* axis with information on the bins, and a *y* axis denoting either the absolute (count) or relative frequency (percent). We'll introduce many more graph types in this chapter and subsequent chapters of the textbook. Table 3.2 offers some details and advice.

The next step is **scaffolding**: deciding on the supporting features of the graph such as axes, labels, and titles. This decision includes content as well as format, such as font type and size. Table 3.3 summarizes and explains the most important elements of scaffolding.

**Table 3.2** The geometric object, its encoding, and graph types

| Concept General          | advice       |                 | Examples                                      |
|--------------------------|--------------|-----------------|-----------------------------------------------|
| Geometric object Pick an | object       | suitable for    | the                                           |
| information              | to           | be conveyed     |                                               |
|                          |              |                 | Set of bars comparing quantity                |
|                          |              |                 | A line showing value over time                |
| One or more              |              |                 |                                               |
| May                      | combine      | more than       | one                                           |
| geom                     | to support   | message         | or add                                        |
|                          |              |                 | Dots for the values of a time series variable |
|                          |              |                 | over time, together with a trend line         |
| Encoding Pick            | one encoding | only            | Histogram: height of bars encodes information |
|                          |              |                 | Don’t apply different colors or shades        |
| Graph type Can           | pick a       | standard object | to                                            |
| convey                   | information  |                 |                                               |
|                          |              |                 | Histogram: bars to show frequency             |
|                          |              |                 | Scatterplot: values of two variables shown as |
|                          |              |                 | a set of dots                                 |

**Table 3.3** Scaffolding

| Element Graph title Title Axis title Each name | General should should be message axis of measurement | advice be short should the actual | part have | of the emphasizing a variable | Examples text; it Swimming pool ticket sales and temperature Swimming pool sales fluctuate with weather main title, with the Distance to city center (miles) and unit of Household income (thousand US dollars) |
|------------------------------------------------|------------------------------------------------------|-----------------------------------|-----------|-------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Axis labels Value                              | numbers                                              | on                                | each      | axis,                         | next to                                                                                                                                                                                                         |
| tics,                                          | should                                               | be easy                           | to        | read                          |                                                                                                                                                                                                                 |
|                                                |                                                      |                                   |           |                               | 0, 2, 4, 6, 8, 10, 12 14 miles for distance to city center                                                                                                                                                      |
| Gridlines Add                                  | horizontal                                           | and,                              |           | if applicable,                |                                                                                                                                                                                                                 |
| vertical                                       | gridlines                                            |                                   | to help   | reading                       | off                                                                                                                                                                                                             |
|                                                |                                                      |                                   |           |                               | Vertical gridlines for histogram                                                                                                                                                                                |
|                                                | numbers                                              |                                   |           |                               | Both horizontal and vertical gridlines for scatterplots                                                                                                                                                         |
| Legends Add                                    | legend                                               | to explain                        |           | different                     |                                                                                                                                                                                                                 |
| elements                                       | of                                                   | the                               | geometric |                               | object                                                                                                                                                                                                          |
| Legends                                        | are                                                  | best                              | if next   | to                            | the element                                                                                                                                                                                                     |
| they                                           | explain                                              |                                   |           |                               |                                                                                                                                                                                                                 |
|                                                |                                                      |                                   |           |                               | Two groups, such as “male” and “female”                                                                                                                                                                         |
|                                                |                                                      |                                   |           |                               | Time series graphs for two variables; it’s best to                                                                                                                                                              |
|                                                |                                                      |                                   |           |                               | put legends next to each line                                                                                                                                                                                   |
| Fonts Large                                    | enough                                               | size                              | so        | the                           | audience can                                                                                                                                                                                                    |
| read                                           | them                                                 |                                   |           |                               |                                                                                                                                                                                                                 |
|                                                |                                                      |                                   |           |                               | Font size “10”                                                                                                                                                                                                  |

Lastly, we may add **annotation** – if there is something else we want to add or emphasize. Such additional information can help put the graph into context, emphasize some part of it. The two main elements of annotation are notes and visual emphasis, see Table 3.4 for some advice.

**Table 3.4** Annotation

| Concept General              | advice   |               |           |       |      | Examples      |                                       |
|------------------------------|----------|---------------|-----------|-------|------|---------------|---------------------------------------|
| Graph notes Add notes to     | describe | all           | important |       |      |               |                                       |
| details about                | how      | the graph     | was       |       |      |               |                                       |
| produced and                 | using    | what          | data      |       |      |               |                                       |
|                              |          |               |           |       |      | Lowess        | non-parametric regression with        |
|                              |          |               |           |       |      | Hotels-vienna | dataset. Vienna, all hotels           |
|                              |          |               |           |       | with | 3 to 4        | stars. N=217                          |
| Added emphasis May add extra |          | annotation to |           | graph |      |               |                                       |
| to emphasize                 | main     | message       |           |       |      |               |                                       |
|                              |          |               |           |       | A    | vertical      | line or circle showing extreme values |
|                              |          |               |           |       | on   | a histogram   |                                       |
|                              |          |               |           |       | An   | arrow         | pointing to a specific observation on |
|                              |          |               |           |       | a    | scatterplot   |                                       |

## **3.A3 CASE STUDY – Finding a Good Deal among Hotels: Data Exploration**

#### *The anatomy of a graph*

Let us use a previous graph here, to illustrate the most important parts of a good graph. Recall that we should should keep in mind usage, encoding, scaffolding, annotation. We use a previous graph with the histogram of hotel distance to the city center (Figure 3.4), but here we added some annotation (Figure 3.5).

Usage. We use this graph to search for extreme values and document them. The main message is that the three hotels that are located more than 8 miles away from the city center are separate from the rest. The target audience is a specialized one: fellow data analysts. The figure may serve to document the reasons of our decisions, again a special usage.

Encoding. The graph shows the distribution in enough detail to spot extreme values, but it also shows the main part of the distribution to put those extreme values in context. Our encoding choice was a histogram with a 0.5-mile bin. Alternative choices would have been a density plot or wider or narrower bins for the histogram. Choosing the histogram with a 0.5-mile bin led to a balance for the usage of the graph: showing the main part distribution and the extreme values. One message, one encoding: we use a single color as bar height is enough to help compare through distance bins.

Scaffolding. The *x* axis denotes distance to city center. Although bins are every 0.5 mile, the labels are at 2-mile intervals to help readability. The *y* axis denotes the number of hotels per bin. It is absolute frequency here not percentage, because our focus is on counting observations with extreme values. Notice the labels on the *y* axis: they are in increments of 10. The scaffolding includes horizontal and vertical gridlines to help reading off numbers.

Annotation. We point out the main message of the graph: the three hotels beyond 8 miles from the center appear to form their own cluster. We used a colored rectangle, but we could have circled them, or had an arrow pointed at them. For a scientific audience we could have skipped that annotation because that audience would understand the issue anyway and may appreciate a clean histogram.

![](_page_14_Figure_2.jpeg)

**Figure 3.5** Histogram of distance to the city center

**Source:** hotels-vienna dataset. Vienna, all hotels with 3 to 4 stars. N=217.

## **3.6 Summary Statistics for Quantitative Variables**

A histogram of a quantitative variable can inform us about the shape of the distribution, whether it has extreme values, or where its center is approximately. But visual displays don't produce the numbers that are often important to answer our questions. How far are hotels from the city center in general? What's the spread of prices? How skewed is the distribution of customer ratings? To answer such questions we need numerical summaries of variables. They are called statistics, and this section covers the most important ones.

A **statistic** of a variable is a meaningful number that we can compute from the data. Examples include mean income or the range of prices. Basic **summary statistics** are numbers that describe the most important features of the distribution of a variable. Summary statistics can answer questions about variables in our data, and they often lead to further questions to examine.

Most readers are probably well acquainted with many summary statistics, including the **mean**, the **median** (the middle value), various **quantiles** (terciles, quartiles, **percentiles**), and the **mode** (the value with the highest frequency in the data). The mean, median, and mode are also called measures of central tendency, because they give an answer to where the center of the distribution is. Those answers may be the same (the mean, median, and mode may be equal, or very close to each other), or they may be different.

Importantly, we use the terms mean, average, and expected value as synonyms, and we use the notation *E*[*x*] as well as *x*¯.

The mean of a quantitative variable is the value that we can expect for a randomly chosen observation. The mean of a 0/1 binary variable is the proportion of observations with value 1. No observation would have the expected value as it is between 0 and 1 since the value of the binary variable can be only 0 or 1.

Similarly, most readers know the most important measures of spread, such as the **range** (the difference between the largest and smallest value), **inter-quantile ranges** (e.g., the 90–10 percentile range, or the **inter-quartile range**), the **standard deviation**, and the **variance**. The standard deviation captures the typical difference between a randomly chosen observation and the mean. The variance is the square of the standard deviation. The variance is a less intuitive measure, but it is easier to work with because it is a mean value itself. The formulae are:

$$Var[x] = \frac{\sum(x_i - \bar{x})^2}{n} \quad (3.1)$$

$$Std[x] = \sqrt{\frac{\sum(x_i - \bar{x})^2}{n}} \quad (3.2)$$

Note that alternative formulae for the variance and the standard deviation divide by *<sup>n</sup> −* <sup>1</sup> not *<sup>n</sup>*. Most data are large enough that this makes no practical difference. It turns out that dividing by *<sup>n</sup> −* <sup>1</sup> is the correct formula if we use the statistic in the data to infer the standard deviation in the population that our data represents (see more details in Chapter 5, Section 5.12). Since it makes little difference in practice, and dividing by *n* is easier to remember, we will continue to divide by *n* in this textbook.

The standard deviation is often used to re-calculate differences between values of a quantitative variable, in order to express those values relative to what a typical difference would be. In a formula, this amounts to dividing the difference by the standard deviation. Such measures are called **standardized differences**. A widely used standardized difference is from the mean value; it is called the **standardized value of a variable** or the **z-score** of the variable.

$$x_{standardized} = \frac{(x - \bar{x})}{Std[x]} \quad (3.3)$$

While measures of central value (such as mean, median) and spread (such as range, standard deviation) are usually well known, summary statistics that measure **skewness** are less frequently used. At the same time skewness can be an important feature of a distribution, showing whether a few observations are responsible for much of the spread. Moreover, there is a very intuitive measure for skewness (which exists in a few variants).

Recall that a distribution is **skewed** if it isn't symmetric. A distribution may be skewed in two ways, having a long left tail or having a long right tail. A long left tail means having a few observations with small values with most observations having larger values. A long right tail means having a few observations with large values with most observations having smaller values. Earlier we showed that the hotel price distributions has a long right tail – such as in Figure 3.4. That is quite typical: skewness with a long right tail is frequent among variables in business, economics, and policy, such as with prices, incomes, and population.

The statistic of skewness compares the mean and the median and is called the **mean–median measure of skewness**. When the distribution is symmetric, its mean and median are the same. When it is skewed with a long right tail, the mean is larger than the median: the few very large values in the right tail tilt the mean further to the right. Conversely, when a distribution is skewed with a long left tail, the mean is smaller than the median: the few very small values in the left tail tilt the mean further to the left. The mean–median measure of skewness captures this intuition. In order to make this measure comparable across various distributions, we use a standardized measure, dividing the difference by the standard deviation. (Sometimes this measure is multiplied by 3, and then it's called Pearson's second measure of skewness. Yet other times the difference is divided by the mean, median, or some other statistic.)

$$Skewness = \frac{\bar{x} - \text{median}[x]}{Std[x]} \quad (3.4)$$

Table 3.5 summarizes the most important descriptive statistics we discussed.

| Table 3.5 Summary table of descriptive | statistics              |   |   |   |        |                                           |
|----------------------------------------|-------------------------|---|---|---|--------|-------------------------------------------|
| Type of statistic Name of statistic    | Formula                 |   |   |   |        | Intuitive content                         |
| Central value Mean                     | ¯ x =                   |   |   |   |        |                                           |
|                                        | ∑ x i                   |   |   |   |        | The value we expect from a randomly       |
|                                        |                         |   |   |   |        | chosen observation                        |
| Median                                 |                         |   |   |   |        | The value of the observation in the       |
| Mode                                   |                         |   |   |   |        | The value (bin) with the highest          |
| Spread Range                           | max [ x ] – min         | [ |   | x | ]      | Width of the interval of possible         |
| Inter-quantile range                   | q upper [ x ] − q lower |   |   |   |        | [ x ] Distance between the upper quantile |
|                                        |                         |   |   |   |        | and the lower quantile                    |
| Variance                               | Var [ x ] =             |   |   |   |        |                                           |
|                                        | ∑ (                     | x | i | − | x      | )                                         |
| Standard deviation                     | Std [ x ] = √           | ∑ |   | ( | x i    | − x )                                     |
|                                        |                         |   |   |   |        | Typical distance between observations     |
|                                        |                         |   |   |   |        | and the mean                              |
| Skewness Mean–median                   |                         |   |   |   |        |                                           |
|                                        | Skewness =              |   |   |   |        |                                           |
|                                        |                         |   | x | − | median | ( x )                                     |
|                                        |                         |   |   |   |        | Std [ x ]                                 |
|                                        |                         |   |   |   |        | The extent to which values in the tail    |
|                                        |                         |   |   |   |        | pull the mean                             |

## **3.B1 CASE STUDY – Comparing Hotel Prices in Europe: Vienna vs. London**

#### *Comparing distributions over two groups*

We are interested in comparing the hotel markets over Europe, and would like to learn about characteristics of hotel prices. To do that, let us focus on comparing the distribution of prices in Vienna to another city, London.

The data we use is an extended version of the dataset we used so far. The hotels-europe dataset includes the same information we saw, for 46 cities and 10 different dates. We will explore it more in Chapter 9. For this case study, we consider the same date as earlier (weekday in November 2017) for Vienna and London.

We focus on hotels with 3 to 4 stars that are in the actual city of Vienna or London. We have no extreme value of price in London, so we need to drop the single, above 1000 dollars priced hotel in Vienna. In our sample, there are *N* = 435 hotels in the London dataset compared to the *N* = 207 hotels in Vienna.

Figure 3.6 shows two histograms side by side. To make them comparable, they have the same bin size (20 dollars), the same range of axes, and each histogram shows relative frequencies. The same range of axes means that the *x* axis goes up to 500 dollars both Vienna and London because the maximum price is close to 500 dollars in London.

The histograms reveal many important features. Here is a selected set of observations we can make:

- *•* The range is around 50 dollars in both cities but it ends below 400 dollars in Vienna while it goes close to 500 dollars in London.
- *•* The London distribution of prices covers more of the higher values, and it is more spread out (i.e. has a larger difference between the minimum and maximum price).
- *•* Hotel prices tend to be higher in London.
- *•* Both distributions have a single mode, but their location differs. The bin with the highest frequency (the mode) in Vienna is the 80–100-dollar bin, and it is the 120–140-dollar bin in London.

![](_page_17_Figure_6.jpeg)

**Figure 3.6** The distribution of hotel price in Vienna and London

**Source:** hotels-europe dataset. Vienna and London, 3-4 stars hotels only, for a November 2017 weekday. Vienna: N=207, London: N=435.

The same price distributions can be visualized with the help of density plots. Figure 3.7 shows the Vienna and London distributions laid on top of each other. The density plots do not convey more information than the histograms. In fact, they are less specific in showing the exact range or the prevalence of extreme values. But comparing density plots on a single graph is just easier – we can see immediately where the mass of hotels are in Vienna and in London.

![](_page_18_Figure_2.jpeg)

**Figure 3.7** Density plots of hotel prices: Vienna and London

**Note:** Kernel density estimates with Epanechnikov smoothing method.

**Source:** hotels-europe dataset. Vienna and London, 3–4 stars hotels only, for a November 2017 weekday. Vienna: N=207, London: N=435.

We can quantify some aspects of the distributions, too. Table 3.6 contains some important summary statistics in the two datasets.

| <b>Table 3.6</b> Descriptive statistics for hotel prices in two cities |          |             |               |            |            |            |             |
|------------------------------------------------------------------------|----------|-------------|---------------|------------|------------|------------|-------------|
| <b>City</b>                                                            | <b>N</b> | <b>Mean</b> | <b>Median</b> | <b>Min</b> | <b>Max</b> | <b>Std</b> | <b>Skew</b> |
| London                                                                 | 435      | 202.36      | 186           | 49         | 491        | 88.13      | 0.186       |
| Vienna                                                                 | 207      | 109.98      | 100           | 50         | 383        | 42.22      | 0.236       |

**Source:** hotels-europe dataset. Vienna and London, November 2017, weekday.

Average price is 110 dollars in Vienna and 202 dollars in London. The difference is 92 dollars, which is almost an extra 90 % relative to the Vienna average. The mean is higher than the median in both cities, indicating a somewhat skewed distribution with a long right tail. Indeed, we can calculate the standardized mean–median measures of skewness, and it is more positive in Vienna ((110 *−* 100)*/*<sup>42</sup> <sup>=</sup> 0.236) than in London ((202 *−* 186) */* <sup>88</sup> <sup>=</sup> 0.186).

The range of prices is substantially wider in London (491 – 49 = 442) than in Vienna (383 – 50 = 343), and the standard deviation shows a substantially larger spread in London (88 versus 42). The first column shows that the London dataset has about twice as many observations (435 versus 207).

These summary statistics are in line with the conclusions we drew by inspecting the visualized distributions. Hotel prices in London tend to be substantially higher on average. They are also more spread, with a minimum close to the Vienna minimum, but many hotels above 200 dollars. These together imply that there are many hotels in London with a price comparable to hotel prices in Vienna, but there are also many hotels with substantially higher prices.

## **3.7 Visualizing Summary Statistics**

The summary statistics we discussed are often presented in table format. But there are creative ways to combine some of them in graphs. We consider two such graphs.

The more traditional visualization is the **box plot**, also called the box and whiskers plot shown in Figure 3.8a. The box plot is really a one-dimensional vertical graph, only it is shown with some width so it looks better. The center of a box plot is a horizontal line at the median value of the variable, placed within a box. The upper side of the box is the third quartile (the 75th percentile) and the lower side is the first quartile (the 25th percentile). Vertical line segments on both the upper and lower side of the box capture most of the rest of the distribution. The ends of these line segments are usually drawn at 1*.*5 times the inter-quartile range added to the third quartile and subtracted from the first quartile. These endpoints are called **adjacent values** in the box plot. The lines between the lower (upper) adjacent value and the 25th (75th) percentile range are called **whiskers**. Observations with values not contained within those values are usually added to the box plot as dots with their respective values. The box plot conveys many important features of distributions such as their skewness and shows some of the quantiles in an explicit way.

A smarter-looking alternative is the **violin plot** shown in Figure 3.8b. In essence, the violin plot adds a twist to the box plot by overlaying a density plot on it. Violin plots show the density plot on both sides of the vertical line, but there is no difference between the two sides. In a sense, as with a box plot, we have two sides here purely to achieve a better look. Compared to the traditional box

![](_page_19_Diagram_6.jpeg)

![](_page_19_Figure_7.jpeg)

**Figure 3.8** The structure of the box plot and the violin plot

plot, the basic violin plot shows fewer statistics and does not show the extreme values. In exchange, it gives a better feel for the shape of the distribution. As there are many complementing features of box plots and violin plots, we advise you to consider both.

#### **Review Box 3.5 Summary statistics and their visualization**

- *•* Measures of central value: Mean (average), median, other quantiles (percentiles), mode.
- *•* Measures of spread: Range, inter-quantile range, variance, standard deviation.
- *•* Measure of skewness: The mean–median difference.
- *•* The box plot is a visual representation of many quantiles and extreme values.
- *•* The violin plot mixes elements of a box plot and a density plot.

## **3.C1 CASE STUDY – Measuring Home Team Advantage in Football**

#### *Distribution and summary statistics*

The idea of home team advantage is that teams that play on their home turf are more likely to play better and win compared to the same game played at the other team's stadium (the other team is also called the "away" team). In particular, this case study asks whether professional football (soccer) teams playing in their home stadium have an advantage and what is the extent of that advantage.

These questions are interesting in order for fans to know what to expect from a game, but also for professional managers of football teams who want to maximize the number of wins and the support of fans. If home team advantage is important, managers need to know its magnitude to benchmark the performance of their teams.

Here we use data from the English Premier League, with the same data we started with in Chapter 2. Here we focus on games in the 2016/7 season. In each season, each pair of teams plays twice, once in the home stadium of one team, and once in the home stadium of the other team. This gives 380 games total (20 *×* 19: each of the 20 teams plays once at home against each of the other 19 teams). The observations in the data table we use here are the games; there are *N* = 380 observations.

The most important variables are the names of the home team and the away team and the goals scored by each team. From these two quantitative variables we created a goal difference variable: home team goals – away team goals. Examining the distribution of this goal difference can directly answer our question of whether there is a home team advantage and how large it is.

Let's look at the distribution of the home team – away team goal difference first. Figure 3.9 shows the histogram. While the goal difference is a quantitative variable, it doesn't have too many values so we show a histogram that shows the percentage of each value instead of bins.

The mode is zero: 22.1% of the games end with a zero goal difference (a draw). All other goal differences are of smaller percentage – the larger the difference, the smaller their frequency. This gives an approximately bell-shaped curve, except it is skewed with more observations (taller bars) to the right of zero. That suggests home team advantage already. But let's look more closely into this histogram.

The most striking feature of the histogram is that for each absolute goal difference, the positive value is more frequent than the negative value. The home team – away team goal difference is +1 in 20.8% of the games while it is *−*1 in 13.2% of the games; it's +2 in 17.1% of the games and *−*2 in only 8.2% of the games, and so on. This clearly shows that home teams score more goals so there is a home team advantage. It also seems pretty large. But how large is it? To answer that we need to provide a number and put it into context.

![](_page_21_Figure_4.jpeg)

**Figure 3.9** The distribution of home team – away team goal difference

**Source:** football dataset. English Premier League, season 2016–2017, all games. N=380.

To that end, we calculated the mean and the standard deviation of the goal difference as shown in Table 3.7. Moreover, we calculated the relative frequency of games in which the home team wins (positive goal difference), games in which the away team wins (negative goal difference), and games that end with a draw (zero goal difference: we know their proportion is 22%). Table 3.7 shows the results.

**Table 3.7** Describing the home team – away team goal difference

| Statistic |                 | Value |
|-----------|-----------------|-------|
| Mean      |                 | 0.4   |
| Standard  | deviation       | 1.9   |
| Percent   | positive        | 49    |
| Percent   | zero            | 22    |
| Percent   | negative        | 29    |
| Number    | of observations | 380   |

**Source:** football dataset. English Premier League, season 2016–2017, all games. N=380.

The average goal difference is 0.4: on a randomly chosen game in the 2016/7 season of the English Premier League, the home team is expected to score 0.4 more goals.

Is this a large difference? We can answer that in two ways. First, 0.4 goals appears to be a sizeable difference: it's almost one goal every two games. Second, we can put it into the context of the spread of the goal difference across games, with the help of the standard deviation. The standard deviation is 1.9, showing the typical deviation from the average. The average goal difference, 0.4, is thus about one fifth of the typical deviation. Viewed this way, the average goal difference is not negligible but not huge, either.

While football is played for goals, what truly matters is who wins a game. From this point of view, the home team advantage looks large again. Forty-nine percent of the games are won by the home team, and only 29% are won by the away team. That's two thirds more.

To conclude, we have uncovered a sizeable home team advantage in the English Premier League. Home teams score 0.4 goals more on average, and they win almost 50% of the time but lose only about 30% of the time. This should serve as a useful benchmark for what to expect from each game. It also shows the importance of the phenomenon. So anyone who cares about the home team advantage should do more analysis to try to learn about its cause, or causes.

What did we learn from this exercise? The simple tools of exploratory analysis revealed something interesting and important. The histogram showed clear evidence for the home team advantage. The mean goal difference summarized the extent of the home team advantage in a single number that we could interpret on its own and in comparison with the standard deviation. Finally, we use the goal difference variable to compute the relative frequency of home wins versus away wins that showed the magnitude of home team advantage from a different, and arguably more relevant, point of view.

### **3.8 Good Tables**

In Section 3.5 we gave advice on how to produce good graphs. Here we do the same for tables. While graphs show visual representation of some results from the data, tables present statistics: meaningful numbers computed from the data. Despite these differences, the structured thinking that helps produce good graphs works just the same here. To produce a good table, data analysts need to think about its **usage**, choose **encoding** and **scaffolding** accordingly, and may add **annotation**.

First, usage: what's the purpose and who's the target audience. One important type wants to communicate the main result, or results, of the analysis to people who would use those results. A table of this type is called a **results table**, or a communication table. Just like good graphs, good communication tables are focused on one message. The other main table type is the **documentation table**. Its aim is to document exploratory data analysis. Documentation tables describe the structure of the data, one or more variables, or some other features such as missing values or extreme values. Such tables are also used to summarize the results of data cleaning and restructuring processes – e.g., by showing numbers of observations and statistics of important variables for the original data and the data we chose to work with in the end. Documentation tables are produced for other analysts who may want to have a deep understanding of the data, possibly to carry out their own analysis by reproducing or modifying what we did. As usual, those other analysts may include our future selves: documentation tables help us remember certain details of the data that may prove to be important during our analysis.

Usage of tables should guide all subsequent decisions. Encoding here means what numbers to present in the table, and in what detail. The numbers may be averages, counts, standard deviations, or other statistics – for the entire data table or for subsets of observations. Documentation tables tend to be large and include everything that is, or may become, important. In contrast, communication tables should be simple and focused. For example, when analyzing company data to understand churn (why some employees quit while others stay), a communication table on churn rates may show the percent who quit within, say, one year of entry, by a handful of major categories of job rank. A documentation table, on the other hand, may include more job categories, present numbers by year, and show numbers of employees that quit and stayed together with their ratio. The additional detail in the documentation table helps other analysts reproduce our analysis in the future, and it helps us catch potential anomalies in the data.

A good practice of encoding is to show totals together with components. Even though showing totals is often redundant, it can be very informative as it helps grasp what the components mean, by highlighting what they should add up to. For example, when a table shows the percent of sales by day of the week in the rows of a table, it is good practice to show the total of 100 percent in the bottom row. Similarly, in a documentation table with numbers of observations in subgroups in the data, the total number of observations is usually included, too.

Another good practice is to include the number of observations in all tables. This helps the audience have a rough idea about the extent to which the results may generalize beyond the data (see Chapter 5). It may also help remind them whether the statistics refer to all observations or a group of them.

The second question of encoding is how much detail the numbers should have in the table. Here, too, usage should be our guide. Communication tables should have no more detail than necessary. For example, a table on churn percentages should include few, if any, decimal digits. If 123 employees leave the firm within six months in a dataset of 1234 employees, this proportion is 9.967 585%, to six decimal digits. We find it ridiculous to present this number to such a precision. 9.97% is better; and, for a general audience, 10% is even better. Usually, documentation tables have numbers in more detail. When reproducing steps of analysis, we want to see, step by step, whether we get the same numbers as the first analysis did. But, there too, many decimals of percentages can be confusing. Instead, it's more helpful to include the numbers of observations that make up a percentage.

Third, scaffolding. Tables should have titles that say what's in the table. They need to have row headings and column headings that say what's in each row and column. And they need to have notes to give all the important detail. The main message is often a good choice for a title (e.g., "Churn is twice as high in sales than in other job roles"). A more conservative choice is to describe what kind of comparison the table does (e.g., "Churn by job rank"). It is good practice to keep the title short and focused. Similarly, row and column headings should be short. The notes then should contain all detailed information, including the longer description of row and column headings, source of data, if the statistics are computed from a subsample, and so on.

Finally, we may want to add annotation to our table to highlight specific numbers. We may circle a number, or use color or bold typeface. One frequent annotation is to put asterisks next to certain statistics, something that we'll see from

Chapter 9 on for regression tables.

As with all of our advice, these principles should be viewed as starting points. You should keep to them or deviate from them if you have reasons to. The important thing is to make decisions in conscious ways. Table 3.8 summarizes this section.

**Table 3.8** Good tables

| Layer What that means here         | Specifics     |           | Examples                    |
|------------------------------------|---------------|-----------|-----------------------------|
| Usage Purpose and audience         | Presentation  | table     | Average in groups; percent  |
|                                    |               |           | of observations in groups   |
|                                    | Documentation |           | table Summary statistics of |
|                                    |               |           | important variables         |
| Encoding What numbers Include      |               | totals;   | include                     |
|                                    | number of     |           | observations                |
|                                    |               |           | Have row/column totals;     |
|                                    |               |           | include 100% in table with  |
| In what detail Few                 | details       | for       |                             |
|                                    | presentation; |           | more for                    |
|                                    |               |           | Few or no decimals for      |
|                                    |               |           | percentages; exact numbers  |
|                                    |               |           | of observations for         |
| Scaffolding Title                  | Focused       | titles    | What statistics, in what    |
| Row and column heading All         | rows          | and       | columns                     |
| should                             | have          | short     | and                         |
|                                    | informative   |           | headings                    |
| Notes All                          | necessary     |           | information                 |
| in                                 | notes         |           |                             |
|                                    |               |           | How variables and/or groups |
|                                    |               |           | are constructed; source of  |
| Annotation Optional: may highlight |               |           |                             |
| specific numbers                   |               |           |                             |
| Circle,                            | use           | different | color,                      |

## **3.C2 CASE STUDY – Measuring Home Team Advantage in Football**

#### *The anatomy of a table*

Let us return to our football case study that investigates home team advantage, and let's review the table that shows some statistics of the home versus away goal difference. To ease the discussion, let us repeat Table 3.7 above as Table 3.9 below.

Let's start with the usage of this table. Its purpose is showing that there is home team advantage in this data, and it's not small. It's a presentation table: its target audience is people who want to learn about home team advantage in football but may not be data analysts. Thus, we kept the table simple. It has a single column and six rows, presenting six numbers altogether.

Usage dictates encoding: what numbers to present in the table. The first number we present is the mean of the home versus away goal difference. It's positive, showing that, on average, there is a home team advantage in this data. Its magnitude is 0.4, which can be appreciated in comparison with the standard deviation (1.9) shown in the next row. The next three rows show the percent of games with a positive home–away difference (when the home team won), the percent with zero difference (draws), and the percent with negative difference (the home team lost). Note that here we didn't put a total row, going against our own advice. That's because we decided that it would make the table look odd. Thus, we made a conscious decision. Finally, the last row shows the number of observations, adhering to our other general advice.

| Table     | 3.9 Describing the home team | – away team goal difference |
|-----------|------------------------------|-----------------------------|
| Statistic |                              | Value                       |
| Mean      |                              | 0.4                         |
| Standard  | deviation                    | 1.9                         |
| Percent   | positive                     | 49                          |
| Percent   | zero                         | 22                          |
| Percent   | negative                     | 29                          |
| Number    | of observations              | 380                         |

**Note:** Repeating Table 3.7

**Source:** football dataset. English Premier League, season 2016–2017, all games. N=380.

The title of the table is relatively short and meaningful. Note that it is about the variable (goal difference), not the concept it is meant to measure (home advantage). The table has column and row headings that are relatively short and to the point. The notes say what the data is about (games from a league in one season) and the name of the data source (so you can look for it in our data repository).

We could have made other choices with encoding and scaffolding to serve the same usage. Among the data exercises, you'll be invited to create your own version of this table with possibly other numbers and text, and you'll be invited to explain your choices.

## **3.9 Theoretical Distributions**

Before closing our chapter by reviewing the process of exploratory data analysis, let's take a detour on theoretical distributions. Theoretical distributions are distributions of variables with idealized properties. Instead of showing frequencies in data, they show more abstract probabilities: the likelihood of each value (or each interval of values) in a more abstract setting. That more abstract setting is a hypothetical "data" or "population," or the abstract space of the possible realizations of events.

But why should we care about theoretical distributions? The main reason is that they can be of great help when we want to understand important characteristics of variables in our data. Theoretical distributions are usually simple to describe and have a few well-established properties. If a variable in our data is well approximated by a theoretical distribution, we can simply attribute those properties to the variable without having to check those properties over and over. It turns out that there are surprisingly many real-world variables whose distributions are quite well approximated by one of the theoretical distributions.

Another reason to know about theoretical distributions is that some of them are useful in understanding what happens when we want to generalize from the data we have. This second reason may sound very cryptic for now, but it should be much clearer after having read Chapters 5 and 6.

Many theoretical distributions are known in statistics. We focus on two in this section and discuss a few more in Under the Hood section 3.U1.

Before we review these two, let's note something about language. When describing variables in the abstract, statisticians also call them random variables. The idea behind that terminology is that there is randomness in their value: we don't know what the value is before looking at it. While this terminology certainly makes sense, we do not use that expression in this textbook. Instead we simply call variables variables, without the qualifier "random," whether in a very abstract setting or in a particular dataset. Besides simplicity, our choice of terminology helps reserve the term "random" for events and things without pattern, as in random sampling or values missing at random.

The **normal distribution** is the best known and most widely used theoretical distribution of quantitative variables. It is a pure theoretical construct in the sense that it was derived mathematically from another distribution, the **binomial** (see Under the Hood section 3.U1). Variables with a normal distribution can in principle take on any value from negative infinity to positive infinity. The histogram of the normal distribution is bell shaped. For that reason the popular name for the normal distribution is the bell curve. It is also called the Gaussian distribution after the German mathematician who played a role in popularizing it (it was the French mathematician Laplace who first derived it).

The normal distribution is characterized by two **parameters**, usually denoted as *μ* and *σ*. They refer to the mean (*μ*) and the standard deviation (*σ*). The variance is the square of the standard deviation, *σ* .

A special case of the normal distribution is the **standard normal distribution**. It is a normal distribution with parameters *μ* = 0 and *σ* = 1: its mean is zero and its standard deviation is one (and thus its variance is also one). If a variable *x* is normally distributed with mean *μ* and standard deviation *σ*, its transformed version is distributed standard normal if we take out the mean and divide this difference by the standard deviation: (*<sup>x</sup>−<sup>μ</sup>*) .

*σ* It turns out that when we transform a normally distributed variable by adding or multiplying by a number, the result is another normally distributed variable, with appropriately transformed mean and standard deviation. It also turns out that when we add two normally distributed variables, the resulting new variable is also normally distributed, and its mean is the sum of the means of the two original variables. (The standard deviation is a function of the original standard deviations and the correlation of the two variables.)

Some variables in real life are well approximated by the normal distribution. The height of people in a population is usually approximately normal, and so is their IQ, a measure of intelligence (although that is in part because the tests behind the IQ measure are constructed that way). Variables in real life are well approximated by the normal distribution if they are a result of adding up many small things. We discuss this in detail in Under the Hood section 3.U1.

The normal is a bad approximation to real-life variables with extreme values. Extreme values are very unlikely in the normal distribution. For example, the normal distribution formula (see Under the Hood section 3.U1) suggests that only 0.3% of the values of a normally distributed variable should be more than three standard deviations above the mean; only 0.000 000 2% should be higher than six standard deviations above the mean.

Besides the absence of extreme values, symmetry is another feature of the normal distribution that makes it a bad approximation to many economic variables. Earnings, income, wealth, and firm productivity are usually asymmetrically distributed with long right tails. One theoretical distribution that may be a better approximation to such variables is the lognormal distribution.

The **lognormal distribution** is very asymmetric, with a long right tail, potentially including many extreme values at the positive end (but not at the other end). The lognormal distribution is derived from the normal distribution. If we take a variable that is distributed normally (*x*) and raise *e* to its power (*e x* ), the resulting variable is distributed lognormally. The old variable is the **natural logarithm** of the new variable, hence the name of the new distribution (the log of which is normal). Because we raised *e* to the power of the original variable, the values of the resulting lognormal variable are always positive. They range between zero and positive infinity (never reaching either). By convention, the parameters of the lognormal are the mean *μ* and standard deviation *σ* of the original, normally distributed variable, which is the logarithm of the new variable. Thus the mean and the standard deviation of the lognormal are complicated functions of these parameters. They are: *e μ*+ *<sup>σ</sup>* and √ *e μ*+ *<sup>σ</sup> e σ* 2*−*1 .

There are real-life variables that are approximately lognormally distributed. These include distributions of price, income, and firm size. Variables are well approximated by the lognormal if they are the result of many things multiplied together (the natural log of them is thus a sum). Another way to think about lognormal variables is that their percentage differences are normally distributed. Thus, they do not have many extreme values in terms of percentage differences. (Note that normally distributed percentage differences translate into quite extreme differences in terms of absolute values.)

## **3.D1 CASE STUDY – Distributions of Body Height and Income**

#### *Data and describing distributions*

Let us consider two examples using population data from the USA. For this purpose, we use the height-income-distributions dataset from 2014.

Our first example is adult height, which is well approximated by the normal distribution for the vast part of the distribution, but not for extreme values. Average height among adult women in the USA population is around 163 cm (5*′* 4"), with standard deviation 7.1 cm (2.5"). Thus, for example, women shorter than 145 cm (4*′* 8") should be around 0.1 percent in the population. Yet there are more than 0.1 percent American women that short (over 1 percent in our sample). Similarly to height, many real-life variables with some extreme values are still well approximated by the normal for the larger middle part of the distribution, often as much as over 99 percent of the distribution. Whether that makes the normal a good approximation or not for the purpose of data analysis depends on whether we are interested in extreme values or not.

Figure 3.10 shows an example: the histogram of the height of American women aged 55–59. We have overlaid the density plot of the bell-shaped theoretical normal distribution that has the same mean and standard deviation as height in the data (1.63, 0.07).

![](_page_28_Figure_2.jpeg)

**Figure 3.10** Example for approximately normal distribution: women's height

**Note:** Histogram of the height of women. Overlaid with bell curve of the normal distribution. **Source:** height-income-distributions dataset, Health and Retirement Study 2014, females of age 55–59. N=1991.

Second, let us consider a variable that has a few large values: household income. Figure 3.11 shows the distribution of household income among households of women age 55 to 59 in the USA. Figure 3.11a shows the histogram of household income (in 1000 US dollars, without incomes below 1 thousand or above 1 million US dollars). Figure 3.11b shows the histogram of the log of household income, overlaid with the density plot of the normal distribution with the same mean and standard deviation.

![](_page_28_Figure_6.jpeg)

**Figure 3.11** An example for an approximately lognormal variable: Household income

**Source:** height-income-distributions dataset, Health and Retirement Study 2014, females of age 55–59. N=2012.

## **3.10 Steps of Exploratory Data Analysis**

At the end of this chapter let us review the steps of exploratory data analysis (EDA). With clean and tidy data we can start our analysis. EDA is the first step of analysis: we should describe variables on their own before doing anything else. EDA helps data analysts "know their data," which is one of our most important pieces of advice. Getting familiar with the details of the data is important. Results of EDA may feed back into data wrangling (cleaning and restructuring data) if they uncover further issues. Moreover, these results should influence the next steps of analysis and may lead to transforming or changing the data. They are also essential for putting results in context. Finally, the results of EDA may lead to asking new questions that we previously haven't thought of.

Exploratory data analysis and data wrangling form an iterative process. EDA may uncover issues that call for additional data cleaning, stepping back again. Then, further steps of data analysis may raise additional questions or issues that call for additional EDA and, possibly, additional data wrangling. For example, when exploring employee churn at our company (whether and why some employees quit within a short time), we may uncover a 100 % churn rate in one department (everybody seems to have quit). That may be true churn that we would explore in detail. Or, it may be something else – e.g., an error in the data or closing of a department. Those cases would call for fixing the error or modifying the data for the analysis by excluding employees of that department from the analysis.

Exploratory data analysis should start by focusing on the variables that are the most important for the analysis. If other variables turn out to be important, we can always come back to explore those variables later.

For each variable, it is good practice to start by describing its entire distribution. For qualitative variables with a few values, that is best done by listing the frequencies and producing simple bar charts. For quantitative variables we usually produce histograms to visualize the distributions.

An important first question is whether the distribution has extreme values. If yes, we need to decide what to do with them: if they are obvious errors, we replace them with missing values (or, less frequently, correct them). Similarly, if extreme values are not relevant for the question of the analysis, it makes sense to drop those observations. If they are not obvious errors and may be relevant for the question of the analysis, it is good practice to keep them. We may also decide to transform variables with extreme values.

Examining the distribution of a variable can answer other important questions such as whether the distribution is symmetric or skewed, or how many modes it has. We can also go further and see if it is well approximated by one of the theoretical distributions we considered.

The next step is looking at descriptive statistics. These summarize some important features of distributions in more precise ways. Having numeric values is necessary to appreciate the magnitude of subsequent results, understand the amount of variation in each variable, see if some values are very rare, and so on. Summary statistics may call for data transformations. Examples include changing units of measurement (e.g., expressing values in thousand dollars) and creating relative measures (e.g., GDP per capita). It usually makes sense to look at minimum, maximum, mean, and median values, standard deviation, and the number of valid observations. Other measures of spread may also be informative, and we may compute the mean–median measure of skewness, standardized by the standard deviation or the mean.

Exploratory data analysis may go substantially further, comparing variables or comparing distributions across groups of observations. As in all cases, our advice should be considered as a starting point. Data analysts should make conscious decisions at many points of the analysis, including the focus and details of exploratory data analysis.

#### **Review Box 3.6 Recommended steps of exploratory data analysis**

- 1. First focus on the most important variables. Go back to look at others if subsequent analysis suggests to.
- 2. For qualitative variables, list relative frequencies.
- 3. For quantitative variables, look at histograms.
- 4. Check for extreme values. Decide what to do with them.
- 5. Look at summary statistics.
- 6. Do further exploration if necessary (time series data, comparisons across groups of observations, and so on).

## **3.11 Main Takeaways**

Start all data analysis with exploratory data analysis (EDA).

- *•* Results from EDA will be important for data cleaning, reality checks, understanding context, or asking further questions.
- *•* Explore all aspects of the distribution of your most important variables, including potential extreme values.
- *•* Produce visualization and tables guided by their usage.

### **PRACTICE QUESTIONS**

- **1.** The distribution of quantitative variables may be visualized by a histogram or a density plot (kernel density estimate). What's the difference between the two and which one would you use? List at least one advantage for each. How about qualitative variables with a few values?
- **2.** The mean, median, and mode are statistics of central tendency. Explain what they are precisely.
- **3.** The standard deviation, variance, and inter-quartile range are statistics of spread. Explain what they are and give the formula for each.
- **4.** What are percentiles, quartiles, and quintiles? Is the median equal to a percentile?
- **5.** Why do we take the sum of squared deviations from the mean as a measure of spread, not the sum of the deviations themselves?
- **6.** A distribution with a mean higher than the median is skewed. In what direction? Why? Give an intuitive explanation.
- **7.** Extreme values are a challenge to data analysis if they are relevant for the question of the analysis. List two reasons why.
- **8.** What kind of real-life variables are likely to be well approximated by the normal distribution? What are well approximated by the lognormal distribution? Give an example for each.

- **9.** What is a box plot, what is a violin plot, and what are they used for?
- **10.** Based on what you have learnt about measurement scales and descriptive statistics, decide if it is possible to calculate the mean, mode, and median of the following variables that tell us information about the employees at a company:
  - (a) number of years spent in higher education
  - (b) the level of education (high school, undergraduate, graduate, doctoral school)
  - (c) field of education (e.g., IT, engineering, business administration)
  - (d) binary variable that shows whether someone has a university degree.
- **11.** Take Figure 3.9 in Case Study 3.C1. Describe its usage, its main geometric object and how it encodes information, and scaffolding. Would you want to add annotation to it? What and why?
- **12.** Take Table 3.6 in Case Study 3.B1, **Comparing hotel prices in Europe: Vienna vs. London** Describe its usage, encoding, and scaffolding. Would you do some things differently? What and why?
- **13.** What kind of real-life variables are likely to be well approximated by the Bernoulli distribution? Give two examples.
- **14.** What kind of real-life variables are likely to be well approximated by the binomial distribution? Give two examples.
- **15.** What kind of real-life variables are likely to be well approximated by the power-law distribution? Give two examples.

## **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Pick another city beyond Vienna from the hotels-vienna dataset, and create a data table comparable to the one used in our case study. Visualize the distribution of distance and the distribution of price and compute their summary statistics. Are there extreme values? What would you do with them? Describe the two distributions in a few sentences. [\*]
- **2.** Use the data on used cars collected from a classified ads site (according to the Chapter 1 data exercise). Visualize the distribution of price and the distribution of age, and compute their summary statistics. Are there extreme values? What would you do with them? Describe the two distributions in a few sentences. [\*]
- **3.** Pick another season from the football dataset and examine the extent of home team advantage in ways similar to our case study. Compare the results and discuss what you find. [\*]
- **4.** Choose the same 2016/7 season from the football dataset as in our data exercise and produce a different table with possibly different statistics to show the extent of home team advantage. Compare the results and discuss what you find. [\*]
- **5.** Choose a large country (e.g., China, Japan, the United Kingdom) and find data on the population of its largest cities. Plot the histogram of the distribution and create a table with the most important summary statistics. Plot the histogram of log population as well. Finally, create a log rank–log population plot. Is the normal, the lognormal, or the power-law distribution a good approximation of the distribution? Why? [\*]

## **REFERENCES AND FURTHER READING**

There are quite a few papers on the phenomenon of home advantage (Pollard, 2006), and two excellent books on many aspects of soccer and data – Sally & Anderson (2013) and Kuper & Szymanski (2012).

On the idea of extreme values and their potentially large role, an interesting book is Nassim Nicholas Taleb: *The Black Swan* (Taleb, 2007).

A great book on the emergence of statistics is (Salsburg, 2001). It offers a non-technically demanding yet precise discussion of how key concepts such as distribution, random sampling, or correlation emerged.

An early apostle of good graphs is Ronald A. Fisher. In his 1925 book (Fisher, 1925) the first chapter after the introduction is called Diagrams.

Data visualization has now a robust literature as well as a large variety of online resources. In particular, our section on graphs has been shaped by the approach of Alberto Cairo, see for instance *The Functional Art: An Introduction to Information Graphics and Visualization* (Cairo, 2012) and *How Charts Lie* (Cairo, 2019).

There are many great books on data visualization. Edward Tufte, *Visual Explanations: Images and Quantities, Evidence and Narrative* (Tufte, 1997) or any other Tufte book are classics. Two recent wonderful books, both with R code, are Kieran Healy, *Data Visualization – A Practical Introduction* (Healy, 2019) and Claus O. Wilke, *Fundamentals of Data Visualization* (Wilke, 2019). Another great resource is Chapter 03 in the book *R for Data Science* by Garrett Grolemund and Hadley Wickham (Grolemund & Wickham, 2017).

## **3.U1 UNDER THE HOOD: MORE ON THEORETICAL DISTRIBUTIONS**

Let's introduce a few more useful concepts that theoretical statisticians use to describe theoretical distributions. We will rarely use these concepts in this textbook. However, they are frequently used in more traditional and more advanced statistical textbooks as well as in statistically more sophisticated analyses.

The first concept is the **probability distribution function**, or *pdf*. In essence, the pdf is the theoretical generalization of the histogram and its smoother cousin, the density plot. The pdf of qualitative (also called discrete) variables, including binary variables, shows the probability of each value in the distribution. The pdf of quantitative (continuous) variables, such as normal or lognormal variables, shows the probability of each value and the values in its close neighborhood in the distribution. The pdf is expressed in a formula as a function of the parameters of the distribution, and it is often represented graphically as a bar chart like the histogram (for qualitative variables) or as a continuous curve like a density plot (for continuous variables).

A variation on the pdf is the *cdf*, the **cumulative distribution function**. For each value in the distribution, the cdf shows the probability that the variable is equal to that value or a lower value. Thus, at each value of the distribution, the cdf equals the pdf plus the sum of all pdf below that value. Hence the name "cumulative": the cdf accumulates the pdf up to that point. Similarly to the pdf, the cdf is expressed as a function of the parameters of the theoretical distribution and is often represented graphically.

The third advanced concept that is good to know about is the **moments** of distributions. Moments are a more general name for statistics like the mean and the variance for theoretical distributions. These are the expected value of the variable or the expected value of the square, cube, …, of the variable, or, like the variance, the expected value of the square, cube, …, of the variable minus its mean. Moments are numbered according to the power they take, so that the first moment is *E*[*x*], the second moment is *E*[*x* 2 ], and so on. The variance is a second moment of the variable minus its mean so it is also called the second centered moment: *<sup>E</sup>*[(*<sup>x</sup> − <sup>E</sup>*[*x*])<sup>2</sup> ].

Theoretical distributions are fully captured by a few parameters: these are statistics that determine the distributions. For each distribution we introduce their parameters, establish the range of possible values, show the shape of the histogram, and describe how the mean and standard deviation are related to the parameters of the distribution.

#### *Bernoulli distribution*

The distribution of a zero–one binary variable is called **Bernoulli**. The name comes from Jacob Bernoulli, the mathematician from the 1600s who first examined it. The Bernoulli distribution is one of those rare theoretical distributions that we observe over and over: all zero–one variables are distributed Bernoulli. (Note the use of words: if the distribution of a variable is Bernoulli, we say "it is distributed Bernoulli"; we'll use this expression for other theoretical distributions, too.) Examples include whether a customer makes a purchase, whether the CEO of a firm is young, whether a portfolio produces a large negative loss, or whether the online price of a product is lower than its offline price. The Bernoulli distribution has one parameter: *p*, the probability of observing value one (instead of value zero).

With only two possible values, zero and one, the range of the Bernoulli distribution is zero to one, and its histogram consists of two bars: the frequency of observations with value zero, and the frequency of observations with value one. If, instead of frequency, the histogram shows the proportion of each value, the height of the bar at value one is equal to *p*, and the height of the bar at zero equals <sup>1</sup> *− <sup>p</sup>*. The mean of a Bernoulli variable is simply *<sup>p</sup>*, the proportion of ones. (To verify this try *<sup>p</sup>* <sup>=</sup> <sup>0</sup> or *<sup>p</sup>* <sup>=</sup> <sup>1</sup> or *<sup>p</sup>* <sup>=</sup> <sup>0</sup>*.*5*.*) Its variance is *<sup>p</sup>*(<sup>1</sup> *<sup>−</sup> <sup>p</sup>*) so its standard deviation is √ *<sup>p</sup>*(<sup>1</sup> *− <sup>p</sup>*).

#### *Binomial distribution*

The binomial distribution is based on the Bernoulli distribution. A variable has a binomial distribution if it is the sum of independent Bernoulli variables with the same *p* parameter. Some actual variables that may have a binomial distribution include the number of car accidents, the number of times our portfolio experiences a large loss, or the number of times an expert correctly predicts if a new movie will be profitable. Binomial variables have two parameters: *p*, the probability of one for each Bernoulli variable and *n*, the number of Bernoulli variables that are added up.

The possible values of a binomial variable are zero, one, and all other integer numbers up to *n*. Its range is therefore 0 through *n*. The histogram of a binomial variable has *n*+1 bars (zero, one, through *n*) if not grouped in bins. The binomial distribution has one mode in the middle, and it is symmetric so its median, mean, and mode are the same. With large *n* the histogram of a binomial variable is bell shaped. The mean of a binomial variable is *np*, and its variance is *np*(<sup>1</sup> *− <sup>p</sup>*), so its standard deviation is √ *np*(<sup>1</sup> *− <sup>p</sup>*).

The other distributions we cover in this section may approximate *quantitative variables* (as defined in Chapter 2, Section 2.1). These theoretical distributions are for continuous variables that include fractions as well as irrational numbers such as *π* or the square root of two. In real data few variables can take on such values. Even variables that may in principle be continuous such as distance or time are almost always recorded with countable values such as integers or fractions rounded to a few decimal places. The continuous distributions are best seen as potential *approximations* of the distribution of real-life quantitative variables.

### *Uniform distribution*

The uniform distribution characterizes continuous variables with values that are equally likely to occur within a range spanned by a minimum value and a maximum value. Examples of real-life variables that may be approximately uniformly distributed are rare; the day of birth of people is an example. The uniform distribution is more often used as a benchmark to which other distributions may be compared. The uniform distribution has two parameters, the minimum value *a* and the maximum value *b*. The histogram of the uniform distribution is completely flat between *a* and *b* with zero frequency below *a* and above *b*. It is therefore symmetric. It has no mode: any value is just as frequent as any other value. The mean of a uniformly distributed variable is *<sup>a</sup>*+*<sup>b</sup>* , the variance is (*<sup>b</sup>−<sup>a</sup>*) <sup>12</sup> , the standard deviation is √ (*<sup>b</sup>−<sup>a</sup>*) <sup>12</sup> .

### *Power-law distribution*

While the lognormal distribution may well approximate the distribution of variables with skewness and some extreme values, it is usually a bad approximation when those extreme values are very extreme. Distributions with very large extreme values may be better approximated by the power-law distribution.

The **power-law distribution** is also known as the **scale-free distribution** or the **Pareto distribution**, and it is closely related to **Zipf's law**.

The power-law distribution is a very specific distribution with large extreme values. Its specificity is perhaps best captured by its scale invariance property (hence the name scale-free distribution). Let's take two values in the distribution and their ratio (say, 2:1). Let's compute the number of observations with one value (or within its neighborhood) relative to the number of observations with the other value (its neighborhood). For example, there may be 0.6 times as many cities with a population around 200 thousand than around 100 thousand in a country. If the variable has a power-law distribution, this proportion is the same for all value-pairs with the same ratio through the entire distribution. In the city population example, this means that there should be 0.6 times as many cities with 600 thousand inhabitants than 300 thousand, 2 million than 1 million, and so on. This is the scale invariance property.

A related, though less intuitive, property, of the power-law distribution is that a scatterplot of the log of the rank of each observation against the log of the value of the variable yields a straight line. The log of the rank of the observation with the largest value is *ln*(1) = 0, the log of the rank of the second largest observation is *ln*(2), and so on. Figure 3.12 shows an example using the population of the 159 largest Japanese cities in 2015 (those larger than 150 000 inhabitants). You will be asked to produce similar plots using other data as data exercises.

![](_page_35_Figure_2.jpeg)

**Figure 3.12** Log rank–log value plot. Size of Japanese cities

**Note:** The natural log of the rank in the distribution (1st largest, 2nd largest, *. . .*.) and the natural log of population.

**Source:** city-size-japan dataset. N=159.

This latter property of the power-law distribution is the consequence of the fact that the probability of values in the close neighborhood of any value *x* is proportional to *x −α* : the value to a negative power, therefore the name power-law. Larger values are less likely than smaller values, and how much less likely depends only on the parameter *α*. The larger the *α*, the smaller the likelihood of large values. This *α* is the only parameter of the power-law distribution.

The range of the power-law distribution is zero to infinity (neither included). The power-law distribution is similar to the lognormal in that it is very asymmetric with a long right tail and thus allows for very extreme values. It is different from the lognormal by having a substantially larger likelihood of very extreme large values and thus a substantially fatter right tail.

The left part of the power-law distribution is also very different from the lognormal: its histogram continuously decreases in contrast with the up-then-down histogram of the lognormal.

There are many variables in real life that are well approximated by a power-law distribution. To be more precise, this is usually true for the upper part of the distribution of such real-life variables. In other words, they are well approximated by power-law above certain values but not below. Examples include the population of cities, the size of firms, individuals' wealth, the magnitude of earthquakes, or the frequency of words in texts (ranking word frequency "the" would be most frequent, followed by "be," and so on). Indeed, the idea that the frequency of a word is inversely proportional to its rank in the frequency table is often referred to as the original version of Zipf's law. These variables have extremely large values with low proportion but still a much higher proportion than what a lognormal distribution would imply.

An informative statistic of power-law distributions is the share of the values that is attributed to the top *x* percent of the distribution. One example is that in the USA, the richest 1% own 40% of the total wealth. Another example is the so-called 80–20 "rule" that posits that 80% of total sales for a product will be concentrated among 20% of customers. Of course, 80–20 is not so much a rule as an empirical observation that holds in some cases but not necessarily in others. The point is that the fraction of wealth (or population in cities, workers in firms, energy released by earthquakes in the top 20%, top 5%, or top 1% characterizes the power-law distribution.

**Review Box 3.7 Important theoretical distributions**

![](_page_36_Figure_3.jpeg)

**Review Box 3.7 (cont.)**

![](_page_37_Figure_4.jpeg)