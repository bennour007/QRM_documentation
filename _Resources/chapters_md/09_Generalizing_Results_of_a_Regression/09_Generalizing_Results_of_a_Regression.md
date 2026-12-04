# **9 Generalizing Results of a Regression**

**How to construct confidence intervals, prediction intervals, and tests in linear regression analysis to uncover general patterns represented by the data, and how to think about external validity**

### **Motivation**

You want to find out if the earnings of women and men tend to be different in your country in the occupation you are considering: market analysts. Analyzing data from a random sample of market analysts in the USA, you find that women earn less, by 11 percent on average. How much gender difference can you expect among all market analysts in the USA? In particular, is there a difference in the population, or is it just a chance event true in your data? And can you generalize these results to the future or to other countries?

Using the same data, you uncover that earnings tend to be higher for older market analysts than younger ones, but the association is not linear. In particular, the age differences are large and positive between older versus younger employees if both are below age 30; they are smaller but still positive if both are between 30 and 40; they are zero or slightly negative if comparing employees over age 40. How can you tell whether, and by how much, the nonlinear association you estimated in your sample generalizes to the population of all market analysts? How could you visualize the shape of the expected association in the population based on the shape you estimated in your data? And, can you generalize these results to learn what earnings trajectory you could expect in the future among market analysts?

Most often, we want to generalize the results of a regression from the data we are analyzing to a decision situation we care about. We introduced the relevant conceptual framework in Chapters 5 and 6 forsimplerstatistics. The same framework appliesto regression coefficients, and we can build on the methods we introduced there. In particular, we can use methods to quantify the uncertainty brought about by generalizing to the general pattern represented by the data (statistical inference), and we can have guidelines to assess whether the general pattern represented by the data is likely close to the general pattern behind the situation we care about (external validity).

We start by describing the two steps of generalization in the context of regression analysis: statistical inference and external validity. Then we turn to quantifying uncertainty brought about by generalizing to the general pattern represented by our data. We discuss how to estimate the standard errors and confidence intervals of the estimates of the regression coefficients, how to estimate prediction intervals, and how to test hypotheses about regression coefficients. We introduce ways to visualize the confidence interval and the prediction interval together with the regression line, and we introduce the standard way to present the results of regression analysis in tables.

The first, and main, case study in this chapter, **Estimating gender and age differences in earnings**, uncovers earnings differences by gender and age among people employed as market analysts, using standard survey data from the United States. Learning such differences may help young adults predict what kinds of differences in earnings they can expect. This case study uses the cps-earnings dataset. The second case study, **How stable is the hotel price–distance to center relationship?**, is a short illustration of potential issues with external validity. It uses the hotels-europe dataset to explore how the coefficients of the price–distance regression in one city for one day compare to the estimates on other days and in other cities.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* estimate standard errors of regression coefficients in an appropriate way;
- *•* construct and interpret confidence intervals of regression coefficients;
- *•* construct and interpret prediction intervals;
- *•* carry out and interpret tests of hypotheses about regression coefficients;
- *•* present results of regression analysis in standard and easily interpretable ways;
- *•* think about the external validity of a regression analysis.

# **9.1 Generalizing Linear Regression Coefficients**

With the help of a simple linear regression *y <sup>E</sup>* = *α* + *βx*, we can uncover ˆ*β*, the average difference of *y* corresponding to unit differences in *x* in the data. The regression coefficients calculated within the data allow for constructing predicted values. ˆ*y<sup>i</sup>* is our best guess for expected *y* for an observation *i* with value *x<sup>i</sup>* – based on the regression coefficients that characterize patterns in the data.

Sometimes all we care about are patterns, predicted values, or residuals in the data we have. An example is our case study of finding a good deal among hotels in the data. Most often, though, we are interested in patterns and predicted values in situations that are not contained in the data we can analyze. That's true for all other case studies in this textbook. There the question is whether and to what extent predictions and patterns uncovered in the data generalize to a situation we care about. This is the question of generalization that we covered in Chapter 5 earlier, applied to regression analysis.

As we argued there, answering this question is best broken down into two steps. One step is **statistical inference**: generalizing from the data to the population, or general pattern, it represents. Our best tool here is the confidence interval (Chapter 5, Section 5.4), but sometimes we carry out more formal hypothesis testing (Chapter 6). The other step is about **external validity**. We have to define the population, or general pattern, we are interested in and compare it to the population, or general pattern, that the data represents. If we conclude that external validity is high, the confidence interval is the end of the story. If external validity is not that high, then the confidence interval we estimated does not capture all uncertainty, and we may consider wider ranges – how much wider is hard to tell, unfortunately. If external validity is very low, we may not learn anything meaningful from our data for the situation we care about. It's perhaps best to see if our case is that bad early in the analysis so we don't do the entire analysis for nothing.

Applying these principles to the results of regression analysis is straightforward conceptually, but it involves some new techniques. Typically, there are two statistics we want to generalize from regression analysis: the slope coefficient *β* that summarizes the pattern of differences in average *y* corresponding to differences in *x* and the predicted value of ˆ*y* for specific values of *x*. Often, we want to test hypotheses about the coefficients. All of these questions are discussed in this chapter.

# **9.2 Statistical Inference: CI and SE of Regression Coefficients**

With a simple linear regression *y <sup>E</sup>* = *α* + *βx*, the estimate ˆ*β* shows the average difference in *y* corresponding to one unit difference in *x* in the data. The question of statistical inference is the true value of *β*. The **true value** means its value in the population, or general pattern, represented by the data. The **confidence interval of the regression coefficient** can answer that question with the caveats we discussed in Chapter 5, Section 5.5. The 95% CI of *β* can tell us where its true value is with 95% likelihood. Its 99% CI can tell us where its true value is with 99% likelihood. And so on, with confidence intervals for different percentage likelihood.

Estimating the 95% CI of the slope coefficient *β* of a linear regression is similar to estimating a 95% CI of any other statistic. We take the value of the statistic estimated from the data and measure twice its standard error around it. To be precise, the 95% CI value is 1.96. However, as all of this is an approximation, we prefer the round number 2. For the slope of the linear regression, the 95% CI is

$$CI(\hat{\beta})_{95\%} = [\hat{\beta} - 2SE(\hat{\beta}), \hat{\beta} + 2SE(\hat{\beta})] \quad (9.1)$$

As always, the CI is narrower the smaller the SE, in which case we also say that the estimate of the regression coefficient is **more precise**. A larger SE and thus a less precise estimate leads to a wider CI.

The standard error (SE) of the slope coefficient is conceptually the same as the SE of any statistic. It measures the spread of the values of the statistic across hypothetical repeated samples drawn from the same population, or general pattern, that our data represents – as discussed in detail in Chapter 5, Section 5.2. Just as with the standard error of an average, there are two ways to get the standard error of the slope of a linear regression: bootstrap and formula.

Recall that the bootstrap is an intuitive method to get standard errors. It generates samples that represent the same population, or general pattern, as our original data and have the same size, too. Each bootstrap sample is a random sample from the original data with replacement. After estimating the slope coefficient ˆ*β* in each sample, we can look at its distribution. The standard deviation of this distribution is the bootstrap estimate of the standard error (SE) of the slope coefficient. The simple bootstrap procedure we discussed in Chapter 5 works here as well.

There are various versions of the SE formula for the slope of the linear regression, and they are not equally good. Here we show what is called the **simple SE formula**. The simple SE formula assumes that variables are independent across observations, which is likely true in most cross-sectional data. However, the formula assumes something else, too, called homoskedasticity, which may not be a good assumption in many cases. We'll discuss this second assumption later. Thus, this formula is not correct in many applications. So the simple SE formula turns out to be not a good formula in general. We discuss it, nevertheless, because it is the simplest formula that contains the most important elements of other, more complicated SE formulae for a slope coefficient. The simple SE formula of the slope is

$$SE(\hat{\beta}) = \frac{Std[e]}{\sqrt{n}Std[x]} \quad (9.2)$$

The formula contains three elements:

- 1. *Std*[*e*], the standard deviation of the regression residual (*<sup>e</sup>* <sup>=</sup> *<sup>y</sup> − <sup>α</sup>*<sup>ˆ</sup> *−* <sup>ˆ</sup>*βx*);
- 2. *Std*[*x*], the standard deviation of the explanatory variable;
- 3. *√ n*, the square root of the number of observations in the data.

A smaller standard error translates into a narrower confidence interval, which pins down the true value of the slope coefficient with more precision. The simple SE formula shows that the SE is smaller, the smaller the standard deviation of the residual, the larger the standard deviation of the explanatory variable, and the more observations there are in the data. There is a corresponding formula for the intercept; see Under the Hood section 9.U1 for the details.

As we indicated, the simple SE formula is not correct in general. It relies on the assumption that the fit of the regression line is the same across the entire range of the *x* variable, an assumption called **homoskedasticity**. In general, though, the fit may differ at different values of *x*, in which case the spread of actual *y* around the regression line is different for different values of *x*, a phenomenon called **heteroskedasticity**.

There is a SE formula that is correct whether the situation is one of homoskedasticity or of heteroskedasticity. That is called the **robust SE formula**, also known as the "White" or "Huber" formula (for the two statisticians who uncovered it independently), or the heteroskedasticity-robust SE formula. This formula shares the same properties as the simple formula in that it is smaller the smaller *Std*[*e*], the larger *Std*[*x*], and the larger *√ n*.

Most statistical software can calculate both the simple and the robust SE of the regression coefficients. Typically, the default choice of statistical software is to show the simple SE estimate. However, this is not the best default. The robust SE is correct both under heteroskedasticiy and homoskedasticity; the simple SE is correct only under homoskedasticity. (In small samples, the robust SE may be worse.) Therefore, in reasonably large samples, it is good practice to consider the robust SE as a default choice. Note that, most often, this choice does not make much of a difference, as the simple and robust SE estimates tend to be very similar. But sometimes it does, and then the robust SE tends to be the better choice.

### **Review Box 9.1 Statistical inference for regression coefficients**

- *•* Consider the simple linear regression: *<sup>y</sup> <sup>E</sup>* = *α* + *βx* with coefficient estimates in the data *α*ˆ and ˆ*β*.
- *•* We are interested in the value of *<sup>β</sup>* in the population, or general pattern, of interest.
- *•* The question is best broken down into two parts:
  - 1. Statistical inference: what is the value of *β* in the general pattern represented by the data if we know its estimated value ˆ*β*?
  - 2. External validity: how close is the general pattern of interest to the general pattern represented by the data?

- *•* The most useful tool of statistical inference is the confidence interval (CI). The 95% CI around ˆ*β* gives a range in which we can expect *β* to lie with a 95% confidence in the general pattern represented by our data.
- *•* The 95% CI around <sup>ˆ</sup>*<sup>β</sup>* is <sup>ˆ</sup>*<sup>β</sup> ±* <sup>2</sup>*SE*( ˆ*β*).
- *•* We can estimate *SE*( ˆ*β*) by bootstrap or a formula.
- *•* The simple SE formula for the slope estimate is

$$SE(\hat{\beta}) = \frac{Std[e]}{\sqrt{n}Std[x]}$$

- *•* Accordingly, the SE of the slope estimate is smaller the better the fit of the regression, the larger the sample, and the larger the spread of the *x* variable.
- *•* In practice, we should use the robust SE formula, not the simple SE formula.

# **9.A1 CASE STUDY – Estimating Gender and Age Differences in Earnings**

#### *Question, data, confidence interval*

Do women earn the same as or less than men in jobs that many students consider taking after their studies in data analysis? And how much more do older employees earn than younger employees? Answering these questions helps set the expectations of students about their future salaries. It also helps answer a bigger question: are there systematic differences in earnings by gender and age of employees in the same occupation? And, if yes, why?

The case study in this chapter examines patterns of earnings by gender and age. We will first uncover patterns in the data. But our question relates to a situation outside our data: what to expect in the future? This generalization involves both of the usual steps: do statistical inference to learn what the average difference may be in the population represented by the data, and assess external validity to understand how that average difference may look like in the future situation we care about.

In this chapter we focus on employees in a particular occupation category: "market research analysts and marketing specialists". We use the cps-earnings dataset. It is part of the Current Population Survey (CPS) of the USA, a major survey that provides federal statistics on employment, unemployment, and earnings and allows for in-depth research on many related topics. The socalled morg sample of the CPS has earnings data. The CPS is a sample, although a large one. It is a random sample aimed at representing the adult population of the USA. The data we use is from 2014.

The 2014 CPS earnings data has 317 056 observations, each observation being an individual of age 16 through 85. We kept all respondents between age 16 and 64 who were employed but not self-employed, reported a wage that was more than zero, and reported working more than zero hours in the previous week.

Out of the 317 056 in the 2014 survey, there are 254 904 working age individuals, 175 661 of whom were in employment. 367 individuals reported zero wage or zero hours worked, and 26 345 had missing or zero earnings and/or worked hours in the data. That's 15% of all observations. It turns out that whether earnings or hours are missing (or zero) is weakly associated with some demographic variables (gender, race), but it's not associated with education. Thus, while this is not a completely random phenomenon, it doesn't appear to lead to a strong selection bias, so we decided to simply exclude the observations missing data for our analysis. The size of this sample is 149 316 individuals.

In this sample, 281 individuals are in the "market research analyst and marketing specialist" occupation, 61% of whom are women. The dependent variable of the analysis is the natural logarithm of earnings per hour, which we denote as ln *w*. We calculated this by dividing weekly earnings by usual hours worked. 63% of the sample reports 40 hours per week, and an additional 17% reports 41–50 hours. It turns out that weekly earnings are capped in the CPS: if its value is above a threshold level, the data shows the threshold level for earnings and not the true higher value. This is due to confidentiality reasons, to prevent potential identification of very high-earning respondents. The threshold value was USD 2 285 in 2014, and it affects only 5% of the sample of market analysts. We'll ignore this issue for our analysis and take the capped values as actual earnings. The distribution of earnings per hour is distributed with a long right tail; the distribution of its natural log is more symmetric and quite close to normal.

We regressed log earnings per hour on a binary variable that is one if the individual is female and zero if male:

$$(\ln w)^E = \alpha + \beta \times \text{female} \quad (9.3)$$

This is a log–level regression. The slope shows average differences in relative wages by gender in the data: women earn *<sup>β</sup> ×* <sup>100</sup> percent more than men, on average. The regression estimate is *−*<sup>0</sup>*.*11: female market analysts earn 11 percent less, on average, than male market analysts in this data.

Based on these estimates, what can university students expect about the gender gap in pay if they choose to become market analysts?

First, statistical inference. Our data is a random sample of all market analysts working in the USA in 2014. The CPS is a high-quality sample with careful random sampling and high response rates in general. Earnings or hours are missing for 15% of the respondents, but that's not strongly related to variables that matter for earnings. Thus, we treat it as missing at random, and so we treat the part of the data with valid earnings and hours measures as a random sample of the original sample. We can therefore use the standard tools of statistical inference to estimate the standard error and then the confidence interval for the estimated slope coefficient of *−*<sup>0</sup>*.*11. We computed three alternatives for the standard error and the corresponding confidence interval. First by bootstrap, second using the simple standard error formula, and third using the robust standard error formula. Of these three, the second, the simple formula, may be wrong, while the bootstrap and the robust SE should both be fine.

Second, external validity. Students are interested in the future not the past. Whether gender differences will follow the same general pattern in the future as in the recent past is impossible to know. However, a more thorough analysis may shed light on this question. For example, we may analyze gender differences in earnings in many years in the past. Such analysis would reveal that gender differences in earnings have been relatively stable over those years. Therefore, we may assume that they will be similar in the future as well, at least in the near future. Students outside the USA should also ask if gender differences in the USA are close to what they would be in their countries. Again, some research may help assess this question. We may not have access to average earnings by gender and occupation to make direct comparisons among market analysts across countries, but average earnings by gender among all employees are available in most countries (typically, estimated from surveys). If, for example, earnings differences by gender are similar, in general, in our country to those surveyed in the USA, we may assume that they are likely similar among market analysts, too.

Figure 9.1 shows the histogram of the slope estimates from the 1000 bootstrap samples we took, with a vertical line denoting *−*0.11. The bootstrap SE is 0.06, and the 95% CI is [*−*0.23,0.01]. The simple SE and the robust SE estimates are also 0.06, implying the same 95% CI, [*−*0.23,0.01] (there are minor differences in the third digit). Thus, the two estimates that should be similar (bootstrap and robust SE) are similar indeed. The simple SE is similar, too; while it may be off in principle, it turns out just fine here.

![](_page_6_Figure_4.jpeg)

**Figure 9.1** Bootstrap distribution of the average female–male wage difference among market analysts

**Note:** Histogram of 1000 bootstrap sample estimates of the slope in (ln *w*) *<sup>E</sup>* <sup>=</sup> *<sup>α</sup>* <sup>+</sup> *<sup>β</sup> × female*. **Source:** cps-earnings dataset. USA, 2014. Employees in "market research analyst and marketing specialist" occupations, N=281.

Interpreting the 95% CI, we can say that in 2014 in the USA (the population represented by the data), we can be 95% confident that the average difference between hourly earnings of female market analysts versus male market analysts was *−*23% to +1%. This confidence interval includes zero. Thus we can't rule out with 95% confidence that their average earnings are the same. More likely, though, female market analysts earn less in the population as a large part of the CI is negative.

Note that in the case study, our confidence interval is rather wide. As we discussed, the sample size affects the standard error, and in the case study we had 281 observations only. If, instead of market research, we considered computer science occupations with 4740 observations, our slope coefficient estimate would be *−*0.15 with a smaller standard error of 0.018 and narrower 95% CI of [*−*0.185, *−*0.115]. As a data exercise you will be asked to reproduce the whole case study for an occupation other than market research analysts.

## **9.3 Intervals for Predicted Values**

One of the two main goals of regression analysis is prediction. There the task is predicting the value of *y* for observations outside the data, for which only the value of *x* is known. To predict *y* with the help of *x* using linear regression, we need to know the coefficients *α* and *β*. To be more precise, we need to know their values in the general pattern that is relevant for the situation where we want to predict *y*. This is the usual problem of generalizing statistics from a dataset, with its two steps: statistical inference and external validity.

Using our data we can estimate the regression coefficients. Then, with their help, we can calculate the predicted value of *y* for a particular observation with known *x*. For an observation *j* with known value *x<sup>j</sup>* this is ˆ*y<sup>j</sup>* = *α*ˆ + ˆ*βxj*. The question we ask here is how we can quantify and present the uncertainty corresponding to this specific predicted value, ˆ*yj*. The answer is producing an interval around it, with some level of confidence.

It turns out that there are two kinds of intervals to consider for predicted values. The first one is the **confidence interval (CI) of the predicted value**, also called the **CI of the regression line**. The second one is called the **prediction interval** for an observation, *yj*. Let's start with the first one.

The predicted value ˆ*y* combines the estimated values *α*ˆ and ˆ*β*. Thus the CI of the predicted value combines the CI for *α*ˆ and the CI for ˆ*β*. It answers the question of where we can expect *y E* to lie if we know the value of *x* and we have estimates of coefficients *α*ˆ and ˆ*β* from the data. Similarly to the CI formulae discussed earlier, the 95% CI of the predicted value is the value estimated from the sample plus and minus its standard error. We call this estimate the **standard error of the predicted value** *y* and denote it by *SE*(ˆ*yj*):

$$95\% CI(\hat{y}_j) = \hat{y}_j \pm 2SE(\hat{y}_j) \quad (9.4)$$

*SE*(ˆ*yj*) can be estimated using bootstrap or an appropriate formula. As usual, we need the robust SE formula in practice. However, as usual, that robust formula is quite complicated and difficult to understand. Therefore, we continue to show the simple formula, because it contains the most important ingredients of the more complicated robust formula and thus helps understand the intuition behind it. The simple formula for the SE of the predicted value from a simple linear regression is

$$SE(\hat{y}_j) = Std[e] \sqrt{\frac{1}{n} + \frac{(x_j - \bar{x})^2}{nVar[x]}} \quad (9.5)$$

One way of making sense of what's in this formula is to recognize that it has elements from the standard error of the slope estimate: *Std*[*e*], *n*, and *Std*[*x*] (*Std*[*x*] = √ *Var*[*x*]). Thus, *SE*(ˆ*yj*) is smaller, the smaller *Std*[*e*], the larger *n*, and the larger *Std*[*x*]. These are the same things that make *SE*( ˆ*β*) small. Thus, not surprisingly, the standard error of the predicted value is small if the standard error of ˆ*β* is small. There are two additional elements here, under the square root. The factor <sup>1</sup> *<sup>n</sup>* within the square root amplifies the role of the sample size: the larger *n* is, the smaller the SE. This extra element comes from the SE formula of the intercept *<sup>α</sup>*ˆ. The second element is new: (*x<sup>j</sup> −* ¯*x*) 2 . It says that the standard error of predicted *y<sup>j</sup>* depends on the corresponding value *xj*. The closer that *x* value is to ¯*x*, the smaller the SE of the predicted value.

To summarize: the SE of the predicted value for a particular observation is small if the SEs of the coefficient estimates are small and the particular observation has an *x* value close to its average. The second part means that predictions for observations with more extreme *x* values are bound to have larger standard errors and thus wider confidence intervals.

The CI of the predicted value may be estimated for all kinds of regressions, not just for simple linear regression. That includes regressions with piecewise linear spline, quadratic or other polynomial, as well as non-parametric regressions including lowess. The general idea is the same: it is an interval that tells us where to expect average *y* given the value of *x* in the population, or general pattern, represented by the data. The way it is computed is different for different kinds of regressions, but it is always true that the CI is narrower, the smaller the *Std*[*e*], the larger the *n*, and the larger the *Std*[*x*].

The best way to use the CI of the predicted value is visualizing it, together with the regression line (or curve). The CI of the predicted value shows up as a band around the regression line, telling us where else the regression line could be besides where it is in the data, with 95% (or some other) chance, in the population, or general pattern represented by the data.

A frequent use of the CI of the predicted value is choosing the functional form for the *y <sup>E</sup>* = *f*(*x*) regression. We may compare two regressions that apply a different functional form for *f*, say a quadratic and a piecewise linear spline. Visualizing the estimated regressions together with their 95% confidence intervals is very informative. This visualization may show that the confidence intervals overlap over the entire range of *x*. That would imply that the quadratic is indistinguishable from the piecewise linear spline with a 95% chance in the population, or general pattern, represented by the data. Thus, the quadratic and the piecewise linear spline are very similar in capturing the unknown *f* function. Conversely, we may find that the two CIs don't overlap for a substantial part of the range. That would imply that the quadratic and the piecewise linear splines are different approximations for the pattern in the population, or general pattern, represented by the data.

Let's turn to the second kind of interval now, the one around predicted values: the prediction interval for *yj*. This interval answers a different question: where to expect the particular *y<sup>j</sup>* value if we know the corresponding *x<sup>j</sup>* value and the estimates of the regression coefficients. Note the difference. The CI of the predicted value is about ˆ*yj*: the expected value if we know *xj*. The prediction interval is about *y<sup>j</sup>* itself: the actual value of *y<sup>j</sup>* if we know *xj*.

The prediction interval for *y<sup>j</sup>* starts from the CI for ˆ*y<sup>j</sup>* and adds the extra uncertainty due to the fact that the actual *y<sup>j</sup>* will be somewhere around ˆ*yj*. To distinguish it from the confidence interval around ˆ*yj*, we denote the **prediction interval** for *y<sup>j</sup>* as *PI*(ˆ*yj*) and the corresponding standard error as the **standard prediction error**, *SPE*(ˆ*yj*).

The formula for the 95% prediction interval is

$$95\%PI(\hat{y}_j) = \hat{y}_j \pm 2SPE(\hat{y}_j) \quad (9.6)$$

The simple formula for *SPE*(ˆ*yj*) is instructive to look at for the same reason as the simple formulae earlier: it only contains the most important ingredients.

$$SPE(\hat{y}_j) = Std[e] \sqrt{1 + \frac{1}{n} + \frac{(x_j - \bar{x})^2}{nVar[x]}} \quad (9.7)$$

The formula has one, seemingly minor, additional element to *SE*(ˆ*yj*): the plus one under the square root. It is as if we added *Std*[*e*] to the previous formula. This additional part summarizes the additional uncertainty here: the actual *y<sup>j</sup>* value is expected to be spread around its average value. The magnitude of this spread is best estimated by the standard deviation of the residual. In very large samples, the standard error for average *y* is very small. In contrast, no matter how large the sample, we can always expect actual *y* values to be spread around their average values. In the formula, all elements get very small if *n* gets large, except for this new element. We shall discuss the prediction error in more detail in Chapter 13.

Note that the additional assumption of homoskedasticity is explicit in the simple formula: it assumes that the spread of actual *y* around the regression line is *Std*[*e*], the same everywhere. If this assumption fails, and the fit of the regression is not the same at different *x* values, the additional standard deviation will be different, too. (Appropriate robust formulae are difficult to obtain and standard statistical software do not contain such a formula in a simple fashion.) Thus, when the fit of the regression is very different across the range of *x*, we do not have a general formula to capture the prediction interval.

#### **Review Box 9.2 Intervals for predicted values**

Consider the simple linear regression estimates ˆ*y* = *α*ˆ + ˆ*βx*:

- *•* The confidence interval (CI) of the predicted value (CI of the regression line)
  - *◦* tells us about where *<sup>y</sup> E* is in the general pattern represented by the data if we know the value of *x* and we have estimates of coefficients *α*ˆ and ˆ*β*;
  - *◦* is narrower, the narrower the CIs of the regression coefficient (their SEs are small);
  - *◦* is narrower, the closer the value of *<sup>x</sup>* is to its average ¯*x*.
- *•* The prediction interval
  - *◦* tells us about where the actual value of *<sup>y</sup><sup>j</sup>* is in the general pattern represented by the data if we know the value of *x<sup>j</sup>* and we have estimates of coefficients *α*ˆ and ˆ*β*;
  - *◦* adds uncertainty to the CI of the predicted value: the actual *<sup>y</sup>* values are expected to be spread around the regression line.

# **9.A2 CASE STUDY – Estimating Gender and Age Differences in Earnings**

#### *Visualizing confidence and prediction intervals*

Let's now turn to the pattern of association between earnings and age in our sample of 281 market analysts. Learning this age pattern may help early-career market analysts predict how they can expect their earnings to change throughout their career. How much we can learn about this question from uncovering the age–average earnings pattern in the data depends on the usual issues plus an additional one here. The usual steps of generalization are statistical inference and external validity (the data is from the USA in 2014; students are interested in the future, possibly in another country). The additional issue is what we can learn from cross-sectional differences in age about what to expect about changes in earnings as individuals advance in age.

For illustration purposes, let us start by showing the confidence interval and the prediction interval for the simple linear model. Figure 9.2a shows the confidence interval. It's fairly narrow overall, but wider farther away from the sample mean. Figure 9.2b depicts the prediction interval, it is rather wide showing how hard indeed it is to make predictions for single observations.

![](_page_10_Figure_4.jpeg)

**Figure 9.2** Log hourly wage and age: regression line, confidence interval, prediction interval.

**Note:** Market analysts. 95% confidence and prediction intervals.

**Source:** cps-earnings dataset. USA 2014. Employees in "market research and marketing specialist" occupations, N=281.

Using the same data on 281 market analysts, let's now turn to uncovering the actual shape of the (ln *w*) *<sup>E</sup>* = *f*(*age*) pattern. To begin with, we estimated a lowess regression; the result is visualized in Figure 9.3a, together with the scatterplot. According to the pattern uncovered by lowess, earnings are substantially higher for older ages among young adults. Average log earnings is about 0.4 log unit (or 50%) higher for 25-year-old market analysts than for 20-year-old market analysts. The age differences are positive but get smaller and smaller as we compare older people: around 0.2 log units between age 25 and 30, 0.1 between age 30 and 35. There is little if any difference by age between 40 and 60, and those older than 60 earn less on average. The pattern is, thus, increasing in young age, flat in middle age, and slightly decreasing in old age, and concave throughout. It is an asymmetric upside-down U curve that is steeper in its positive part and a lot flatter in its negative part.

Figure 9.3b shows the same lowess curve as in Figure 9.3a together with two parametric regressions approximating it: a piecewise linear spline with knots at ages 30 and 40 and a quadratic model. To better see differences, we applied a different scale on the *y* axis.

![](_page_11_Figure_2.jpeg)

**Figure 9.3** Log hourly wage and age: regressions that capture nonlinearity

**Source:** cps-earnings dataset. USA 2014. Employees in "market research analyst and marketing specialist" occupations, N=281.

> Both the piecewise linear spline and the quadratic capture the increasing-then-decreasing concave pattern shown by the lowess, but they do that differently. The piecewise linear spline does not capture the smooth transition from steep to flat, and it shows a little higher average earnings than the lowess around age 30. But it does a good job of capturing the average slopes between the knots (not surprisingly as this is what splines are for). Moreover, it captures the very flat part above age 40. The quadratic captures the smooth change in slopes, and it is close to the lowess curve below age 35. But it is a little too steep between 35 and 45, and it is way too steep in the declining range above age 50. This is the result of the rigid upside-down U functional form of the quadratic: it has to be symmetric and thus as steep in the negative part as in the positive part, whereas the lowess suggests an asymmetric curve.

> But how seriously should we take these differences across the regressions? That depends on whether we expect these regression lines or curves to be different in the population represented by the data. The best way to answer that question is comparing the CI of the predicted values, also known as the CI of the regression line.

> Figure 9.4 shows the same three regressions as the previous one, but it adds the 95% confidence bounds to the piecewise linear regression and the quadratic regression. These confidence bounds show up with the same color and line pattern on the graph as the corresponding regression, only with a thin line.

> The graph is a bit hard to read: it has three regression lines plus two CI bounds for two of the regressions. But its two main messages are not that hard to see. First, and most importantly, the lowess regression line is within the CI bounds of both the piecewise linear spline and the quadratic regression. Second, the quadratic is within the CI bounds of the piecewise linear spline, and, vice versa, the piecewise linear spline is within the CI bounds of the quadratic. (Well, almost: the kink of the piecewise linear spline at age 30 is just above the upper CI bound of the quadratic, but that one blip we ignore as the rest of the regression is very much inside.) Moreover, the confidence bounds around the quadratic and the piecewise linear spline overlap over the entire age range in the data.

![](_page_12_Figure_2.jpeg)

**Figure 9.4** Average log earnings and age: regressions with CI

**Note:** Lowess regression; piecewise linear spline in age and its 95% CI; quadratic in age and its 95% CI. The CI are shown as dashed curves of the same color as their respective regressions.

**Source:** cps-earnings dataset. USA, 2014. Employees in "market research analyst and marketing specialist" occupations, N=281.

What should we conclude from these figures? The most important conclusion is that both the piecewise linear spline and the quadratic are pretty good at capturing the general pattern in the population represented by our data. If we wanted to represent the pattern in a parametric regression, both are equally good choices. They are, as is sometimes said, "statistically indistinguishable" from each other.

That conclusion may be due to the fact that we have relatively few observations: 281 people. The confidence bounds are wide. Many other kinds of patterns may fit into them. But all such patterns should be steep in younger ages and flat above age 40. These are the most important characteristics of the pattern anyway. With this much data, we simply cannot pin down the pattern more precisely.

Returning to the original question: what can students expect about how their earnings may change through their career if they choose to be market analysts? High external validity requires that the general patterns that determine age differences in earnings in 2014 remain stable for the coming decades. But even that is not sufficient to conclude that these cross-sectional age differences show how earnings are expected to change as individuals age; for that we need to assume that those cross-sectional differences show the effects of aging only, as opposed to mixing in how the content of education or initial labor market conditions differed for different birth cohorts of people. These are big ifs, and thus external validity is unlikely to be very high. For that reason it makes more sense to take away the qualitative findings as opposed to the numerical estimates themselves. Even if external validity is not super high, we can expect earnings of market analysts to rise fast until age 30 and then more slowly until age 40 or 45. But above age 45 they aren't expected to increase as much, or at all, in this profession.

Analyzing additional data won't resolve all the issues with external validity, but it may help a little. We could, for example, look for panel data in which we can examine how earnings change as people age, instead of looking at the cross-section. It turns out that most analyses of such data reveal similar patterns between age and average earnings: concave shape with steep upward part and a mostly flat part afterwards. Of course, no data from the past can tell us if the future is going to be similar or very different. But, with those caveats, the results of this simple analysis are informative.

### **9.4 Testing Hypotheses about Regression Coefficients**

Recall from Chapter 6 that testing hypotheses means making a statement about a general pattern and deciding whether we can reject it using information in the data. Such statements are called hypotheses, and in statistical testing hypotheses are about values of statistics. We specify a **null hypothesis** *H*<sup>0</sup> ("the null") and an **alternative hypothesis** *H<sup>A</sup>* ("the alternative").

The logic remains the same when testing hypotheses about regression coefficients. An important question in regression analysis is whether *y* and *x* are mean-dependent. In the context of the linear regression *y <sup>E</sup>* = *α* + *βx*, this question is whether the true value of *β* is zero, which means its value in the population, or general pattern represented by the data. The null and alternative hypotheses are

$$H_0: \beta_{\text{true}} = 0 \quad (9.8)$$

$$H_A: \beta_{\text{true}} \neq 0 \quad (9.9)$$

The test is carried out with the help of the **t-statistic**. As we discussed in Chapter 6, Section 6.3, the t-statistic is best viewed as a measure of distance: how far the value of the statistic in the data ( ˆ*β*) is from its value hypothesized by the null (zero). The distance is measured in terms of the standard error (SE). A value 0 of the t-statistic means that the value of ˆ*β* is exactly what's in the null hypothesis (zero distance). A t-statistic of 1 means that the value of ˆ*β* is exactly one SE larger than the value in the null hypothesis. <sup>A</sup> t-statistic of *−*<sup>1</sup> means that the value of <sup>ˆ</sup>*<sup>β</sup>* is exactly one SE smaller than the value in the null hypothesis. And so on.

With the null *<sup>H</sup>*0: *<sup>β</sup>true* <sup>=</sup> <sup>0</sup> and the alternative *<sup>H</sup>A*: *<sup>β</sup>true ̸*<sup>=</sup> <sup>0</sup>, the t-statistic is

$$t = \frac{\hat{\beta}}{SE(\hat{\beta})} \quad (9.10)$$

Another often investigated null states that the slope is of a particular value *c*, *H*0: *βtrue* = *c* and the alternative *<sup>H</sup>A*: *<sup>β</sup>true ̸*<sup>=</sup> *<sup>c</sup>* . Simply rewriting these hypotheses to *<sup>H</sup>*0: *<sup>β</sup>true − <sup>c</sup>* <sup>=</sup> <sup>0</sup> and the alternative *<sup>H</sup>A*: *<sup>β</sup>true − <sup>c</sup> ̸*<sup>=</sup> <sup>0</sup>, we can derive the t-statistic to be

$$t = \frac{\hat{\beta} - c}{SE(\hat{\beta})} \quad (9.11)$$

To make a decision we apply the usual **critical value** to the t-statistic: *±*<sup>2</sup>. We reject the null if the

t-statistic is larger than 2 or smaller than *−*2, and we don't reject the null if it's in-between. Alternatively, we can make a decision with the help of the appropriate **p-value**. This saves us from calculating t-statistics and thinking about critical values. As we have discussed in Chapter 6, Section 6.5, the p-value is the smallest significance level at which we can reject the null. Thus, for example, a p-value of 0.001 means that we are safe to reject the null if we can tolerate a 0.001 (0.1%) or larger chance of a false positive. We have to simply look at the p-value and decide if it is larger or smaller than the level of significance that we set for ourselves in advance. Following common practice, we set a 5% level of significance, and then we reject the null if the p-value is less than 0.05.

Most often, the hypothesis we test is *H*0: *βtrue* = 0. This amounts to the hypothesis that average *y* does not differ according to the value of *x*, which also means that *y* and *x* are uncorrelated. If this null is rejected at the 5% level of significance, *x* is said to be **statistically significant** at 5% in the regression. Statistical software shows the result of this among the default set of regression results. Sometimes we put a star next to the coefficients (or their SE) that are significant at 5%, and an additional star if significant at 1%.

As we explained in Chapter 6, Section 6.6, the general practice is to set a 5% critical value to avoid making biased decisions. But there may be very legitimate reasons to deviate from this rule, in either way, to require a more lenient criterion (higher level of significance) or a more conservative criterion (lower level of significance).

We may want to set a more lenient criterion if the purpose of our analysis is exploration or a **proof of concept**. Examples include when we use cross-country data to explore how various policies may affect CO<sup>2</sup> emission, or when we use time series data from our company to see if changes in marketing mix may affect sales. In many such instances, the size of the data is small, and there may be a great amount of noise in measurement. Thus, we are unlikely to get precise estimates, and we may not reject the null of no association at the 5% level (and the 95% CI of the slope coefficient would contain zero). But then we would risk missing something potentially important. If, instead, we adopt a more lenient criterion of a 10% or 15% level of significance, we are more likely to find a positive result and thus avoid a false negative. Of course we should acknowledge that our level of significance is higher than is conventional, with all of its potential consequences.

In contrast, we may want to have a more conservative criterion if we are looking for a **proof beyond reasonable doubt**. For example, if a firm is sued for violating gender equality rules, the judge would need convincing evidence that wages are indeed different from one another. In this scenario, we typically aim for a conservative critical value of 1%. If multiple testing is taking place, we should take an ever lower critical value. Once again, being explicit about the details of statistical inference and our assumptions is critical.

### **Review Box 9.3 Steps of testing hypotheses about regression coefficients**

- *•* Select the statistic to test. Most often it is *<sup>β</sup>*, the slope coefficient.
- *•* State the null and alternative hypotheses. They are about the "true" value: the value of the coefficient in the population, or general pattern, represented by the data. Often: *H*0: *βtrue* = 0, *<sup>H</sup>A*: *<sup>β</sup>true ̸*<sup>=</sup> <sup>0</sup>.
- *•* Calculate or read the appropriate t-statistic. With *<sup>H</sup>*0: *<sup>β</sup>true* <sup>=</sup> <sup>0</sup> it is *<sup>β</sup>*<sup>ˆ</sup> *SE*(*β*ˆ) .
- *•* Choose a critical value (or values). Reject the null if the absolute value of the t-statistic is outside the range defined by the critical value(s); don't reject otherwise. Often, we choose *±*<sup>2</sup> for critical

values, corresponding to a 5% level of significance. But this choice may depend on the purpose of the work.

- *•* Instead of the last two steps, we may look at the appropriate p-value. Reject the null if the p-value is smaller than the level of significance (say, 5%); don't reject if it is larger.
- *•* Think external validity. (Compare the general pattern you are interested in to the general pattern your data represents.)

### **9.5 Testing More Complex Hypotheses**

Some hypotheses are more complex than *<sup>H</sup>*0: *<sup>β</sup>true* <sup>=</sup> <sup>0</sup>, *<sup>H</sup>A*: *<sup>β</sup>true ̸*<sup>=</sup> <sup>0</sup>. We consider three cases.

The first case is testing against a **one-sided alternative**. We do that when we are interested in whether the slope is negative or positive. The corresponding hypotheses here would be *<sup>H</sup>*0: *<sup>β</sup>true ≥* <sup>0</sup>, *HA*: *βtrue <* 0. As discussed in Chapter 6, Section 6.7, the question that we are truly interested in should be in the alternative (e.g., whether women earn less on average), and the equality sign should be in the null. In practice, testing these hypotheses is similar to testing *<sup>H</sup>*0: *<sup>β</sup>true* <sup>=</sup> <sup>0</sup>, *<sup>H</sup>A*: *<sup>β</sup>true ̸*<sup>=</sup> <sup>0</sup>, with two modifications. First, don't reject the null if the coefficient falls in the region that is specified in the null hypothesis (here <sup>ˆ</sup>*<sup>β</sup> <sup>&</sup>gt;* <sup>0</sup>). Second, divide the p-value of the *<sup>H</sup>*0: *<sup>β</sup>true* <sup>=</sup> <sup>0</sup>, *<sup>H</sup>A*: *<sup>β</sup>true ̸*<sup>=</sup> <sup>0</sup> test by two and apply it for the decision if the coefficient falls in the direction of the alternative (here <sup>ˆ</sup>*<sup>β</sup> ≤* <sup>0</sup>).

The second case is hypotheses that involve more than one coefficient. An important example is whether two slope coefficients are the same. That question can be asked about slope coefficients in the same regression. For example, we may want to know if there is a difference in slopes between two parts of a piecewise linear spline. Alternatively, the question may be asked about slope coefficients in different regressions estimated on different data. Whether the slopes of, say, earnings on age are the same in different occupations may be asked after estimating the slopes in two regressions on two samples.

The intuition and principles of testing hypotheses that involve more than one regression coefficient are the same as the principles of testing hypotheses about a single regression coefficient. We have to set null and alternative hypotheses in such a way that the null has the form of "something equals zero." For example, when interested in whether *β*1*true* = *β*2*true*, the corresponding null should be

$$H_0: \beta_{1true} - \beta_{2true} = 0 \quad (9.12)$$

$$H_A: \beta_{1true} - \beta_{2true} \neq 0 \quad (9.13)$$

Then we have to estimate the SE of the estimated version of the statistic in the null: <sup>ˆ</sup>*β*1*−*<sup>ˆ</sup>*β*<sup>2</sup> . With the SE in hand, we can calculate the appropriate t-statistic, say *<sup>β</sup>*<sup>ˆ</sup> <sup>1</sup>*−<sup>β</sup>*<sup>ˆ</sup> 2 *SE*[*β*ˆ <sup>1</sup>*−<sup>β</sup>*<sup>ˆ</sup> . With the appropriate SE estimates, all follows as usual: reject the null if the t-statistic is outside the range specified by appropriate critical values, say *±*<sup>2</sup>. Of course, if we have the appropriate p-value, the decision is even easier. Estimating the appropriate SE may be tricky, but sophisticated statistical software can do that for us and can also report appropriate p-values.

In the third case the null is more than one statement; these are called **joint hypotheses**. One example of joint hypotheses is that all slope coefficients are zero in a piecewise linear spline regression. With two such slopes, these hypotheses have the form

$$H_0: \beta_{1true} = 0 \text{ \& } \beta_{2true} = 0 \quad (9.14)$$

$$H_A: \beta_{1true} \neq 0 \text{ or } \beta_{2true} \neq 0 \quad (9.15)$$

**Testing joint hypotheses** has the same overall principle as before: estimate the test statistic, and compare the test statistic against the critical value that corresponds to a pre-specified level of significance. In practice, though, all this is more complicated for testing joint hypotheses. Luckily, we do not carry out the test this way. Instead, we make use of the p-value that statistical software produces. We estimate the regression with the appropriate standard errors, specify the null hypothesis to test, and ask the software to return the appropriate p-value.

# **9.A3 CASE STUDY – Estimating Gender and Age Differences in Earnings**

#### *Testing hypotheses about regression coefficients*

We return to our question of whether women earn the same, on average, as men among market analysts, using our data on 281 market analysts from the USA in 2014 (the cps-earnings dataset). We regressed log hourly earnings on a binary variable that is one if the person is female and zero if male: (ln *w*) *<sup>E</sup>* <sup>=</sup> *<sup>α</sup>* <sup>+</sup> *<sup>β</sup> × female*. Recall that the coefficient estimate was *−*0.11, implying that women earn 11 percent less, on average, than men in this sample. The SE of the coefficient was 0.06, and the 95% CI was [*−*0.23, <sup>+</sup> 0.01] implying that we can be 95% confident that the difference in average earnings between women and men was between *−*23% and +1% among all market analysts in the USA in 2014. Notably, this interval contains zero. Thus, we cannot rule out with 95% confidence that average earnings are the same among women and men in this occupation (in the USA in 2014).

To formally test whether average earnings are the same by gender, we simply test if the coefficient on the binary variable is zero, against the alternative that it is not zero: *H*0: *βtrue* = 0 against *<sup>H</sup>A*: *<sup>β</sup>true ̸*<sup>=</sup> <sup>0</sup>. The regression output from software will typically show coefficient estimates together with their standard errors, as well as t-statistic and p-values for testing whether each coefficient is zero (against the alternative that it isn't zero). In our case, the corresponding t-statistic is *−*1.8. The critical values for a 5% significance level are *±*2, and *−*1.8 falls within the critical values not outside of them. Thus, we cannot reject the null of equal average earnings at a 5% level of significance. The same conclusion is implied by the p-value that the software presents: it is 0.07, which is greater than 0.05 that would correspond to a 5% level of significance.

After testing whether gender differences in earnings are zero in the population represented by our data, let's turn to a more complex hypothesis: whether the age–earnings pattern is the same between ages 20 and 30 versus 30 and 40. To answer this question, we consider the regression with piecewise linear spline in age. If the slopes of the first two splines are the same, the pattern is the same; if they are different, the pattern is different. This can be formulated as a hypothesis that involves two regression coefficients.

The results of the piecewise linear estimates give a slope coefficient of 0.06 for the first line segment (age 20 to 30) and 0.02 for the second line segment (age 30 to 40). These are different in the data. Do we have enough evidence to tell if they are different in the population as well?

One way to approach this question is by looking at the confidence intervals. The 95% CI around the first coefficient is [0.035,0.089]; the 95% CI around the second coefficient is [*−*0.003, +0.036]. The point estimates of the coefficients (0.06 and 0.02) are each outside of the CI of the other coefficient. At the same time, the two CIs overlap, if only barely. What should we conclude? Apparently, the CIs can't tell us that here.

We should carry out a formal test to decide. We asked the software to test whether the two coefficients are the same, after having estimated a regression with robust standard errors. The software returned a p-value of 0.03. That implies that we are safe to reject the null at a 5% level of significance. Thus we decide that the patterns are different in the population represented by the data. By doing so, we allow ourselves to be wrong with less than a 5% chance.

Unlike formal tests, confidence intervals are not always informative when testing hypotheses that compare regression coefficients. Checking whether each point estimate is within the other coefficient's confidence interval is too harsh: even if they fall outside, we may not want to reject the null that they are the same in the general pattern. Checking whether the confidence intervals overlap is too lenient: even if they overlap, we may want to reject the null that they are the same in the general pattern. We need to carry out formal tests in such cases.

Nevertheless, there are more straightforward situations when looking at the confidence intervals is enough. If the confidence intervals do not overlap, we can always conclude that the two coefficients are different. Conversely, if the point estimates are both within the CI of the other coefficients, we can always conclude that we cannot reject the null of equal coefficients. It is the occasions similar to our case study that are difficult: when the point estimates are outside each other's CI but the CIs overlap. In any case, carrying out formal tests is always a good solution.

# **9.6 Presenting Regression Results**

The standard way to present the results of linear regression is in a table format, with coefficients and corresponding standard errors listed in one column. Usually, the standard errors are below the coefficient estimates, in parentheses or brackets. Typically, two lines at the bottom of the table show the number of observations and the R-squared of the regression. Column headings show the name of the dependent variable, or some information that differentiates the regressions in the same table.

In addition, stars are sometimes put as superscripts to the coefficients to indicate whether the coefficients are significant: that is, whether we can reject the hypothesis that each one is zero. Usually, one star is attached to coefficients that are significant at 5% (we can reject that they are zero at the 5% level), and two stars are attached to coefficients that are significant at 1%.

Some data analysts have strong views about whether and how such stars should be included in **regression tables**. Many argue that stars are misleading: they focus attention on whether a particular coefficient is zero or not in the population, even though that is not always the most important question. (In R, one package that creates regression tables with stars is called stargazer.) We do not take a firm stand on this issue. Most software that produces standard regression tables includes stars by default; analysts should keep them or erase them according to their preference.

It is good practice to include notes at the bottom of regression tables that clarify things. If the table contains stars for levels of significance, then the notes should explain what they mean. The notes should also clarify what is shown in the parentheses: e.g., are they **robust standard error** estimates, or simple standard error estimates? Sometimes values of t-statistics are shown instead of standard errors (i.e., values of t-statistics that test whether the coefficient is zero). Yet other times the CI are shown instead of, or in addition to, the SE or the t-statistic. The information content of the two is the same since we can get one from the other. We prefer showing standard errors because they are easy to use to construct t-statistics for testing *H*0: ˆ*β* = 0 or *H*0: ˆ*β* = *c* for any *c* value. It is also straightforward to use them to construct confidence intervals for any level of confidence (95%, 90%, 99%).

# **9.A4 CASE STUDY – Estimating Gender and Age Differences in Earnings**

#### *Presenting regression results*

The standard regression table of the regression (ln *w*) *<sup>E</sup>* <sup>=</sup> *<sup>α</sup>* <sup>+</sup> *<sup>β</sup> × female* from our data on 281 market analysts is presented in Table 9.1

| Table 9.1 Wage and | gender gap baseline regression |
|--------------------|--------------------------------|
| Variables          | ln wage                        |
| Female             | − 0.11                         |
| Constant           | 3.31**                         |
| Observations       | 281                            |
| R-squared          | 0.012                          |

**Note:** Robust standard error estimates in parentheses.

\*\* p*<*0.01, \* p*<*0.05.

**Source:** cps-earnings dataset. USA, 2014. Employees in

"market research analyst and marketing specialist" occupations.

The leftmost column has the variable names, also indicated by its header. The column with numbers shows the results of the regression analysis. The header of the column contains the name of the dependent variable. Then we have the slope estimate of the variable of the regression ("female"), followed by its standard error in parentheses. The next pair of numbers is the intercept estimate and its standard error (variable name "**Constant**"). The bottom of the table shows the number of observations in the regression and the R-squared. Stars denote levels of significance at 5% and 1% levels. This table summarizes the results we discussed earlier: a *−*<sup>11</sup>% difference in average earnings in the data, with SE of 0.6 implying a confidence interval [*−*<sup>0</sup>*.*23*,* <sup>+</sup>0*.*01] and a test that we cannot reject the null of *β* = 0 at 5% or 1% because the p-value is greater than 0.05 (it's 0.07, not shown in the table).

Note that we set the table to show coefficient estimates up to two digits; standard error estimates are up to three digits. We show two digits for the coefficient estimates as more digits would convey a false impression of precision. Showing one more digit would tell us that the slope coefficient is *−*0.114 in the data. But that is not really informative. The confidence interval [*−*<sup>0</sup>*.*23*,* <sup>+</sup>0*.*01] swamps such differences. Even if the confidence interval was super narrow, it wouldn't make any meaningful difference to know that the average earnings difference is 11.4% not 11%. We show one more digit for the SE estimates because that third digit can be helpful when constructing confidence intervals of various confidence (95%, 90%, 99%).

This standard table format allows showing results of more than one regression at the same time. Table 9.2 shows results from three regressions using the same data, each specifying a different functional form to the (ln *w*) *<sup>E</sup>* = *f*(*age*) regression. The first column is a linear specification, the second a quadratic, the third a piecewise linear spline with two knots, at ages 30 and 40. With smaller coefficients, we now use three digits.

| <b>Table 9.2</b> Wage and age – different specifications |                        |                        |                        |
|----------------------------------------------------------|------------------------|------------------------|------------------------|
| <b>Variables</b>                                         | <b>(1)<br/>In wage</b> | <b>(2)<br/>In wage</b> | <b>(3)<br/>In wage</b> |
| age                                                      | 0.014**<br>(0.003)     | 0.096**<br>(0.018)     |                        |
| age squared                                              |                        | −0.001**<br>(0.000)    |                        |
| age spline <30                                           |                        |                        | 0.062**<br>(0.014)     |
| age spline 30–40                                         |                        |                        | 0.017<br>(0.010)       |
| age spline 40<                                           |                        |                        | −0.003<br>(0.006)      |
| Constant                                                 | 2.732**<br>(0.101)     | 1.193**<br>(0.341)     | 1.383**<br>(0.369)     |
| Observations                                             | 281                    | 281                    | 281                    |
| R-squared                                                | 0.098                  | 0.168                  | 0.173                  |

**Note:** Robust standard error estimates in parentheses. \*\* p*<*0.01, \* p*<*0.05.

**Source:** cps-earnings dataset. USA, 2014. Employees in "market research analyst and

marketing specialist" occupations.

The first column shows that a line fit on the scatterplot would have a slope of 0.014: market analysts that are one year older earn 1.4% more, on average, in this sample. We know that the pattern is nonlinear: increasing in a concave way up to middle age and flat, or even decreasing, above that. This average slope combines the steep slope at young age with the flat slope in middle and older ages. The average difference of 1.4% is what it is: the average difference. It may be informative for some purpose; it is not very informative for students if they want to uncover the age pattern of earnings to learn about what to expect during their career. That's why we estimated two alternatives that capture the nonlinear pattern.

The second column shows the results of the quadratic specification. The coefficient of the linear term ("age") has no interpretation in itself; the coefficient of the quadratic term ("age square") is negative, indicating a concave pattern. This term is statistically significant, meaning that the concave pattern is very likely true in the population.

The third column shows the estimates of the piecewise linear spline with two knots, resulting in three line segments. The slope estimate of the first one ("age spline *<*30") is 0.06: among market analysts of age 20 to 30, those that are one year older earn 6% higher, on average. Its standard error implies a 95% confidence interval [0*.*03*,* 0*.*09]. It is significant at 1%: age and earnings are very likely correlated in the population (all market analysts in the USA in 2014 younger than 30). The slope estimate of the second line segment is 0.017, but its 95% CI includes zero [*−*0.003, 0.037]. The estimated slope of the third line segment ("age spline *<sup>&</sup>gt;*40") is *−*0.003, practically zero. The slopes of the second and third line segments are not statistically different from zero: they may very well be zero in the population.

# **9.7 Data Analysis to Help Assess External Validity**

As external validity is about generalizing beyond what our data represents, we can't assess it using our data. But analyzing other data may help. The most important question usually is *β*, the slope coefficient on *x*. As emphasized in Chapter 5, Section 5.8, the three common dimensions of generalization are time, space, and other groups.

If we want to generalize for our country but we have data from other countries only, we can estimate *β* from several countries and see if they differ substantially, or whether their differences have some systematic pattern. For example, we may want to know how much domestic prices change if the exchange rate changes substantially. We may not have enough data for the particular country we are interested in, but we may have estimates using data from several countries with various degrees of openness. Then, if the country we are interested in is among the more open ones, the coefficient estimates for such countries are more likely to be valid for this country.

Similarly, if we are worried about the fact that *β* may change in the future, we can try to estimate it for many years and see if it's stable or, if not, if its changes show a particular pattern. The same goes for groups: gender differences in earnings may be different for different occupations, and while we may not have enough data for market analysts, estimating the difference for some other occupations may shed light on how stable that difference is or, if not, whether there is a pattern in its variation.

# **9.B1 CASE STUDY – How Stable is the Hotel Price–Distance to Center Relationship?**

#### *External validity, other cities and time periods, beyond hotels*

Let's go back to our example of hotel prices and distance to the city center. The goal of the analysis in the previous chapters was to find a good deal from among the hotels for the date contained in the data. External validity was not an issue there.

Here we ask a different question: whether we can infer something about the price–distance pattern for situations outside the data: different time, different city, or different kinds of hotels. Such a speculation may be relevant if we want to expand development services we offer for relatively low priced hotels. Or maybe we simply want to find a good deal in the future without estimating a new regression but taking the results of this regression and computing residuals accordingly.

Recall that our data is collected from a price comparison website. So far we have used the data we collected for Vienna for a particular autumn weekday. In the hotels-europe dataset, we have similar data for other dates and other European cities, too. We collected data for various dates. In the present analysis, we restricted our data to hotels with 3 to 4 stars for the analysis.

Let's start with generalizing to the future. Although all the price data were collected at a single point in time, we can use data on prices shown for a variety of future dates to assess how stable the price–distance pattern may be. The pattern we examine is linear regression of log price with a piecewise linear spline in distance with knot at 2 miles.

Table 9.3 shows results for four dates: November 2017 weekday (the date we used in our baseline example in Chapters 7 and 8); a November 2017 weekend; December 2017 holidays; June 2018 weekend. The coefficient estimates for the spline regressions show the slope separately for 0–2 miles and 2–7 miles.

| Table 9.3 External Variables Distance spline <2 | validity – comparing (1) 2017-NOV- weekday -0.31** (0.038) | dates (2) 2017-NOV- weekend -0.44** (0.052) | (3) 2017-DEC- holiday -0.36** (0.041) | (4) 2018-JUNE weekend -0.31** (0.037) |
|-------------------------------------------------|------------------------------------------------------------|---------------------------------------------|---------------------------------------|----------------------------------------|
| Distance spline 2–7                             | 0.02                                                       | -0.00                                       | 0.07                                  | 0.04                                   |
|                                                 | (0.033)                                                    | (0.036)                                     | (0.050)                               | (0.039)                                |
| Constant                                        | 5.02**                                                     | 5.51**                                      | 5.13**                                | 5.16**                                 |
|                                                 | (0.042)                                                    | (0.067)                                     | (0.048)                               | (0.050)                                |
| Observations                                    | 207                                                        | 125                                         | 189                                   | 181                                    |
| R-squared                                       | 0.314                                                      | 0.430                                       | 0.382                                 | 0.306                                  |

**Note:** Dependent variable is log price, distance is entered as spline with a knot at 2 miles. Robust standard error estimates in parentheses. \*\* p*<*0.01, \* p*<*0.05.

**Source:** hotels-europe dataset. Vienna, reservation price for November and December 2017, June 2018.

Among hotels in the data that are within 2 miles from the city center, prices are 0.31 log units or 36% (exp(0.31)*−*1) cheaper, on average, for hotels that are 1 mile farther away from the city center both for the November weekday and the June weekend. The coefficient estimate is similar for December (*−*<sup>0</sup>*.*36) and June (*−*<sup>0</sup>*.*31). The coefficient is *−*<sup>0</sup>*.*<sup>44</sup> for the November weekend, which suggests a stronger negative association with distance. The corresponding 95% confidence intervals overlap somewhat: they are [*−*<sup>0</sup>*.*39*, −*<sup>0</sup>*.*23] and [*−*<sup>0</sup>*.*54*, −*<sup>0</sup>*.*34], so they don't help in deciding whether price–distance patterns are different during the weekday and weekend in November. However, a test of equal coefficients produces a p value of 0.035, which tells us that we can reject that they are equal at a 5% level.

The second part of the piecewise linear spline has an estimated slope that is close to zero with CI including zero, for all dates. Thus, among hotels that are 2 miles or farther away from the city center, average prices are essentially the same regardless of how far away the hotels are. This holds for all dates.

The regression constants show the intercept estimates, which don't have a good interpretation because this is a log–level regression. But we can compare them across regressions, which tells us differences in expected hotel price in the very center of the city. The results suggest that prices are almost 50 log points (60%) higher during the November weekend than on the November weekday, and they are 15% higher during the June weekend.

So it seems that guests are more willing to pay extra to be close to the city center during the November weekend, and perhaps also during the December holidays. Why do we see these differences? We can only speculate. Perhaps the weekend makes distance from the city center more undesirable for tourists when the weather is cold.

Before we conclude from the comparisons across time, let's pause for an important technical issue. When comparing regression results across time, we should always be careful with the observations we actually compare. Here the question is whether the regressions for the different dates are estimated for the same hotels. Looking at the number of observations, we see that there must be some differences: there are more hotels for the November weekday in the data than for the November weekend. (Even if the number of observations was the same, the hotels themselves may be different.)

This difference could be important: hotels with available rooms at a weekend or during a holiday could be different in a non-random way. Variation in demand for hotel rooms makes available hotels vary by dates. This is an illustration of potential selection bias due to a non-random sampling, a concept we introduced in Chapter 1, Sections 1.7 and 1.8.

To compare apples to apples, we re-estimated the same three regressions with hotels that are observed at all four times. Table 9.4 shows the results.

**Table 9.4** External validity – comparing dates 2

| Variables          | (1)<br>2017-NOV-<br>weekday | (2)<br>2017-NOV-<br>weekend | (3)<br>2017-DEC-<br>holiday | (4)<br>2018-JUNE-<br>weekend |
|--------------------|-----------------------------|-----------------------------|-----------------------------|------------------------------|
| Distance spline <2 | −0.28**<br>(0.058)          | −0.44**<br>(0.055)          | −0.40**<br>(0.045)          | −0.28**<br>(0.053)           |
|                    | −0.03<br>(0.049)            | −0.02<br>(0.041)            | −0.01<br>(0.031)            | −0.03<br>(0.039)             |
| Constant           | 5.02**<br>(0.068)           | 5.52**<br>(0.069)           | 5.19**<br>(0.067)           | 5.12**<br>(0.078)            |
| Observations       | 98                          | 98                          | 98                          | 98                           |
| R-squared          | 0.291                       | 0.434                       | 0.609                       | 0.332                        |

**Note:** Hotels available for all four dates only. Dependent variable is log price, distance is entered as spline with a knot at 2 miles. Robust standard error estimates in parentheses. \*\* p*<*0.01, \* p*<*0.05.

**Source:** hotels-europe dataset. Vienna, reservation price for November and December 2017, June 2018.

First note the number of observations: we now have the same 98 hotels for all four dates, and so selection is not an issue anymore. The results turn out be rather similar: weekend patterns in November and December look a bit different now with a stronger price slope (*−*0.44 and *−*0.40

versus *−*0.28 log units). What can we conclude from these results about the external validity of our findings? While we can't tell how the price–distance pattern would look like in the future in Vienna, we saw some instability in the pattern from weekdays to weekends. If we want to generalize the pattern into some future situation, we now know that we need to pay attention to dates. More generally, the instability in the pattern we uncovered highlights the fact that the pattern may very well change in other future situations. As important as differences in the price–distance pattern were differences in the intercept. Those differences reflect the fact that prices at weekends and during the holiday season tend to be higher overall. This is important if we want to use coefficients from one day to predict prices on another day: such predictions may be off by a large amount.

External validity across space is another potential question we may be interested in. To show some examples, we estimated the same regression for the same date (November 2017 weekday) in two more cities, Amsterdam and Barcelona. Table 9.5 shows the results.

| <b>Table 9.5</b> External validity – comparing cities |                       |                          |                          |
|-------------------------------------------------------|-----------------------|--------------------------|--------------------------|
| <b>Variables</b>                                      | <b>(1)<br/>Vienna</b> | <b>(2)<br/>Amsterdam</b> | <b>(3)<br/>Barcelona</b> |
| Distance spline <2                                    | −0.31 **<br>(0.038)   | −0.27 **<br>(0.040)      | −0.06<br>(0.034)         |
| Distance spline 2–7                                   | 0.02<br>(0.033)       | 0.03<br>(0.037)          | -0.05<br>(0.058)         |
| Constant                                              | 5.02 **<br>(0.042)    | 5.24 **<br>(0.041)       | 4.67 **<br>(0.041)       |
| Observations                                          | 207                   | 195                      | 249                      |
| R-squared                                             | 0.314                 | 0.236                    | 0.023                    |

**Note:** Dependent variable is log price, distance is entered as spline with a knot at 2

miles. Robust standard error estimates in parentheses. \*\* p*<*0.01, \* p*<*0.05.

**Source:** hotels-europe dataset. November 2017, weekday.

The slope coefficients are quite similar from Vienna to Amsterdam. Among hotels within 2 miles from the city centers, those that are 1 mile further away from the center are, on average, 35 percent (around 30 log points) less expensive. However, Barcelona is very different: there seems to be no difference in prices by distance from the city center. Confidence intervals do not overlap. Prices in Barcelona decline little as we consider hotels further away from the center (around the famous Las Ramblas). This could come from different city structure, or a variety of other reasons.

In terms of space, external validity seems weak. Patterns found in Vienna may work out fine in some, but not all, other cities. Hence the external validity of Vienna results is much weaker regarding space than it is regarding time.

Finally, we can compare hotels with another type of accommodation, apartments, that were also advertised on the price comparison website we used to collect our data. The data are from the same city (Vienna) for the same date (November weekday). Similarly to hotels, we restricted apartments to those with 3 to 4 stars. Table 9.6 shows the results.

**Table 9.6** External validity – accommodation types

| <b>Variables</b>    | <b>(1)</b>    | <b>(2)</b>        |
|---------------------|---------------|-------------------|
|                     | <b>Hotels</b> | <b>Apartments</b> |
| Distance spline <2  | -0.31 **      | -0.26 **          |
|                     | (0.035)       | (0.069)           |
| Distance spline 2–7 | 0.02          | 0.12              |
|                     | (0.032)       | (0.061)           |
| Constant            | 5.02 **       | 5.15 **           |
|                     | (0.044)       | (0.091)           |
| Observations        | 207           | 92                |
| R-squared           | 0.314         | 0.134             |

**Note:** Dependent variable is log price, distance is entered as spline with a knot at 2 miles. Robust standard error estimates in parentheses. \*\* p*<*0.01, \* p*<*0.05.

**Source:** hotels-europe dataset. Vienna, November 2017, weekday.

Again, the patterns are quite similar across the two groups, which here differ by accommodation type. Among hotels and apartments within 2 miles of the city center, those that are 1 mile further away tend to be around 30 percent (26 vs. 31 log points) less expensive. The 95% confidence intervals overlap to a great extent. Among apartments that are more than 2 miles away from the center, those that are 1 mile further away are not less expensive; in this data they are actually slightly more expensive, although the 95% confidence intervals contain zero.

Let us summarize how we now think about external validity. We started by showing a pattern for a particular lodging type, time, and city. We then continued and looked for evidence of the same pattern for other dates, locations, and types. We found some additional variation to what is suggested by statistical inference. In particular, external validity across dates and types seems fairly solid, but across space seems moderate: the patterns in our data may not transfer to other cities.

# **9.8 Main Takeaways**

The confidence interval (CI) is the most useful tool for statistical inference of regression coefficients.

- *•* The standard error of <sup>a</sup> slope coefficient estimate is smaller (its CI is narrower) the more observations we have, the larger the spread (standard deviation) of *x*, and the larger the R-squared (smaller residual standard deviation).
- *•* We should use heteroskedasticity-robust standard errors unless we have <sup>a</sup> good reason to do otherwise.

### **PRACTICE QUESTIONS**

- **1.** The SE of ˆ*β* in the simple regression is larger, the smaller the standard deviation of *x*. Why?
- **2.** The SE of ˆ*β* in the simple regression is larger, the smaller the R-squared of the regression. Why?
- **3.** The 95% CI for ˆ*β* in the simple regression is narrower, the more observations we have in the data. Why?
- **4.** Which one is narrower the 95% CI for ˆ*β* or the 90% CI for ˆ*β*? Why?
- **5.** The 95% CI for ˆ*y* in the simple regression is narrower, the closer *x* is to its average. Why?
- **6.** What additional uncertainty do we have when we want to predict *y<sup>j</sup>* instead of ˆ*y<sup>j</sup>* in the simple linear regression?
- **7.** What's a false positive for *H*0: *β* = 0 in the regression *y <sup>E</sup>* = *α* + *βx*? Give an example.
- **8.** What's a false negative for *H*0: *β* = 0 in the regression *y <sup>E</sup>* = *α* + *βx*? Give an example.
- **9.** Which is a more conservative rule for rejecting *H*0: *β* = 0: a 5% level of significance or a 1% level of significance? Why?
- **10.** When exploring potential associations in the data, we often allow a more lenient criterion for rejecting *H*0: *β* = 0 than when we want to prove beyond reasonable doubt that an association exists. Give an example and argue why the difference in the rules makes sense.
- **11.** We estimate a regression of log hourly wage on a binary "female" variable on a random sample of employees in computer science occupations in the USA in 2014. The slope coefficient estimate is *−*0.15; its 95% CI is [*−*0.18,*−*0.12]. Interpret these results.
- **12.** In the previous regression, the software reports a p-value of 0.000 next to the slope coefficient. What does this mean?
- **13.** Interpret the coefficient estimate on the first piecewise linear spline and the confidence interval you create around it in Table 9.5 in our **How stable is the hotel price–distance to center relationship?** case study.
- **14.** In Table 9.5 in our **How stable is the hotel price–distance to center relationship?** case study, the coefficient estimates on the first piecewise linear spline are different for Vienna and Amsterdam in the data. Can you reject the hypothesis that they are the same in the general pattern represented by the data?
- **15.** In Table 9.5 in our **How stable is the hotel price–distance to center relationship?** case study, the coefficient estimates on the first piecewise linear spline are different for Vienna and Barcelona in the data. Can you reject the hypothesis that they are the same in the general pattern represented by the data?

### **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Replicate the case study of patterns of earnings by gender and age using data on employees in the same occupation (market research analysts and marketing specialists) for another year. Use another CPS Morg file (www.nber.org/data/morg.html) to pick another year in the USA. Carry out the analysis and compare your results to what we found for the USA in 2014. [\*]
- **2.** Replicate the case study of patterns of earnings by gender and age using data on employees in the same occupation in another country. For a different country find and use survey data on

earnings, hours, and occupations that represent the population of interest. If possible, pick an occupation close to market research analysts and marketing specialists. Carry out the analysis and compare your results to what we found for the USA in 2014. [\*\*]

- **3.** Replicate the case study of patterns of earnings by gender and age using data on employees in another occupation. Use the same 2014 USA CPS Morg file, carry out the same sample selection steps, and create the same variables, but select another occupation group. Go on the USA Census website to see which codes refer to which occupations. Carry out the analysis and compare your results to what we found for market research analysts. [\*]
- **4.** Use the hotels-europe dataset and pick a European city (not Vienna). Select a sample that is appropriate for a couple searching for a good deal among 3-to-4-star hotels not very far from the center. Show a lowess regression for the pattern between log hotel price and ratings. Estimate a simple linear regression and alternative regressions that better fit the nonlinear pattern. Visualize the confidence interval around the regression lines together with the lowess regression, and decide which specification is the best approximation. [\*]
- **5.** Use the wms-management-survey dataset and pick a country. Estimate a linear regression with the management quality score and employment. Interpret the slope coefficient, create its 95% CI, and interpret that, too. Explore potential nonlinearities in the patterns of association by lowess. Estimate a regression that can capture those nonlinearities, and carry out a test to see if you can reject that the linear approximation was good enough for the population of firms represented by the data. [\*\*]

### **REFERENCE AND FURTHER READING**

For a recent review on the extent and potential causes of gender differences in earnings, see Bertrand (2018).

### **9.U1 UNDER THE HOOD: THE SIMPLE SE FORMULA FOR REGRESSION INTERCEPT**

The simple formula for the SE for the intercept of a simple linear regression *y <sup>E</sup>* = *α* + *βx* is

$$SE(\hat{a}) = Std[e] \sqrt{\frac{1}{n} + \frac{(\bar{x})^2}{nVar[x]}} \quad (9.16)$$

This is similar to the standard error of the slope coefficient with two differences: the additional <sup>1</sup> *n* term and the (¯*x*) in the numerator (note that √ *Var*[*x*] = *Std*[*x*]). The first of these two new elements makes the relation of the standard error to the number of observations stronger. The larger *n*, the smaller *SE*(*α*ˆ) because of both *n* in the denominator and this new <sup>1</sup> *n* term. The second element makes the standard error depend on the mean value of *x*. One way to understand its role is to acknowledge that the intercept is estimated for *y <sup>E</sup>* when *x* = 0. The larger (¯*x*) , the further away it is from zero, in any direction. The further away zero is from typical *x* values in the data, the larger is the uncertainty as to where the intercept could be in the population, or general pattern, represented by the data.

As always, the simple formula is not the right formula in general. In cross-sectional regressions we should use the robust formula instead. We don't show that formula here; standard statistical software packages have it and compute it easily.

### **9.U2 UNDER THE HOOD: THE LAW OF LARGE NUMBERS FOR ˆβ**

Recall from Under the Hood section 5.U1 that the Law of Large Numbers tells us that the sample average of a variable is very close to its mean in the population (or general pattern) the data represents if the sample is large; the larger the sample, the closer they are.

$$\bar{x} = \frac{1}{n} \sum_{i=1}^n x_i \rightarrow E[x] \text{ in probability} \quad (9.17)$$

where *<sup>E</sup>*[*x*] means the expected value of *<sup>x</sup>* (its mean value in the population), and *→* in probability ("convergence in probability") means that the left-hand side of the formula approaches the right-hand side, with probability 1 if *n* goes to infinity. Another notation of the same thing is that the "probability limit," abbreviation *plim*, of the sample average is the expected value:

$$plim(\bar{x}) = E[x] \quad (9.18)$$

Considering the simple linear regression *y <sup>E</sup>* = *α* + *βx*, the corresponding Law of Large Numbers for ˆ*β* tells us that ˆ*β* is very close to *β* in the population (or general pattern) the data represents if the sample is large; the larger the sample, the closer they are.

$$plim(\hat{\beta}) = \beta \quad (9.19)$$

The OLS formula for ˆ*β* is

$$\hat{\beta} = \frac{\frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})(y_i - \bar{y})}{\frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})^2} \quad (9.20)$$

∑*n* The important insight is that this is the ratio of two averages. The Law of Large Numbers applies to both the numerator and the denominator:

$$plim \left( \frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})(y_i - \bar{y}) \right) = Cov[x, y] \quad (9.21)$$

where *Cov*[*x, y*] is the covariance in the population. (Note the specific meaning of *Cov* here: in the text it could refer to the covariance in the data; here it is reserved to refer to the covariance in the population.)

Similarly,

$$plim \left( \frac{1}{n} \sum_{i=1}^n (x_i - \bar{x})^2 \right) = Var[x] \quad (9.22)$$

where *Var*[*x*] is the variance in the population (again, note that *Var*[*x*] here means the variance in the population).

There is one more result to use: if both the numerator and the denominator converge in probability to some number, their ratio converges in probability to the ratio of those two numbers. This is called the Slutksy theorem (named after the Russian statistician–mathematician–economist Evgeny Slutksy). Thus,

$$plim \hat{\beta} = \frac{Cov[y, x]}{Var[x]} = \beta, \quad (9.23)$$

# **9.U3 UNDER THE HOOD: DERIVING SE(ˆβ) WITH THE CENTRAL LIMIT THEOREM**

Recall from Chapter 5, Under the Hood section 5.U1 that the Central Limit Theorem (CLT) states that, in large enough samples, the average is distributed normally around its expected value, and the variance of this normal distribution is related to the variance of the original variable that makes up the average.

Formally, the CLT states that

$$\bar{x} \stackrel{\mathcal{A}}{\sim} N \left( E[x], \frac{1}{n} Var[x] \right) \quad (9.24)$$

Recall that the normal distribution result holds regardless of the distribution of those original variables. The variance of this normal distribution, which is the square of its standard deviation across repeated samples, is equal to the variance of *x* itself divided by *n*. Thus we can estimate it from the data. That's why we can have a formula for the SE of ¯*x*: all of its elements can be estimated from the data we have.

$$SE(\bar{x}) = \sqrt{\frac{Var[\bar{x}]}{n}} = \frac{Std[\bar{x}]}{\sqrt{n}} \quad (9.25)$$

The CLT for regression coefficients follows the same logic. The estimated slope coefficient follows a normal distribution around its value in the population; this distribution is across many repeated samples if those samples are large. Thus the standard error of the regression coefficient is the standard deviation of this distribution, which is the square root of the variance.

It turns out that the general formula for the distribution is

$$\hat{\beta} \stackrel{A}{\sim} N \left( \beta, \frac{E[e^2(x - E[x])^2]}{n(Var[x])^2} \right) \quad (9.26)$$

where *e* denotes the regression residual. This is actually the robust formula for the standard error that we need to use in regressions using cross-sectional data. It is complicated and thus we don't interpret it. But we can recognize the three elements in it that we emphasized: the spread of the residuals is embedded in the formula in the numerator, and the number of observations and the variance of *x* is in the denominator.

The general formula simplifies to the simple formula we show in the text if *E*[*e* (*<sup>x</sup> − <sup>E</sup>*[*x*])<sup>2</sup> ] = *E*[*e* ]*E*[(*<sup>x</sup> − <sup>E</sup>*[*x*])<sup>2</sup> ], which is nothing else than *Var*[*e*]*Var*[*x*], where *Var*[*e*] is the variance of the regression residuals:

$$\hat{\beta} \stackrel{\mathcal{A}}{\sim} N\left(\beta, \frac{Var[e]}{nVar[x]}\right) \quad (9.27)$$

That additional assumption is one of homoskedasticity. The formula *E*[*e* (*<sup>x</sup> − <sup>E</sup>*[*x*])<sup>2</sup> ] is the expected value of the product of *e* and (*<sup>x</sup> − <sup>E</sup>*[*x*])<sup>2</sup> . *e* is the square of the residual, measuring how far it is from the regression line. If the spread of the residuals around the regression line is the same for all values of *x* (the assumption of homoskedasticity), the squared value of the residual is expected to be the same for all values of *<sup>x</sup>*. This is expected to be the same for all values of (*<sup>x</sup> − <sup>E</sup>*[*x*])<sup>2</sup> , too. And then the expected value of the product of the two is equal to the product of the two expected values: *E*[*e* (*<sup>x</sup> − <sup>E</sup>*[*x*])<sup>2</sup> ] = *E*[*e* ]*E*[(*<sup>x</sup> − <sup>E</sup>*[*x*])<sup>2</sup> ].

From this we get the simple formula of the standard error by taking the square root of the variance in the normal distribution:

$$SE(\hat{\beta}) = \frac{Std[e]}{\sqrt{n}Std[x]} \quad (9.28)$$

### **9.U4 UNDER THE HOOD: DEGREES OF FREEDOM ADJUSTMENT FOR THE SE FORMULA**

As we introduced in Chapter 5, the simple standard error formula for the estimated ¯*x* is

$$SE(\bar{x}) = \frac{Std[x]}{\sqrt{n}} \quad (9.29)$$

Here we introduced the simple standard error formula for ˆ*β* in a simple regression:

$$SE(\hat{\beta}) = \frac{Std[e]}{\sqrt{n}Std[x]} \quad (9.30)$$

Both have *√ <sup>n</sup>* in the denominator. However, statistical software packages don't divide by *√ n*. For *SE*(¯*x*) the correct formula uses *√ <sup>n</sup> −* <sup>1</sup> instead of *√ n*. For *SE*(*α*ˆ) and *SE*( ˆ*β*) the correct formula uses *√*

*<sup>n</sup> −* <sup>2</sup>. Why, and how much does this matter? The number less than *n* that is used in the denominator is called the **degrees of freedom**, abbreviated as **df**. Thus, the degrees of freedom for *SE*(¯*x*) is *df* <sup>=</sup> *<sup>n</sup> −* <sup>1</sup>; the degrees of freedom for both *SE*(*α*ˆ) and *SE*( <sup>ˆ</sup>*β*) is *df* <sup>=</sup> *<sup>n</sup> −* <sup>2</sup>.

The idea is that we need some data to use for estimates that are included in the standard error formula, and thus we are left with less data once we have estimated those. Degrees of freedom means the number of "free" observations we are left with after considering the fact that we need to estimate those other things. For example, we need ¯*x* in the formula for *SE*(¯*x*). If we didn't have to estimate ¯*x* but knew it somehow, we would have more information in *n* observations to calculate *SE*(¯*x*). But we don't know it, so we need to use data to estimate it. Degrees of freedom acknowledges this and takes out one for each and every object within the SE formulae that needs to be estimated.

For *SE*(¯*x*) we need one thing: ¯*x*, because we have *Std*[*x*] that in turn needs ¯*x*: *Std*[*x*] has ∑(*x<sup>i</sup> <sup>−</sup>*¯*x*) in its numerator.

For *SE*( ˆ*β*) we need *Cov*[*y, x*] and *Var*[*x*], and they need ¯*x* and ¯*y*. That's two things to calculate from

the data (*Var*[*x*] has ∑(*x<sup>i</sup> <sup>−</sup>* ¯*x*) in its numerator and *Cov*[*y, <sup>x</sup>*] has ∑(*y<sup>i</sup> <sup>−</sup>* ¯*y*)(*x<sup>i</sup> <sup>−</sup>* ¯*x*) in its numerator). How much does this matter? Not much for simple regressions. Dividing by *√ <sup>n</sup>* or *√ <sup>n</sup> <sup>−</sup>* <sup>1</sup> or *<sup>√</sup> <sup>n</sup> −* <sup>2</sup> is practically the same for the data we use. In very small datasets this may matter, but in very small datasets the standard error formulae are likely to be wrong anyway. At the same time, the degrees of freedom correction may matter in methods that have many objects estimated at the same time; we will start discussing such models in the next chapter.