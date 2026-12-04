# **8 Complicated Patterns and Messy Data**

**How to uncover nonlinear patterns with linear regression, and how to deal with influential observations and measurement error in regression analysis**

### **Motivation**

Life expectancy at birth shows how long residents of a country live; it is a summary measure of their health. Residents of richer countries tend to live longer, but you want to know the strength of that pattern. You also want to identify countries where people live especially long for the income level of their country, to start thinking about what may cause their exceptional health. You download cross-country data on life expectancy and GDP per capita, and you want to uncover the pattern of association between them. How would you do that in a way that accommodates potentially nonlinear patterns and, at the same time, produces results that you can interpret?

Continuing with your investigation to find underpriced hotels, you want to examine the association between hotel price and hotel quality. Your data includes averages of customer ratings, which may be a good measure of hotel quality. However, the number of customers whose ratings are used to calculate this measure varies across hotels, from a few dozen ratings to many hundreds. Arguably, average ratings that are based on the ratings of a few customers are a less reliable measure of quality. Should you worry about this for your analysis? In particular, would a regression of price on average ratings be different, and less informative, if the average of ratings is based on too few customers? If yes, what can you do about it?

Linear regression gives a meaningful approximation to the patterns of association, but real-life data can be messy, and the patterns may be nonlinear. What those mean for regression analysis and what we can do about them is important to understand. There are several tools that we can apply to make linear regression approximate nonlinear patterns of association, but whether we want to do so depends on the goal of the analysis. The fact that real-life data tends to be messy, with errors and extreme values, poses other challenges for regression analysis.

The first part of this chapter covers how linear regression analysis can accommodate nonlinear patterns. We discuss transforming either or both the dependent variable and the explanatory variable, such as taking the log; piecewise linear spline of the explanatory variable; and quadratic and higher-order polynomials of the explanatory variable. We discuss whether and when to apply each technique, and emphasize the correct interpretation of the coefficients of these regressions.The second half of the chapter discusses potential issues with regression analysis using influential observations and variables that are measured with error. We outline potential consequences of these issues and, when needed, ways to deal with them. The chapter closes by discussing whether and how to use weights in regression analysis.

There are three case studies in this chapter. The first one, **Finding a good deal among hotels with nonlinear function**, is a continuation of the study in the previous chapters: hotel prices in a European city and the distance of the hotel to the city center, using the hotels-vienna dataset. It illustrates the use of logarithms in linear regression. The case study **Hotel ratings and measurement error** uses the same data to illustrate the effect of measurement error in ratings on the regression of hotel price on ratings. The case study **How is life expectancy related to the average income of a country?** uses the worldbank-lifeexpectancy dataset on all countries to characterize the shape and strength of the association between life expectancy and GDP. This case study illustrates the transformations of variables (logs, per capita measures) and nonlinear functional forms.

### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* identify situations that call for uncovering nonlinear patterns in regression analysis;
- *•* estimate linear regressions using transformed variables, piecewise linear spline of the explanatory variable, or polynomials of the explanatory variable;
- *•* interpret the parameters of such regressions and visualize the uncovered patterns;
- *•* identify influential observations in linear regression and decide on whether and how to deal with them;
- *•* assess the consequences of measurement error in variables of linear regression;
- *•* identify the need for weights in linear regression analysis and estimate models using weights if necessary.

## **8.1 When and Why Care about the Shape of the Association between** *y* **and** *x***?**

The previous chapter introduced linear regression as the major tool to uncover the average association between *y* and *x*. The best way to think about linear regression is a linear approximation of a conditional mean of unknown shape: *y <sup>E</sup>* = *f*(*x*). Sometimes the pattern is close to linear. But often it isn't. In such cases we may or may not want to get that nonlinear pattern right. Typically, we want to get the regression to better characterize the nonlinear pattern:

- *•* when we want to make a prediction or analyze residuals;
- *•* when we want to go beyond the average pattern of association;
- *•* when all we care about is the average pattern of association, but the linear regression gives a bad approximation to that.

In contrast, we may ignore nonlinear patterns if all we care about is the average pattern of association, and the linear regression gives a reasonable approximation to that average pattern.

This is an important point. How closely we want our regression to approximate a nonlinear pattern is a matter of choice. This choice should be guided by the benefits and the costs of the alternatives. In general, non-monotonic or highly nonlinear patterns may be more important to capture, but such patterns often are more difficult to include in regression. And, even if we choose to accommodate a nonlinear pattern in a regression, we should aim at a simple solution. Simpler models are easier to interpret and communicate, and they tend to be more robust across datasets that represent the same population or general pattern.

If we want to capture a potentially complicated pattern, non-parametric regression seems to be the best option. Unfortunately, non-parametric regressions do not provide statistics or other numbers that summarize the most important aspects of a pattern. They are also difficult to generalize for multiple regressions – something that we'll show may be important.

Instead, when they want to capture nonlinear patterns of association in regressions, data analysts use relatively simple techniques to approximate those patterns. The next sections discuss several approaches for doing so.

### **Review Box 8.1 When and why care about the shape of the association between y and x?**

- *•* Whether the shape of a regression is linear or nonlinear matters if:
  - *◦* our goal is prediction;
  - *◦* our goal is uncovering the patterns of association and we want to uncover more than the average association;
  - *◦* all we want to uncover is the average association, but that average is badly estimated due to nonlinearities (most often due to strong skewness or extreme values).
- *•* Potential nonlinear shapes don't matter if all we want to uncover is the average association, and we can get a good estimate of that average.

## **8.2 Taking Relative Differences or Log**

Some frequent nonlinear patterns are better approximated by linear regressions if *y* or *x*, or both, are transformed by taking **relative differences**, or **percentage differences**. In a time series of GDP it makes sense to transform the variable to have year-to-year growth rates. In a time series of the prices of a company stock, it makes sense to transform the price variable into percentage change from the previous time period. This transformation is possible when there is a previous observation that could serve as the natural base for comparison. The case study in Chapter 12, Section 12. A1 will show an example. But doing so is impossible in cross-sectional data where there is no previous observation that could serve as a natural base for comparison. Taking the **natural logarithm** of a variable is often a good solution in such cases. When transformed by taking the natural logarithm, differences in variable values approximate relative differences.

The natural logarithm of a variable *x* is denoted as ln(*x*) or ln *x*. Sometimes the notation log(*x*) is also used, but we prefer ln to log as log may refer to logarithm of another base, such as 10, while ln is reserved for the natural log. While we keep the notation ln in formulae, we shall often refer to the natural logarithm simply as **log** in the text. When we want to differentiate variables that are not in logs, we often say that they are in **level**, or levels.

Examining log differences works because differences in natural logs approximate percentage differences. For example, if *<sup>x</sup>*<sup>2</sup> is 10% larger than *<sup>x</sup>*1, that is, *<sup>x</sup>*<sup>2</sup> <sup>=</sup> <sup>1</sup>*.*<sup>1</sup> *× <sup>x</sup>*1, then ln *<sup>x</sup>*<sup>2</sup> *−* ln *<sup>x</sup>*<sup>1</sup> *≈* <sup>0</sup>*.*1. Or, if *<sup>x</sup>*<sup>2</sup> is 10% smaller than *<sup>x</sup>*1, that is, *<sup>x</sup>*<sup>2</sup> <sup>=</sup> <sup>0</sup>*.*<sup>9</sup> *× <sup>x</sup>*1, then ln *<sup>x</sup>*<sup>2</sup> *−* ln *<sup>x</sup>*<sup>1</sup> *≈ −*<sup>0</sup>*.*1.

Log differences are approximations of percentage differences that work well for small differences of 30% or less. For larger positive differences, the log difference is smaller (for example, a log difference of +1.0 corresponds to a +170% difference). For larger negative differences, the log difference is larger in absolute value (for example, a log difference of *−*1.0 corresponds to a *−*63% difference). The Under the Hood section 8.U1 provides more detail on why **log approximation** works and how bad it becomes with large relative differences.

To use precise language, we also call differences in logs **log point** differences. For example, if ln *<sup>x</sup>*<sup>2</sup> *−* ln *<sup>x</sup>*<sup>1</sup> <sup>=</sup> <sup>0</sup>*.*1, we say that *<sup>x</sup>*<sup>2</sup> is 10 log points greater than *<sup>x</sup>*1. If ln *<sup>x</sup>*<sup>2</sup> *−* ln *<sup>x</sup>*<sup>1</sup> <sup>=</sup> *−*<sup>0</sup>*.*1, we say that *x*<sup>2</sup> is 10 log points less than *x*1. Most of the time the rationale for talking about log points is to avoid the difficulties of the approximation, especially with larger log differences. But, however precise this language, looking at log differences is most useful when they approximate relative differences well. As a result we'll talk about relative differences, or percentage differences, whenever we can, instead of using the more precise, but less useful, language of log point differences.

Measuring differences in relative terms is often a good choice with many variables analyzed in business, economics, and policy, including prices, incomes, sales, or measures of size. First, relative comparisons are free from measures of the variables that are often different across time and space and are arbitrary to begin with (counting in dollars or thousand dollars). Second, differences in relative terms are likely to be more stable across time and space than absolute differences, partly because causes behind these variables, such as trends in time or regional differences, tend to be more stable in relative terms. Third, many economic decisions are based on differences in relative terms, such as GDP growth or profit margins.

There is a related, statistical reason to take relative differences or logs. The distribution of variables in relative terms, including after taking the log, is often less skewed than distributions of levels (where level refers to the values as they are, as opposed to their logs). The distribution of many important economic variables is skewed with a long right tail and are reasonably well approximated by a **lognormal distribution** (see Chapter 3, Section 3.9). Examples include hourly wages or hotel prices. Thus, the natural log of such variables are close to normally distributed with all of the associated nice statistical properties such as symmetry and low frequency of extreme values.

Having variables with such nice properties is a good thing in linear regression analysis. Recall from Chapter 7 that the slope in a linear regression is an approximation of the average slope of an underlying conditional expectation that may be nonlinear. It turns out that the closer the distribution of variables is to normal, the better the approximation. Thus, even if we are interested in average associations only, taking relative differences, or logs, is often a good choice when the variables are skewed.

Taking relative differences or logs keeps some aspects of the variables the same but changes other aspects. Moreover, these transformations are not always feasible. Let us review the key features of the log transformation.

First, relative differences and log differences between two observations are not affected by the original units of measurement. Thus, relative, or log, differences in prices, wages, incomes, and other variables with a money dimension are the same whatever monetary unit is applied. Note that all of this is true for units of measurements that are multiples of each other, such as currencies or measures of distance. A 10% difference or a 10 log points difference is the same whether the underlying measurement is in dollars, million dollars, or euros. The same is not true for additive transformations (*x*+*c*) – units that differ by an additive factor, potentially on top of a multiplying one. Thus, for example, a 10% difference in Fahrenheit is different from a 10% difference in Celsius. Indeed, it makes most sense to take relative differences or logs of ratio variables only (see Chapter 2, Section 2.1).

Second, when we take the log of a variable, we do a monotonic transformation: the ordering of observations in terms of a transformed variable is the same as their ordering in terms of the original variable. Thus, the observation with the smallest value also has the smallest log value, and observations with larger values also have larger log values.

Third, taking relative, or log differences is tricky with averages. In general, the average of many relative, or log differences, is not equal to the relative, or log difference, of average variables. A related fact is that the average of the log value is not the same as the log of the average value: ln(*x*) *̸*<sup>=</sup> ln(¯*x*). Technically this is because the log is a nonlinear function. That nonlinearity does not affect ordering and thus quantiles, but it matters for averages. This affects all statistics that are based on some kind of average. Importantly, it also affects prediction from regression analysis with log *y* variables. Regressions with ln *y* predict the expected value of ln *y*. Most often, we are interested in predicting *y* itself. But

getting <sup>ˆ</sup>*<sup>y</sup>* from lnc*<sup>y</sup>* is not straightforward, and we shall discuss this in detail in Chapter 14, Section 14.3. Summing up: taking relative differences, or logs, of variables with money or size dimensions is usually a good idea, and it may make sense to do so with other variables too. There are two related reasons to do so. The substantive reason is to consider differences in relative terms that are free from arbitrary units of measurement and represent how decision makers think about them. The statistical reason is to transform variables that are skewed with a long right tail to variables that are more symmetric and closer to being normally distributed. However, logs and relative differences are problematic when values are zero or negative. We explore that issue in the next section.

## **8.3 Log Transformation and Non-positive Values**

An important constraint on taking relative differences or logs is that they are possible for positive values only. And that can be a problem, because we may encounter variables that we want to analyze in relative terms yet they have non-positive values. Examples of variables that may have zero values as well as positive values include a company's sales, earnings, expenditures. The relative change of sales from last year is impossible to calculate if sales were zero last year. It is also impossible to take the log of that zero number. Similarly problematic are variables that can take negative values, too, such as corporate profits or a family's net assets. The relative change in profits from last year is impossible to take if last year's profit was negative, and taking the log of that negative number is also impossible.

In such cases, relative difference or log cannot be taken of all of the observations. Yet, sometimes, we would like to analyze relative differences with such variables, too. Is there anything we can do in such cases? Let us briefly review some specific cases and potential solutions. We focus on taking logs here, but the discussion applies to taking relative differences in time series data, too, with appropriate modifications.

First, the reason for zero, or negative, values may matter. In particular, the variable may have only positive values in principle, but the data has zeros because of rounding. If the reason is rounding, the zeros are not really zeros but small positive values. In this case the problem is that we don't know what those positive values are.

When zeros are the results of rounding, it's good practice to replace those apparently zero values with what may be the average non-rounded value for them, such as 0.25 (if values below 0.5 are rounded to zero and the distribution of the variable is likely close to uniform in that region). This is in fact the most straightforward case of variables with positive and zero values. In what follows, we consider all other cases, when the non-positive values are real zeros or negative values.

Second, the magnitude of the problem matters. If only 1 percent of the observations have zero value, we may simply drop them from the data. If, in contrast, 60 percent, or 90 percent, have zero value, we have a very different problem: whether a value is zero or positive is important information, so much so that we may convert this variable into a binary one, showing whether it's positive or zero. It's the cases in-between that we'll focus on below: when a non-negligible minority of the variables have non-positive value.

Third, the available options are different for the *y* and *x* variables in the regression, and whether the non-positive values are all zero, or there are negative values, too.

Let's start with an *x* variable that is positive for most observations and zero for a non-negligible minority of the observations. In this case it is good practice to create a binary variable denoting whether *x* = 0. Then we make ln *x* = 0 when *x* = 0, and enter both the binary variable and this modified ln *x* in the regression (see later in this chapter and in Chapter 10 of using more variables on the right-hand side of the regression). The interpretation of the first coefficient is expected *y* when *x* = 0 versus *x >* 0, and the interpretation of the second coefficient is the usual one with ln *x*, given that *x >* 0 (see the next section for the interpretation of the coefficients of regressions with logs).

We can follow the same logic with an *x* variable that is positive for some observations but zero or negative for a non-negligible minority of the observations. Here we can define the binary variable denoting whether *<sup>x</sup> ≤* <sup>0</sup>. Alternatively, we can create two binary variables, one for whether *<sup>x</sup>* <sup>=</sup> <sup>0</sup>, and one for whether *<sup>x</sup> <sup>&</sup>lt;* <sup>0</sup>. Either way, we replace ln *<sup>x</sup>* <sup>=</sup> <sup>0</sup> for all *<sup>x</sup> ≤* <sup>0</sup> observations, enter the binary variable, or variables, together with ln *x*, and interpret their coefficients accordingly.

Unfortunately, the same options are not available for the *y* variable in the regression. But all is not lost here, either.

Data analysts often use involved nonlinear models that can deal with this case, but those are beyond the scope of our textbook. Another possibility is transforming *y* in a way that allows for examining relative differences and is feasible with non-positive values. One such transformation is *<sup>y</sup>/*(*<sup>y</sup> −* ¯*y*). This is a relative difference, with some of the nice features of logs, including being a monotonic transformation and yielding the same result regardless of the unit of measurement. Its interpretation is different from a relative or log difference, because the measurement scale of this transformed variable is different.

In summary, when some of the values are non-positive, various alternative options exist to make relative comparisons. Which option to use depends on the source of non-positive values, the prevalence of such values, and whether the variable is on the left-hand side of a regression or on the right-hand side. Moreover, not all options are equally good. Thus, data analysts can't simply use a one-fits-all tool but have to think and make a conscious decision.

### **Review Box 8.2 Taking relative differences and logs**

- *•* For many variables, differences in relative terms (e.g., percent difference) make more sense for the analysis.
- *•* We can take relative change in time series data where the previous period's value is a natural basis for comparison.
- *•* Taking the natural log of a variable approximates relative differences; this option is available in cross-sectional data, too.
- *•* The difference in natural logs approximates the relative difference. If *<sup>x</sup>*<sup>2</sup> is D% larger than *<sup>x</sup>*1, and *<sup>d</sup>* = D/100 so that *<sup>x</sup>*<sup>2</sup> = (<sup>1</sup> <sup>+</sup> *<sup>d</sup>*) *× <sup>x</sup>*1, then ln *<sup>x</sup>*<sup>2</sup> *−* ln *<sup>x</sup>*<sup>1</sup> *≈ <sup>d</sup>*.

- *•* This approximation works well for small relative differences of 30% or less (either positive or negative).
- *•* Relative differences and logs can be taken of positive nonzero variables only. For non-positive values, various alternative options exist to make relative comparisons.

## **8.4 Interpreting Log Values in a Regression**

When *y*, or *x*, or both are relative changes in time series data, the interpretation of the regression coefficients is straightforward, and we'll discuss it in Chapter 12. When, instead, the variables are log transformations, things are less straightforward. There are three possible simple regressions with log variables: both *y* and *x* are in log, only *y* is in log, only *x* is in log. In one sense, the interpretation of the coefficients of these regressions is the same as usual, using the language of log points (see the previous section). However, the fact that one or both of the variables is in logs makes another, more meaningful interpretation possible. The three kinds of regressions are as follows.

**log–log regression**: (ln *y*) *<sup>E</sup>* = *α* + *β* ln *x*. *α* here is average ln *y* when ln *x* is zero. This is rarely meaningful as average ln *y* is difficult to interpret. In contrast, the slope of a log–log regression has a nice interpretation. *y* is *β* percent higher on average for observations with one percent higher *x*. Note that the usual interpretation is still true, here with log points as units of measurement: *y* is *β* log points higher, on average, for observations one log point higher *x*. *β* in this regression is sometimes interpreted as an **elasticity**: the expected percent difference in *y* related to a one percent difference in *x*.

**log–level regression**: (ln *y*) *<sup>E</sup>* = *α* + *βx*. *α* here is average ln *y* when *x* is zero – rarely meaningful again. The slope of a log–level regression has a nice interpretation although it is a bit complicated. *y* is *<sup>β</sup> ×* <sup>100</sup>% higher on average for observations having one unit higher *<sup>x</sup>*. (ln *<sup>y</sup>* is *<sup>β</sup>* units higher, on average, for observations with one unit higher *x*, which translates into *β* times one hundred percent higher *y*.)

**level–log regression**: *y <sup>E</sup>* = *α* + *β* ln *x*. *α* here is average *y* when ln *x* is zero, which happens when *x* is one. The slope, again, is a little complicated. *y* is *β/*100 units higher on average for observations having one percent higher *x*. (*y* is *β* units higher, on average, for observations with one unit higher ln *x*; for observations with one hundredth of a unit higher ln *x*, which is also one percent higher value for *x*, *y* is *β/*100 units higher.)

### **Review Box 8.3 Interpreting the slope of simple regressions with log variables**

- *•* log–log regression: (ln *<sup>y</sup>*) *β*: *y* is *β* percent higher on average for observations having one percent higher *x*.
- *•* log–level regression: (ln *<sup>y</sup>*) *<sup>E</sup>* = *α* + *βx <sup>β</sup>*: *<sup>y</sup>* is *<sup>β</sup> ×* <sup>100</sup> percent higher on average for observations having one unit higher *<sup>x</sup>*.
- *•* level–log regression: *<sup>y</sup> <sup>E</sup>* = *α* + *β* ln *x β*: *y* is *β/*100 units higher on average for observations having one percent higher *x*.

*<sup>E</sup>* = *α* + *β* ln *x*

## **8.A1 CASE STUDY – Finding a Good Deal among Hotels with Nonlinear Function**

### *Regression with logs*

Recall our study that analyzes hotel prices to find a good deal for a couple that wants to spend a night in a European city. The analysis aims to identify hotels that are underpriced relative to their distance to the city center. Capturing the shape of the pattern is important here. If the pattern is well captured by the regression, the lowest prices are well captured by the smallest (most negative) regression residuals. If, however, the pattern is poorly captured, the calculated residuals will be off, too.

The case study uses data downloaded from a price comparison website. We narrowed the data to hotels that are within eight miles of the city center. In the previous chapter, we estimated a linear regression of *price<sup>E</sup>* <sup>=</sup> *<sup>α</sup>* <sup>+</sup> *<sup>β</sup> × distance*, and listed the hotels with the lowest residuals to identify hotels with the lowest price for their distance (Table 7.1).

Our analysis in the previous chapter uncovered problems with the linear regression *price<sup>E</sup>* = *<sup>α</sup>* <sup>+</sup> *<sup>β</sup> × distance*. Looking back at Figure 7.5, we see that the regression line does not fully reproduce the pattern suggested by the non-parametric regression (Figure 7.3): the same difference in distance is associated with larger price differences closer to the city center. That implies that the true shape of the *y <sup>E</sup>* = *f*(*x*) relationship is nonlinear: it is steeper close to the city center, flatter farther away, and may have positive slope for the farthest hotels in the data.

But does that nonlinearity matter? Our question is based on prediction: we want to identify hotels with the lowest price compared to what's predicted for them given their distance. So yes, this nonlinear pattern does matter here. Thus, we need to find a better regression that can accommodate it.

The distribution of hotel prices is skewed with a long right tail (see, e.g., the histogram in Figure 3.4 in Chapter 3, Section 3.A2). This gives a statistical reason to transform it to measure differences in relative terms instead of dollars. This is cross-sectional data so we can't take percent differences from a natural basis. Instead, we can make the regression approximate relative price differences by taking the natural log of the hotel price variable. Let's call this transformed variable ln *price*. Price is always positive so we can take the log for every observation. The range of ln *price* is [3.9, 5.9], mean is 4.6, the median is also 4.6. The distribution of ln *price* is rather symmetric, unlike the distribution of price. Recall that the average price is 110 US dollars. The natural log of 110 is 4.7, slightly more than the average of ln *price*.

We compare two simple linear regressions, one with price as the dependent variable, measured in dollars, and another with the natural logarithm of price as the dependent variable. Figures 8.1a and 8.2b show the scatterplots with the regression lines.

The R-squared of the log–level regression is higher, suggesting a better fit. However, we are comparing the R-squared of two regressions here that have different dependent variables. That comparison is unfair as it compares fit in different units. Thus, we usually avoid comparing R-squares of regressions with different dependent variables.

![](_page_8_Figure_2.jpeg)

**Figure 8.1** Regressions of hotel price and distance to the city center

**Source:** hotels-vienna dataset. Vienna, November 2017, weekday. N=207.

But, setting measures of fit aside, we have a good reason to prefer the log–level regression: it gives a better approximation to the average slope of the pattern. That is because the distribution of log price is closer to normal than the distribution of price itself. We can see the consequence in Figures 8.1a and 8.1b: the scatterplot is more symmetrically distributed around the regression line in Figure 8.1b.

We may also have a substantive reason to examine relative differences, but that depends on the goal of the analysis. Here we are after a good deal on a single night. So, perhaps, absolute price differences are meaningful, as they tell us how much money we can save. However, if we were to generalize the findings to, say, another time, relative differences would be better. Percentage differences in price may remain valid if inflation and seasonal fluctuations affect prices proportionately.

Note, however, that the log–level regression still doesn't appear to capture the nonlinear pattern. Even just eyeballing Figure 8.1b suggests that the negative log price–distance association is steeper at lower levels of distance. As a consequence, we still have the hotels with the most negative residuals at around 1 mile, just as earlier with the level–level regression (Table 7.1). But, as in that case, this may very well be an artifact of our regression line not fitting the nonlinear pattern. As we shall see in the following sections, we can do a much better job of fitting to the nonlinear pattern by an extension of this log–level regression.

For comparison purposes, we can add two additional simple linear regressions, with the natural logarithm of distance as the explanatory variable. Of the 207 hotels in the data there is one with zero distance. Note that distance is rounded to 0.1 mile, and it is measured from the center of the main square. This hotel is on the main square, but not at its center, so this zero is in fact a rounded number that is less than 0.1. We'll replace its value by 0.05. Figures 8.2a and 8.2b show the scatterplots with the regression lines.

Recall that the results of the level–level regression are: intercept 133, slope *−*14, R-squared 0.157. The slope of the level–level regression implies that hotels that are 1 mile farther away from

![](_page_9_Figure_2.jpeg)

**Figure 8.2** Regressions of hotel price and distance to the city center

**Source:** hotels-vienna dataset. Vienna, November 2017, weekday. N=207.

the city center are 14 dollars less expensive, on average. The results of the log–level regression are: intercept 4.84, slope *−*0.13, R-squared 0.205. The slope of the log–level regression implies that hotels that are 1 mile farther away from the city center are 13 percent less expensive, on average.

All results are summarized in Table 8.1. Let us now interpret the additional two regressions with log distance as explanatory variable. The results of the level–log regression are: intercept <sup>112</sup>*.*<sup>42</sup> *≈* <sup>112</sup>, slope *−*<sup>24</sup>*.*<sup>77</sup> *≈ −*<sup>25</sup>, R-squared 0.280. The intercept implies that hotels that are 1 mile from the center (for which ln *dist* = 0) cost 112 dollars, on average. The slope coefficient implies that hotels that are 10 percent farther away from the city center are 2.5 dollars less expensive, on average. Finally, the results of the log–log regression are: intercept <sup>4</sup>*.*66, slope *−*<sup>0</sup>*.*225, R-squared 0.334. We don't interpret the intercept because the left-hand-side variable is in log. The slope coefficient implies that hotels that are 1 percent farther away from the city center are 0.22 percent less expensive, on average.

| Table 8.1 Hotel VARIABLES Distance to city ln(distance to city | price and distance (1) price center, miles − 14.41 center) | regressions (2) ln(price) − 0.13 | (3) price − 24.77 | (4) ln(price) -0.22 |
|----------------------------------------------------------------|------------------------------------------------------------|----------------------------------|-------------------|---------------------|
| Constant                                                       | 132.02                                                     | 4.84                             | 112.42            | 4.66                |
| Observations                                                   | 207                                                        | 207                              | 207               | 207                 |
| R-squared                                                      | 0.157                                                      | 0.205                            | 0.280             | 0.334               |

**Source:** hotels-vienna dataset. Prices in US dollars, distance in miles.

Which regression should we prefer from these four? The fit, in terms of the R-squared, is best for the log–log regression. Nevertheless, our choice is the log–level regression. The reasons for having log price are its better interpretation and skewed distribution. The reason for having distance in level and not log is better interpretation. Our question (how a visitor should pick a hotel) implies thinking about time or money spent on traveling, which are likely linear in terms of distance.

## **8.5 Other Transformations of Variables**

Sometimes we need transformations of *y* or *x* for the linear regression to make more sense and/or give a better approximation to the underlying nonlinear conditional expectation. In this section we cover one of many such transformations: ratios of variables – most notably, per capita measures of aggregate variables.

It is typically useful to use **per capita measures** rather than total measures of aggregate variables for cross-country comparisons. Take, for example, the pattern of association between CO<sup>2</sup> emission and GDP across countries. If we have both variables as totals, we have an issue: size. Small countries have low levels of total CO<sup>2</sup> emission and low levels of total GDP at the same time. Large countries have large levels of both. Thus, the pattern of association between totals mixes in size differences. In fact, even if there were no substantive association between CO<sup>2</sup> emission and GDP, we would have a strong positive association of the totals. But all this would show is that, for example, China is large and Singapore is small. Per capita measures both for GDP and CO<sup>2</sup> emission solve this issue. Similar arguments work for many sum-like variables in aggregate data, such as imports, exports, and number of internet users.

Per capita measures are the most frequent normalization of totals; they divide by population. Sometimes other variables are used to normalize totals, such as area, GDP, or labor force. All of these produce ratios, either in their own units (e.g., percent of area covered by forests, or debt over GDP) or dividing different units (e.g., GDP per capita).

We can take the log of a ratio just like any other variable to express differences in relative terms. Technically, we could consider it as a difference of two variables, because the log of a ratio equals the difference of the two logs: ln(*GDP/Pop*) <sup>=</sup> ln(*GDP*) *−* ln(*Pop*). Usually, however, it makes more intuitive sense to treat it as a single variable that approximates percentage differences in something that happens to be a ratio. For example, a difference of 0.1 in ln(*GDP/Pop*) between two countries is a 10 percent difference in average income produced in the two countries for each of their residents.

## **8.B1 CASE STUDY – How is Life Expectancy Related to the Average Income of a Country?**

### *Per capita measure and logs*

Our second case study examines the pattern of association between how long people live in a country and how rich people in that country are, on average. Uncovering that pattern may be interesting for many reasons. One may be to identify countries where people live longer than what we would expect based on their average income, or countries where people live shorter lives. That would require analyzing regression residuals, similarly to our hotel price case study. For this purpose, getting a good approximation of the *y <sup>E</sup>* = *f*(*x*) function is important.

Life expectancy at birth in a given year is a measure of how long people live in a country on average. It is the average age at which people die in the given year. If newborn children were to live to the same age as the current population, this would be the expected length of their lives – hence the name of the variable. GDP per capita is a commonly used measure of average income in a country. It is a flow variable, measuring the total income generated within a country over a year. It is also a per capita measure, dividing by country population, the transformation we discussed in the previous section. At the end of this section we will illustrate why dividing by population is important.

We use data from the publicly available World Development Indicators website, maintained by the World Bank. This is a panel data, and we only look at data referring to 2017. There are 217 countries in this data table, but GDP and life expectancy is available for only 182 of them. Most of the 35 countries with missing values are very small, but a few are medium-sized countries with missing GDP data that are affected by conflict or a collapse of the state (Syria or Venezuela) or do not collect reliable data to assess their GDP (Cuba, North Korea).

Average life expectancy across the 182 countries is 72 years, with a range of 52 to 85. Thus, there is substantial variation in the average length of life across countries. Countries with the lowest life expectancy are from sub-Saharan Africa, including Chad and Nigeria. Countries with the highest life expectancy are a mixture of East Asian countries (Hong Kong, Japan) and Western European ones (Switzerland, Spain).

The distribution of GDP per capita is skewed with a long right tail; Figure 8.3a shows its histogram. There are four countries with extremely high GDP per capita values: Luxembourg, Singapore, Macao, and Qatar. Average GDP per capita is 19 000 US dollars in this data; the median is 12 000 US dollars, which also shows the skewness of the distribution. The standard deviation is 20 000 US dollars, suggesting substantial spread.

![](_page_11_Figure_7.jpeg)

**Figure 8.3** The distribution of GDP per capita

When we take the natural log of GDP per capita, the distribution is close to symmetric (Figure 8.3b). There are four countries with less than one thousand dollars of GDP per capita (Burundi, the Central African Republic, the Democratic Republic of Congo, and Niger); their log GDP per capita value is less than zero. The average of log GDP per capita is 2.4 in this data; its median is 2.5, suggesting a fairly symmetric distribution. The standard deviation is 1.2.

Figure 8.4 shows the results of a linear regression with life expectancy as the *y* variable, and GDP per capita as the *x* variable. This regression shows a positive slope, but the scatterplot implies that there are strong nonlinearities in the association that the linear regression doesn't capture. In particular, the slope appears a lot steeper at lower levels of GDP per capita and a lot flatter at higher levels. Thus, the linear regression does not capture the shape of the pattern, and, because of the skewed distribution of the *x* variable, it is not a very good approximation of the average of that nonlinear pattern either. The R-squared of this regression is 0.44.

![](_page_12_Figure_4.jpeg)

**Figure 8.4** Life expectancy and GDP per capita

**Note:** Regression line and scatterplot. GDP measured at Purchasing Power Parity.

**Source:** worldbank-lifeexpectancy dataset. World Development Indicators 2017. N=182.

Figure 8.5a shows the same regression with the natural log of GDP per capita as the *x* variable. In contrast with the regression without taking logs, the scatterplot with log GDP per capita suggests a remarkably linear pattern – except maybe at the highest levels, a question we'll return to later. Indeed, for most of the range of log GDP per capita, the linear fit appears to be a good approximation of the conditional expectation. The R-squared is higher than without taking logs, 0.68.

Before we move on to quantify and interpret the results of this regression, let's spend a little time on the details of visualizing regressions with variables in logs. One way to visualize them is what we did for Figure 8.5a: measure the units of the log variable on the appropriate axis (here the *x* axis). That's the usual choice of visualization for expert audiences. However, those numbers don't mean much for most people. Thus, an alternative way to visualize the same regression is to put natural units as axis labels instead of the log values. Figure 8.5b shows this solution. It's the exact same figure, with different units for the *x* labels. To alert users of the graph that the labels are in natural units but the regression is in logs, the axis title adds "**ln scale**."

![](_page_13_Figure_2.jpeg)

**Figure 8.5** Life expectancy and GDP per capita

**Note:** Life expectancy regressed on the natural log of GDP per capita. Two visualizations of the same regression, with different labels on the *x* axis. Scatterplots and regression lines. GDP measured at Purchasing Power Parity.

**Source:** worldbank-lifeexpectancy dataset. World Development Indicators 2017. N=182.

We can conclude, therefore, that the association between life expectancy and average GDP is best captured with a regression that has log GDP per capita as the *x* variable. The slope of this regression is 5.3. This is a level–log regression, so the interpretation of the slope is a bit tricky. It shows that countries with a 1 percent higher GDP per capita have life expectancy higher by 0.053 years, on average. Note that 1-percent differences in GDP per capita are very small. Recall that the standard deviation of log GDP per capita is more than 1 so that typical cross-country differences are in the order of hundred percents not one percents. At the same time, the log approximation becomes quite bad at such high levels. As a middle ground, let's interpret the slope coefficient by looking at 10-percent differences. Countries with a 10 percent higher GDP per capita have a half (0.53) year higher life expectancy on average.

One purpose of the exercise is identifying countries where people live especially long or especially short lives for their average income. With the level–log linear regression, the countries with the shortest lives given their average income include Equatorial Guinea, Nigeria, and Cote d'Ivoire, where the average age at death is 18, 15, and 12 years shorter than what we could expect given their GDP per capita. The countries with the longest lives given their income include Vietnam, Nicaragua, and Lebanon where the average age at death is a little more than seven years longer than what we could expect given their GDP per capita. Other interesting results include that lives are more than two years shorter than expected in the USA, two years longer than expected in China, and five years longer than expected in Japan. Looking at the richest countries, lives are six years shorter than expected in Qatar, 0.5 years shorter than expected in Macao and Singapore, and one year shorter than expected in Luxembourg.

In fact, the eight countries with the highest levels of GDP per capita have lower life expectancy than predicted by the linear regression. These countries are a mix of city-states (Macao, Singapore), oil-rich countries (Brunei, United Arab Emirates, Qatar), and well-off small Western European countries (Ireland, Luxembourg). This may mean that these particular countries have specific reasons for falling behind what's expected, maybe including mismeasurement of income due to GDP accounted for that does not enrich local people. But, maybe, this result shows that we just can't expect life expectancy to be proportionately higher with higher (log) GDP per capita among countries with the highest levels of GDP per capita. We'll try to do some more analysis to shed light on this question.

Before turning to investigate functional forms, let's examine what would have happened if, instead of per capita GDP, we had used total GDP for comparison. Total GDP varies even more than GDP per capita, from 0.2 billion to 20 trillion, reflecting variation both in size (number of people) and average income (GDP per capita). The distribution of total GDP is also very skewed with a long right tail: the mean is 630 billion and the median is 74 billion. There are two countries with extreme values, China and the USA.

Figures 8.6a and 8.6b show two regression lines, each with the corresponding scatterplot. Like earlier, the dependent variable is life expectancy in each regression. Different from what we had earlier, the explanatory variable is total GDP and its natural log, not GDP per capita and its natural log.

Figure 8.6a shows that something is obviously wrong with the regression on total GDP. Most of the observations are very close to each other at the bottom of the distribution of total GDP, and the regression line fits the few observations with very high values. The R-squared of this regression is 0.02, which is very low, due mainly to the fact that there is a lot of variation around the regression line at lower levels of total GDP. This picture illustrates why it's a good idea to include the scatterplot together with the regression line, as that in itself can reveal serious problems with the variables in the regression.

![](_page_14_Figure_6.jpeg)

**Figure 8.6** Life expectancy and total GDP

**Note:** Life expectancy regressed on total GDP. Level (panel a) and natural log (panel b). Scatterplot and regression line. GDP measured at Purchasing Power Parity.

**Source:** worldbank-lifeexpectancy dataset. World Development Indicators 2017. N=182.

More disturbing is the fact that Figure 8.6b doesn't show that something is necessarily wrong. In fact, it shows a linear regression that fits the scatterplot rather well. The R-squared of this regression is 0.14, which is low, but not as low as it was before taking logs of total GDP. However, this regression is misleading, too. It mixes two associations: the association of life expectancy with average income (GDP per capita) and with country size (population). Since our question is about the association with average income, we should get rid of the second one. Having GDP per capita as our *x* variable ensures that; having its log value ensures that we get a much better approximation of the functional form of the association.

## **8.6 Regression with a Piecewise Linear Spline**

Data analysts use two main tools to approximate nonlinear patterns in the framework of linear regression besides transforming variables: piecewise linear splines and polynomials. Both tools involve specifying a nonlinear functional form for *f* in *y <sup>E</sup>* = *f*(*x*).

Although they allow for nonlinearities in the functional form, both tools specify regressions that are estimated within the framework of linear regression. This may sound strange, but recall from Chapter 7, Section 7.4 that a linear regression is linear in its coefficients. Technically, these two tools have more than one right-hand-side variable, as a multivariate linear function. Thus, technically, they are multiple regressions, which we'll cover in Chapter 10. Substantively, however, they have one right-hand-side variable, only entered in a more complicated way.

A **piecewise linear spline** allows the slope to differ for different sections (values) of the explanatory variable. It is a set of connected line segmentsinstead of a single line with a single slope. The points at which the different line segments are connected are called knots. With two line segments we have one knot. With three line segments we have two knots. With *<sup>m</sup>* line segments we have *<sup>m</sup> −* <sup>1</sup> knots.

Importantly, piecewise linear splines are not the same thing as separate linear regressions for different ranges of the explanatory variable. Both methods allow for a different slope for the different intervals of the explanatory variable. However, piecewise linear spline regressions produce connected line segments while separate regressions produce line segments that are typically not connected.

It is the job of the analyst to specify the number and the place of the knots of the piecewise linear spline – i.e., at what values of the explanatory variable *x* the knots are. Then, the regression uncovers the slopes of the different line segments. Whether their slopes are different indeed is determined by the data. The decision of where to allow for knots is not an easy one. We may start with a nonparametric regression and allow for knots where the shape appears to change. We should aim for many observations within each *x* segment, and, in any event, simplicity is a virtue, so the fewer line segments the better.

The formula for a piecewise linear spline with two segments connected at knot *k* is

$$y^E = a_1 + \beta_1 x[\text{if } x < k] + (a_2 + \beta_2 x)[\text{if } x \geq k] \quad (8.1)$$

The interpretation of the coefficients of this regression are straightforward generalizations of the coefficients of a simple linear regression:

*α*1: Average *y* for observations with value zero for *x*. *β*1 : Among observations with *x* values less than *k*, *y* is *β*<sup>1</sup> units higher, on average, for observations with one unit higher *x* value.

*β*2 : Among observations with *x* values greater than *k*, *y* is *β*<sup>2</sup> units higher, on average, for observations with one unit higher *x* value.

Note that when we estimate a spline, *α*<sup>2</sup> is automatically calculated as *α*<sup>2</sup> = *α*<sup>1</sup> + *β*1*k*.

The formula for a piecewise linear spline with *<sup>m</sup>* line segments connected at knots *<sup>k</sup>*1, *<sup>k</sup>*2, *. . .*, *<sup>k</sup><sup>m</sup>−*<sup>1</sup> is

$$y^E = a_1 + \beta_1 x[\text{if } x < k_1] + (a_2 + \beta_2 x)[\text{if } k_1 \leq x \leq k_2] + \cdots + (a_m + \beta_m x)[\text{if } x \geq k_m - 1] \quad (8.2)$$

The interpretations of the coefficients in this regression are similar: each line segment has its own slope coefficient. Once again *α*2*, . . . , α<sup>m</sup>* are calculated automatically. Software will publish the estimated *α*<sup>1</sup> and *β*<sup>1</sup> *, β*<sup>2</sup> *, . . . , β <sup>m</sup>* coefficients.

Specifying a regression with piecewise linear splines is relatively straightforward in most statistical software as they have built-in routines to do that. The analyst just needs to define the knots.

Note that there is an alternative way to present the results of a regression with a piecewise linear spline: selecting a line segment as a reference and showing the slope of each of the other line segments in terms of its difference from the reference slope. The interpretation of the coefficients is different, and the underlying formula for this representation is different, too. However, taken together, the information content of the coefficients is the same. Usually, statistical software allows for presenting the results in both ways, and they have one, and not always the same one, as their default setting. Data analysts need to choose the version they prefer and understand the default settings.

### **Review Box 8.4 Regression with piecewise linear spline of** *x*

- *•* <sup>A</sup> piecewise linear spline regression results in connected line segments, each line segment corresponding to a specific interval of *x*.
- *•* The formula for a piecewise linear spline regression with *<sup>m</sup>* line segments (and *<sup>m</sup> −* <sup>1</sup> knots in-between) is

$$v^E = a_1 + \beta_1 x [\text{if } x < k_1] + (a_2 + \beta_2 x) [\text{if } k_1 \leq x \leq k_2] + \cdots + (a_m + \beta_m x) [\text{if } x \geq k_m-1]$$

- *◦ <sup>α</sup>*1: Average *<sup>y</sup>* when *<sup>x</sup>* is zero.
- *◦ <sup>β</sup>*<sup>1</sup> : Among observations with *x* values less than *k*1, *y* is *β*<sup>1</sup> units higher, on average, for observations with one unit higher *x* value.
- *◦ <sup>β</sup>*<sup>2</sup> : Among observations with *x* values between *k*<sup>1</sup> and *k*2, *y* is *β*<sup>2</sup> units higher, on average, for observations with one unit higher *x* value.
- *◦ <sup>β</sup> <sup>m</sup>*: Among observations with *<sup>x</sup>* values greater than *<sup>k</sup><sup>m</sup>−*<sup>1</sup>, *<sup>y</sup>* is *<sup>β</sup> <sup>m</sup>* units higher, on average, for observations with one unit higher *x* value.

## **8.7 Regression with Polynomial**

An alternative to piecewise linear splines are **polynomials**, having squared, cubed, or higher-order terms of the explanatory variable together with the linear term. The simplest and most widely used is the **quadratic function** of *x* that adds a square term:

$$y^F = a + \beta_1 x + \beta_2 x^2 \quad (8.3)$$

Graphically, a quadratic function of *x* replaces the regression line with a regression parabola. A cubic functional form adds a third power term: *y <sup>E</sup>* <sup>=</sup> *α* <sup>+</sup> *β*1*x* <sup>+</sup> *β*2*x* <sup>2</sup> <sup>+</sup> *β*3*x* 3 . Higher-order polynomials have more terms: 4th term, 5th term, and so on, allowing for even more complicated curves. The highest power in the polynomial is called its order. The order of the regression equation determines the number of potential points at which the curve may twist (turning steeper, flatter, up, or down).

Compared to piecewise linear splines, quadratic or higher-order polynomial specifications have both advantages and disadvantages. Polynomials do not require the analyst to specify where the pattern may change. The only thing to decide is the order of the polynomial; where and how the curve would twist is determined by the data. That comes at a cost: polynomials are rigid functional forms. Quadratic polynomials result in a parabola so that the pattern is bound to be U-shaped: negative slope for low levels of *x* and positive slope for high levels (or an upside-down U with positive slope first and negative slope next). Moreover, the pattern is bound to be steeper farther away from the middle of the parabola. Higher-order polynomials specify curves with fixed features too.

In practice, the limitation of a fixed curve may or may not be important. For example, while a quadratic always results in a parabola if extended to the entire *x* line, it is possible that the range of *x* in the data shows only a part of the parabola. Therefore it is possible that with a quadratic model, the curve that best fits the data may be increasing over the entire range of *x* in the data, or decreasing over the entire range. The eventually unavoidable turn would occur outside the range of the data, which, in most cases, has no practical consequence for the analyzed patterns.

For example, the pattern of association between the (log) wage of employees and their age is often well captured by a quadratic. This quadratic is increasing over most of the age range in most economies. But it's a nonlinear increase, being a lot steeper at younger ages and flat at old age. We usually don't want to extrapolate that pattern to very old ages with no employees so it doesn't matter that the quadratic would imply a steeper and steeper decline in wages.

Another disadvantage of having polynomials in the regression is that their coefficients are hard to interpret. In a regression with a quadratic function of *x y<sup>E</sup>* <sup>=</sup> *α* <sup>+</sup> *β*1*x* <sup>+</sup> *β*2*x* , *α* is average *y* when *x* = 0, but *β*<sup>1</sup> has no interpretation, and *β*<sup>2</sup> only shows whether the parabola is U-shaped, in other words, convex (if *β*<sup>2</sup> *>* 0) or inverted U-shaped, or concave (if *β*<sup>2</sup> *<* 0).

Sometimes we are interested in the slope of the curve. With a quadratic or a higher-order polynomial the slope is different for different values of *x*, and getting the slope requires work. In the regression with a quadratic *y <sup>E</sup>* <sup>=</sup> *α* <sup>+</sup> *β*1*x* <sup>+</sup> *β*2*x* , the slope is *β*<sup>1</sup> + 2*β*2*x* (the first derivative of the quadratic function). We can compare two observations, denoted by *j* and *k*, that are different in *x*, by one unit so that *x<sup>k</sup>* = *x<sup>j</sup>* + 1. *y* is higher by *β*<sup>1</sup> + 2*β*2*x<sup>j</sup>* units for observation *k* than for observation *j*.

### **Review Box 8.5 Regression with quadratic or higher-order polynomial in** *x*

$$y^E = a + \beta_1 x + \beta_2 x^2$$

- *•* The result is a parabola that is either U-shaped (convex) or upside-down U-shaped (concave).
- *•* Interpretation of the coefficients:
  - *◦ <sup>α</sup>*: average y when *<sup>x</sup>* is zero;
  - *◦ <sup>β</sup>*<sup>1</sup> : no meaningful interpretation;
  - *◦ <sup>β</sup>*<sup>2</sup> : signals whether the relationship is convex (if *β*<sup>2</sup> is positive) or concave (if *β*<sup>2</sup> is negative).

*•* Regression with higher-order polynomial of the explanatory variable:

$$y^E = a + \beta_1 x + \beta_2 x^2 + \cdots + \beta_k x^k$$

## **8.8 Choosing a Functional Form in a Regression**

The choice of functional form for the regression analysis is rarely straightforward. The most important guiding principle should be the ultimate goal of the analysis. The importance of functional form is different if the question is prediction, uncovering an average effect, or learning how an effect varies. Statistical tools can help make this choice but should never substitute for thinking about the substantive goals of the analysis.

To recap, we may want to ignore nonlinear patterns if all we care about is an average association and the linear regression gives a reasonable approximation to that average association. If that approximation is not good, we may want to transform variables, for example by taking logs, but only if the interpretation of the transformed variables makes more sense for the substantive question of the analysis. However, if our goal is prediction, identifying observations with large residuals, or learning about how an association varies with *x*, nonlinear patterns are important. In such cases we should uncover the shape of the pattern. As simplicity is a virtue for many reasons, it's often best to approximate such a shape within the framework of the linear regression.

As we have seen, we may have more options to uncover nonlinear patterns and incorporate them in linear regression analysis: transforming variables, piecewise linear spline, quadratic or other polynomials. Statistics can help choosing the best, or a good enough, method, but it never substitutes for thinking. In the subsequent chapters of the book (for example in Chapters 13 and 14) we'll cover some more systematic methods and more systematic ways of thinking for choosing the best regression to answer the question of the analysis. These are sometimes referred to as methods for model selection.

Even before learning those more systematic methods, we can often make good enough choices. Here is a roadmap that we think is useful to follow. We'll apply this roadmap for our case study below.

- *•* Start by deciding whether you care about nonlinear patterns.
  - *◦* We usually are fine with <sup>a</sup> linear approximation if our focus is on an average association.
  - *◦* Even then we often transform variables if that makes for <sup>a</sup> better interpretation of the results and makes linear regression better approximate the average association.
  - *◦* In contrast, we usually want our regression to accommodate <sup>a</sup> nonlinear pattern if our focus is: \* on prediction; \* the analysis of residuals; \* about how an association varies with *x*.
- *•* If we want to uncover and include <sup>a</sup> potentially nonlinear pattern in the regression analysis we should:
  - *◦* uncover the most important features of the pattern of association by examining <sup>a</sup> scatterplot or a graph produced by a non-parametric regression such as lowess;
  - *◦* choose one or more ways to incorporate those features into <sup>a</sup> linear regression (transformed variables, piecewise linear spline, quadratic, and so on);
  - *◦* compare the results across various regression approaches that appear to be good choices.

In social sciences, the last point is referred to as **robustness checks**. Doing robustness checks basically means running several different regressions and comparing results. In other words, it amounts to checking the extent to which the most important conclusions of the analysis are robust to our choices. Here the choice is of functional form. This is an important step because, most often, all we can aspire to is a good enough approximation. Thus, there is rarely a single best choice. Robustness checks focus our attention on what's really important in our analysis: whether and how much our choices during the analysis affect the answer to the ultimate question of the analysis.

## **8.B2 CASE STUDY – How is Life Expectancy Related to the Average Income of a Country?**

### *Piecewise linear spline and polynomials*

Our reason for analyzing the pattern of association between life expectancy and GDP per capita is to identify countries that do especially well on this health measure relative to how much income they generate. This calls for an analysis of the residuals. Thus, getting the shape of the pattern is important here.

We want to have a regression that fits the pattern of association between life expectancy and log GDP per capita. The scatterplot reveals that the association may be flatter for countries with the highest levels of GDP per capita. Recall from Figure 8.4b that life expectancy is below the simple linear regression line for all of the eight highest-GDP countries, with GDP per capita over 50 000 dollars.

One choice is thus a piecewise linear spline regression with a knot at GDP per capita of 50 000 dollars, which translates to 3.9 in natural logs. It produces the results shown in Figure 8.7a.

![](_page_19_Figure_9.jpeg)

**Figure 8.7** Life expectancy and GDP per capita: scatterplot and nonlinear regression

**Note:** Piecewise linear spline with one knot at 50 000 dollars per capita. GDP measured at Purchasing Power Parity. **Source:** worldbank-lifeexpectancy dataset. World Development Indicators 2017. N=182.

The slope of the first, long, line segment is 5.5, just a little steeper than with a single log GDP per capita right-hand-side variable. The slope of the other line segment is *−*0.3. Comparing countries with GDP per capita below 50 thousand dollars, life expectancy is higher, on average, by approximately 0.55 years in countries with 10% higher GDP per capita. But, comparing countries with GDP per capita above 50 thousand dollars, life expectancy is lower, on average, by approximately 0.03 years in countries with 10% higher GDP per capita. This is a very small difference, and we can safely treat it as if it were zero: no difference in life expectancy by GDP per capita above 50 thousand dollars.

The R-squared is 0.69 here. The R-squared of the previous linear regression, with a single regression line, was 0.68. This is an improvement, but only a small one. A linear regression that allows for slopes to differ for different values of the explanatory variable must produce at least as good a fit as a linear regression that does not allow for different slopes. However, the improvement on the fit is very small in this case. That should not be surprising as the new regression provides a substantially better fit for only a few observations.

Let's see if an alternative way to capture the nonlinear pattern leads to a similar conclusion. One such way may be to fit a quadratic. Figure 8.7b shows that the quadratic fit settles for slight nonlinearity. The pattern is a positive association through the range of observed ln GDP per capita, with less positive association at higher levels than at lower levels of GDP per capita. The model fit is once again just marginally improved with R-squared of 0.69.

Note that a quadratic function always fits a parabola (Section 8.7). This time it is an upsidedown parabola. But we don't see it on the graph. Why? That's because the estimated segment of the parabola is very close to linear. The turning point of the parabola would be at levels of GDP per capita way above what's observed in the data.

The two slope parameters are 6.3 and *−*0.22, with no clear interpretation except the second, negative, number showing that the parabola is concave (upside-down). The slope of the curve varies with the value of the *<sup>x</sup>* variable: it is <sup>6</sup>*.*<sup>3</sup> *−* <sup>0</sup>*.*<sup>44</sup> *×* ln(*GDPpercapita*). A quick calculation shows that this slope would be zero for ln GDP per capita around 14.3, corresponding to GDP per capita over 1 600 000 measured in thousand dollars, which is USD 1.6 trillion. That would be the turning point above which the implied pattern would be negative. Of course, that value is stratospherically high, so the main message of the quadratic is that the pattern is always positive, only it is a tiny bit flatter at higher levels of income. Whether that aspect of the pattern is stable, whether it reflects anything causal, and whether it's generalizable from this data are questions that we shall address in the subsequent chapters.

Looking at specific countries with unusually low or unusually high life expectancy given their level of income, we see very similar groups as for the models without the spline or quadratic on the right-hand side. The countries with the shortest lives given their income include Equatorial Guinea, Nigeria, and Cote d'Ivoire, and the countries with the longest lives given their income include Vietnam, Nicaragua, and Lebanon again. The ranking of the top and bottom lists are similar across these various regressions, although the magnitudes of the residuals differ slightly. The fact that these results don't change much is not surprising, as neither the piecewise linear spline nor the quadratic specification lead to strong nonlinear shapes in the estimated regression line.

What can we conclude from this case study? We'll estimate one more kind of regression later in Section 8.B3, but its results will not change the conclusions we can draw. The cross-sectional relationship between life expectancy and (log) GDP per capita is strong positive throughout almost the entire range of observable GDP per capita. For most of the range, a 10 percent difference in GDP per capita is associated with a higher life expectancy by one half of a year on average. Life expectancy in the richest countries is lower than the average pattern would suggest. That can be viewed in various ways; maybe, the association at very high income levels is flat, or maybe it is attributable to country-specific factors.

Given the pattern of association between life expectancy and GDP per capita, we identified countries with unexpectedly low life expectancy and unexpectedly high life expectancy. The former include the sub-Saharan African countries of Equatorial Guinea, Nigeria, and Cote d'Ivoire. The latter group includes, perhaps surprisingly, countries such as Nicaragua and Lebanon next to some less surprising ones such as Vietnam.

In terms of methods, this case study illustrated that we may want to transform a variable, here the *x* variable, in more than one way. We took GDP per capita instead of total GDP in order to focus on the association with the level of income without the association with size. And we took the log of GDP per capita in order to have a more symmetric distribution of the *x* variable, which gave a substantially better fit of the regression. It also made the regression very close to linear. We have also learned how to apply the piecewise linear spline and the quadratic specifications. In this example, those more complicated specifications didn't lead to very different conclusions because the pattern of association turned out to be fairly linear overall. Finally, we have illustrated that we can identify countries with unusually high and unusually low life expectancy in a way that is robust to how we specify the regression.

## **8.9 Extreme Values and Influential Observations**

After the overall functional form of the regression, let's spend some time on a potential issue that may have consequences for the shape, as well as the slope, of the regression. This issue arises when patterns are driven by a few observations. Typically, these observations have unusually large or small values for *y* and *x*. For example, nonlinear patterns may be largely due to a few observations with low or high values of *x*. Such extreme values are rare, by definition. Whether to do something with them, and what to do, are important questions in data analysis – unfortunately, without an easy answer.

As we discussed in Chapter 3, **extreme values** are simply values of a variable that are very small or very large and are somewhat separated from the rest of the values. For example, distributions with long right tails have extreme large values.

However, not all extreme values matter for regression analysis. Observations with extreme values that influence the results of regression analysis are called **influential observations**. Influential observations tilt regression lines: the slope of the regression is different when we include them in the data from the slope when we exclude them from the data. Extreme values with little effect on the results of regression analysis are not really an issue: they just don't make a difference. It is influential observations that matter.

Influential observations are often called "outliers." We prefer not using this term because it suggests that such observations do not belong in the analysis. Instead of making such a judgment right away, data analysts need to think about what to do with those influential observations.

Whether influential observations belong in the analysis is an important decision that should be based on thinking. Two issues need to be considered: (1) why the values are extreme for the influential observations, and (2) what the question of the analysis is.

Influential observations should be excluded from the data if they are due to errors. Spotting whether extreme values are due to errors is an important goal of exploratory data analysis, as we discussed in Chapter 3. Observations with erroneous extreme values are best discarded at the exploratory phase of data analysis, even before they could show up as influential observations for regression analysis.

If not due to errors, extreme values belong to the distribution of variables. As a general rule, we should keep such observations in the data even if they prove to be influential observations.

An exception to this rule is when we decide that we don't want our analysis to say anything about certain kinds of observations. That is usually fine if the decision is made based on the value of the *x* variable. Indeed, that is the decision we made when we discarded hotels from our data with less than 3 stars or more than 4 stars or that were more than 8 miles away from the city center. In contrast, it is usually not fine to discard observations based on the *y* variable. That's because we want our analysis to explain variation in *y*. If we were to discard some *y* values we would "explain" some of the variation in *y* without an analysis by saying that those values are the result of a fundamentally different pattern.

Indeed, observations with extreme values may be the most valuable observations. For example, the pattern of association between prices and sales is difficult to uncover unless there is enough difference in prices. When comparing markets with very similar prices, the few instances of large price difference may be the only source of variation that can help uncover the pattern.

Moreover, it turns out that observations that are influential in some kinds of regressions are not influential in others. Taking the log of variables with long right tails often takes care of extremely large values and thus influential observations. Similarly, expressing variables as ratios (GDP per capita, stock price per earnings, and so on) makes otherwise extreme values not extreme. Dropping such extreme values before transforming them would be a mistake.

Sometimes, our decision is clear (drop if error), sometimes it is debatable (is it part of the pattern we are interested in?). Hence, on some occasions, there is no clearly superior decision. Importantly, we should be transparent in what we decide and document every step of data manipulation. When no obvious single best solution exists, it is good practice to carry out robustness checks, just like when choosing a functional form (Section 8.8): examine whether and how key results change if we make different decisions.

### **Review Box 8.6 Extreme values and influential observations**

- *•* Observations with extreme values may or may not influence the results of the regression analysis; if they do they are called influential observations.
- *•* It is not good practice to drop observations with extreme values without thinking.

## **8.10 Measurement Error in Variables**

**Measurement error in variables** may have severe consequences for regression analysis beyond producing extreme values and potentially influential observations. Such errors may arise due to technical or fundamental reasons.

Technical sources of measurement error include reporting errors when the source of variables is a survey; recording errors in data recorded by humans as well as machines; and coding errors that are introduced during transforming raw data into analysis data, or data cleaning. Unfortunately, both humans and machines tend to make errors when they have the opportunity. Another technical source of measurement error is frequent in aggregate variables that are calculated from a sample of observations (average wage in firms, total sales summed over stores). As we have seen in Chapter 5, the number of observations used to produce averages matters: with fewer observations, those numbers may fluctuate more for statistical reasons.

Fundamental sources of error occur when the variable we would like to include in the analysis is not contained in the data; instead, we use another variable, or variables, that are related. Such fundamentally unobserved variables are called **latent variables**, a concept we introduced earlier in Chapter 4, Section 4.7. Observed variables that we use in analyses instead of latent variables are called **proxy variables**. As we discussed in Chapter 4, we often have more than one observed variable to measure a latent concept. When we combine those, most often into an average score, this generated variable can be thought of as a proxy variable, too.

Proxy variables are erroneous measures of latent variables. When we want to measure the relationship of earnings and skills, skills is a fundamentally latent variable. Skills may be measured by scores on a test. But scores are not the same as skills; they can be thought of as erroneous measures of skills. When we want to measure the relationship of firm productivity and worker turnover, productivity is a latent variable. Sales per staff member may be used as a proxy variable for firm productivity. It would be an erroneous measure: productivity is output conditional on many inputs besides staff numbers.

Regardless of whether being due to fundamental or technical reasons, measurement errors in variables affect the results of regression analysis. The effect depends on properties and magnitude of the errors, as well as whether they affect a dependent variable or an explanatory variable in a regression. Consider simple linear regressions of the form *y <sup>E</sup>* = *α* + *βx*. The questions to consider are (1) whether the error leads to a bias in the slope coefficient – i.e., whether it is expected to lead to a different slope coefficient from what it would be without an error; (2) whether the error has other consequences, such as worse fit. As we shall see, the answer to the first question may be very different depending on the properties of the error and whether it affects *y* or *x*. As for the second question, measurement error almost always results in worse fit of the regression.

## **8.11 Classical Measurement Error**

We first consider the simplest kind of error: **classical measurement error**. Classical measurement error is an error that is zero on average and is independent of all other relevant variables, including the error-free variable. To be more specific, classical measurement error, denoted by *e*, is added to the error-free value of a variable *y ∗* or *x ∗* , resulting in an observed variable *y* or *x*. Classical measurement error is also called noise.

Technical errors are often close to being classical errors. These include recording errors, such as errors in surveys (wrong values entered) or in automatic measurements (noise in recording). Variables in aggregate data are often estimates from samples, and such estimates are often well represented as variables measured with classical error (estimations have error reflecting the fact that other, equally representative samples may result in different values, as discussed in Chapter 5).

An example is using county-level data to analyze how the local unemployment rate may affect local support for a political party. Typically, both the unemployment rate and the party support variables are estimated from individual-level surveys from samples of respondents. Thus, each variable contains error: the true unemployment rate plus error, and true party support rate plus error.

If measurement error is classical, the average of the error is zero, so the average of the observed variable is the same as the average of the error-free variable, which would be: ¯*x* = *x ∗* . At the same time classical measurement error makes the spread of the measured variable larger than what the spread of the error-free variable would be. In fact, the variance of an error-ridden variable is the sum of the variance of the error-free variable and the variance of the error.

For example, if *x* is measured with classical error *e*:

$$Var[x] = Var[x^*] + Var[e] \quad (8.4)$$

The variance of the sum of two variables is the sum of the variance of the two variables plus twice their covariance; the covariance here is zero because classical measurement error is independent of the error-free values.

The importance of measurement error is captured by the **noise-to-signal ratio**: the ratio of error variance to what the variance of the error-free variable would be. When a variable *x* includes classical measurement error so that *x* = *x ∗* + *e*, the noise-to-signal ratio is *Var*[*e*]*/Var*[*x ∗* ]. When the noise-to-signal ratio is small, we may safely ignore the problem. This occurs when we are confident that coding errors are not important or when our data has an aggregate variable estimated from very large samples. When the noise-to-signal ratio is substantial, we may be better off assessing its consequences.

In our example of county-level estimates, we can expect a larger error, and thus a larger noise-tosignal ratio, when the original sample is smaller. The original sample here is the sample of individuals who participated in a labor force survey to measure the unemployment rate, and the sample of individuals who participated in a political poll to measure party support. The sizes of the two samples may be different in each county.

What are the consequences of classical measurement error for regression analysis? We focus on linear regressions of the form *y <sup>E</sup>* = *α* + *βx*, and examine what happens to the fit of the regression and the slope coefficients when either *y* or *x* is measured with classical error. It turns out that the consequences are different for the two variables.

Classical measurement error leads to worse fit of a regression when the error affects the dependent variable, *y* = *y ∗* + *e*, but it does not affect estimates of the regression coefficients. It's quite intuitive to see why the fit is worse. Regressions fit the variation in observed *y*. But when *y* is measured with classical error, part of that variation is just noise, independent of everything. Regressions do not fit noise: they find patterns of association between variables, and noise due to classical measurement error is not associated with anything relevant. It also makes sense that regressions are expected to produce the same slope (and intercept) when the dependent variable is measured with classical error as if they were free from error. That is because classical error in *y* averages to zero for all values of *x*, so when the regression looks at average *y* for different values of *x*, it is expected to find the same value as for average *y ∗* . (See Under the Hood section 8.U2, for a more technical derivation.)

In contrast, when the explanatory variable is measured with classical measurement error, the regression coefficients are off. That is less intuitive at first, but it also makes sense. The problem is due to the fact that the error conflates comparisons between different *x* values. When comparing observations, their typical distance in measured *x* is inflated by noise: part of it is error-free *x ∗* , but part of it is error *e*. Thus, if a unit difference in *x ∗* would go with an average difference of, say, *β ∗* in *y*, a unit difference in measured *x* would go with a smaller average difference in *y*. Technically, this is all due to the fact that the noise inflates the variance (*Var*[*x*] = *Var*[*x ∗* ] +*Var*[*e*]), and this variance is in the denominator of the slope coefficient estimate (ˆ*β* = *Cov*[*y, x*]*/Var*[*x*]).

Notice the difference between the role of error in the dependent variable and the explanatory variable. Noise-induced extra variance in the dependent variable leads to worse fit but does not affect the coefficients. Noise-induced extra variance in the explanatory variable affects the coefficients.

In our county-level example, we would run a regression in which *y* is the percent of supporters of the political party in the county and *x* is the unemployment rate in the county. Suppose that the estimated slope is ˆ*β* = 0*.*1. That means that in counties with one percentage point higher unemployment rate, support for the party tends to be higher by one tenth of a percentage point. But there is measurement error in both *y* and *x* here. The former has no effect on the estimated slope; the latter makes the estimated slope smaller than it truly is. If the noise-to-signal ratio is small, the estimated slope is close to what it would be without the error. With large noise-to-signal ratio, the difference is larger. If, for example, the samples are smaller in rural counties than in urban ones, then we would see a smaller slope in rural counties even if the true slope were the same.

The effect of classical measurement error in the explanatory variable is called the **attenuation bias**. The slope of a simple linear regression is flatter if the explanatory variable is measured with classical error. The larger the noise-to-signal ratio, the larger the attenuation. A flatter line means smaller slope coefficient in absolute value. If the slope with error-free *x ∗* was positive, we would expect the slope with the error-ridden *x* to be positive, too, but smaller. If the slope with error-free *x ∗* was negative, we would expect the slope with the error-ridden *x* to be negative, too, but less negative. An additional consequence of this extra flatness is that the intercept is biased in the other direction: if the slope is biased in the negative direction, the intercept is biased in a positive direction, and vice versa. (See Under the Hood section 8.U2, for a more technical derivation.) We'll see these features in our hotels case study (Section 8.C1).

### **Review Box 8.7 Classical measurement error in simple linear regression**

- *•* Classical measurement error is pure noise, independent of everything of interest.
- *•* If *<sup>y</sup>* is measured with classical error: *<sup>y</sup>* <sup>=</sup> *<sup>y</sup> ∗* + *e*
  - *◦* the fit of the regression is worse;
  - *◦* but the slope of the regression is expected to be the same as it would be with an error-free *y ∗*
- *•* If *<sup>x</sup>* is measured with classical error: *<sup>x</sup>* <sup>=</sup> *<sup>x</sup> ∗* + *e*
  - *◦* this leads to an estimated slope coefficient that is closer to zero (attenuation bias).
- *•* Often, errors in variables are not classical. Such errors affect regression coefficients in different ways.

## **8.C1 CASE STUDY – Hotel Ratings and Measurement Error**

### *Regression and measurement error in average customer ratings*

Measurement error is not something we may know – if we did, we would correct it and it would not be a problem anymore. However, we can explore our data to get a better understanding of its magnitude. To do that we would need a variable in the dataset that is a good indicator of the magnitude of the measurement error, and use that to map out the impact of measurement error on regression estimates.

Going back to the case study of hotel prices, let's investigate another association: price and customer rating. The price comparison website publishes the averages of ratings customers gave to each hotel. Ratings vary between 1 and 5, with 5 being excellent. The website collects such ratings and shows their average value for each hotel. Customer ratings are a measure of quality: hotels with higher ratings provide an experience that was valued higher by their customers. Thus a regression of hotel price on rating may show an association between price and quality. Large negative residuals from this regression may help identify hotels that are underpriced relative to their quality.

However, the measure of customer rating is an average calculated from individual evaluations. That is a noisy measure of hotel quality, for at least two reasons.

First, a fundamental reason. Ratings may be influenced by factors other than quality. For example, they may be influenced by the price itself as customers may give higher ratings to cheaper hotels of the same quality. That is an error that is certainly not classical as it is related to an important variable: price. We can't investigate this source here, in part because we don't have the statistical tools, but also because it's a fundamentally difficult question.

Second, a technical reason. Average ratings are based on a number of individual ratings, and few ratings provide noisier averages than many ratings. That is simply due to larger variation of estimates from small samples than from large samples, as covered in Chapter 5. This is typical classical measurement error: observed average customer ratings are a noisy measure because they are averages from a sample of all customers. The noise is more important if fewer customers provide ratings that go into the average measure. That is, the noise-to-signal ratio is larger, the fewer the ratings.

The data includes the number of ratings that were used to calculate average customer ratings. If classical measurement error plays a role, it should play a larger role for hotels with few ratings than for hotels with many ratings. To investigate this possibility, we divided our data into three subsamples of roughly equal size: hotels with few ratings, hotels with a medium number of ratings, and hotels with many ratings.

We labeled hotels as having few ratings if they had less than 100 ratings (77 hotels, with 57 ratings each on average). We labeled hotels as having many ratings if they had more than 200 ratings (72 hotels, with 417 ratings each on average). In-between are hotels with a medium amount of ratings (58 hotels, with 147 ratings each on average). Average customer rating is rather similar across these three groups (3.94, 4.03, and 4.20). But the standard deviation of the average customer ratings across hotels is a lot larger among hotels with few ratings (0.42 versus 0.26). Thus, there is more spread across hotels in terms of average customer ratings when we compare hotels in which those ratings were given by fewer customers. That may be due to many reasons, but it is also in line with more noise among hotels with fewer ratings.

We regressed log hotel price on average ratings separately for hotels with few ratings (less than 100) and hotels with many ratings (more than 200). If there is classical measurement error in average ratings, the error should be more prevalent among hotels with few ratings, and so the regression line should be flatter there.

That is indeed what we find. Figure 8.8 shows two regression lines, one for hotels with few ratings (*<* 100) and one for hotels with many ratings (*>* 200). The first slope coefficient is 0.35; the second one is 0.55 (we don't show the regression line for hotels in-between; its slope is 0.45). The corresponding intercepts are ordered in the opposite way: 3.14 for the first regression and 2.39 for the second. The figure visualizes those differences: flatter, less positive slope and higher intercept among hotels with few ratings.

![](_page_27_Figure_3.jpeg)

**Figure 8.8** Log hotel price and average customer ratings: samples by noisiness

**Note:** Log hotel price and average customer ratings. Hotels with noisier measure of ratings (number of ratings *<* 100) versus hotels with less noisy measure (number of ratings *>* 200).

**Source:** hotels-vienna dataset. Vienna, November 2017, weekday. N=207.

The take-away from this analysis is that there appears to be substantial measurement error in average customer ratings among hotels where that average rating is based on a few customers' reports. Thus, we can expect a regression with average customer ratings on the right-hand side to produce an attenuated slope. Should we do anything about that? And if yes, what?

If we are interested in the effect of ratings on prices, this is clearly an issue. In such an analysis we may want to discard hotels with less than a minimum number of reviews (maybe 10 or 20 or 50 or 100). This is hard, as there is no clear threshold here, so we may try various thresholds. Another approach would be to keep all data but acknowledge that the slope estimate is attenuated due to measurement error. In fact, we could assess the magnitude of the error and adjust the estimates with it. That would require more sophisticated analysis that is beyond the scope of this textbook.

## **8.12 Non-classical Measurement Error and General Advice**

Not all errors in variables are classical in nature. In fact, most errors in variables in real data are not classical. For example, when asked about their earnings or income, survey respondents tend to report values that vary less than their earnings, or income measured in tax records or other administrative sources. Survey responses here are erroneous measures of the values from administrative sources, but they are actually less dispersed, not more dispersed as classical errors should be.

Errors due to misreporting or omission of elements that should be included can lead to biased estimates, too. The consequences of such errors for regression analysis are typically different from the consequences of classical error. Discussing them is beyond the scope of this textbook. Nevertheless, when we suspect substantive errors in variables, it pays to understand the sources and features of error and its consequences for the analysis.

Most variables in economic and social data are measured with noise. So what is the practical consequence of knowing the potential bias? The first take-away is that we should have a good idea about the magnitude of the problem. Noisy measures may be a problem if the noise-to-signal ratio is high. Second, if the ratio is high, we need to have a good idea of the source of the error. If that source makes the measurement error classical, we know what to expect: error in *x* is a bigger problem for inference than error in *y*. If non-classical error, we need to think more and, possibly, ask for more advice.

Ultimately, the potentially severe consequences of errors in variables highlight the importance of data quality. A variable that is better measured is more useful for analysis. By "better" we mean both high validity (intended content close to actual content) and high reliability (repeated measurement would lead to similar values). For example, the quality of management of firms is measured with higher validity if based on a scoring system (as in the World Management Survey, see Chapter 1) than on what the firms' managers would say. And answers to difficult survey questions on, for example, household savings or the value of one's home, are more reliable the more background information respondents have available to them.

Thus, assessing the magnitude and properties of measurement error in the most important variables is important. Measurement error may have substantial, and sometimes surprising, consequences. When possible, it pays to work with variables with less error. When error in variables is unavoidable, we need to document it and think about its potential effects.

## **8.13 Using Weights in Regression Analysis**

In the last section of this chapter we discuss whether, when, and how to use **weights in regression analysis**. Using weights makes some observations count more than others in the analysis. We consider two cases for using weights: samples that represent populations, and aggregate data that represent smaller units.

Datasets that are samples of a population often have weights to tell us the number of population items each observation represents (see Chapter 1 for more detail). Such weights may compensate for unequal sampling probabilities, or they may be meant to compensate for some of the biases in the sample due to differences in coverage or response rates.

Using weights in regression analysis is one way to compensate for unequal sampling and biased coverage. Weights in regressions *y <sup>E</sup>* = *f*(*x*) produce weighted average values for *y E* instead of an unweighted average. In weighted averages, observations with higher weights count more than observations with lower weights.

In practice, weights that compensate for unequal sampling or unequal coverage rarely make a big difference in regression results, especially in multiple regression analysis (to be covered in Chapter 10). Nevertheless, it is good practice to do the analysis both with and without such weights and show whether the results are robust. If they are not, that is if results with and without these kinds of weights differ a lot, there usually is some problem in the background. It is advised to dig deeper in such cases and perhaps incorporate variables that may explain the discrepancies in multiple regression analysis (see later in Chapter 10).

The second potential case for weighting arises with aggregate data. Observations in aggregate data may be units of different size (countries, firms, families). Analyzing aggregate data without weights treats each aggregate unit equally. Analyzing aggregate data with weights makes larger units more important.

Whether to use the size of each observation as weight in analysis of aggregate data should be guided by the substantive question of the analysis. Without weights, a regression using aggregate data compares the aggregate units (e.g., countries). With weights, a regression using aggregated data is best interpreted as approximate comparisons of the smaller units that make up the aggregate ones (e.g., people living in various countries).

For example, we may not want to use weights when interested in how certain policies affect aggregate economic measures (say, the effect of tax policy on income inequality). In this case each country is as important an observation as another country. In contrast, we may want to use weights if we use aggregate data to uncover how certain conditions of people are related to their outcomes (say, the association between vaccination rate and disease prevalence). Here we use aggregate measures but the outcome (disease) makes sense for individuals.

Sometimes whether to use weights or not to use weights is a difficult question. Without a clear best answer we should carry out robustness checks, as usual. If the most important results are similar, we're fine – weights just don't matter. If, however, they turn out to be different, we need to understand the difference and make a choice accordingly.

### **Review Box 8.8 Using weights in regression analysis**

- *•* Different observations may have different weights for two reasons:
  - *◦* to compensate for unequal representation of the population (e.g., due to unequal sampling probabilities);
  - *◦* to denote different size of larger units when those larger units are the observations in the data (e.g., population of countries).
- *•* It is good practice to use weights in regression analysis if those weights compensate for unequal representation. (This rarely matters, so it can be part of robustness checks.)
- *•* Weights of size should be used if we want to uncover the patterns of association for the individuals who make up the larger units (e.g., people in countries), but not if we want to uncover the patterns of association between the larger units (e.g., countries).

## **8.B3 CASE STUDY – How is Life Expectancy Related to the Average Income of a Country?**

### *Weights in the regression*

Let's go back to cross-country association between GDP per capita and life expectancy. Recall that, when life expectancy (in years) is regressed on log GDP per capita, the slope coefficient is 5.3. This shows that life expectancy is around half a year higher on average in countries with 10% higher GDP per capita.

The same linear regression using population as weight gives a slope of 5.8. This shows that people who live in countries with 10% higher GDP per capita live, on average, 0.6 years longer. This interpretation is similar to the previous one but it is not quite the same. Whereas the unweighted regression compares countries, the regression weighted by population compares people living in different countries. Thus people in larger countries are compared more often to other people than those in smaller countries.

Figures 8.9a and 8.9b show the two regression lines with the corresponding scatterplots. The scatterplot for the weighted regression shows the size of each country: the area of the circles is proportionate to their population.

![](_page_30_Figure_4.jpeg)

**Figure 8.9** Life expectancy and log GDP per capita: unweighted and weighted regressions

**Note:** Life expectancy regressed on log GDP per capita. Regression without weights (panel a); regression weighted by population (panel b). GDP measured at Purchasing Power Parity.

**Source:** worldbank-lifeexpectancy dataset. World Development Indicators 2017. N=182.

The differences in principle notwithstanding, the actual slope estimates turn out to be similar. The R-squared values are similar, too, with 0.68 in the unweighted regression and 0.66 in the weighted regression. The two regressions show similar results because larger countries do not tilt the regression line much. For example, India and China are in the middle of the GDP per capita distribution so they do not affect the slope much when they are counted with their huge weights. As the weighted regression produces results that are similar to the unweighted regression, the conclusions that we drew at the end of Section 8.B2 remain the same.

## **8.14 Main Takeaways**

Nonlinear functional forms may or may not be important for regression analysis.

- *•* They are usually important for prediction.
- *•* They are usually less important for causal analysis.
- *•* When important, we have multiple options, such as taking logs or specifying linear splines or polynomials such as a quadratic.

Influential observations and other extreme values are usually best analyzed with the rest of the data; we should discard them only if we have a good reason.

## **PRACTICE QUESTIONS**

- **1.** When and why may it make sense to take the natural log of a variable to be used in a regression?
- **2.** The slope parameter of a linear regression (ln *y*) *<sup>E</sup>* = *α* + *βlnx* is 0.5. Interpret this number.
- **3.** The slope parameter of a linear regression (ln *y*) *<sup>E</sup>* = *α* + *βx* is 0.2. Interpret this number.
- **4.** The slope parameter of a linear regression *y <sup>E</sup>* = *α* + *βlnx* is 5. Interpret this number.
- **5.** What kind of pattern could be captured by a regression with a single explanatory variable entered as a piecewise linear spline with one knot? Give an example.
- **6.** The slope parameters of a linear regression *y <sup>E</sup>* <sup>=</sup> *α*<sup>1</sup> <sup>+</sup> *β*1*x*[*if x <sup>&</sup>lt;* 5] + (*α*<sup>2</sup> <sup>+</sup> *β*2*x*)[*if x <sup>&</sup>gt;* 5) are *β*<sup>1</sup> = 2*, β*<sup>2</sup> = 1. Interpret these numbers.
- **7.** The slope parameters of a quadratic regression *y <sup>E</sup>* = *α* + *βx* + *γx*<sup>2</sup> are *<sup>β</sup>* <sup>=</sup> <sup>2</sup>, *<sup>γ</sup>* <sup>=</sup> *−*<sup>0</sup>*.*1. Interpret these numbers. Is the relationship positive between *y* and *x*?
- **8.** A piecewise linear spline regression of *y* on *x* shows a steeper positive slope in the lower 90% of the range of the *x* variable and a flatter, but still positive slope, for the remaining 10%. What shape do you expect from a quadratic fitted on the same data? What are the advantages and disadvantages of these two specifications?
- **9.** Observations with extreme values are also called outliers and are often discarded from the data before analysis. Is this good practice? If yes, why? If not, why not and what would be a better approach?
- **10.** When interviewed for a household survey, people who drink large amounts of alcohol often tend to understate the frequency and quantity of their alcohol consumption. Can you think of the frequency of alcohol consumption variable in such data as a variable measured with error? Is it a classical error?
- **11.** When interviewed for a household survey, people give rough and approximate answers to the question of how much time they spend commuting to work. However, those with longer commuting times are not more likely to understate or overstate their time than those with shorter times. Can you think of the commuting variable in such data as one measured with error? Is it a classical error?
- **12.** You are interested in whether more educated people are different in terms of their commuting time to work than less educated people. Time to commute to work is measured with classical error in the data. What is the effect of this measurement error on the slope coefficient in a regression of commuting time on education?
- **13.** You are interested in whether people who need to commute a lot to work earn more. Time to commute to work is measured with classical error in the data. The slope coefficient of a regression of log earnings on commuting time (in hours) is 0.01. Interpret this coefficient. Would it be smaller, larger, or the same if commuting time were measured without any error?
- **14.** In a dataset on firms, the percentage of employees leaving a firm within a year is regressed on the average number of paid holidays employees receive. The slope coefficient is *−*0.1 in a regression without weights; it is *−*0.2 in a regression weighted by the number of employees. Interpret each number.

- **15.** The amount of credit card debt is regressed on (log) household income. Compare the slope coefficient you expect if income is measured with substantial classical error to the slope coefficient you expect if income is measured without any error.

## **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Continue the hotel price vs. distance to the city center regression analysis with log dependent variable but allowing for a piecewise linear spline in the explanatory variable, then a quadratic, and then a cubic. Compare the five best deals from the four specifications (linear, linear spline, quadratic, cubic). What do you conclude from this analysis? [\*]
- **2.** Re-do the hotel vs. distance to the city center regression analysis in a log–log specification. How do you interpret the coefficients of the simple linear regression? Then estimate corresponding regressions allowing for a piecewise linear spline in the explanatory variable, then a quadratic. Compare the five best deals from these specifications (linear, linear spline, quadratic). What do you conclude from this analysis? [\*]
- **3.** Re-do the cross-country regression analysis of life expectancy and ln GDP per capita for a different year. Use weights if you think that's a good choice, and use a functional form that allows for nonlinearity if you think that's a good choice. Compare your results to what's in our case study. [\*]
- **4.** Your task is to understand the pattern of association between how easy it is to do business in a country and how much income the country generates. Download data from the World Bank on GDP per capita in PPP (*y*) and the time required to start a business (*x*) for a recent year. Besides an average association, you are also asked to uncover if the association is linear or it is different at higher numbers of days. Estimate a regression that would measure such a potentially nonlinear pattern of association, interpret its coefficients. and draw conclusions. (During your analysis you may want to consider taking logs, inspecting and dealing with influential observations, experimenting with functional forms, using weights, and so on.) [\*\*]
- **5.** Download data on used cars of a specific brand and type, and analyze price vs. age of cars in order to find a good deal. Estimate a regression that fits the pattern of association well enough. Use the results from the best linear regression to list candidate cars for the best deal using the residuals of the regression. (During your analysis you may want to consider taking logs, inspecting and dealing with influential observations, experimenting with functional forms, and so on.) [\*\*]

## **REFERENCES AND FURTHER READING**

The influential study Preston (1975) analyzed the relationship between per capita GDP and life expectancy and the changes of this association with time.

## **8.U1 UNDER THE HOOD: DETAILS OF THE LOG APPROXIMATION**

In this subsection we dig deeper into why and how log differences approximate relative, or percentage differences. Understanding these details helps appreciate the approximate nature of log differences and why they are better with small differences than larger differences.

For a number *<sup>d</sup>* that is small enough (say, 0.1 or –0.1), it is true that ln(<sup>1</sup> <sup>+</sup> *<sup>d</sup>*) *≈ <sup>d</sup>*, then (*x*<sup>1</sup> *− <sup>x</sup>*0)*/x*<sup>0</sup> <sup>=</sup> *<sup>d</sup> ≈* ln(<sup>1</sup> <sup>+</sup> *<sup>d</sup>*) = ln(<sup>1</sup> + (*x*<sup>1</sup> *− <sup>x</sup>*0)*/x*0) = ln(<sup>1</sup> <sup>+</sup> *<sup>x</sup>*1*/x*<sup>0</sup> *−* <sup>1</sup>) = ln(*x*1*/x*0) = ln(*x*1) *−* ln(*x*0).

The exact difference, using the exponential function is

(*x*<sup>1</sup> *− <sup>x</sup>*0)*/x*<sup>0</sup> <sup>=</sup> *<sup>x</sup>*1*/x*<sup>0</sup> *−* <sup>1</sup> <sup>=</sup> exp(ln(*x*1*/x*0)) *−* <sup>1</sup> <sup>=</sup> exp(ln(*x*1) *−* ln(*x*0)) *−* <sup>1</sup>*.*

Table 8.2 shows selected exact values for (*x*<sup>1</sup> *− <sup>x</sup>*0)*/x*<sup>0</sup> and ln(*x*1) *−* ln(*x*0).

**Table 8.2** Tabulating log approximation

| ( x 1 in − | the x 0 ) / x 0 | negative ln ( x 1 ) | range − ln ( x 0 ) | in the ( x 1 − x 0 ) / x 0 | positive range ln ( x 1 ) – ln ( x 0 | in the positive ) ( x 1 − x 0 ) / x 0 | range, continued ln ( x 1 ) − ln ( x 0 ) |
|------------|-----------------|---------------------|--------------------|----------------------------|--------------------------------------|---------------------------------------|------------------------------------------|
| − 1        | 00              | n                   | a                  | 0.00                       | 0.00                                 | 1.00                                  | 0.69                                     |
| − 0        | 95              | − 3                 | 00                 | 0.05                       | 0.05                                 | 1.05                                  | 0.72                                     |
| − 0        | 90              | − 2                 | 30                 | 0.10                       | 0.10                                 | 1.10                                  | 0.74                                     |
| − 0        | 85              | − 1                 | 90                 | 0.15                       | 0.14                                 | 1.15                                  | 0.77                                     |
| − 0        | 80              | − 1                 | 61                 | 0.20                       | 0.18                                 | 1.20                                  | 0.79                                     |
| − 0        | 75              | − 1                 | 39                 | 0.25                       | 0.22                                 | 1.25                                  | 0.81                                     |
| − 0        | 70              | − 1                 | 20                 | 0.30                       | 0.26                                 | 1.30                                  | 0.83                                     |
| − 0        | 65              | − 1                 | 05                 | 0.35                       | 0.30                                 | 1.35                                  | 0.85                                     |
| − 0        | 60              | − 0                 | 92                 | 0.40                       | 0.34                                 | 1.40                                  | 0.88                                     |
| − 0        | 55              | − 0                 | 80                 | 0.45                       | 0.37                                 | 1.45                                  | 0.90                                     |
| − 0        | 50              | − 0                 | 69                 | 0.50                       | 0.41                                 | 1.50                                  | 0.92                                     |
| − 0        | 45              | − 0                 | 60                 | 0.55                       | 0.44                                 | 1.55                                  | 0.94                                     |
| − 0        | 40              | − 0                 | 51                 | 0.60                       | 0.47                                 | 1.60                                  | 0.96                                     |
| − 0        | 35              | − 0                 | 43                 | 0.65                       | 0.50                                 | 1.65                                  | 0.97                                     |
| − 0        | 30              | − 0                 | 36                 | 0.70                       | 0.53                                 | 1.70                                  | 0.99                                     |
| − 0        | 25              | − 0                 | 29                 | 0.75                       | 0.56                                 | 1.75                                  | 1.01                                     |
| − 0        | 20              | − 0                 | 22                 | 0.80                       | 0.59                                 | 1.80                                  | 1.03                                     |
| − 0        | 15              | − 0                 | 16                 | 0.85                       | 0.62                                 | 1.85                                  | 1.05                                     |
| − 0        | 10              | − 0                 | 11                 | 0.90                       | 0.64                                 | 1.90                                  | 1.06                                     |
| − 0        | 05              | − 0                 | 05                 | 0.95                       | 0.67                                 | 1.95                                  | 1.08                                     |
| 0          | 00              | 0                   | 00                 | 1.00                       | 0.69                                 | 2.00                                  | 1.10                                     |

## **8.U2 UNDER THE HOOD: DERIVING THE CONSEQUENCES OF CLASSICAL MEASUREMENT ERROR**

In this subsection we formally derive the consequences of classical measurement error in variables for the OLS estimates of the slope and intercept parameters of the simple linear regression.

Classical measurement error in the dependent variable does not affect the regression coefficients. To see this, compare the slope of a simple linear regression with an error-free dependent variable *y ∗* to the slope of the same regression in which the dependent variable *y* is measured with classical error:

$$y = y^* + e \quad (8.5)$$

$$y^{*E} = a^* + \beta^* x \quad (8.6)$$

$$y^E = a + \beta x \quad (8.7)$$

The slope coefficient in the first regression with error-free dependent variable is

$$\beta^* = \frac{Cov[y^*, x]}{Var[x]} \quad (8.8)$$

The coefficient in the second regression with a dependent variable measured with classical error is

$$\beta = \frac{Cov[y, x]}{Var[x]} \quad (8.9)$$

The two are equal because the measurement error *e* is uncorrelated with all relevant variables, including *x*, so that *Cov*[*e, x*] = 0.

$$\beta = \frac{Cov[y, x]}{Var[x]} = \frac{Cov[(y^* + e), x]}{Var[x]} = \frac{Cov[y^*, x] + Cov[e, x]}{Var[x]} = \frac{Cov[y^*, x]}{Var[x]} = \beta^* \quad (8.10)$$

Classical measurement error in the left-hand-side variable makes the slope coefficient unchanged because the expected value of the error-ridden *y* is the same as the expected value of the error-free *y*.

In contrast, classical measurement error in a right-hand-side variable makes the regression coefficient estimates different. Here we need to compare the slope of a simple linear regression with an error-free right-hand-side variable *x ∗* to the slope of the same regression in which the right-hand-side variable *x* is measured with classical error:

$$x = x^* + e \quad (8.11)$$

$$\gamma^E = a^* + \beta^* x^* \quad (8.12)$$

$$y^E = a^* + \beta^* x^* \quad (8.12)$$

$$y^E = a + \beta x \quad (8.13)$$

The slope coefficient in the first regression with error-free dependent variable is

$$\beta^* = \frac{Cov[y, x^*]}{Var[x^*]} \quad (8.14)$$

The coefficient in the second regression with a dependent variable measured with classical error is

$$\beta = \frac{Cov[y, x]}{Var[x]} \quad (8.15)$$

These two are different in the presence of classical measurement error. The slope coefficient in the regression with an error-ridden right-hand-side variable is smaller in absolute value than the slope coefficient in the corresponding regression with an error-free right-hand-side variable:

$$\beta = \beta^* \frac{Var[x^*]}{Var[x^*] + Var[e]} \quad (8.16)$$

The derivation follows:

$$\begin{aligned}\beta &= \frac{Cov[y, x]}{Var[x]} = \frac{Cov[y, (x^* + e)]}{Var[x^* + e]} = \frac{Cov[y, x^*] + Cov[y, e]}{Var[x^*] + Var[e]} = \frac{Cov[y, x^*]}{Var[x^*] + Var[e]} \\ &= \frac{Cov[y, x^*]}{Var[x^*]} \frac{Var[x^*]}{Var[x^*] + Var[e]} \\ &= \beta^* \frac{Var[x^*]}{Var[x^*] + Var[e]}\end{aligned}$$

Technically, attenuation bias occurs because the error inflates the variance in the right-hand-side variable and the slope coefficient normalizes the (unaffected and thus unbiased) covariance with this inflated variance.

If the slope is attenuated towards zero, the intercept is tilted away from zero. Recall that the intercept equals average *y* minus average *x* multiplied by the slope coefficient. Without measurement error,

$$a^* = \bar{y} - \beta^* \bar{x}^* \quad (8.17)$$

With measurement error,

$$a = \bar{y} - \beta \bar{x} \quad (8.18)$$

Classical measurement error leaves expected values unchanged so we can expect

$$\bar{x} = \overline{x^*} \quad (8.19)$$

The regression line on error-free variables with slope *β ∗* and the regression line on erroneous variables with slope *β* go through the same (¯*x,* ¯*y*) point. Classical measurement error in *x* makes *β* attenuated relative to *β ∗* . That means a flatter regression line. With *x* and *y* positive only (and thus the (¯*x,* ¯*y*) point in the upper right quadrant of the coordinate system) and a positive slope, an attenuated slope leads to an upward biased intercept. Depending on where the point is and whether the slope is negative or positive, the intercept with an error-ridden *x* can be higher or lower than the intercept with an error-free *x*.

We can derive that the difference in the two intercepts depends on the sign of the slope as well as the sign of average *x*:

$$\begin{aligned} a &= \bar{y} - \beta \bar{x} = \bar{y} - \beta \bar{x}^* = \bar{y} - \beta \bar{x}^* + \beta^* \bar{x}^* - \beta^* \bar{x}^* = a^* + (\beta^* - \beta) \bar{x}^* \\ &= a^* + \left( \beta^* - \beta^* \frac{Var[x^*]}{Var[x^*] + Var[e]} \right) \bar{x}^* = a^* + \beta^* \frac{Var[e]}{Var[x^*] + Var[e]} \bar{x}^* \end{aligned}$$