# **7 Simple Regression**

## **Why and how to carry out simple regression analysis, and how to interpret its results**

### **Motivation**

You want to identify hotels in a city that are good deals: underpriced for their location and quality. You have scraped the web for data on all hotels in the city, and you have cleaned the data. You have carried out exploratory data analysis that revealed that hotels closer to the city center tend to be more expensive, but there is a lot of variation in prices between hotels at the same distance. How should you identify hotels that are underpriced relative to their distance to the city center? In particular, how should you capture the average price–distance relationship that would provide you a benchmark, to which you can compare actual price to find good deals?

The analysis of hotel prices and distance to the city center reveals that hotels further away from the center are less expensive by a certain amount, on average. Can you use this result to estimate how much more revenue a hotel developer could expect if it were to build a hotel closer to the center rather than farther away?

Part II of our textbook is about regression analysis, the most widely used method in data analysis. Regression is a model for the conditional mean: the mean of *y* for different values of one or more *x* variables. Regression is used to uncover patterns of association. That, in turn, is used in causal analysis, to uncover the effect of *x* on *y*, and in predictions, to arrive at a good guess of what the value of *y* is if we don't know it, but we know the value of *x*.

Simple regression analysis uncovers patterns of association between two variables: *y* and a single *x* variable. We spend this chapter, and the next two chapters, on simple regression. We turn to multiple regression, which includes more *x* variables, in Chapter 10. While simple regression is rarely used as the only method in actual data analysis, we spend a lot of time to understand it in detail. We do so because simple regression is a good starting point to most analyses, it is the building block of more complicated methods, and what we learn about it will carry over to multiple regression with appropriate, and usually small, modifications.

In this chapter, we introduce simple non-parametric regression and simple linear regression, and we show how to visualize their results. We then discuss simple linear regression in detail. We introduce the regression equation, how its coefficients are uncovered (estimated) in actual data, and we emphasize how to interpret the coefficients. We introduce the concepts of predicted value and residual and of goodness of fit, and we discuss the relationship between regression and correlation. We end with a note on the relationship between causation and regression.

The case study in this chapter, **Finding a good deal among hotels with simple regression**, uncovers the pattern of association between hotel prices in a European city and the distance of the hotel to the city center. We use the same data as in Chapters 1 and 2, the hotels-vienna dataset.

In this chapter we use this case study to illustrate simple non-parametric and linear regression, and we will develop this study further in subsequent chapters.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* identify problems that call for and lend themselves to regression analysis;
- *•* estimate simple non-parametric regression and simple linear regression using standard statistical software;
- *•* interpret the results of simple linear regression analysis in a precise yet useful and accessible way;
- *•* visualize patterns uncovered by regression analysis.

## **7.1 When and Why Do Simple Regression Analysis?**

In Chapter 4 we introduced several tools to uncover patterns of association between two variables: whether and how the values of *y* differ when the values of *x* differ. In this chapter we focus on the most important pattern of association, mean-dependence. Recall that mean-dependence tells whether, and to what extent, the mean of *y* is different when the value of *x* is different.

The method we introduce in this chapter is **regression analysis**, often abbreviated simply to **regression**. Regression is the most widely used method of comparison in data analysis. **Simple regression analysis** uncovers mean-dependence between two variables. It amounts to comparing average values of one variable, called the dependent variable (*y*) for observations that are different in the other variable, the explanatory variable (*x*). This and the following chapters provide a thorough introduction and discuss many details, issues, and generalizations of the method. **Multiple regression analysis**, to be introduced in Chapter 10, involves more variables.

Discovering patterns of association between variables is often a good starting point even if our question is more ambitious. We are often interested in causal analysis: uncovering the effect of one variable on another variable. Examples include how sales would change as a result of more or different kinds of advertising, or how the educated workforce of a city would change in the future if the city were to spend more on education. Or, we may be interested in predictive analysis: what to expect of a variable (long-run polls, hotel prices) for various values of another variable (immediate polls, distance to the city center). In both causal analysis and predictions we are often concerned with other variables that may exert influence. Simple regression is a good starting point to answering the main question even if we want to consider more variables, too. Simple regression is also a major building block for more complicated methods.

## **7.2 Regression: Definition**

**Regression analysis** is a method that uncovers the average value of a variable *y* for different values of variable *x*. (In this textbook we use expected value, average, and mean as synonyms.) Regression is a **model** for the **conditional mean**, or, in other words, the **conditional expectation**. Introduced in Chapter 4, Section 4.4, the conditional mean shows the mean value of *y* for various values of *x*. The model for the conditional mean gives a rule that takes *x* values and tells what the mean value of *y* is. The precise way to formulate this idea is

$$E[y|x] = f(x) \quad (7.1)$$

This should be read as follows: the expected value of *y* conditional on *x* is given by the function *f*. That function *f* is the model, which we call regression. For most of the textbook, we use a simpler shorthand notation:

$$y^E = f(x) \quad (7.2)$$

The shorthand *y E* here stands for *<sup>E</sup>*[*<sup>y</sup>|<sup>x</sup>*]. It is less precise because it does not say what variable the function is conditional on (here *x*). Instead, we should infer this from the context (here the dependence is on *x* because it equals *f*(*x*)).

There is another often used notation for the regression. This different notation acknowledges the fact that the actual value of *y* is equal to its expected value plus a deviation from it. That deviation is called the **error term** of the regression:

$$y = f(x) + e \quad (7.3)$$

We are not going to use this notation in this textbook. Instead, we'll denote a regression as the conditional mean: *y <sup>E</sup>* = *f*(*x*). Later, in Chapter 21, Sections 21.3 and 21.12, we'll discuss why a version of the error term notation may be helpful in causal analysis.

Some more conventions in notation: written as *y <sup>E</sup>* = *f*(*x*), the expression is a general statement of the model: the relationship between the expected value of *y* and different values of *x*. Alternatively, written as *y <sup>E</sup>* = *f*(*x* = *x*0) means the expected value of *y* if the variable *x* equals a particular value *x*<sup>0</sup> (substitute a suitable number for *x*0). It shows the result of plugging a specific *x* value into the model.

The *y* and *x* variables in the *y <sup>E</sup>* = *f*(*x*) regression are labeled using various names. Throughout this text, we shall use the following names: **dependent variable** or **left-hand-side variable**, or simply the *y* variable, and **explanatory variable**, **right-hand-side variable**, or simply the *x* variable. The box below lists a few more names that are often used. We sometimes say that we "regress *y* on *x*," or "run a regression of *y* on *x*." By these we mean that we do simple regression analysis with *y* as the dependent variable and *x* as the explanatory variable.

Regression analysis finds patterns in the data by comparing observations with different values of the *x* variable to see whether and how the mean value of the *y* variable differs across them. Thus, we need data with variation in *x*. Usually, the more variation in *x*, the better because it allows for more comparisons.

Regression analysis may reveal that average *y* tends to be higher at higher values of *x*. That would be a pattern of positive mean-dependence, or positive association. Or, it may reveal a negative association, or negative mean-dependence, with average *y* being lower at higher values of *x*. However, the pattern of association may be non-monotonic, in which average *y* tends to be higher for higher values of *x* in a certain range of the *x* variable and lower for higher values of *x* in another range of the *x* variable. Regression analysis may also reveal no association between average *y* and *x*, when average *y* tends to be the same regardless of the value of *x*. The goal of regression analysis is to uncover this pattern and characterize it in a useful way, by visualizing it or summarizing it in one or more numbers.

### **Review Box 7.1 Regression and regression analysis**

- *•* Regression analysis finds patterns of association between variables.
- *•* Simple regression shows the average value of the variable *<sup>y</sup>* for different values of variable *<sup>x</sup>*.
- *•* As a formula, *<sup>y</sup> <sup>E</sup>* = *f*(*x*), where *y E* is a shorthand for the conditional expectation *<sup>E</sup>*[*<sup>y</sup>|<sup>x</sup>*].
- *•* Naming the variables in the regression:
  - *◦ <sup>y</sup>*, dependent variable or left-hand-side variable, also explained variable, regressand, outcome variable, predicted variable;
  - *◦ <sup>x</sup>*, explanatory variable or right-hand-side variable, also independent variable, regressor, feature variable, predictor variable.

## **7.3 Non-parametric Regression**

**Non-parametric regressions** describe the *y <sup>E</sup>* = *f*(*x*) pattern without imposing a specific **functional form** on *f*. They let the data dictate what that function looks like, at least approximately. In contrast, **parametric regressions** impose a functional form on *f*. Parametric examples include linear functions: *f*(*x*) = *a* + *bx*; exponential functions: *f*(*x*) = *ax<sup>b</sup>* ; quadratic functions: *f*(*x*) = *a* + *bx* + *cx*<sup>2</sup> . These are called parametric because the functions have parameters *a*, *b*, *c*. As we shall see, parametric regressions are restrictive, but they produce readily interpretable numbers. In contrast, non-parametric regressions can spot patterns that restrictive parametric functions may miss, but that comes at a price: they do not produce readily interpretable numbers.

Non-parametric regressions come in various forms. When *x* has few values and there are many observations in the data, the best and most intuitive non-parametric regression for *y <sup>E</sup>* = *f*(*x*) shows average *y* for each and every value of *x*. There is no functional form imposed on *f* here. For example, the hotels in our data have 3 stars, 3.5 stars, or 4 stars. If we calculate the average price of hotels with the same numbers of stars and compare these averages across 3, 3.5, and 4 stars, we are carrying out a non-parametric regression analysis.

With many *x* values, things become more complicated, especially when the data has few observations for some, or all, *x* values. In such cases, there are two ways to do non-parametric regression analysis: **bins** and **smoothing**.

The first and more straightforward way is based on grouped values of *x*: bins. Bins are disjoint categories (no overlap) that span the entire range of *x* (no gaps). How exactly to create bins and how many such bins should be created are decisions for the analyst, similarly to the case of creating a histogram.

In fact, we have already seen such non-parametric regressions in Chapter 4 where we introduced their visualization: **bin scatters**. Bin scatters show the average value of *y* that corresponds to each bin created from the values of *<sup>x</sup>*, in an *<sup>x</sup>−<sup>y</sup>* coordinate system. An alternative visualization of the same non-parametric regression is the **step function**. A step function shows average *y* over the entire range of the bins. The case study will show some examples.

The second method produces a "smooth" graph that is both continuous and has no kink at any point. There are many ways of smoothing and thus many ways of producing such graphs. In data science these types of graphs are called smoothed conditional means plots. Indeed, nonparametric regression of this kind shows conditional means, smoothed to get a better image. Of the various methods available we consider one, called lowess.

**Lowess** is one of the most widely used non-parametric regression methods that produces a smooth graph. The name is an abbreviation of locally weighted scatterplot smoothing (sometimes abbreviated as "loess"). A lowess may be thought of as a smooth curve fit around a bin scatter. It may help to relate this method to density plots (introduced in Chapter 3, Section 3.3). Similarly to density plots, we have to set the bandwidth for smoothing, a choice that affects the results. In general, a wider bandwidth results in a smoother graph but may miss important details of the pattern. In contrast, a narrower bandwidth produces a more rugged-looking graph but may uncover more details of the pattern. Producing a lowess graph with default software settings is usually a meaningful way to visualize the patterns of association between two variables.

Smooth non-parametric regression methods, including lowess, do not produce numbers that would summarize the *y <sup>E</sup>* = *f*(*x*) pattern. Instead, they provide a value *y E* for each of the particular *x* values that occur in the data, as well as for all *x* values in-between. The typical way to show the results of non-parametric regressions is via a graph. We interpret these graphs in qualitative, not quantitative ways. They can show interesting shapes in the pattern, such as non-monotonic parts, steeper and flatter parts.

In any case, if we want to visualize a regression, such as a lowess, it is good practice to plot it **together with the scatterplot** of *y* versus *x*. As we introduced in Chapter 4, Section 4.5, scatterplots visualize the joint distribution of two variables in the data in an *<sup>x</sup>−<sup>y</sup>* coordinate system. Together with the scatterplot, visualization of a regression shows not only the extent to which the mean of *y* tends to differ across observations with different values of *x*, but it also shows how the actual values of *y* are scattered around those mean *y* values. That helps in putting the slope of the regression in context.

## **7.A1 CASE STUDY – Finding a Good Deal among Hotels with Simple Regression**

#### *Question, data, non-parametric regression*

In this case study we use simple regression analysis to find a good deal among hotels. In particular, we want to find hotels that are underpriced relative to their distance to the city center. The use of regression analysis is to find what the hotel price "should be" for various levels of distance to the city center, and then compare that price to the actual price of each hotel to identify the especially low values.

We look at Vienna hotels for a November 2017 weekday. Based on our investigations in Chapters 2 and 3, we focus on hotels that are located in Vienna actual, are not too far from the center, are classified as hotels, and have 3, 3.5, or 4 stars. We excluded extremely high priced hotels that we had classified as error. In the original dataset, there are 428 hotels for that weekday in Vienna; our focused sample has N = 207 observations.

To learn about the average price of hotels with differing distances to the city center, the simplest comparison is to split the data into two parts, or, as we say, two bins: one with hotels that are close to the city center and one with hotels that are further away. At what distance to split the data is, of course, arbitrary. Let's say that the couple is fine walking two miles, so let's put the distance threshold at two miles. The "close" bin contains 157 hotels, with an average distance of 1 mile (minimum 0.1 miles, maximum 1.9 miles); the "far" bin contains 50 hotels, with an average distance of 3.2 miles (minimum 2.0 miles, maximum 6.6 miles).

The average price of the hotels close to the city center is 116 US dollars; the average price of the hotels far from the city center is 90 dollars. The average price difference is therefore *−*26 dollars. Simple as it may be, this comparison of average prices between "close" and "far" hotels is actually an example of regression analysis. Indeed, as we indicated earlier, regression may be thought of as generalizing this approach of comparing means.

We can create more refined bins, splitting each of the previous close and far bins into two. The four bins we have created have ranges [0,1], [1,2], [2,3], and [3,7] – all expressed in miles. This produces a different non-parametric regression from the previous one. It has the same dependent variable but different bins for the explanatory variable.

The results of the two regressions are visualized in Figures 7.1a and 7.1b. These are bin scatters. The *x* axis of Figure 7.1a has only two points, close and far. We put these two points at arbitrary places in terms of the *x* axis. In contrast, on Figure 7.1b we chose to have the continuous distance on the *x* axis. Here we put the regression points at specific values of distance within the bins. We chose the midpoint of each bin, which is usually good practice.

Both regressions show that hotels that are closer to the city center are, on average, more expensive. In other words, both suggest a negative pattern of association between hotel price and distance to the center. Whether the relationship is linear, convex, concave, or none of these, cannot be established with two values of *x* only (Figure 7.1a). With four distance categories, we can say more (Figure 7.1b). The relationship appears to be monotonic but nonlinear: the differences in average *y* between the adjacent bins are not always the same. We see a larger negative difference between the [0,1] miles and the [1,2] miles bins than between adjacent bins at higher distances.

![](_page_5_Figure_6.jpeg)

**Figure 7.1** Hotel price and distance to the city center: two examples of bin scatters

**Note:** Bin scatter non-parametric regression. 2 bins: close if 0–1.9 miles, far if 2–7 miles. 4 bins: [0,1], [1,2], [2,3], [3,7] miles; average price visualized at the midpoint of each distance bin.

**Source:** hotels-vienna dataset. Vienna, November 2017, weekday. N=207.

Figure 7.2a visualizes the same four-bin non-parametric regression in a different way. Instead of a bin scatter, it shows a step function: horizontal line segments spanning the entire range of each bin. The figure includes the scatterplot as well, with the prices and distances of all 207 hotels. Having the regression results together with the scatterplot puts the regression in perspective. The average pattern is downward sloping, but there is a lot of variation of prices around that average pattern. Also, the scatterplot suggests that the negative pattern may not be valid beyond five miles, although there are only two hotels there.

![](_page_6_Figure_3.jpeg)

**Figure 7.2** Hotel price and distance to the city center: non-parametric regression and scatterplot

**Note:** Bin scatter non-parametric regression with 4 bins and 7 bins.

**Source:** hotels-vienna dataset. Vienna, November 2017, weekday. N=207.

A non-parametric regression with even more bins is visualized in Figure 7.2b. There are seven bins here, each of width of one mile. This regression looks non-monotonic, with flat parts in the middle and positive slope at the end. If we take a closer look, there is more variation around the step function in the middle than towards the end. At the same time there are very few observations in some of these bins: only one hotel in the [6,7] bin, one in the [5,6] bin, and six in the [4,5] bin. It also turns out that defining the bins in different ways, such as bins with equal numbers of hotels instead of equal-length distances produces a somewhat different shape. You are invited to produce non-parametric regressions with alternative bin definitions as a data exercise.

We can already draw an important conclusion from this analysis: when using bins, the number and size of bins may affect the patterns suggested by the non-parametric regressions.

After bin scatters, let's look at a smooth non-parametric regression. Figure 7.3 shows the lowess non-parametric regression, together with the scatterplot. The default bandwidth selected by statistical software is 0.8 miles. This is very close to the 1 mile bin width of the bin scatter with seven bins shown in Figure 7.2b. The smooth non-parametric regression retains some aspects of that figure but not all. In particular, it, too, is steeper at small distances and flatter at longer distances, and it turns positive at the longest distances. At the same time it has fewer rugged features. It is what it is supposed to be: a smoother version of the corresponding non-parametric regression with disjoint bins of similar width.

![](_page_7_Figure_2.jpeg)

**Figure 7.3** Hotel price and distance to the city center: lowess regression and scatterplot

**Note:** Lowess non-parametric regression, bandwidth=0.8.

**Source:** hotels-vienna dataset. Vienna, November 2017, weekday. N=207.

The most robust pattern we uncovered across these various non-parametric regressions is a negative slope in general. Yes, there are two hotels at large distance that do not fit this pattern. But the other more than 200 hotels do. Thus, hotels further away from the city center are, on average, less expensive. But how much less expensive are they? In particular, if we compare two hotels, one of which is one mile further away from the city center than the other, what price difference should we expect between the two? This is a quantitative question that is not easy to answer with the non-parametric regression results at hand. That would be a lot easier to do with a regression that produces readily interpretable quantitative answers. Linear regression does that; we shall discuss it in the next section.

#### **Review Box 7.2 Non-parametric regression**

- *•* Non-parametric regressions show the average of the dependent variable as a function of the explanatory variable without imposing a particular functional form.
- *•* The three most frequent types of non-parametric regressions show the average of the dependent variable computed:
  - *◦* for each and every value of the explanatory variable;
  - *◦* for bins (disjoint intervals) created from the explanatory variable;
  - *◦* as a smooth curve making use of overlapping intervals of the explanatory variable (lowess being the most widely used method).

## **7.4 Linear Regression: Introduction**

**Linear regression** is the most widely used method in data analysis. It is the simplest regression method, and it is also the major building block of many more complicated regression models. Simple linear regression imposes linearity of the function *f* in *y <sup>E</sup>* = *f*(*x*). Linear functions have two parameters, also called coefficients: the **intercept coefficient** and the **slope coefficient**. By convention, we use Greek letters for these coefficients so that a linear regression has the form

$$y^E = a + \beta x \quad (7.4)$$

To be more precise, linear regression imposes linearity in terms of its coefficients. We can have any function, including any nonlinear function, of the original variables themselves. It's still a linear regression as long as it consists of an intercept plus a slope coefficient, whether that slope multiplies *x* or any function of *x* (think of logarithm, square, and so on). Indeed, in Chapter 8 we will discuss several ways we can use linear regression to capture nonlinear, and potentially non-monotonic, patterns of associations between the original *y* and *x* variables. For the remainder of this chapter, we focus on linear regressions with *y* and *x*, not their functions. Or, alternatively, whatever we say should be understood for regressions with a left-hand-side variable and a right-hand-side variable, be those the original variables in the data or their transformations.

With *<sup>y</sup>* on its left-hand side and *<sup>x</sup>* on its right-hand side, linear regression is a line through the *<sup>x</sup>−<sup>y</sup>* scatterplot. With the usual method of calculating the coefficients, to be discussed below in Section 7.7, this line is the best-fitting line one can draw through the scatterplot. It is the best fit in the sense that it is the line that is closest to all points of the scatterplot. We shall discuss the fit of the linear regression in more detail later, in Section 7.9.

One way to look at the linearity in linear regression is as an assumption: by doing linear regression analysis we assume that the regression function is linear in its coefficients. While, as we shall see, this can accommodate various **nonlinear patterns**, it cannot capture all kinds of nonlinear patterns. The linearity assumption may or may not be true, and, unfortunately, that often cannot be established within the framework of linear regression.

Another, more useful way to look at linearity is to treat it as an approximation. Whatever the form of the *y <sup>E</sup>* = *f*(*x*) relationship, the *y <sup>E</sup>* = *α* + *βx* regression fits a line through it. By fitting a line, linear regression approximates the average slope of the *y <sup>E</sup>* = *f*(*x*) curve. The average slope has an important interpretation: it is the difference in average *y* that corresponds to different values of *x*, averaged across the entire range of *x* in the data.

### **7.5 Linear Regression: Coefficient Interpretation**

What makes linear regression very powerful is that its coefficients have a clear interpretation based on the idea of comparing conditional means. The linear regression *y <sup>E</sup>* = *α* + *βx* has two coefficients.

Less important is the **intercept**: *<sup>α</sup>*. It is the average value of *<sup>y</sup>* when *<sup>x</sup>* is zero. Formally: *<sup>E</sup>*[*<sup>y</sup>|<sup>x</sup>* <sup>=</sup> <sup>0</sup>] = *<sup>α</sup>* <sup>+</sup> *<sup>β</sup> ×* <sup>0</sup> <sup>=</sup> *<sup>α</sup>*.

The more important coefficient is the **slope**: *β*. It shows the expected difference in *y* corresponding to a one unit difference in *x*. *y* is higher, on average, by *β* for observations with a one-unit higher value of *x*. Or, in a longer version that is sometimes more helpful: comparing two observations that differ in *x* by one unit, we expect *y* to be *β* higher for the observation with one unit higher *x*. Formally: *<sup>E</sup>*[*<sup>y</sup>|<sup>x</sup>* <sup>=</sup> *<sup>x</sup>*<sup>0</sup> <sup>+</sup> <sup>1</sup>] *− <sup>E</sup>*[*<sup>y</sup>|<sup>x</sup>*0] = (*<sup>α</sup>* <sup>+</sup> *<sup>β</sup> ×* (*x*<sup>0</sup> <sup>+</sup> <sup>1</sup>)) *−* (*<sup>α</sup>* <sup>+</sup> *<sup>β</sup> × <sup>x</sup>*0) = *<sup>β</sup>*.

Sometimes the slope of linear regression is given more ambitious interpretations. One such ambitious interpretation talks about increases or decreases, e.g., saying that "*β* shows how much *y* increases, on average, when *x* is increased." This interpretation may be correct if the data is a time series where a change in *y* is regressed on a change in *x*. However, it is not correct in general.

In fact, it can be very misleading for cross-sectional data where we are comparing different observations instead of comparing changes for the same observation. Another, even more ambitious interpretation is calling the slope the "effect" of *x* on *y*. Attributing a cause and effect relationship to differences uncovered by regression analysis is a conclusion that may or may not be correct. Typically, it is not correct in observational data – a question that we'll return to at the end of this chapter and in Chapters 19 and 21.

Importantly, the interpretation based on comparing conditional means is always true whether or not the more ambitious interpretations are true. It is good practice to always state this interpretation explicitly. If we want to go further to a more ambitious interpretation, we should state that more ambitious interpretation after this one, adding the additional assumptions behind it and the evidence that substantiates those assumptions.

### **Review Box 7.3 Simple linear regression**

- *•* Simple linear regression shows the average of the dependent variable as a linear function of the explanatory variable: *y <sup>E</sup>* = *α* + *βx*
- *•* This line is best thought of as a linear approximation of an underlying *<sup>y</sup> <sup>E</sup>* = *f*(*x*) pattern of any form.
- *•* The parameters, or coefficients, of the linear regression are:
  - *◦ <sup>α</sup>* is the intercept: it is the average value of *<sup>y</sup>* when *<sup>x</sup>* is zero.
  - *◦ <sup>β</sup>* is the slope: *<sup>y</sup>* is *<sup>β</sup>* units higher, on average, for observations with one unit higher value of *x*.

$$y^E = a + \beta x$$

## **7.6 Linear Regression with a Binary Explanatory Variable**

An important special case of linear regression is when *x* is a binary variable, zero or one. The regression formula is the same:

$$y^E = a + \beta x \quad (7.5)$$

The parameters of this regression are interpreted as follows: *α* is the average value of *y* when *x* is zero; *β* is the difference in average *y* between observations with *x* = 1 and observations with *x* = 0; and the average value of *y* when *x* = 1 is *α* + *β*. In formulae:

$$E[y|x = 0] = a \quad (7.6)$$

$$E[y|x = 1] - E[y|x = 0] = \beta \quad (7.7)$$

$$E[y|x=1] = \alpha + \beta \quad (7.8)$$

In the case of a binary explanatory variable, linear regression is also the only non-parametric regression. The results of non-parametric regression with a binary *x* are two values: average *y* when *x* is zero and average *y* when *x* is one. We can get these two numbers with the help of the two parameters of the linear regression. Graphically, the regression line of linear regression goes through two points: average *y* when *x* is zero (*α*) and average *y* when *x* is one (*α* + *β*).

### **Review Box 7.4 Simple linear regression with binary right-hand-side variable**

Consider a binary variable *x*, where *x* = 0 or 1. In this case, the simple linear regression, *y <sup>E</sup>* = *α*+*βx*, has the following interpretations:

- *• <sup>α</sup>* (intercept): the average value of *<sup>y</sup>* is *<sup>α</sup>* when *<sup>x</sup>* is zero.
- *• <sup>β</sup>* (slope): average *<sup>y</sup>* is *<sup>β</sup>* higher among observations with *<sup>x</sup>* <sup>=</sup> <sup>1</sup> than among observations with *x* = 0.
- *•* When *<sup>x</sup>* <sup>=</sup> <sup>1</sup>, the average value of *<sup>y</sup>* is *<sup>α</sup>* <sup>+</sup> *<sup>β</sup>*.

## **7.7 Coefficient Formula**

One of the advantages of linear regression is that there are ready formulae for its coefficients. These formulae can help us understand how linear regression works. At a practical level, we simply have to plug in appropriate values in the data in these formulae to get the coefficients. In practice, statistical software does the plugging in. This is an advantage compared to methods that don't have such formulae, which instead require computers to execute long iterative algorithms (we'll discuss such methods in Chapter 11). With the advance of computing, this advantage has lost its appeal for small and moderate-sized data. But it still matters with very big data.

*α* and *β* denote the coefficients of linear regression in the abstract. In a particular dataset, the calculated values are denoted by putting a hat on top of the Greek letters of the parameters, such as *α*ˆ and ˆ*β*. These calculated values *α*ˆ and ˆ*β* are called **estimates** of the coefficients *α* and *β*. This distinction becomes important when we want to generalize the patterns uncovered in a particular dataset to other situations, a question we shall address in Chapter 9. The formulae are called **estimators** as they give the estimates once data is plugged into them.

The slope coefficient is calculated by first calculating the covariance of the dependent variable and the explanatory variable in the data and then dividing that by the variance of the explanatory variable in the data. The slope coefficient formula is

$$\hat{\beta} = \frac{Cov[x, y]}{Var[x]} = \frac{\frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})(y_i - \bar{y})}{\frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})^2}$$

∑*n* One way to understand the slope coefficient formula is to view it as a normalized version of the covariance between *x* and *y*. Recall from Chapter 4 that the covariance measures the degree of association between the two variables, but it returns values that are hard to interpret. The slope measures the covariance relative to the variation in *x*. That is why the slope can be interpreted as differences in average *y* corresponding to differences in *x*.

The intercept is calculated after the slope is calculated. It is average *y* minus average *x* multiplied by the estimated slope ˆ*β*:

$$\hat{a} = \bar{y} - \hat{\beta} \bar{x} \quad (7.9)$$

The formula of the intercept reveals that the regression line always goes through the point of average *x* and average *y*. To see that formally, just rearrange the formula to get ¯*y* = *α*ˆ+ˆ*β*¯*x*. In linear regressions, the expected value of *y* for average *x* is indeed average *y*.

The derivation of the formulae is called **ordinary least squares** and is abbreviated as **OLS**. In Under the Hood section 7.U1, we present the derivation in detail. The idea underlying OLS is to find the values of the intercept and slope parameters that make the regression line fit the scatterplot best.

Data analysts sometimes use the name OLS for the linear regression with coefficients estimated by ordinary least squares. The frequent usage of this name reflects the fact that the simple linear regression is a line fitted on the scatterplot, and OLS finds the best fit.

Figure 7.4 shows the idea: it is a scatterplot with the best-fitting linear regression found by OLS. The figure is based on artificial data with two variables, *x* and *y*, that we created for illustration purposes. Besides the best-fitting OLS regression line it shows a vertical dashed line at the average value of *x* and a horizontal dashed line at the average value of *y*. The regression line goes through the point of average *x* and average *y*.

![](_page_11_Figure_4.jpeg)

**Figure 7.4** Scatterplot and best-fitting linear regression found by OLS

**Note:** Artificial data with 100 observations. Dashed lines at average *x* and average *y*.

Mathematically, the OLS method finds the values of the coefficients of the linear regression that minimize the sum of squares of the difference between actual *y* values and their values implied by the regression, *α*ˆ + ˆ*βx*. In the next section we'll discuss these differences: they are called regression residuals.

$$\min_{\alpha, \beta} \sum_{i=1}^n (y_i - \alpha - \beta x_i)^2 \quad (7.10)$$

For this minimization problem, we can use calculus to give *α*ˆ and ˆ*β*, the values for *α* and *β* that give the minimum. Under the Hood section 7.U1 gives the details.

### **Review Box 7.5 The OLS coefficients of simple linear regression**

$$y^E = \alpha + \beta x$$

- *y <sup>E</sup>* = *α* + *βx*
- *•* The formula for *<sup>β</sup>*, the slope: <sup>ˆ</sup>*<sup>β</sup>* <sup>=</sup> *Cov*[*x, y*] *Var*[*x*] = 1 *n* ∑*n i*=1 (*x<sup>i</sup> −* ¯*x*)(*y<sup>i</sup> −* ¯*y*) 1 *n* ∑*n i*=1 (*x<sup>i</sup> −* ¯*x*)
- *•* The formula for *<sup>α</sup>*, the intercept: *<sup>α</sup>*<sup>ˆ</sup> <sup>=</sup> ¯*<sup>y</sup> −* <sup>ˆ</sup>*β*¯*<sup>x</sup>*

- • The formula for 
  $$\beta$$
  , the slope:  $\hat{\beta} = \frac{Cov[x, y]}{Var[x]} = \frac{\frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})(y_i - \bar{y})}{\frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})^2}$

- *•* The calculated values are called estimates.
- *•* The formulae used for calculating the values are called estimators.
- *•* The method to calculate the estimates is called OLS (for ordinary least squares).
- *•* The estimates, and estimators, are also called OLS estimates or OLS estimators. Sometimes linear regression with OLS estimation is simply called OLS, too.
- *•* The linear regression is the best-fitting line through the scatterplot when its coefficients are estimated with OLS.

## **7.A2 CASE STUDY – Finding a Good Deal among Hotels with Simple Regression**

#### *Linear regression*

The linear regression of hotel prices (in dollars) on distance (in miles) produces an intercept of 133

and a slope of *−*14. Figure 7.5 shows the regression line together with the scatterplot. The intercept is 133, suggesting that the average price of hotels right in the city center is 133 US dollars. Note that there is no such hotel right in the city center because that is the middle of a square containing a church: the hotel closest to the city center is a few steps away from it.

The slope of the linear regression is *−*14. Hotels that are 1 mile further away from the city center are, on average, 14 US dollars cheaper in our data.

![](_page_12_Figure_8.jpeg)

**Figure 7.5** Hotel price by distance to the city center: linear regression and scatterplot

**Source:** hotels-vienna dataset. Vienna, November 2017, weekday. N=207.

Simple regressions fit a straight line. Therefore, by design, our simple regression cannot reproduce the convex nonlinear pattern suggested by the non-parametric regressions, i.e., that the same difference in distance is associated with larger price differences closer to the city center.

We can assess how good the linear regression is in approximating the nonlinear relationship between average price and distance we uncovered earlier. The slope of the linear regression is *−*14; if it gave a perfect approximation to the average slope, it would be close to the average of the many slopes calculated in a non-parametric regression with many distance bins. Take our non-parametric regression with four non-overlapping bins in distance, shown earlier in Figure 7.2a.

The distance of the midpoints of the first and second bins is 1 mile, the distance between the midpoints of the second and the third bin is 1 mile again, and for the third and fourth bins it's 2.5 miles. The corresponding slopes are between the consecutive values: 99 – 133 = *−* 34, 98 – 99 = *−*1, and 84 – 98 = *−*14. Let's divide these by the distance between midpoints: 1, 1, and 2.5, and get *−*34, *−*1, and *−*6 (rounded). Their unweighted average is *−*14. But that's not really the right way of calculating the average, as the different bins have different numbers of hotels. A weighted average of the differences is *−*20.

This average slope of *−*20 that we have calculated from the four-point bin scatter is one approximation of the average slope of the *f*(*x*) function. The slope of the linear regression, *−*14 (coincidentally the same as the unweighted average), is another approximation. These two numbers are different but not very different.

## **7.8 Predicted Dependent Variable and Regression Residual**

The **predicted value** of the dependent variable is our best guess for its average value if we know the value of the explanatory variable. The predicted value can be calculated from the regression: it is the calculated value of *y E* using *f*(*x*) for a particular value of *x*. As the name suggests, the primary use of the predicted value is in predictive analysis.

The predicted value of dependent variable *y* for observation *i* is denoted as *y*ˆ*i*. The predicted value is straightforward to compute in a linear regression: *y*ˆ*<sup>i</sup>* for observation *i*, making use of a simple linear regression, is calculated by plugging in the value of the explanatory variable (*xi*) and the estimated values of the coefficients to get

$$\hat{y}_i = \hat{\alpha} + \hat{\beta}x_i \quad (7.11)$$

Predicted dependent variables exist in non-parametric regressions, too. They cannot be computed by plugging in values into a formula as there is no formula for non-parametric regressions. Instead, the result of a non-parametric regression is the complete list of predicted values of the dependent variable for each value of the explanatory variable in the data.

The **residual** is another important measure that we can compute from a regression. It is the difference between the actual value of the dependent variable for an observation and its predicted value:

$$e_i = y_i - \hat{y}_i. \quad (7.12)$$

The concept of the residual is general for all regressions, not only linear regression. The residual is always the difference between the actual dependent variable and the value implied by the regression: *<sup>y</sup><sup>i</sup> −* <sup>ˆ</sup>*yi*. The residual may be important in its own right. Indeed, we may be interested in identifying observations that are special in that they have a dependent variable that is much higher or much lower than "it should be" as predicted by the regression. That is in fact the case in our case study, as we'll explain below.

The scatterplot with the regression line helps visualizing both concepts. The predicted values of the dependent variable are the points of the regression line itself. The residual for a particular observation is a difference of two *y* values: the value of *y* for the observation (the *y* value of the scatterplot point) minus its predicted value ˆ*y* (the *y* value of the regression line for the corresponding *x* value). Thus, the residual is the vertical distance between the scatterplot point and the regression line. For points above the regression line the residual is positive. For points below the regression line the residual is negative. For points right on the regression line the residual is zero.

It turns out that the residuals sum to zero if a linear regression is fitted by OLS. As their sum is zero, the average of the residuals is zero, too. A related fact is that the predicted average is equal to the actual average of the left-hand-side variable: average ˆ*y* equals average *y*. These are all consequences of the way OLS calculates coefficients *α*ˆ and ˆ*β*. The derivations are included in Under the Hood section 7.U1.

With estimated *α*ˆ and ˆ*β*, the predicted value of *y* can be computed for any value of *x*. This is possible for any *x* value: not only those that correspond to an observation in our data but other values for *x*, too.

Computing the predicted value of the dependent variable for non-existing values of the explanatory variable in-between existing values in the data is **interpolation**. Computing it for values of the explanatory variable that are outside its range (below the smallest existing value in the data or above the largest existing value) is called **extrapolation**. Usually, interpolation is viewed as a relatively benign exercise. Extrapolation, on the other hand, is often viewed as adventurous. It works fine if the patterns are similar outside the range but not otherwise. However, this is an assumption that we cannot check using the existing data. Hence, we suggest caution with extrapolation.

In contrast with predicted *y* values, residuals can be computed for existing observations only. That's because a residual is the difference between the actual value of *y* for an observation and its predicted value. While we can have predicted values for any *x*, actual *y* values are only available for the observations in our data.

### **Review Box 7.6 Predicted dependent variable and residual in simple linear regression**

- *•* The predicted value of the dependent variable for observation *<sup>i</sup>* is *<sup>y</sup>*ˆ*<sup>i</sup>* <sup>=</sup> *<sup>α</sup>*<sup>ˆ</sup> <sup>+</sup> <sup>ˆ</sup>*βxi*, where *<sup>α</sup>*<sup>ˆ</sup> and <sup>ˆ</sup>*<sup>β</sup>* are the OLS estimates for the coefficients of the linear regression *y <sup>E</sup>* = *α* + *βx*.
- *•* The residual for observation *<sup>i</sup>* is *<sup>e</sup><sup>i</sup>* <sup>=</sup> *<sup>y</sup><sup>i</sup> − <sup>y</sup>*ˆ*i*.
- *•* Predicted values (ˆ*y*) can be computed for any *<sup>x</sup>* value even if it's not in the data:
  - *◦* interpolation means predicting <sup>ˆ</sup>*<sup>y</sup>* for *<sup>x</sup>* not in the data but in-between *<sup>x</sup>* values in the data;
  - *◦* extrapolation means predicting <sup>ˆ</sup>*<sup>y</sup>* for *<sup>x</sup>* not in the data and outside the range of *<sup>x</sup>* in the data.
- *•* Residuals can only be computed for observations in the data.

## **7.A3 CASE STUDY – Finding a Good Deal among Hotels with Simple Regression**

#### *Predicted price and regression residual*

Figure 7.6a illustrates the predicted values and residuals of the linear regression of hotel prices as the dependent variable and distance to the city center as the explanatory variable. It is an exact replica of Figure 7.5 with added notes. The regression line shows the predicted values. The vertical distance of each point in the scatterplot from the regression line is the residual corresponding to that observation.

![](_page_15_Figure_2.jpeg)

**Figure 7.6** Hotel price by distance to the city center: linear regression and residuals

**Source:** hotels-vienna dataset. Vienna, November 2017, weekday. N=207.

Figure 7.6b shows the distribution of the residuals. The distribution has mean zero, but it is skewed with a longer right-hand tail. There are more hotels with a negative residual, but those residuals tend to be smaller than the positive residuals.

![](_page_15_Figure_6.jpeg)

**Figure 7.7** Underpriced hotels

**Note:** Scatterplot, regression line, and hotels with the five lowest values of the residual. Underpriced hotels are below the regression line; overpriced hotels are above the regression line. **Source:** hotels-vienna dataset. Vienna, November 2017, weekday. N=207.

The residuals help find an answer to the question of the case study: how to find a good deal. Candidates for a good deal are hotels that are underpriced relative to their location. These are hotels that come with a lower price than is expected for their location. Regression residuals show the difference of actual price from what's expected based on the regression. The most underpriced hotels are the ones with the lowest, most negative residuals, as shown in Figure 7.7.

Table 7.1 shows a list of the hotels with the five lowest values of the residual.

| Table No. | 7.1 Most Hotel_id | underpriced Distance | hotels Price | Predicted | price Residual |
|-----------|-------------------|----------------------|--------------|-----------|----------------|
| 1         | 22080             | 1.1                  | 54           | 116.17    | − 62.17        |
| 2         | 21912             | 1.1                  | 60           | 116.17    | − 56.17        |
| 3         | 22152             | 1                    | 63           | 117.61    | − 54.61        |
| 4         | 22408             | 1.4                  | 58           | 111.85    | − 53.85        |
| 5         | 22090             | 0.9                  | 68           | 119.05    | − 51.05        |

**Note:** List of the five hotels with the largest negative residual from the

linear regression of hotel price on distance.

**Source:** hotels-vienna dataset. Vienna, November 2017, weekday. N=207.

If we thought that the simple linear regression we estimated gave good prediction and good residuals, we would be done. Then this list would offer five good candidates for the couple to consider and investigate more carefully to choose a hotel that is underpriced for its location.

Unfortunately, this simple linear regression may not produce the best possible predictions and residuals. Indeed, it's a little suspicious that this particular list includes hotels that are all around 1 mile from the center. The reason can be seen in Figure 7.6: there is a bunching of large negativeresidual observations around 1 mile. But that appears to be a consequence of fitting a line on a nonlinear pattern.

The regression line does not capture the nonlinear pattern suggested by the non-parametric regressions and, indeed, by the scatterplot (steeper slope at shorter distances). In Chapters 8 and 10 we shall further develop this study to get a better list, using residuals from regressions that accommodate the nonlinear pattern and that add other features of hotels besides their distance to the city center.

Finally, let us discuss the data visualization aspect of the graph in Figure 7.7. In particular, let's discuss the visual layers we introduced in Chapter 3, Section 3.5: graph type, encoding, scaffolding, and annotation.

In the graph, we used a plain scatterplot as the number of observations is not very large, and we had several information encoded. First, it is a scatterplot, so each observation is denoted by a dot. Second, the five most underpriced hotels are denoted with a different color. Third, a regression line is shown, drawn with a different color.

For scaffolding: as *x* and *y* are quantitative, we used grid lines, as they help read off approximate values. We have prices and distance values along both axes.

Finally, regarding annotations, we used a different color and added an arrow and a textbox to draw attention to the five dots depicting best deals.

## **7.9 Goodness of Fit, R-Squared**

An important property of regression is how well it fits the data, called **goodness of fit**. One result of an estimated regression are the predicted values of *y* for all values of *x* in the data. The **fit of a regression** captures how these predicted values compare to the actual values.

The most commonly used measure of the fit of a regression is the **R-squared** (*R* 2 ). R-squared captures how close the predicted *y* values are to the actual values. It does so by measuring how much of the variation in *y* is captured by the regression, and how much is left for residual variation. R-squared may be defined as how much of the overall variation in *y* is captured by variation predicted by the regression, that is, the variation in ˆ*y*. Another way of looking at the same thing considers how much is there that is not residual variation. In formulae:

$$R^2 = \frac{Var[\hat{y}]}{Var[y]} = 1 - \frac{Var[e]}{Var[y]} \quad (7.13)$$

where *Var*[*y*] = <sup>1</sup> *n* ∑*n i*=1 (*y<sup>i</sup> −*¯*y*) , *Var*[ˆ*y*] = *n* ∑*n i*=1 (*y*ˆ*<sup>i</sup> −*¯*y*) , and *Var*[*e*] = <sup>1</sup> *n* ∑*n i*=1 (*ei*) 2 . Note that ¯ˆ*y* = ¯*y*, and ¯*e* = 0.

This is based on the decomposition of the overall variation in the dependent variable into variation in predicted values (variation "explained by the regression") and the remaining, residual variation (variation "not explained by the regression"):

$$Var[y] = Var[\hat{y}] + Var[e] \quad (7.14)$$

R-squared (or *R* 2 ) can be defined for both parametric and non-parametric regressions. Any kind of regression produces predicted ˆ*y* values, and all we need to compute *R* 2 is its variance compared to the variance of *y*.

The value of R-squared is always between zero and one. R-squared is one if the regression fits the data perfectly. In this case each and every data point is equal to its predicted value from regression, and all residuals are zero. In a linear regression it means that all data points lie exactly on the regression line. The other polar case is an R-squared of zero. In this case all of the predicted ˆ*y* values are equal to the overall average value ¯*y* in the data regardless of the value of the explanatory variable *x*. This corresponds to a slope of zero: the regression line is completely flat.

The fit of a regression depends on two factors: (1) how well the particular version of the regression captures the actual function *f* in *y <sup>E</sup>* = *f*(*x*), and (2) how far actual values of *y* are spread around what would be predicted using the actual function *f*. The decisions of the analyst can affect the first: for example, a non-parametric regression almost always gives a better fit than a linear regression. The second factor is beyond the control of the analyst and is determined by the nature of the data. In some data actual *y* values are close to some *f*(*x*); in other data they are widely spread around it. In the second case, even the best-fitting regressions may achieve low R-squared.

When our goal is prediction, R-squared may help in choosing between different versions of regression for the same data. Besides giving information on the fit of a particular regression R-squared is used to compare alternative regressions that use different *x* variables to predict the same *y* variable. Comparing two regressions, the one with a higher R-squared does a better job at predicting *y* in the data.

### **Review Box 7.7 The fit of a regression**

- *•* The fit of a regression captures how close the predicted *<sup>y</sup>* values are to the actual values.
- *•* R-squared is a measure of fit of a regression.
- *•* R-squared measures the fit by calculating how much of the variation in *<sup>y</sup>* is captured by the regression, and how much is left for residual variation: *R* <sup>2</sup> = *Var*[ˆ*y*] *Var*[*y*] <sup>=</sup> <sup>1</sup> *− Var*[*e*] *Var*[*y*]
- *•* R-squared is based on the fact that *Var*[*y*] = *Var*[ˆ*y*] + *Var*[*e*].

### **7.10 Correlation and Linear Regression**

Linear regression is closely related to correlation. As we introduced in Chapter 4, the correlation coefficient measures the degree of association between two variables. It is a normalized version of the covariance, dividing it by the standard deviations of the two variables: *Corr*[*x, y*] = *Cov*[*y,x*] *Std*[*y*]*Std*[*x*] . The correlation coefficient is between *−*<sup>1</sup> and <sup>+</sup>1, and the measure is symmetric in that *<sup>x</sup>* and *<sup>y</sup>* are interchangeable.

The OLS formula for the slope estimate of the linear regression *y <sup>E</sup>* = *α* + *βx* is also a normalized version of the covariance, only here it is divided by the variance of the *x* variable: ˆ*β* = *Cov*[*y,x*] *Var*[*x*] . In contrast with the correlation coefficient, its values can be anything, and *y* and *x* are not interchangeable.

Despite their differences, the covariance, the correlation coefficient, and the slope of a linear regression capture similar information: the degree of association between the two variables. Formally, we can express the correlation coefficient in terms of the slope coefficient and vice versa (recall that *Var*[*x*] = (*Std*[*x*])<sup>2</sup> ):

$$\hat{\beta} = Corr[x, y] \frac{Std[y]}{Std[x]} \quad \text{or} \quad Corr[x, y] = \hat{\beta} \frac{Std[x]}{Std[y]} \quad (7.15)$$

As a side note, let's consider yet one more way to normalize the covariance: dividing it by the variance of *y* not *x*. Actually, that would be the OLS estimator for the slope coefficient of the **reverse regression**: switching the role of *y* and *x* in the linear regression. Using different Greek letters to avoid confusion, the reverse regression formula is

$$x^E = \gamma + \delta y \quad (7.16)$$

The OLS estimator for the slope coefficient here is ˆ*δ* = *Cov*[*y,x*] *Var*[*y*] . Again, this captures very similar information to the covariance, the correlation coefficient, and the OLS estimator of the slope of the original linear regression, ˆ*β*. The OLS slopes of the original regression and the reverse regression are related as ˆ*β* = ˆ*δ Var*[*y*] *Var*[*x*] . The two are different unless *Var*[*x*] = *Var*[*y*], but they always have the same sign, and both are larger in magnitude the larger the covariance.

It also turns out that R-squared of the simple linear regression is the square of the correlation coefficient. So the R-squared is yet another measure of the association between the two variables. This is harder to see right away, but it comes from the fact that the numerator of R-squared, *Var*[ˆ*y*], can be written out as *Var*[*α*ˆ + ˆ*βx*] = ˆ*β Var*[*x*], and thus *R* <sup>2</sup> = ˆ*β Var*[*x*]*/Var*[*y*] = ( ˆ*βStd*[*x*]*/Std*[*y*])<sup>2</sup> .

#### **Review Box 7.8 Correlation and linear regression**

Consider the OLS estimators for the coefficients of the linear regression *y <sup>E</sup>* = *α* + *βx*.

- *•* The slope of a simple linear regression and the correlation coefficient are closely related as

$$\hat{\beta} = Corr[x, y] \frac{Std[y]}{Std[x]} \text{ or } Corr[x, y] = \hat{\beta} \frac{Std[x]}{Std[y]}$$

- *•* The R-squared is the square of the correlation coefficient:

$$R^2 = (Corr[x, y])^2$$

## **7.11 Regression Analysis, Regression toward the Mean, Mean Reversion**

The relationship between the slope coefficient of the simple linear regression and the correlation coefficient helps explain the somewhat strange name for the method itself: regression. The concept of the linear regression, and its name, originated with Francis Galton in the second half of the nineteenth century. Galton analyzed the association between the height of parents (*x*) and the height of their children (*y*) and estimated the regression line using this data. He found a slope coefficient that was less than one. We now understand why: the standard deviation of *y* and *x* were the same in his data, and thus the regression coefficient was also the correlation coefficient (that name was invented somewhat later), which is naturally between *−*<sup>1</sup> and <sup>1</sup>.

From this Galton concluded that height exhibits a **regression toward the mean**: parents with height away from the mean tend to have children who also have height away from the mean but less so. This substantive conclusion about a particular phenomenon then stuck to the name of the method of linear regression, and, more generally, regression analysis. To separate the method from the substantive phenomenon, we use the term **mean reversion** instead of the term regression toward the mean to describe the substantive phenomenon: events further away from the mean tend to be followed by events closer to the mean. We reserve the name regression to the method of regression analysis.

### **7.12 Regression and Causation**

Correlation does not imply causation – a warning we can find in every introduction to statistics. The slope of a simple regression describes the same association as correlation, so this message is equivalent to saying that the slope of a simple regression does not imply causation. By that we mean that, in general, the slope coefficient of a linear regression does not show the effect of the explanatory variable on the dependent variable.

**Causality** is a concept that is not that easy to define. One intuitive approach postulates that *x* causes *y* if we could expect *y* to change if we were to change *x*. We shall define the cause and effect relationship in a more systematic way in Chapter 19.

Regression does not imply causation because, in general, we cannot infer a cause and effect relationship from differences we see in data. Regression is a method of comparison: it compares observations that are different in *x* and shows corresponding average differences in *y*. It is a way to find patterns of association by comparisons. The fact that we can't, in general, infer causation from regression analysis is not the fault of the method. It is a consequence of the nature of the data. In particular, whether we can or cannot infer causation depends on the source of variation in the righthand-side variable, a concept we introduced in Chapter 4, Section 4.2 and we'll discuss in more detail in Chapter 19.

Regression analysis cannot in general uncover the effect of *x* on *y* in observational data because there variation in *x* is not controlled. In observational data we compare observations that may be different in terms of *x* for many reasons. As a result, the data does not necessarily inform us of what would happen to *y* if we were to change *x*. For example, using observational data to uncover the effect of advertising on sales, we may regress sales on the amount of advertising and see a strong positive coefficient. But that may not show an effect at all. For example, both advertising and sales may be above average in the holiday season. That in itself would lead to a positive slope coefficient without any effect of advertising.

In contrast, the same regression analysis can uncover the effect of *x* on *y* in experimental data where variation in *x* is controlled. In well-designed experiments (to be discussed in Chapter 20), an experimenter induces controlled variation in *x*: they manipulate the value of *x* in a way that rules out the influence of other effects and observe differences in the expected value of *y* as a result. For example, a firm may consciously experiment by allocating varying resources to advertising, in a random fashion, and keep track of sales. A regression of sales on the amount of advertising can uncover the effect of advertising here.

This is why proper interpretation of the slope of a regression is important. Comparing observations that are different in *x* and seeing the extent to which *y* differs among them on average is what regression analysis does. The proper interpretation of the slope is necessary whether the data is observational or comes from a controlled experiment. A positive slope in a regression of sales on advertising means that sales tend to be higher when advertising time is higher. This interpretation is true both in observational and experimental data. It may or may not imply that we have learned how we could expect *y* to change if we were to change *x*.

Instead of saying that the correlation, or regression, does not imply causation, we should rather say that we should not infer cause and effect from comparisons, especially when the data is observational. That's not as catchy and short. But it has the advantage of being both true and useful.

In any case, when the slope of the *y <sup>E</sup>* <sup>=</sup> *<sup>α</sup>* <sup>+</sup> *βx* regression is not zero in our data (*<sup>β</sup> ̸*<sup>=</sup> <sup>0</sup>) and the linear regression captures the *y*–*x* association reasonably well, one of three things – which are not mutually exclusive – may be true:

- 1. *x* causes *y*. If this is the single one thing behind the slope, it means that we can expect *y* to increase by *β* units if we were to increase *x* by one unit.
- 2. *y* causes *x*. If this is the single one thing behind the slope, it means that we can expect *x* to increase if we were to increase *y*.
- 3. A third variable causes both *x* and *y* (or many such variables do). If this is the single one thing behind the slope it means that we cannot expect *y* to increase if we were to increase *x*.

## **7.A4 CASE STUDY – Finding a Good Deal among Hotels with Simple Regression**

#### *Fit and causation*

In our example of linear regression of hotel prices on their distance to the city center, the R-squared of the regression is 0.16 = 16%. This means that of the overall variation in hotel prices, 16% is explained by the linear regression with distance to the city center; the remaining 84% is left unexplained. 16% may not seem much, but it is actually a rather good fit for a cross-sectional regression with a single explanatory variable. In any case it is the fit of the best-fitting line.

In our case study, the slope of the linear regression in question tells us that hotels that are one mile further away from the city center are, on average, 14 US dollars cheaper. The model fits the data decently. Does that mean that a longer distance causes hotels to be cheaper by that amount? Maybe. Our calculations are certainly consistent with such an interpretation. But this is observational data so our result does not imply causality. It is consistent with other interpretations, too.

If we think about it, a causal relationship is not that simple here. One way to think about causality is that it would imply that we would see the price of a hotel decrease by 14 US dollars if we could somehow move that hotel one mile further away from the city center. That's clearly impossible. Perhaps a better way to think about causality is what would happen if we built a very similar hotel one mile further away. How does this effect compare to what we actually do when we calculate the slope coefficient in our regression in our data?

The regression slope coefficient estimate is based on comparing many different hotels that are in different locations. However, these hotels are likely to be different in other features as well. That's clearly not the same as building a very similar hotel one mile further away. The hotels in the data are not identical to each other, and those differences likely affect their price. As we shall see in subsequent chapters, what matters is whether location and differences in those other features are related to each other. In other words, whether hotels that are further away tend to be different from hotels closer to the city center. They may very well be. It may make sense to build higher quality hotels closer to the city center. And that would mean that hotels further away tend to have lower quality, which may explain all or part of the negative association our regression uncovered.

Regression does not imply cause and effect in this data. There may be a third variable, quality, that may explain the negative slope on distance. As we discussed above, this is not the fault of the method. It is a consequence of the nature of our data. It is observational data – a cross-section of different hotels. In Chapter 10 we'll learn how to incorporate variables that measure quality in the regression so we can compare hotels that are similar in quality – at least according to our measures. However, whatever statistical method we use, we are bound to compare the prices of different hotels in the end.

## **7.13 Main Takeaways**

Regression is a method to compare average *y* across observations with different values of *x*; it models the conditional mean *<sup>E</sup>*[*<sup>y</sup>|<sup>x</sup>*].

- *•* Non-parametric regressions (bin scatter, lowess) can visualize any form of *<sup>E</sup>*[*<sup>y</sup>|<sup>x</sup>*], but they don't produce a single interpretable number.
- *•* Linear regression is an approximation of *<sup>E</sup>*[*<sup>y</sup>|<sup>x</sup>*]*.*

- *•* In the linear regression *<sup>y</sup> <sup>E</sup>* = *α* + *βx*, *β* shows how much larger *y* is, on average, for observations with a one-unit larger *x*.
- *•* When *<sup>β</sup>* is not zero, one of three things (or any combination of them) may be true:
  - *◦ <sup>x</sup>* causes *<sup>y</sup>*
  - *◦ <sup>y</sup>* causes *<sup>x</sup>*
  - *◦* a third variable causes both *<sup>x</sup>* and *<sup>y</sup>*.

### **PRACTICE QUESTIONS**

- **1.** How can you calculate *y <sup>E</sup>* = *f*(*x*) in the data if *x* is a binary variable?
- **2.** What's lowess and what is it good for?
- **3.** How can you get the intercept and slope parameter of a linear regression by OLS? Write down the formulae and explain how in practice you get these numbers using the statistical software of your choice.
- **4.** How do you interpret the parameters of the linear regression *y <sup>E</sup>* = *α* + *βx* if *x* is a binary variable?
- **5.** Does it make sense to estimate a simple linear regression between *y* and *x* when the pattern of association between them is nonlinear? Why or why not?
- **6.** How is an R-squared computed and what does it show?
- **7.** What are the features of the residuals of a linear regression if *y <sup>E</sup>* = *f*(*x*) follows a nonlinear pattern? You may draw a graph, or simply use Figure 7.5.
- **8.** What's the relationship between the covariance, the correlation coefficient, and the slope coefficient of a simple linear regression? Do they measure the same thing?
- **9.** The R-squared of a simple linear regression *y <sup>E</sup>* = *α* + *βx* is 0.5. Interpret this number. What is the correlation coefficient between *x* and *y* (approximately)? What are your answers if the R-squared is 0.8? If the R-squared is 0.01?
- **10.** The estimated slope coefficient on *x* is positive in a simple linear regression. List the three kinds of causal relations that may be behind this coefficient estimate.
- **11.** The phrase "Correlation doesn't mean causation" is often stated. Argue why this statement should not be about the method to measure association but the kind of data it is applied to.
- **12.** The slope parameter of a simple linear regression *y <sup>E</sup>* = *α* + *βx* is +2. Interpret this number.
- **13.** The intercept parameter of a simple linear regression *y <sup>E</sup>* = *α* + *βx* is –2. Interpret this number.
- **14.** An analysis relates the age of used cars (in years) to their price (in USD), using data on a specific type of car. In a linear regression of the price on age, the slope parameter is –700. Interpret this number.
- **15.** An analysis relates the size of apartments (in square meters) to their price (in USD), using data from one city. In a linear regression of price on size, the slope parameter is +600. Interpret this number.

### **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the same hotels-vienna dataset that we used for the case study. Analyze the pattern of association between hotel price and average customer rating. First estimate a bin scatter with

two bins, then one with four bins, and then estimate a lowess regression. Visualize the results and summarize the most important findings from these non-parametric regressions. Then move on to estimate a simple linear regression and interpret its coefficients. [\*]

- **2.** Use the same hotels-vienna dataset that we used for the case study. Analyze the pattern of association between hotel price and stars. First estimate the non-parametric regression. Visualize its results and summarize the most important findings from this non-parametric regression. Then move on to estimate a simple linear regression as if stars were a quantitative variable and interpret its coefficients. [\*]
- **3.** Analyze the hotel price–distance to the center pattern for another city. Select a city from the large hotels-europe dataset. Keep hotels only, those with 3 to 4 stars, for a November 2017 weekday. Examine the distribution of the distance variable and drop observations if you think you should. First estimate a bin scatter with four bins and then a lowess regression. Visualize the results and summarize the most important findings from these non-parametric regressions. Then move on to estimate a simple linear regression and interpret its coefficients. Compare your results to what we found for Vienna. [\*\*]
- **4.** Collect data on used cars of a specific brand and type, and analyze price and age of the car. First estimate a bin scatter with two bins, then one with four bins, and then estimate a lowess regression. Visualize the results and summarize the most important findings from these non-parametric regressions. Then move on to estimate a simple linear regression and interpret its coefficients. Finally, use the results from the simple linear regression to list candidate cars for the best deal using the residuals of the linear regression. [\*\*]
- **5.** Analyze the pattern of association between how easy it is to do business in a country and how much income the country generates. Download data from the World Bank on GDP per capita in PPP (*y*) and the time required to start a business (*x*) for a recent year. Estimate a non-parametric regression, visualize its results, and summarize its main findings. Then estimate a simple linear regression and interpret its results. Do you think the results show the effect of the business-friendliness of a country on how much income it generates? [\*\*]

## **REFERENCES AND FURTHER READING**

There are many econometric textbooks that discuss regression analysis, typically with more technical detail than us. Of them, we especially recommend Cameron & Trivedi (2005), Hansen (2019), Stock & Watson (2015), and Wooldridge (2001, 2012).

On non-parametric regression, see Takezawa (2006).

On the early history of regression analysis, two interesting books are Stigler (1986) and Stigler (2016).

### **7.U1 UNDER THE HOOD: DERIVATION OF THE OLS FORMULAE FOR THE INTERCEPT AND SLOPE COEFFICIENTS**

In this subsection, we'll derive the formulae of the intercept and slope coefficients using ordinary least squares (OLS).

The goal is to find values for *α* and *β* that minimize the sum of squared deviations from the regression line:

$$\min_{\alpha, \beta} \sum_{i=1}^n (y_i - \alpha - \beta x_i)^2 \quad (7.17)$$

The values for *α* and *β* that minimize this formula are *α*ˆ and ˆ*β*. For them to minimize the formula, they need to satisfy the first-order conditions: the first derivatives should be zero. (That's a necessary condition; we'll check second-order conditions later.)

Let's start with the first-order condition with respect to *α*:

$$\frac{\partial}{\partial a} \sum_{i=1}^n (y_i - \hat{a} - \hat{\beta} x_i)^2 = \sum_{i=1}^n \left[ 2(y_i - \hat{a} - \hat{\beta} x_i)(-1) \right] = 0$$

Divide by two and then by *−*<sup>1</sup> and expand to get

$$\sum_{i=1}^n (y_i - \hat{a} - \hat{\beta} x_i) = 0$$

Collect terms, realizing that both *α*ˆ and ˆ*β* are the same for all *i* so we can move them outside the sum:

$$\sum_{i=1}^n y_i - \hat{a} \sum_{i=1}^n 1 - \hat{\beta} \sum_{i=1}^n x_i = 0$$

Now multiply both sides of the equation by <sup>1</sup> *n* (and realize that ∑*<sup>n</sup> i*=1 1 = *n*):

$$\frac{1}{n} \sum_{i=1}^n y_i - \hat{\alpha} \frac{1}{n} n - \hat{\beta} \frac{1}{n} \sum_{i=1}^n x_i = 0$$

Realize that these are averages for *y* and *x*:

$$\bar{y} - \hat{a} - \hat{\beta} \bar{x} = 0$$

Finally, rearrange this to get the OLS formula for *α*ˆ:

$$\hat{a} = \bar{y} - \hat{\beta} \bar{x}$$

Now consider the first-order condition for *β*:

$$\frac{\partial}{\partial \beta} \sum_{i=1}^n (y_i - \hat{\alpha} - \hat{\beta}x_i)^2 = \sum_{i=1}^n \left[ 2(y_i - \hat{\alpha} - \hat{\beta}x_i)(-x_i) \right] = 0$$

Divide by two and expand to get

$$\sum_{i=1}^n (-y_i x_i + \hat{a} x_i + \hat{\beta} x_i^2) = 0$$

Now substitute in *<sup>α</sup>*<sup>ˆ</sup> <sup>=</sup> ¯*<sup>y</sup> −* <sup>ˆ</sup>*β*¯*x*:

$$\sum_{i=1}^n (-y_i x_i + (\bar{y} - \hat{\beta} \bar{x}) x_i + \hat{\beta} x_i^2) = 0$$

Collect terms:

$$\sum_{i=1}^n (-y_i x_i) + \sum_{i=1}^n (\bar{y} x_i) + \sum_{i=1}^n (-\hat{\beta} x x_i) + \sum_{i=1}^n (\hat{\beta} \hat{x}_i^2) = 0$$

Realize that ¯*y*, ¯*x*, and ˆ*β* are the same for all *i* and can be moved outside of the respective sums:

$$\sum_{i=1}^n (-y_i x_i) + \bar{y} \sum_{i=1}^n (x_i) + \hat{\beta} \bar{x} \sum_{i=1}^n (-x_i) + \hat{\beta} \sum_{i=1}^n (x_i^2) = 0$$

Multiply by <sup>1</sup> *n* :

$$\frac{1}{n} \sum_{i=1}^n (-y_i x_i) + \bar{y} \frac{1}{n} \sum_{i=1}^n (x_i) + \hat{\beta} \bar{x} \frac{1}{n} \sum_{i=1}^n (-x_i) + \hat{\beta} \frac{1}{n} \sum_{i=1}^n (x_i^2) = 0$$

Now realize that what is left in the second and third term is average *x*. So:

$$\frac{1}{n} \sum_{i=1}^n (-y_i x_i) + \bar{y} \bar{x} - \hat{\beta} \hat{x}^2 + \hat{\beta} \frac{1}{n} \sum_{i=1}^n (x_i^2) = 0$$

Now let's put back those averages into the sums:

$$- \frac{1}{n} \sum_{i=1}^n (y_i x_i - \bar{y} \bar{x}) + \hat{\beta} \frac{1}{n} \sum_{i=1}^n (x_i^2 - \bar{x}^2) = 0$$

And now the hard part. We can verify that

$$\frac{1}{n} \sum_{i=1}^n (y_i x_i - \bar{y} \bar{x}) = \frac{1}{n} \sum_{i=1}^n (y_i - \bar{y})(x_i - \bar{x})$$

and

$$\frac{1}{n} \sum_{i=1}^n (x_i^2 - \bar{x}^2) = \frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})^2$$

Applying these we get that

$$- \frac{1}{n} \sum_{i=1}^n (y_i - \bar{y})(x_i - \bar{x}) + \hat{\beta} \frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})^2 = 0$$

So that

$$\hat{\beta} \frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})^2 = \frac{1}{n} \sum_{i=1}^n (y_i - \bar{y})(x_i - \bar{x})$$

Which gives us the OLS formula for ˆ*β*:

$$\hat{\beta} = \frac{\frac{1}{n} \sum_{i=1}^n (y_i - \bar{y}_i) (x_i - \bar{x}_i)}{\frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})^2}$$

The first-order conditions are necessary conditions but not sufficient in themselves. In principle, they may identify a maximum as well as a minimum (or an inflection point). To verify that these indeed give a minimum, let's look at the second-order conditions. For a minimum, a sufficient condition is to have the matrix of the second-order conditions to be positive definite (its determinant should be positive). There are four second-order conditions: differentiating twice by *α*, differentiating twice by *β*, and differentiating once by *α* and once by *β* – this third one takes care of the remaining two conditions, because by symmetry it is the same as differentiating in the other order.

The second derivatives are

$$\begin{aligned}\frac{\partial^2}{\partial \mathbf{a}^2} \sum_{i=1}^n (y_i - \hat{\mathbf{a}} - \hat{\mathbf{\beta}} x_i)^2 &= \frac{\partial}{\partial \mathbf{a}} \sum_{i=1}^n \left[ 2(y_i - \hat{\mathbf{a}} - \hat{\mathbf{\beta}} x_i)(-1) \right] = 2 \\ \frac{\partial^2}{\partial \beta^2} \sum_{i=1}^n (y_i - \hat{\mathbf{a}} - \hat{\mathbf{\beta}} x_i)^2 &= \frac{\partial}{\partial \beta} \sum_{i=1}^n \left[ 2(y_i - \hat{\mathbf{a}} - \hat{\mathbf{\beta}} x_i)(-x_i) \right] = \sum_{i=1}^n 2x_i^2 \\ \frac{\partial^2}{\partial \mathbf{a} \partial \beta} \sum_{i=1}^n (y_i - \hat{\mathbf{a}} - \hat{\mathbf{\beta}} x_i)^2 &= \frac{\partial}{\partial \beta} \sum_{i=1}^n \left[ 2(y_i - \hat{\mathbf{a}} - \hat{\mathbf{\beta}} x_i)(-1) \right] = 2 \sum_{i=1}^n x_i = 2 \sum_{i=1}^n \bar{x}\end{aligned}$$

The determinant of the matrix of the second-order conditions is positive:

$$\det = 4 \sum_{i=1}^n x_i^2 - 4 \sum_{i=1}^n \bar{x} \sum_{i=1}^n \bar{x} = 4 \sum_{i=1}^n (x_i^2 - \bar{x}) = 4n Var[x] > 0$$

So *α*ˆ and ˆ*β* do indeed give minimum values.

### **7.U2 UNDER THE HOOD: MORE ON RESIDUALS AND PREDICTED VALUES WITH OLS**

In this subsection we show that with OLS, the sum and the average of the residuals are zero, and average predicted *y* equals average *y*.

Recall that the regression residual for observation *i* in the data is

$$y_i - \hat{a} - \hat{\beta}x_i$$

The sum of residuals is

$$\sum_{i=1}^n (y_i - \hat{a} - \hat{\beta}x_i)$$

Plug in the formula for the intercept *<sup>α</sup>*<sup>ˆ</sup> <sup>=</sup> ¯*<sup>y</sup> −* <sup>ˆ</sup>*β*¯*<sup>x</sup>* to get

$$\sum_{i=1}^n (y_i - (\bar{y} - \hat{\beta} \bar{x}) - \hat{\beta} x_i) = \sum_{i=1}^n (y_i - \bar{y} + \hat{\beta} \bar{x} - \hat{\beta} x_i)$$

Rewrite this by putting the sum in front of each term:

$$\sum_{i=1}^n y_i - \sum_{i=1}^n \bar{y} + \sum_{i=1}^n \hat{\beta} \bar{x} - \sum_{i=1}^n \hat{\beta} x_i$$

Realize that ∑*<sup>n</sup> i*=1 *<sup>y</sup><sup>i</sup>* <sup>=</sup> *<sup>n</sup>*¯*y*, also ∑*<sup>n</sup> i*=1 ¯*<sup>y</sup>* <sup>=</sup> *<sup>n</sup>*¯*y*, take <sup>ˆ</sup>*<sup>β</sup>* outside the sum, and use ∑*<sup>n</sup> i*=1 *x<sup>i</sup>* = *n*¯*x* and ∑*n i*=1 ¯*x* = *n*¯*x* to get

$$n\bar{y} - n\bar{y} + \hat{\beta} n\bar{x} - \hat{\beta} n\bar{x} = 0$$

So the sum of residuals is zero.

If the sum is zero then the average is zero, too: it's the sum divided by *n*.

Now let's show that, for a linear regression estimated by OLS, the average of the predicted dependent variable in the data is equal to the average of the dependent variable itself: ¯ˆ*y* = ¯*y*.

Let's start with the OLS predicted value for observation *i* :

$$\hat{y}_i = \hat{a} + \hat{\beta}x_i$$

Its average in the data is

$$\frac{1}{n} \sum_{i=1}^n \hat{y}_i = \frac{1}{n} \sum_{i=1}^n \hat{\alpha} + \frac{1}{n} \sum_{i=1}^n (\hat{\beta} x_i)$$

Plug in the formula for *<sup>α</sup>*<sup>ˆ</sup> <sup>=</sup> ¯*<sup>y</sup> −* <sup>ˆ</sup>*β*¯*x*:

$$\frac{1}{n} \sum_{i=1}^n (\bar{y} - \hat{\beta} \bar{x}) + \frac{1}{n} \sum_{i=1}^n (\hat{\beta} x_i)$$

Expand this and move ˆ*β* outside the sum:

$$\frac{1}{n} \sum_{i=1}^n \bar{y} - \hat{\beta} \frac{1}{n} \sum_{i=1}^n \bar{x} + \hat{\beta} \frac{1}{n} \sum_{i=1}^n x_i$$

Realize that 
$$\frac{1}{n} \sum_{i=1}^n \bar{y} = \bar{y}$$
 and  $\frac{1}{n} \sum_{i=1}^n \bar{x} = \bar{x}$  so that

$$\bar{y} - \hat{\beta}\bar{x} + \hat{\beta}\bar{x} = \bar{y}$$

So 
$$\bar{\hat{y}} = \bar{y}$$
.