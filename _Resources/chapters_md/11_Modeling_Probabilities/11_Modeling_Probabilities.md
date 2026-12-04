# **11 Modeling Probabilities**

### **When and how to use regression to analyze conditional probabilities, and when and how to use alternative methods for this purpose**

#### **Motivation**

Does smoking make you sick? And can smoking make you sick in late middle age even if you stopped years earlier? You have data on many healthy people in their fifties from various countries, and you know whether they stayed healthy four years later. You have variables on their smoking habits, their age, income, and many other characteristics. How can you use this data to estimate how much more likely non-smokers are to stay healthy? How can you uncover if that depends on whether they never smoked or are former smokers? And how can you tell if that association is the result of smoking itself or, instead, underlying differences in smoking by education, income, and other factors?

You are tasked to understand what drives employee churn: the fact that some employees leave the company shortly after they're hired while other employees stay with the firm. You have access to data from the company on all employees that were hired in the past five years, and you know a lot about them. How can you use this data to uncover important predictors of employee churn? How should you define your *y* variable here? How should you specify and estimate a model that can uncover patterns of association between *y* and those right-hand-side variables?

This chapter discusses probability models: regressions with binary *y* variables. In a sense, we can treat a binary *y* variable just like any other variable and use regression analysis as we would otherwise. But the fact that *y* is binary allows for a different interpretation of the results of such regressions, and it may make us use alternative ways to evaluate its fit. Moreover, with a binary *y* variable, we can estimate nonlinear probability models instead of the linear one. Data analysts need to have a good understanding of when to use these different probability models, and how to interpret and evaluate their results.

This chapter starts with the linear probability model, and we discuss the interpretation of its coefficients. Linear probability models are usually fine to uncover average associations, but they may be less good for prediction. The chapter introduces the two commonly used alternative models, the logit and the probit. Their coefficients are hard to interpret; we introduce marginal differences that are transformations of the coefficients and have interpretations similar to the coefficients of linear regressions. We argue that linear probability, logit, and probit models often produce very similar results in terms of the associations with explanatory variables, but they may lead to different predictions. We end by explaining how data analysts can analyze more complicated *y* variables, such as ordinal qualitative variables or duration variables, by turning them into binary ones and estimating probability models.

The case study **Does smoking pose a health risk?** examines the difference between how likely smokers and non-smokers are to remain healthy among 50- to 60-year-old Europeans. This case study uses the share-health dataset and illustrates the use of the linear probability model, the logit, and the probit. We show their applications when our goal is to uncover the average difference in the probability conditional on other variables, and when our goal is predicting the probability. In a short case study, **Are Australian weather forecasts well calibrated?**, we look at a way to evaluate probability predictions.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* identify problems that call for and lend themselves to analysis by probability models;
- *•* estimate linear probability models as well as logit and probit models;
- *•* interpret the coefficients of linear probability models;
- *•* estimate marginal differences from logit and probit models and interpret them;
- *•* estimate predicted probabilities and conduct simple evaluation of models based on those predictions.

## **11.1 The Linear Probability Model**

Often, the *y* variable of our analysis denotes an event: whether something happens or not. Examples include whether an internet user follows up on an online ad, whether an employee stays with the company for two years or more, or whether a debtor defaults on their debt. **Conditional probabilities**, introduced in Chapter 4, Section 4.3, capture how the probability of such an event depends on the value of the conditioning variable, or variables. Events are represented by binary variables in data: *y* = 0 or 1. Thus, when we are interested in how the probability of the occurrence of the event depends on the values of *<sup>x</sup>*, we want to know *<sup>P</sup>*[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*].

Recall that the expected value of a 0–1 binary variable is also the probability that it is one. In other words, the average of a 0–1 variable is equal to the relative frequency of the value 1 among all observations. For example, an average of 0.5 corresponds to 50% of the observations being one; an average of 0.1 corresponds to 10% of ones. This is true whether the expectation, and thus the probability, is unconditional or conditional on some *x* variable(s). In notation, when *y* = 0 or 1, then

$$E[y] = P[y = 1] \quad (11.1)$$

$$E[y|x] = P[y = 1|x] \quad (11.2)$$

For this reason the linear regressions with binary dependent variables show not only differences in expected *y* by *x*, but also differences in the probability of *y* = 1 by *x*. Because of this additional interpretation, a linear regression with a binary *y* is also called a **linear probability model** (LPM). A linear probability model with two or more explanatory variables is

$$v^p = \beta_0 + \beta_1 x_1 + \beta_2 x_2 + \cdots \quad (11.3)$$

$$y^P = P[y = 1 | \dots] \quad (11.4)$$

In other words, *y P* denotes the probability that the dependent variable is one, conditional on the right-hand-side variables of the model. In effect, *y P* is a shorthand replacing *y E* . *y <sup>E</sup>* would be fine here, too, but *y P* conveys the message that *y E* is not only a conditional expectation but also a conditional probability.

In this model *β*<sup>1</sup> shows the difference in the probability that *y* = 1 for observations that are different in *x*<sup>1</sup> but are the same in terms of *x*<sup>2</sup> and all other right-hand-side variables. This interpretation is in addition to what's still true: average difference in *y* corresponding to differences in *x*<sup>1</sup> with the other right-hand-side variables being the same.

Just like any multiple linear regression, linear probability models allow for explanatory variables in logs, piecewise linear splines, polynomials, interactions, and so on. The interpretation of coefficients in such more complex models remains the same, with the added feature that differences in average *y* are also differences in the probability that *y* = 1. Similarly, all formulae and interpretations for standard errors, confidence intervals, hypotheses, and p-values of tests are the same. Linear probability models are not really different models: they are the same old linear regressions, only they allow for a specific interpretation beyond what's usual.

However, because of the binary nature of *y*, the linear probability model has some issues. Less importantly, it is always heteroskedastic. Therefore, we should always estimate robust standard errors. The more important issue will concern the range of predicted values in an LPM, as we will discuss in the next section.

#### **11.2 Predicted Probabilities in the Linear Probability Model**

Predicted values from linear probability models are **predicted probabilities**. Their interpretation is the estimated probability that *y* = 1 for observations with the particular value of the right-hand-side variables. Let's denote the predicted probability by ˆ*y P* . In the linear probability model with two or more explanatory variables, it is

$$\hat{\mathbf{v}}^P = \hat{\mathbf{B}}_0 + \hat{\mathbf{B}}_1 \mathbf{x}_1 + \hat{\mathbf{B}}_2 \mathbf{x}_2 + \cdots \quad (11.5)$$

Let's pause a little bit to consider this terminology and notation. ˆ*y P* is of course the usual predicted value from the linear regression. And, thus, it is the predicted mean of *y*, conditional on the values of the *x* variables. With quantitative *y*, this mean is what we would expect for an observation with those *x* values. However, *y* is binary here, so we can never expect its mean value for any observation. The mean value of *y* is a probability between zero and one; for any particular observation, the value of *y* is never between zero and one but is either zero or one. Hence the new term (predicted probability) and notation (ˆ*y P* ).

So predicted values from the linear probability model are predicted probabilities. And, therefore, they need to be between zero and one; they cannot be negative, and they cannot be greater than 1. The problem is that, in some linear probability models, ˆ*y <sup>P</sup>* may be less than zero or more than one. The problem follows from the linear relation between the *x* variables and *y P* .

This is an issue for some linear probability models but not for others. ˆ*y P* likely goes below 0 or above 1 if the model includes an *x* variable that is not bounded in the sense that it can take any value, including large positive values or large negative values. Many quantitative variables are not bounded, including income or wealth of individuals, sales of companies, GDP of countries. A line fitted with such an *x* variable would sooner or later go above ˆ*y <sup>P</sup>* = 1 or below ˆ*y <sup>P</sup>* = 0, unless, of course, its slope is zero, but that's rare. On the other hand, ˆ*y <sup>P</sup>* may stay between zero and one for linear probability models if all *x* variables are bounded. Some regression models have a combination of binary righthand-side variables that makes them free of this problem. They are called **saturated models**; we'll discuss them in a little more detail in Under the Hood section 11.U1.

When the goal is to predict probabilities, linear probability models that produce ˆ*y <sup>P</sup> <* 0 or ˆ*y <sup>P</sup> >* 1 are clearly a problem. Note that the issue is whether the model may yield such predictions for observations not only in the particular data used for estimation but also in the data we would use for prediction. A linear probability model with unbounded *x* variables that happens not to produce such ˆ*y P* values in our data may still be problematic later on as observations used for prediction may have such *x* values.

At the same time, the fact that predicted probabilities may go below zero or above one is not an issue when the goal is to uncover patterns of association. Predicted probabilities do not play a direct role in uncovering differences in the probability of the *y* = 1 event corresponding to differences in the *x* variables. In fact, as we shall see at the end of this chapter, more complex models that deal with the prediction issue often produce very similar patterns of association to linear probability models. Thus, however imperfect, linear probability models are very useful. They are not only the simplest way to uncover associations with binary dependent variables, but they tend to be just as good as more complicated models for that purpose.

Before illustrating predicting probabilities with our case study and moving on to other kinds of probability models, let's introduce the concept of **classification**. Classification is another kind of prediction with binary *y* variables. Instead of predicting the probability of *y* = 1 for target observations, the goal of classification is to put target observations into the *y* = 1 or *y* = 0 category. We can do that once a predicted probability is available: we can put the observation in the *y* = 1 category if the predicted probability of *y* = 1 is high, and we can put it in the *y* = 0 category if the predicted probability is low. What constitutes high and low is a decision to be made, with important consequences for the classification. For this and other related reasons, classification has its own problems and solutions. We restrict our attention to predicting probabilities in this chapter; we'll discuss classification in Chapter 17.

#### **Review Box 11.1 Linear probability model**

- *•* Linear probability models (LPM) are linear regressions with binary dependent variables: *<sup>y</sup>* <sup>=</sup> <sup>0</sup> or
  - 1.
- *•* The LPM specifies the conditional probability of *<sup>y</sup>* <sup>=</sup> <sup>1</sup>, denoted as *<sup>y</sup> P* , as a linear function:

$$y^P = \beta_0 + \beta_1 x_1 + \beta_2 x_2 + \cdots$$

- *• <sup>β</sup>*<sup>0</sup> shows the probability that *y* = 1 for observations with all explanatory variables zero.
- *• <sup>β</sup>*<sup>1</sup> shows how much higher the probability of *y* = 1 is for observations with one unit higher *x*<sup>1</sup> and the same value for all other explanatory variables *x*2, …
- *•* Linear probability models predict the probability of *<sup>y</sup>* <sup>=</sup> <sup>1</sup> for values of the *<sup>x</sup>* variables:

$$\hat{y}^P = \hat{\beta}_0 + \hat{\beta}_1 x_1 + \hat{\beta}_2 x_2 + \cdots.$$

- *•* The predicted probability from an LPM may be less than zero or larger than one, which is a problem for prediction but not for uncovering associations.

# **11.A1 CASE STUDY – Does Smoking Pose a Health Risk?**

#### *Question, data, linear probability model estimates*

The question of the case study is whether and by how much smokers are less likely to stay healthy than non-smokers. We focus on people of age 50 to 60 who consider themselves healthy, and four years later we look at which of them are still considered healthy and which changed their answer to "not healthy." Ultimately, we would like to uncover the extent to which smoking leads to deteriorating health. This is observational data, so uncovering that effect is difficult. Even if we can't unambiguously estimate the effect of smoking, we may be able to uncover associations that can get us closer to learn about the effect.

This case study uses the share-health dataset, from the SHARE survey (Survey for Health, Aging and Retirement in Europe; www.share-project.org). SHARE is a longitudinal survey studying the process of aging on a large sample of individuals across many European countries. It is a harmonized survey: questions were asked the same way in each country. It has interviewed individuals every two years since 2004. The design of the SHARE survey is similar to longitudinal surveys of aging in other countries, including the Health and Retirement Study that we used for illustration in Chapter 3, Section 3.D1.

SHARE is a complicated dataset to work with. Luckily, some of its most important variables are accessible in a simpler dataset called easySHARE. easySHARE contains basic demographic information on all individuals, their perceived health, whether they smoked at the time of the interview, whether they smoked earlier, and a few other interesting variables.

Our data contains all individuals in the SHARE dataset who participated both in 2011 ("wave 4") and in 2015 ("wave 6"), were 50 to 60 years old in 2011, and said that they were in good health in 2011. We define the binary variable staying healthy by considering whether the same individual reported to be in good health in 2015 too; *y* = 1 if the individual remained in good health, and *y* = 0 if not. To be precise, respondents rate their health on a scale with 5 options, from excellent to poor. We defined an individual to be of good health if reported health was excellent or very good.

The data has 3272 individuals who reported to be in good health in 2011 and participated in the 2015 survey. Of those, body weight is missing for 163 people, and we will use that information in one of our regressions, so we restrict our data to the 3109 people with valid information for all variables. The individuals are from 14 European countries. Thus the population represented by this data are 50- to 60-year-old individuals from these 14 European countries who consider themselves healthy. 60% of individuals stayed healthy according to our definition. 22% were smokers in 2011; 49% reported to have ever smoked.

First, we estimated a linear probability model with being healthy in 2015 as the binary dependent variable and whether the individual is a current smoker in 2011 as the only explanatory variable – also a binary variable. The linear probability model has the following form:

$$\text{stayshealthy}^P = \alpha + \beta \times \text{currentsmoker} \quad (11.6)$$

Second, we included another binary variable in the regression – whether the individual ever smoked:

$$\text{stayshealthy}^P = \beta_0 + \beta_1 \times \text{currentsmoker} + \beta_2 \times \text{eversmoked} \quad (11.7)$$

Table 11.1 shows the results.

| <b>Table 11.1</b> Probability of staying healthy |                              |                              |
|--------------------------------------------------|------------------------------|------------------------------|
| <b>Variables</b>                                 | <b>(1)<br/>Stays healthy</b> | <b>(2)<br/>Stays healthy</b> |
| Current smoker                                   | −0.070**<br>(0.021)          | −0.079**<br>(0.025)          |
| Ever smoked                                      |                              | 0.014<br>(0.020)             |
| Constant                                         | 0.620**<br>(0.010)           | 0.615**<br>(0.012)           |
| Observations                                     | 3109                         | 3109                         |

**Note:** Linear probability model. Robust standard error estimates in parentheses.

\*\* p*<*0.01, \* p*<*0.05.

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011.

According to column (1), 62% of non-smokers stayed healthy (the constant); smokers were 7 percentage points less likely to stay healthy (the slope), which means that 55% of them stayed healthy. The 95% confidence interval around the slope parameter is [*−*<sup>0</sup>*.*11*, −*<sup>0</sup>*.*03] implying that we can be 95% confident that smokers in the population represented by our dataset stay healthy with a lower probability of 3 to 11 percentage points. This is a relatively wide confidence interval. Nevertheless, it does not contain zero so we can be quite confident that smokers are less likely to stay healthy in the population represented by this dataset (50–60-year-old people from 14 European countries who consider themselves healthy).

We show the scatterplot and the regression line that correspond to this simple regression in Figure 11.1, primarily for educational purposes. The scatterplot looks funny: all data points are in one of the four corners. That is because both the dependent variable and the explanatory variable are binary; thus any observation can have one of only four combinations of two zero–one values. To visualize the distribution of observations across these four value-combinations, the size of the four dots is proportional to their frequency in the data. The regression line looks funny, too: it connects two points that are the two predicted probabilities: the fraction that stayed healthy among nonsmokers and the 7-percentage-points lower fraction among smokers. The slope of the line is the difference between these two probabilities as the difference in the two *x* values is one (one minus zero).

![](_page_6_Figure_2.jpeg)

**Figure 11.1** Staying healthy and smoking – scatterplot and regression line

**Note:** Linear probability model with a single binary right-hand-side variable (whether current smoker). **Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011. N=3109.

The regression in column (2) of Table 11.1 adds whether people ever smoked. Interpreting the coefficients of this regression is a little tricky. The coefficient on *current smoker* shows the difference in the probability of staying healthy comparing current smokers and current non-smokers who have the same value of the *ever smoked* variable. But note that among those who never smoked (*ever smoked* = 0) we cannot make this comparison because this group does not include current smokers. It is only among those that ever smoked (*ever smoked* = 1) that we can find both current smokers and current non-smokers. The current non-smokers in this group used to smoke but quit by the time we observe them (aged 50–60). Thus, the slope on *current smoker* in regression (2) shows that current smokers are 7.9 percentage points less likely to stay healthy than those that used to smoke but quit.

The coefficient on *ever smoked* in this regression compares people with the same current smoking status but with a different past smoking status. That comparison is possible only among current non-smokers. Thus this coefficient compares those who used to smoke but quit with those who have never smoked. The coefficient on *ever smoked* turns out to be positive, implying that in this dataset those who used to smoke but quit are 1.4 percentage points more likely to stay healthy than those who have never smoked. But the confidence interval contains zero, suggesting that in the population represented by the data, there may be no difference in staying healthy between those who have never smoked and those who used to smoke but quit.

To what extent is the difference between smokers and non-smokers due to smoking itself? Smokers and non-smokers may be different in many other behaviors and conditions, including how much they exercise, how much income they have, or in which of the 14 countries they live. Those behaviors and conditions may affect whether they stay in good health and thus make smoking and health appear related on top of the effect of smoking itself.

In order to get closer to uncovering the effect of smoking, we conditioned on observable characteristics in the regression. These variables are gender, age, years of education, income (measured as in which of the 10 income groups individuals belong within their country), body mass index (BMI, a measure of weight relative to height), whether the person exercises regularly, and, finally, the country in which they live. Gender, exercising, and country are qualitative variables and are entered as binary indicators. Age, years of education, income, and BMI are quantitative variables with many values. Age, years of education, and income are bounded quantitative variables here; BMI is not bounded, at least in principle (although we don't expect it to go to infinity).

We examined lowess regressions with staying healthy in order to decide in what functional form to include each of them in the regression. We show two of them below: lowess regressions with years of education (Figure 11.2a) and income (Figure 11.2b). To capture nonlinearity, we included education as a piecewise linear spline with knots at 8 and 18 years; while we included income in a linear way. As for additional variables, we entered age linearly, too, and body mass index (BMI) as a piecewise linear spline with knot at 35 (a high value showing obesity).

![](_page_7_Figure_4.jpeg)

**Figure 11.2** Education, income, and the probability of staying healthy – non-parametric regressions

**Note:** Non-parametric lowess regressions to investigate functional forms.

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011. N=3109.

> Table 11.2 shows the regression results. The table does not show the coefficients on the countries; they show important differences in the probability of staying healthy (conditional on the other right-hand-side variables), with the highest probabilities for Denmark, Austria, and Switzerland and lowest probabilities for Poland, Portugal, and Estonia. We don't show the constant, either, as it is not informative (it would refer to age zero, for example). Note that, similarly to the previous table we don't show the R-squared. In contrast with the standard way of presenting regression results with quantitative *y* variables, the R-squared is usually not shown with linear probability models. The reason is that the interpretation of the R-squared is not straightforward with a binary *y* variable; we'll return to this issue in Section 11.5.

**Table 11.2** Smoking and the probability of staying healthy – rich LPM

|              |                                 | (1)               |
|--------------|---------------------------------|-------------------|
| Variables    |                                 | Staying healthy   |
| Current      | smoker                          | − 0.061* (0.024)  |
| Ever         | smoked                          | 0.015 (0.020)     |
| Female       |                                 | 0.033 (0.018)     |
| Age          |                                 | − 0.003 (0.003)   |
| Years        | of education (if < 8 )          | − 0.001 (0.007)   |
| Years        | of education (if ≥ 8 and < 18 ) | 0.017** (0.003)   |
| Years        | of education (if ≥ 18 )         | − 0.010 (0.012)   |
| Income       | group                           | 0.008* (0.003)    |
| BMI          | (if < 35 )                      | − 0.012** (0.003) |
| BMI          | (if ≥ 35 )                      | 0.006 (0.017)     |
| Exercises    | regularly                       | 0.053** (0.017)   |
| Country      | indicators                      | YES               |
| Observations |                                 | 3109              |

**Note:** Linear probability model. For BMI and education, coefficients are slopes of the spline. Robust standard error estimates in parentheses. \*\* p*<*0.01, \* p*<*0.05.

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011.

In the regression in Table 11.2, the coefficient on currently smoking is –0.061. Comparing people who live in the same country, have the same gender, age, years of education, body mass index, and exercising habits, and belong to the same income group, those who smoke are 6 percentage points less likely to stay healthy. The 95% confidence interval is relatively wide [–0.108,–0.014], but it does not contain zero, suggesting that smoking is negatively related to staying healthy in the population represented by the data, even conditional on these other variables. Similarly to the simple regression results, there are no significant differences in staying healthy when comparing those who never smoked to those who used to smoke but quit.

The other coefficients are interesting, too. Conditional on their other characteristics included in the regression, women are 3.3 percentage points more likely to stay in good health, while age does not seem to matter in this relatively narrow age range of 50 to 60 years. Differences in years of education do not matter if we compare people with less than 8 years or more than 18 years, but it matters a lot in-between, with a one-year difference corresponding to 1.7 percentage points difference in the likelihood of staying healthy. Someone with 18 years of education is 17 percentage points more likely to stay healthy than someone with 8 years of education and the same gender, age, income, BMI, smoking, exercising, and country.

Income matters somewhat less, with a coefficient of 0.008. Someone with a top 10% income is thus 8 percentage points more likely to stay healthy than someone with the bottom 10% of income and the same gender, age, years of education, BMI, smoking, exercising, and country. Body mass index is related to staying healthy, with a coefficient of –0.012 below value 35. Thus someone with a BMI value of 25 (the upper value for normal weight) is 12 percentage points more likely to stay healthy than someone with a value of 35 (obese), with the other variables in the regression being the same. Finally, those who exercise regularly are 5.3 percentage points more likely to stay healthy, a difference similar to smoking (of opposite sign of course).

Figure 11.3 shows the histogram of the predicted probabilities. The predicted probability of staying healthy from this linear probability model ranges between 0.036 and 1.011. It thus does not stay between zero and one, surpassing 1, if only just marginally.

Differences in predicted probabilities of staying healthy come from differences in the values of the *x* variables in the regression. One by one the *x* variables are related to moderate differences in staying healthy. But they add up to make people very different in terms of the predicted probability. At the extremes, some people are predicted to stay healthy with a 98% or higher chance; other people are predicted to stay healthy with a 20% or lower chance. Looking at the composition of people in low and high predicted probability groups helps understand how this happens.

![](_page_9_Figure_6.jpeg)

**Figure 11.3** Histogram of the predicted probabilities

**Note:** Predicted probabilities are calculated from the rich linear probability model.

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011. N=3109.

In our case, people with the top 1% predicted probability in the data have no current smokers among them, are all women, have 17.3 years of education, on average, a BMI of 20.7, on average, tend to come from higher income groups, and 90% of them exercise. For these 31 individuals in the top 1%, predicted probabilities range between 0.942 and 1.011.

In contrast, people with the bottom 1% predicted probability in the data have 37.5% current smokers, 37.5% of them are women, have 7.6 years of education, on average, a BMI of 30.5, on average, tend to come from lower income groups, and only 19% of them exercise. For these 32 individuals in the bottom 1%, predicted probabilities range between 0.036 and 0.245.

# **11.3 Logit and Probit**

To circumvent the problem of predicting probabilities that are less than zero or greater than one, data analysts use two models as alternatives to the linear probability model: these are called **logit** and **probit**. Both may be thought of as putting their own twist on top of a linear probability model. The linear probability model relates the probability of the *y* = 1 event to a linear combination of the explanatory variables. Logit and probit models relate the probability of the *y* = 1 event to a nonlinear function – called the **link function** – of the linear combination of the explanatory variables. The logit and the probit differ in the link function; however, both make sure that, in the end, the resulting probability is always strictly between zero and one.

The logit model has the following form:

$$y^P = \Lambda(\beta_0 + \beta_1 x_1 + \beta_2 x_2 + \cdots) = \frac{\exp(\beta_0 + \beta_1 x_1 + \beta_2 x_2 + \cdots)}{1 + \exp(\beta_0 + \beta_1 x_1 + \beta_2 x_2 + \cdots)} \quad (11.8)$$

where the link function *Λ*(*z*) = exp(*z*) 1+exp(*z*) is called the logistic function.

The probit model has the following form:

$$y^P = \Phi(\beta_0 + \beta_1 x_1 + \beta_2 x_2 + \cdots) \quad (11.9)$$

where the link function *Φ*(*z*) = ∫ *z −∞ <sup>√</sup>*<sup>1</sup> 2*π* exp ( *−* 2 ) *dt* is the cumulative distribution function (cdf) of the standard normal distribution.

Both *Λ* and *Φ* are increasing S-shaped curves. Figure 11.4 shows the two curves overlaid on each other; the blue curve is the logit, the green curve is the probit.

The two curves in Figure 11.4 are virtually indistinguishable from each other when they are plotted against their respective "z" values (the linear combination they produce with their respective *β* coefficients, which are typically different in the two models). Both curves are steepest when the probability is around 0.5 and the argument in the link function is zero. It is not really visible here, but the logit is a little less steep close to zero and one and thus has somewhat thicker tails than the probit. But those differences are very small. Predicted probabilities from logit or probit models are computed using the appropriate link function and the estimated coefficients:

$$\hat{y}_{logit}^P = \Lambda(\hat{B}_0 + \hat{B}_1 x_1 + \hat{B}_2 x_2 + \cdots) \quad (11.10)$$

$$\hat{y}_{probit}^P = \Phi(\hat{\beta}_0 + \hat{\beta}_1x_1 + \hat{\beta}_2x_2 + \cdots) \quad (11.11)$$

It would be a little involved to calculate these by hand. Fortunately, all statistical software will calculate the predicted probabilities for us.

![](_page_11_Figure_2.jpeg)

**Figure 11.4** The logit and probit link functions

**Note:** The logit and probit link functions as a function of their respective *z* values (the linear combination of the *x* variables using their coefficients).

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011. N=3109.

#### **Review Box 11.2 Logit and probit**

- *•* Logit and probit are nonlinear probability models.
- *•* Logit: *<sup>y</sup> <sup>P</sup>* <sup>=</sup> *<sup>Λ</sup>*(*β*<sup>0</sup> <sup>+</sup> *<sup>β</sup>*1*x*1*, <sup>β</sup>*2*x*<sup>2</sup> <sup>+</sup> *· · ·*)*,* where the function *<sup>Λ</sup>* is called the logistic function.
- *•* Probit: *<sup>y</sup> <sup>P</sup>* <sup>=</sup> *<sup>Φ</sup>*(*β*<sup>0</sup> <sup>+</sup>*β*1*x*1*, <sup>β</sup>*2*x*<sup>2</sup> <sup>+</sup>*· · ·*), where the function *<sup>Φ</sup>* is called the cumulative distribution function (cdf) of the standard normal distribution.
- *•* The predicted probabilities from logit and probit models are always between zero and one.
- *•* In most cases logit and probit models produce very similar predictions. They may be different from the predicted probabilities from corresponding linear probability models, especially if the probability is close to zero or one.

# **11.A2 CASE STUDY – Does Smoking Pose a Health Risk?**

#### *Predicted probabilities*

We estimated logit and probit models for the probability of staying healthy in the same data with the same right-hand-side variables as our last linear probability model. The predicted probabilities from the logit and the probit are practically the same. Their range is between 0.06 and 0.99, which is somewhat narrower than the predicted probabilities from the LPM (their range is 0.04 to 1.01 there). The narrower ranges are the results of the S-shaped curves of the logit and the probit that approach zero and one slowly, in contrast with the straight line produced by the LPM.

Figure 11.5 shows how the predicted probabilities compare across the three models. It plots the predicted probabilities from the logit and the probit on the *y* axis against the predicted probability from the LPM on the *x* axis. The figure includes the 45 degree line, which is just the predicted probability of the LPM measured again on the *y* axis so we can compare it to the logit and probit probabilities.

![](_page_12_Figure_3.jpeg)

**Figure 11.5** Predicted probabilities from three different models

**Note:** Predicted probabilities from linear probability, logit, and probit models with the same right-hand-side variables. *y* variable: staying healthy.

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011. N=3109.

The logit and probit probability predictions are indistinguishable from each other in Figure 11.5. They are also all very close to the 45 degree line except at the tails, where the logit and probit predicted probabilities are less extreme (less close to zero; less close to one).

Two important conclusions emerge from this exercise. First, logit and probit models produce almost exactly the same predicted probabilities. That is true in most cases. Thus, choosing between logit and probit models for binary dependent variables is not an important choice: we can go with either of the two. Second, the linear probability model predicts very similar probabilities to the logit and the probit, except for the lowest and highest probabilities. That is also a general phenomenon: as long as the predicted probabilities are in the middle range, the linear probability model tends to produce predictions that are very similar to the logit and the probit. For probabilities closer to zero or one, the LPM produces different predictions. Indeed, LPM may predict probabilities that are greater than one or less than zero. The logit and the probit predictions are always within zero and one.

#### **11.4 Marginal Differences**

Both the probit and the logit transform the *<sup>β</sup>*0+*β*1*x*1<sup>+</sup>*· · ·* linear combination using a link function that shows an S-shaped curve. Because of its shape, the slope of this link function is different at different places, depending on whatever is inside the link function. The slope is steepest when *y <sup>P</sup>* = 0*.*5; it is flatter further away; and it becomes very flat if *y P* is close to zero or one. All this implies that the difference in *y P* that corresponds to a unit difference in any explanatory variable is not the same: it varies with the values of the *x* variables. This is in contrast with the linear probability model. For the logit and probit, the same difference in an explanatory variable corresponds to a larger difference in *y P* , the closer *y P* is to 0.5. The same difference in an explanatory variable corresponds to a smaller difference in *y P* , the closer *y P* is to 0 or 1. All of this is a natural consequence of the S-shaped link function that ensures that predicted probabilities are always between zero and one.

In a linear probability model, the coefficients have the usual interpretations. In logit and probit models the coefficients do not have the same interpretation. In fact, we do not interpret those coefficients. Instead, we transform them to arrive at an interpretation that is similar to what we have in linear probability models. (It turns out that the logit, but not the probit, coefficients do have some interpretation, but we don't consider that in this textbook.)

To evaluate the magnitude of association between explanatory variables and *y P* in logit and probit models, we compute and interpret **marginal differences**. The marginal difference corresponding to an explanatory variable is the average difference in *y P* that corresponds to a one unit difference in that explanatory variable (for observations that are the same in the other explanatory variables). Thus, marginal differences have the same interpretation as the coefficients of linear probability models.

Computing the marginal differences is complicated. They are functions of all coefficients and the values of all explanatory variables. The logit and probit coefficients themselves are also complicated to estimate, and so are their standard errors. We provide some details on the estimation of the coefficients and the computation of marginal differences in Under the Hood sections 11.U2 and 11.U3.

The typical output of logit and probit models in statistical software is similar to the output of linear regressions: it includes the coefficient estimates and their standard errors. As we do not interpret logit and probit coefficients, such tables are not very informative. Luckily, most statistical software packages can calculate marginal differences corresponding to the explanatory variables in logit and probit. (They may call them "marginal effects," "**average marginal effects**," or "average partial effects.") Typically, they can also produce an output that is similar to regression outputs but includes the marginal differences and the standard errors corresponding to the marginal differences.

#### **Review Box 11.3 Marginal differences, LPM versus logit and probit models**

- *•* The coefficients of logit and probit models are hard to interpret. It is better to transform them into marginal differences.
- *•* A marginal difference is the average difference in the probability of *<sup>y</sup>* <sup>=</sup> <sup>1</sup> corresponding to a one-unit difference in the explanatory variable if all other explanatory variables are the same.
- *•* The sign (positive, negative, zero) of marginal differences are the same as the corresponding coefficients. Thus, for example, if a coefficient is zero, the corresponding marginal difference is also zero.
- *•* The marginal differences computed from logit and probit models are usually very similar to each other, and they are often very similar to the corresponding coefficients of linear probability models.

# **11.A3 CASE STUDY – Does Smoking Pose a Health Risk?**

#### *Marginal differences*

| Table 11.3 Smoking and the (1) LPM Variables Current smoker − 0.061* (0.024) | probability of staying (2) logit coeffs − 0.284** (0.109) | healthy – LPM, (3) logit marginals − 0.061** (0.023) | logit and probit (4) probit coeffs − 0.171* (0.066) | models (5) probit marginals − 0.060* (0.023) |
|------------------------------------------------------------------------------|-----------------------------------------------------------|------------------------------------------------------|-----------------------------------------------------|----------------------------------------------|
| Ever smoked 0.015                                                            | 0.078                                                     | 0.017                                                | 0.044                                               | 0.016                                        |
| (0.020)                                                                      | (0.092)                                                   | (0.020)                                              | (0.056)                                             | (0.020)                                      |
| Female 0.033                                                                 | 0.161*                                                    | 0.034*                                               | 0.097                                               | 0.034                                        |
| (0.018)                                                                      | (0.082)                                                   | (0.018)                                              | (0.050)                                             | (0.018)                                      |
| Age − 0.003                                                                  | − 0.012                                                   | − 0.003                                              | − 0.008                                             | − 0.003                                      |
| (0.003)                                                                      | (0.014)                                                   | (0.003)                                              | (0.009)                                             | (0.003)                                      |
| Years of education − 0.001                                                   | − 0.003                                                   | − 0.001                                              | − 0.002                                             | − 0.001                                      |
| (if < 8 ) (0.007)                                                            | (0.033)                                                   | (0.007)                                              | (0.020)                                             | (0.007)                                      |
| Years of education 0.017**                                                   | 0.079**                                                   | 0.017**                                              | 0.048**                                             | 0.017**                                      |
| (if ≥ 8 and < 18 ) (0.003)                                                   | (0.016)                                                   | (0.003)                                              | (0.010)                                             | (0.003)                                      |
| Years of education − 0.010                                                   | − 0.046                                                   | − 0.010                                              | − 0.029                                             | − 0.010                                      |
| (if ≥ 18 ) (0.012)                                                           | (0.055)                                                   | (0.012)                                              | (0.033)                                             | (0.012)                                      |
| Income group 0.008*                                                          | 0.036*                                                    | 0.008*                                               | 0.022*                                              | 0.008*                                       |
| (0.003)                                                                      | (0.015)                                                   | (0.003)                                              | (0.009)                                             | (0.003)                                      |
| BMI (if < 35 ) − 0.012**                                                     | − 0.057**                                                 | − 0.012**                                            | − 0.035**                                           | − 0.012**                                    |
| (0.003)                                                                      | (0.011)                                                   | (0.002)                                              | (0.007)                                             | (0.002)                                      |
| BMI (if ≥ 35 ) 0.006                                                         | 0.031                                                     | 0.007                                                | 0.017                                               | 0.006                                        |
| (0.017)                                                                      | (0.071)                                                   | (0.015)                                              | (0.044)                                             | (0.015)                                      |
| Exercises regularly 0.053**                                                  | 0.255**                                                   | 0.055**                                              | 0.151**                                             | 0.053**                                      |
| (0.017)                                                                      | (0.079)                                                   | (0.017)                                              | (0.048)                                             | (0.017)                                      |
| Observations 3109                                                            | 3109                                                      | 3109                                                 | 3109                                                | 3109                                         |
| Country indicators YES                                                       | YES                                                       | YES                                                  | YES                                                 | YES                                          |

**Note:** Linear probability model, logit and probit, dependent variable staying healthy. For BMI and education, coefficients are slopes of the spline. For logit and probit, average marginal differences reported in the columns next to the corresponding coefficient estimates. Appropriate standard error estimates in parentheses.

\*\* *p <*0.01, \* *p <*0.05.

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011.

Let's look at the logit and probit estimates for the model that associates the probability of staying healthy to current smoking and ever smoking, conditional on gender, age, years of education, income group within country, body mass index, exercising, and country. All of the variables are entered in the same way as in the linear probability model above (linear in age and income, piecewise linear spline in years of education and BMI).

Table 11.3 has five columns: LPM coefficients, logit coefficients, logit marginal differences, probit coefficients, probit marginal differences.

The logit coefficients are almost five times the size of the corresponding marginal differences; the probit coefficients are about three times their size. We do not want to interpret the coefficients themselves. Instead, we interpret the marginal differences.

The marginal differences are essentially the same across the logit and the probit, and they are essentially the same as the corresponding LPM coefficients. This is true for all explanatory variables. To focus on our main question, these results imply that comparing people who ever smoked, have the same gender, age, years of education, income group, BMI, exercising habits, and live in the same country, current smokers have a 6 percentage points lower chance of staying healthy than those who do not smoke.

In this example, all the extra work didn't pay off. We estimated logit and probit models and obtained their marginal differences only to discover that they are essentially the same as the LPM coefficients. It turns out that this is a rather common finding. Except for models for very rare or very common events (with probabilities close to zero or one), the marginal differences from logit and probit are usually very close to the LPM coefficients.

# **11.5 Goodness of Fit: R-Squared and Alternatives**

Probability models predict probabilities, which we denote by ˆ*y P* . This is true for the linear probability model as well as for logit and probit models. Typically, these predicted probabilities take many values, somewhere between zero and one (or, for the linear probability model, sometimes beyond zero or one). In contrast, the dependent variable itself does not take on many values – just two: zero or one. As a result, probability models cannot fit zero–one dependent variables perfectly. And they don't need to: their task is to predict probabilities or uncover patterns of association between probabilities and the right-hand-side variables. As we described in Section 11.2, predicting values of a binary *y* would be a different task, called classification, which we'll discuss in detail in Chapter 17.

Recall from Chapter 7, Section 4.U1, that goodness of fit of a regression tells us how good the estimated regression is in producing a prediction within the data. It is based on comparing actual *y* values with the predictions of an estimated model, and this comparison is done within the same dataset that we used for the estimation. When *y* is quantitative, we directly compare values of *y* to their predicted values from a regression. R-squared, the most widely used measure of fit for regressions, is the result of such <sup>a</sup> comparison, and so is the <sup>ˆ</sup>*<sup>y</sup>−<sup>y</sup>* plot, <sup>a</sup> good visualization of that fit (see Chapter 10, Section 10.12).

While the R-squared is a less natural measure of fit for probability models, we can calculate it just the same. Then we can use that R-squared to rank different models. That's one statistic to look at. We introduce three alternatives here that are more widely used in the context of probability models. At the end of the section we will give advice on which measure to choose when.

For historical reasons, when evaluating the fit of predictions and ranking various models, many data analysts use a statistic that is very closely related to the R-squared but is not the same. It is called the **Brier score** (named after statistician Glenn W. Brier). With *n* observations, its formula is

$$Brier = \frac{1}{n} \sum_{i=1}^n (\hat{y}_i^P - y_i)^2 \quad (11.12)$$

The Brier score is the average squared distance between predicted probabilities and the actual value of *y*. Thus, the smaller the Brier score, the better. When comparing two predictions, the one with the larger Brier score is the worse prediction because it produces more error.

Just like the R-squared, the Brier score measures how close the predicted probabilities are to the actual values of *y*. Only it shows it with the opposite sign. In fact, the R-squared and the Brier score are very closely related. Recall (from Chapter 7, Section 7.9) that we can write out the R-squared equation in a way that has the variance of the residual: *R* <sup>2</sup> <sup>=</sup> <sup>1</sup>*− Var*[*e*] *Var*[*y*] . For probability models, residual variance is nothing else than the Brier score: *Var*[*e*] = *Brier*. Thus, whenever the Brier score is smaller, the R-squared is larger, both indicating a better fit.

The second alternate measure is the **pseudo R-squared**. It turns out that there are various versions of this measure. The most widely used version is called McFadden's R-squared (named after economist and statistician Daniel McFadden), and can be computed for the logit and the probit but not for the linear probability model. It is similar to the R-squared in that it, too, measures how much better the fit is compared to what it would be if we were not using any of the right-hand-side variables for prediction. (In that case the R-squared would be zero.) At the same time, the pseudo R-squared is computed differently, and it is based on the nonlinear way the logit and the probit are estimated. Some statistical software show the pseudo R-squared together with logit or probit estimates by default. While the pseudo R-squared has an interpretation for a single estimated model (how much better it is than not using the right-hand-side variables), it is more often used to compare different estimated models and rank them.

Another related alternative is called the **log-loss**. Its name is derived from the loss function, a general way of evaluating estimated models that we will introduce in detail in Chapter 13. The logloss is a negative number. We want the log-loss to be as small as possible in absolute value: better fit means smaller (less negative) log-loss. It turns out that when comparing the fit of logit models, the log-loss and the pseudo R-squared (of McFadden's) give the same result. The same is not necessarily true for the probit.

Thus, we have four summary measures of the goodness of fit for probability models. None of them is perfect or easily interpretable on its own. Some are easier to compute than others, but that's not a major deal as all statistical software can be asked to compute all. One caveat is that the pseudo R-squared is reserved for logit and probit models and not calculated for linear probability models. But, when computed, all four can be used to compare and rank estimated probability models by how well their predicted probabilities fit the actual *y* variables in the data.

Most often, the four give the same ranking. Indeed, the R-squared and the Brier score always give the same ranking, and the pseudo R-squared and the log-loss give the same ranking with logit models. Thus, the choice between the four measures is not a very important choice in practice. We prefer the Brier score and have shown its formula because that's the simplest one, and it is the one used by many analysts who specialize in predictions.

#### **Review Box 11.4 Measures of fit of probability models**

There are several measures of fit used for estimated probability models:

- *•* We can compute and use the R-squared for comparing probability models, but it no longer has the interpretation we had with quantitative dependent variables.
- *•* The pseudo R-squared may be used to rank logit and probit models.
- *•* The Brier score measures the average distance between probability predictions and actual outcomes. It can be computed for all models.
- *•* The different measures often give the same ranking of models.

# **11.6 The Distribution of Predicted Probabilities**

Beyond single numbers, we can evaluate the fit of estimated probability models with the help of informative visualizations. Recall that the <sup>ˆ</sup>*<sup>y</sup>−<sup>y</sup>* plot is <sup>a</sup> good visualization tool for evaluating predictions of quantitative outcomes (Chapter 10, Section 10.12). It shows how predicted values are distributed around the line that represents the regression, and we can produce this graph for regressions with many right-hand-side variables.

With probability models, the <sup>ˆ</sup>*<sup>y</sup>−<sup>y</sup>* plot is in fact the <sup>ˆ</sup>*<sup>y</sup> <sup>P</sup>−<sup>y</sup>* plot: the predicted values are predicted probabilities. The ˆ*y <sup>P</sup>−<sup>y</sup>* plot looks funny because *<sup>y</sup>* is binary: it is <sup>a</sup> picture with two rows of points. With a binary *y* we just have two values on the vertical axis, 0 and 1. The horizontal axis measures ˆ*y P* so the picture shows all observations and their different ˆ*y P* values for *y* = 0 in one row of points, and all ˆ*y P* values for *y* = 1 in another row. In principle, those two rows show the two distributions of ˆ*y P* . But it's hard to see those distributions this way.

Instead, we can examine the two distributions of ˆ*y P* in a more standard way, by looking at the two histograms: one histogram for observations with *y* = 0 and one histogram for observations with *y* = 1. And that is an informative comparison indeed. We'll see an illustration of this in our case study below.

But why should we compare these two distributions? Reasonable probability models should predict higher probabilities among the *y* = 1 observations. The larger the difference between the *y* = 1 and *y* = 0 groups in terms of predicted probabilities, the better the fit of a model. Perfect fit would be achieved when all *y* = 1 observations have higher predicted probabilities than all *y* = 0 observations. That would mean that the distributions of the predicted probabilities don't overlap across the two groups. Real-life predictions do not produce such perfect fits. But, intuitively, we could measure their fit by how little the two distributions (for the *y* = 1 and the *y* = 0 groups) overlap, or how far apart their means or medians are.

# **11.7 Bias and Calibration**

Another tool for visualizing the fit of estimated probability models has a more specific goal: evaluating the **bias of the prediction**. Probability predictions are **unbiased** if they are right on average. Unbiasedness means that the average of predicted probabilities is equal to the actual probability of the outcome. If, in our data, 20% of observations have *y* = 0 and 80% have *y* = 1, and we predict the probability to be 80%, then our prediction is unbiased. Formally, with *n* observations, the bias is simply the difference between average predicted probability and average outcome:

$$Bias = \frac{1}{n} \sum_{i=1}^n (\hat{y}_i^P - y_i) = \bar{\hat{y}}^P - \bar{y} \quad (11.13)$$

If the prediction is unbiased, the bias is zero. A larger value of bias indicates a greater tendency to underestimate or overestimate the chance of an event. If a model predicts that the probability of defaulting on consumer loans is 20%, and we see that the proportion of defaults in the data is just 10%, then the prediction is biased upwards, predicting too many defaults.

Unbiasedness can be applied to conditional probabilities as well: the probability prediction for any value of *x* should be equal to the actual probability for that value of *x*. That is called **calibration**. A probability prediction is called well calibrated if the actual probability of the outcome is equal to the predicted probability for each and every value of the predicted probability.

Calibration is about how unbiased probability predictions are for each prediction. It requires comparing the actual proportion of observations with *y* = 1 with their predicted probabilities, for each predicted probability separately. If a probability model predicts 10% for some observations and 30% for other observations, calibration looks at the proportion for those with 10% predictions and those with 30% predictions separately. The prediction is well calibrated if the proportion of observations with *y* = 1 is indeed 10% among the observations for which the prediction is 10%, and the proportion of observations with *y* = 1 is indeed 30% among the observations for which the prediction is 30%.

A **calibration curve** is a visualization of these calculations. Its horizontal axis shows the values of all predicted probabilities (ˆ*y P* ). Its vertical axis shows the fraction of *y* = 1 observations for all observations with the corresponding predicted probability. Thus, in a well-calibrated case, the calibration curve is close to the 45 degree line. In a poorly calibrated case, the calibration curve deviates from the 45 degree line. Note that a model may be unbiased on average but not well calibrated. For instance, it may underestimate the probability when it's high and underestimate it when it's low.

When we want to produce a calibration curve, we often encounter a practical problem. Probability models often predict a variety of probability values. With many values for the predicted probabilities, we may have few observations to look at for each value. To circumvent this problem, a good practice is to group observations that are close to each other in terms of predicted probabilities, creating a few bins. For instance, we can create 10 bins, such as [0*,* 0*.*1]*, . . . ,* [0*.*9*,* 1]. Then we can compute the calibration curve as the proportion of *y* = 1 observations within each bin. The more observations we have, the more bins we can allow. With millions of observations, we may be able to create bins of percentiles. For a few hundred observations, a handful of bins would be better. We'll show an example for a calibration curve with bins in our case study below.

# **11.B1 CASE STUDY – Are Australian Weather Forecasts Well Calibrated?**

#### *Data and calibration curve*

This short case study illustrates when calibration is important and informative. We consider predictions of rain for the day following the prediction. In some countries, such predictions come as probabilities, in percentages, such as 0% chance of rain tomorrow, 10%, 20% chance of rain tomorrow, and so on. Thus, we can evaluate how well calibrated they are because they are probability predictions. To do so, we need data on predictions and actual rain. Using such data, we have to calculate the proportion of days with rain for all days for which the prediction was 0%, then do the same for all days for which the prediction was 10%, and so on. Perfect calibration would mean that when the prediction was 0%, people should never see rain, and when the prediction was 20%, they should see rain on one in every five days.

Note that weather forecasts are not produced by simple statistical probability models. They use data, but they feed the data into a more complex model that is a physical representation of how weather should change. Being well calibrated is essential for weather forecasts. Good calibration is important for gaining trust in those predictions.

To illustrate calibration, we collected data on rain forecast and actual rain for the Northern Australian city of Darwin, from the australia-weather-forecasts dataset. The data covers one year (350 days between May 3, 2015 to April 30, 2016), and for each day, a binary variable captures if it rained that day at Darwin airport. A rainy day is defined as a day when at least 1 mm rain had fallen. The forecast was made 39 hours before the start of each day. The probability forecasts were given in percentages, such as 0%, 1%, …; their range in the data is 0% to 88%. The average predicted probability is 21.5%, and it actually rained on 20% of days.

Figure 11.6 shows the results of the exercise. It's a calibration curve that summarizes all this information. Its horizontal axis shows the values of all predicted probabilities, in bins of probabilities with width of 0.1 (10%), with each point drawn at the average of predicted probabilities within the bin. We added an extra bin for the exact 0% prediction due to its special importance, and the last bin [0.9, 1] has no observations. Its vertical axis shows the percent of *y* = 1 observations (rainy days) for all observations with the corresponding predicted probability bin.

The figure suggests that prediction of rain in Australia is fairly well calibrated. The calibration curve lies close to the 45 degree line or somewhat below for low and medium probabilities, and

![](_page_19_Figure_7.jpeg)

**Figure 11.6** Predictions of rain and actual frequency of rain. Calibration curve

**Note:** Proportion of days with rain (vertical axis) for days with particular predicted probabilities of rain. **Source:** australia-weather-forecasts dataset. Forecasts of rain 39 hours before start of day, Darwin, Australia, 2005/06. N=350.

somewhat above for higher ones. The results mean that people of Darwin, Australia can trust these forecasts in the sense that a 20% prediction of rain means they expect one in five such days to have at least 1 mm of rain. Only 15% of days have a higher probability of rain than 50%, and that part is not very well calibrated.

# **11.8 Refinement**

For a prediction to be well calibrated is important, but it's not everything. Two predictions that are equally well calibrated may be very different in how useful they are for making decisions. Suppose, for example, that it rains about 20% of the days in a city in a year. Then, a prediction of 20% for each and every day of the year may be well calibrated. Yet such a prediction would not be very useful. In contrast, a well-calibrated prediction that predicts 0% of rain for some days, 10% for some days, and so on, is a lot more useful. Moreover, even if this latter kind of prediction is not as well calibrated, it can be a lot more useful than the well-calibrated simple average probability.

The point here is that we need variation in predicted probabilities besides calibration. Such variation is called **refinement** or **discrimination**. The larger the differences across observations in terms of predicted probabilities, the higher the refinement. A refined model may or may not be well calibrated. It's a different feature of predictions.

Comparing two predictions that are equally well calibrated, the one with greater refinement is always more useful. But sometimes there is a trade-off between calibration and refinement: a slightly less well calibrated but much more refined prediction is likely better, and, analogously, a much better calibrated but slightly less refined prediction is also likely better. What we need, therefore, is a measure that combines calibration and refinement.

It turns out that we have that measure already. The Brier score, introduced earlier, does just that. It can be decomposed into the sum of two terms, the square of the bias and a term measuring the lack of refinement (which we call nonrefinement here):

$$Brier = Bias ^2 + NonRefinement \quad (11.14)$$

Recall that the smaller the Brier score, the better. A Brier score is larger, indicating a worse prediction, if it is more biased or less refined. A Brier score is smaller, indicating a better prediction, if it is less biased or more refined. Comparing two predictions, one of which is more biased but also more refined, the Brier score combines these two and ranks the two predictions by balancing bias and refinement.

The calibration curve is a very useful visualization of how well probabilistic predictions do on average. It is also informative about refinement (how different the predicted values are), as it shows the range of predicted values on its horizontal axis. However, to produce a clear ranking of predictions, we advise using the Brier score or the other summary measures of probability predictions that we considered in Section 11.5.

#### **Review Box 11.5 Bias, calibration, refinement**

- *•* Probability predictions are unbiased if they are right on average.
- *•* The calibration curve is a useful visualization of how probability predictions are biased, or unbiased, for various values of those predictions.
- *•* Comparing two predictions that are equally well calibrated, the one with greater refinement (more variation in predicted probabilities) is always better.

# **11.A4 CASE STUDY – Does Smoking Pose a Health risk?**

#### *Evaluating predicted probabilities*

In the last part of our case study, we illustrate the various measures of fit for probability predictions, focusing on what they mean and how we can use them to rank various models.

Let's start with comparing the distributions of predicted probabilities by actual *y* values. Figures 11.7a and 11.7b show the distributions for the simple linear probability model and the rich linear probability model. Each graph shows two histograms laid over each other: one for observations with actual *y* = 0 (did not stay healthy) and one for observations with actual *y* = 1 (stayed healthy). In what follows, we will compare a simple and a complex (or rich) model, as well as look at various functional forms.

The simple LPM has one binary right-hand-side variable: current smoker. This model has two values of predicted probability: the probability of staying healthy for smokers (0.55) and the probability of staying healthy for non-smokers (0.62). Accordingly, the histograms have two bars, at these two predicted values, shown in Figure 11.7a. The height of each bar shows the proportion of individuals with the corresponding predicted probability. The full bars show these for those who stayed healthy in fact. The empty bars show these for those who did not. The proportion of individuals with prediction 0.62 is larger among those who stayed healthy, and that is how it should be as 0.62 is the larger predicted value. This model predicts higher probability of staying healthy for those who do stay healthy. But the difference between the two groups is small.

![](_page_21_Figure_7.jpeg)

**Figure 11.7** Staying healthy and the distribution of the predicted probability of staying healthy. Two linear probability models

**Note:** Linear probability models. The rich model includes several explanatory variables, see Table 11.2.

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011. N=3109.

The rich LPM, the one with the many right-hand-side variables we examined in Table 11.2, has a range of predicted probabilities from close to zero to slightly over one. Figure 11.7b shows the histogram of the distribution of predicted values among those who stayed healthy (full bars) and those who did not. A larger part of the distribution covers higher predicted values among individuals who stayed healthy, as it should. But the two distributions overlap to a large extent. So this prediction is very far from producing a perfect fit, which would correspond to no overlap between the two distributions. However, the distributions have smaller overlap here than for the simple LPM. Not surprisingly, these two figures suggest that the richer model fits the dependent variable better.

The corresponding distributions for the logit and the probit models are similar to the LPM (you are invited to produce them as data exercises). The distribution of predicted probabilities among individuals who stayed healthy is more to the right but there is a large overlap. Based on those histograms, it is difficult to tell which of the three models fits the dependent variable better.

Table 11.4 shows the means and medians of these distributions. The more different these statistics are between the *y* = 0 and *y* = 1 groups, the better the fit of the probability models.

| Table 11.4 Comparing probability models – mean and median |       |        |
|-----------------------------------------------------------|-------|--------|
| (1) (2)                                                   | (3)   | (4)    |
| Simple LPM Rich LPM                                       | Logit | Probit |
| Mean if didn’t stay healthy ( y = 0 ) 0.603 0.543         | 0.542 | 0.542  |
| Mean if stayed healthy ( y = 1 ) 0.606 0.645              | 0.646 | 0.646  |
| Median if didn’t stay healthy ( y = 0 ) 0.620 0.543       | 0.544 | 0.545  |
| Median if stayed healthy ( y = 1 ) 0.620 0.647            | 0.655 | 0.653  |

**Note:** Rich LPM includes several variable, see Table 11.2.

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011. N=3109.

Both the mean and the median predicted probabilities are very close across the two groups for the simple LPM. As for the rich probability models, the difference between the two groups is larger, and it is very similar across the linear probability, logit, and probit models. Both for means and medians it is about 0.1, or 10 percentage points. These statistics suggest that the richer model provides a better fit than the simple LPM, but the three rich models produce very similar fits.

Next, let's turn to calibration. We compare two predictions: the rich linear probability model and the logit model with the same right-hand-side variables. For each, we created bins of their predicted probabilities. The bins are of width 0.05, except the first bin that covers 0 to 0.20 and the last bin that covers 0.85 to 1.05 (a few predictions of the LPM go beyond 1). So, our bins are 0– 0.20, 0.20–0.25,*. . .*, 0.80–0.85, 0.85–1.05. Then, within each bin, we calculated the proportion of people who actually stayed healthy. To plot the calibration curve, we need to assign a value to each bin so we can fix its place on the horizontal axis. We assigned the value of the average prediction within each bin to represent the bin. Figure 11.8 shows the calibration curves.

![](_page_23_Figure_2.jpeg)

**Figure 11.8** Calibration curves for the predictions of the linear probability and logit models

**Note:** Proportion of people who stayed healthy (vertical axis) in bins of predicted probability of staying healthy. Rich models, for details, see Table 11.2.

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011. N=3109.

> Both the linear probability and the logit predictions are well calibrated. Both calibration curves stay close to the 45 degree line. Thus, comparing these graphs suggests that the predictions of the different models are almost equally well calibrated.

> Finally, let's turn to the four summary measures of goodness of fit: R-squared, Brier score, pseudo R-squared, and log-loss. Table 11.5 shows the four statistics for the three models (LPM, logit, probit) that include the rich set of right-hand-side variables.

| <b>Table 11.5</b> Statistics of goodness of fit for the probability predictions of three models |            |              |               |
|-------------------------------------------------------------------------------------------------|------------|--------------|---------------|
| <b>Statistic</b>                                                                                | <b>LPM</b> | <b>Logit</b> | <b>Probit</b> |
| R-squared                                                                                       | 0.103      | 0.104        | 0.104         |
| Brier score                                                                                     | 0.215      | 0.214        | 0.214         |
| Pseudo R-squared                                                                                | n.a.       | 0.080        | 0.080         |
| Log-loss                                                                                        | −0.621     | −0.617       | −0.617        |

**Note:** Rich linear probability model, logit and probit. See Table 11.2. for details.

**Source:** share-health dataset. People of age 50 to 60 from 14 European countries who reported to be healthy in 2011. N=3109.

The main message of Table 11.5 is that the ranking of the three models is the same whichever statistic we look at. Recall that better predictions have a higher R-squared and pseudo R-squared and a lower Brier score and a smaller log-loss in absolute values. The predictions from both the logit and the probit are of the same quality, and both are better than the predictions from the linear probability model. The differences are small, so we probably wouldn't make a huge mistake with linear probability either. But, if we care about prediction, it's better to use the logit or the probit. Which one of the two doesn't really matter. This is in fact what we expected. We know that the logit and the probit should be better at prediction, and we know that the two are usually equally good with binary dependent variables.

This concludes our case study. What did we learn from it? Most importantly, we learned that 50- to 60-year-old healthy smokers are less likely to stay healthy than non-smokers of the same gender, age, education, income, and body weight, whether they exercise or not. The difference is 6 percentage points, which is about 10% lower than the same probability for non-smokers. We also learned that there is little difference in this between those who never smoked and those who quit smoking. These results are from 14 European countries in 2015. They probably generalize to other rich countries and for the near future.

Did we show that smoking makes people less healthy? Not really. To do so we should have done a ceteris paribus comparison, conditioning on all variables that may affect smoking and health at the same time, such as diet and other aspects of lifestyle. It is possible that smokers tend to live less healthy lives in general, which makes them less likely to stay healthy. We did condition on some indicators of healthy life (exercising, BMI), but we didn't have much more in the data. At the same time, our results are consistent with the harmful effect of smoking.

What did we learn about probability models? Most importantly, we saw that the linear probability model produced coefficient estimates that were just fine. The more complicated logit and probit marginal difference estimates were virtually the same as the linear probability estimates. In terms of predicted probabilities, all three models produced well-calibrated results. The logit and the probit performed equally well, and both performed a little better than the linear probability model, although that difference is very small.

### **11.9 Using Probability Models for Other Kinds of y Variables**

Probability models can uncover patterns of association with a binary *y* variable. There are many variables of great importance that are naturally defined as binary variables: whether an online ad induces a customer to make a purchase, whether a debtor repays their debt, whether a political candidate gets elected, and so on.

But there are other kinds of *y* variables that are not born binary but are not quantitative either, or have other issues that may make the linear regression not necessarily a good choice to analyze them – at least not as they are, without transforming them. Such variables include nominal variables or ordinal variables (see Chapter 2, Section 2.1), or duration variables (e.g., for how long did an employee stay with the company?).

Quite often, we can transform such *y* variables into binary ones and apply all we learned in this chapter to analyze them. Typically, such a transformation results in loss of information in the original variable. But, in exchange, the probability model applied to the binary version can reveal something important and interesting in a transparent way. There are many sophisticated statistical models that can deal with such variables, but learning them requires more training, and many such models work only under specific circumstances. The other alternative – applying regression analysis to the original *y* variable – often makes less sense than a probability model, and it may even produce biased results. We briefly discuss three cases.

First, **nominal variables**, also called **multinomial variables** for having several categories. These are qualitative variables with more than two categories, and there is no clear ordering between the categories. Examples include brand of product, name of political party, city of location. Nominal variables may be stored as text or number, but the numbers in themselves don't have any meaning. So, even if stored as numbers, treating them as a quantitative *y* variable in a regression would produce results that make no sense. Instead, what we can do is to create a series of binary variables from them and analyze these one by one. For example, when analyzing which brand of chocolate a customer chose, a 0–1 variable may denote Lindt, another 0–1 variable may denote Godiva, and so on, and perhaps a last 0–1 variable may denote if the customer chose not to buy any chocolate. Then, we can estimate separate probability models for each of the 0–1 variables.

The second type are **ordinal variables**, also called **ordered categorical variables**. Ordinal variables are qualitative variables, too, but with a ranking. Their categories are ordered in an unambiguous way, such as whether someone doesn't agree, agrees, or strongly agrees with a statement, or the degree to which somebody likes a product (not at all, neutral, somewhat, very much). We often assign numbers to these categories (e.g., 1 for doesn't agree, ..., 4 for agrees a lot).

Running regressions with such numbers as the *y* variable is not meaningless at all. If an *x* variable (say, age) has a positive coefficient, it shows that observations with higher *x* values (older people) tend to have a higher ranked *y* variable (agree more). However, such linear regressions assume that differences between values of *y* are equally important for the estimated patterns of associations. But they may not be; for example, the difference between agreeing and agreeing a lot to a political statement may be less important than agreeing or being neutral.

Here is where converting an ordered qualitative *y* variable into a binary one may make more sense. Doing so we join some categories into the same value, focusing the question on the difference between two sets of values. Indeed, this is how we created our "healthy" and "staying healthy" variables in our case study. We took the 5-valued ordinal self-rated health variable (poor, fair, good, very good, excellent) and created a binary healthy variable (1 if very good or excellent, 0 if poor, fair or good). This decision was motivated by the fact that most respondents with no severe medical conditions rated themselves as very good or excellent.

The third type of variable we consider here is different. **Duration variables**, also called **survival time variables** are quantitative variables that measure duration in time. Examples include the length of life, for how long employees stay with a company, or how long it takes for a child with measles to recover. Linear regressions would be fine to analyze such *y* variables, although there are more complicated alternatives, too. The issue with such variables is that their analysis is often plagued by data censoring.

In general, **data censoring** means that, for some of the observations, we don't know the value of the *y* variable, only that it's greater or less than some value. For duration data, censoring means that, for some observations, we don't get to see how long the duration is, only that it's longer than some value. Data on how long people live after a medical intervention usually stops after some time, with some people still alive whose length of life thus remains unknown. For these people we know that they lived to be at least some age. Similarly, data that follows employees from their hiring can tell how long some of them stayed with the company if they left already. But employees still with the company are known to have stayed at least as long as the time since they were hired, not how much more they will stay.

With censored data on *y*, we may still run a linear regression, and it would not be meaningless. The sign of the coefficient estimates would be informative, but the magnitudes would not be straightforward to interpret. That's because they mix two things: associations with the expected duration *y* and associations with whether that duration is greater than the censoring threshold. A seemingly better alternative, restricting the analysis to not censored observations only, is actually a worse solution, as here even the signs of the coefficients may not be informative.

A better alternative is to create a binary variable, indicating whether the duration is at least as long as a threshold value. With some ingenuity and luck, we may be able to set the threshold in such a way that censoring of the original duration is not an issue anymore.

For example, we may analyze data on employees who were hired two or more years ago by the company. Then, we would create a binary *y* indicating whether the employee stayed with the company for two years or not. This way we would lose information: we wouldn't distinguish between those who left within a few months versus almost two years. In exchange, we have a *y* variable that is not affected by data censoring and which we can put on the left-hand side of a probability model and get nicely interpretable estimates. In a sense, this is what we did in our case study. The big question there was health and smoking, and we translated this into the question of whether non-smokers stay healthy for a longer time. Instead of a quantitative duration *y* variable measuring how long people stay in good health (after reducing the 5-scale ordered health variable into good health or not), we examined a binary variable: whether people stayed healthy for four years.

Thus, probability models are a powerful method. They are relatively straightforward to estimate, and their coefficients (or the marginal differences) are straightforward to interpret. There are various tools to evaluate how well predicted probabilities fit the actual *y* variables, and those tools tend to agree on ranking the various models. Moreover, as we discussed here, many *y* variables that would be problematic to put into linear regressions can be transformed to binary ones and put into probability models. That's often a good solution – complementing, or even substituting, more sophisticated models that are designed to deal with such *y* variables.

#### **11.10 Main Takeaways**

Probability models have a binary *y*; they capture differences in the probability of *y* = 1 for different values of the *x* variables.

- *•* To uncover patterns of association, the linear probability model (linear regression) is usually a good method.
- *•* For logit and probit models, instead of the estimated coefficients, it's better to interpret the marginal differences computed from them.
- *•* For prediction, logit and probit are usually better choices than the linear probability model.

### **PRACTICE QUESTIONS**

- **1.** The linear probability model is a linear regression. Linear regressions are designed to analyze conditional expectations. Why do they work here?
- **2.** The linear probability model may produce predicted values that are less than zero or more than one. How can that happen and when is it a problem?
- **3.** What is a logit model, what is a probit model, and why would we want to estimate them instead of linear probability?

- **4.** Does a unit difference in *<sup>x</sup>* translate into a difference in the conditional probability *<sup>P</sup>*[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*] the same way across the values of *x* for a linear probability model? For a logit model?
- **5.** What are marginal differences and why are we interested in them?
- **6.** List two measures of fit of probability predictions and explain their intuitive content and what we expect from each for a better prediction.
- **7.** When do we say that a probability prediction is unbiased? Give an example.
- **8.** When do we say that a probability prediction is well calibrated? Give an example.
- **9.** When do we say that a probability prediction is more refined than another probability prediction, and why is that a good thing?
- **10.** Whether a family purchased a car last year (1 if yes, 0 if no) is regressed on whether the family had an unemployed member last year (1 if yes, 0 if no). The intercept is 0.05, the slope is *−*0.04. Write down the regression and interpret its coefficients.
- **11.** Whether a family purchased a car last year (1 if yes, 0 if no) is regressed on log family income last year. The intercept is –0.15, the slope is 0.05. Write down the regression and interpret its coefficients.
- **12.** In a logit model the dependent variable is whether a family purchased a car last year (1 if yes, 0 if no), and the explanatory variable is log family income last year. The intercept is *−*1.60, the slope is 0.45. The marginal difference corresponding to log family income is 0.05. Write down the model and interpret these numbers.
- **13.** Can you compute the R-squared from a linear probability model? How? Does it have the same interpretation as in a linear regression with a quantitative left-hand-side variable? Can you use the R-squared to compare the fit of linear probability models or would you rather use the Brier score?
- **14.** You are examining whether family structure is related to whether young men smoke, using data on men from 2018 from your country. In a linear probability model with smoking (0–1) as the *y* variable and age, education, whether the person lives with a spouse or partner, and whether the person lives with children as *x* variables, you find that the coefficient on living with children is –0.2, *SE* = 0*.*05. Interpret this coefficient, create a 95% CI, and interpret that, too.
- **15.** In the previous example (young men's smoking and whether they have children), can you infer from the results that having children makes men quit smoking? Why or why not?

### **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the share-health dataset and pick two countries. Carry out an appropriate analysis to answer the question of our case study in the two countries separately. Compare and discuss your results. [\*]
- **2.** Use the share-health dataset and pick two countries. Carry out an appropriate analysis to see how the probability of staying healthy is related to gender in the two countries separately. You may or may not want to condition on other covariates; argue for your choices. Compare and discuss your results. [\*]
- **3.** Use the share-health dataset to examine how exercising is related to income and family factors. In the data, the variable "br015" denotes the frequency of sport and exercise activities.

Using this categorical variable, create a binary one using the threshold of your choice, and argue for your choice. Estimate a probability model of your choice with age, income, and family

- circumstances as explanatory variables. Argue for your choices and discuss your results. [\*]
- **4.** Use the hotels-europe dataset and pick a city. Use hotel rating to create a binary variable: highly\_rated=1 if rating *≥* <sup>4</sup>, 0 otherwise. Examine how high rating is related to the other hotel features in the data. Estimate linear probability, logit, and probit models with distance and stars as explanatory variables. Compare coefficients, marginal differences, and predicted probabilities, and discuss your results. [\*]
- **5.** Use the wms-management-survey dataset and pick a country. Choose one from the 18 score variables on the quality of various aspects of management and create a binary variable for values 4 or greater to denote high management quality in that area. Are firms that export a larger share of their products more likely to have higher quality management in the area you picked? Estimate a linear probability model, a logit and a probit model, and compare their results. Do the same after conditioning on employment and industry. Discuss your results and conclude whether the linear probability model is good enough to answer your question. [\*]

# **REFERENCES AND FURTHER READING**

On probability predictions, a nice non-technical book is Silver (2012).

There is a very large literature on the effects of smoking. Cornfield et al. (1959) is a classic study; a more recent study, using probability models, is Sloan et al. (2006).

# **11.U1 UNDER THE HOOD: SATURATED MODELS**

**Saturated models** are linear regressions that are non-parametric regressions at the same time. That can happen if there is only one possible functional form for each right-hand-side variable. An important example of a saturated model is a regression that has only one binary variable on the right-hand side. For example, a simple linear regression of staying healthy on smoking (a binary variable) is a non-parametric regression at the same time: the constant is the probability of staying healthy among non-smokers in the dataset, and the slope is the probability difference between smokers and nonsmokers in the dataset. The same probabilities would be predicted by a logit or probit model with smoking on the right-hand side.

Regressions with more binary right-hand-side variables are saturated if those variables are all interacted so that they cover all possible combinations. For example, a linear regression of staying healthy on smoking and being female (two binary variables) is a saturated model if it includes smoking, female, and smoking interacted with female on the right-hand side. These three explanatory variables cover all four possibilities of gender and smoking. A regression with three binary explanatory variables is saturated if it has all three interacted with each other. For example, with smoking, being female, and exercising we need four additional variables: their pairwise interactions and their three-way interaction. Those variables together would cover all combinations of smoking, gender, and exercising (e.g., a non-smoker exercising woman, a smoker exercising man, and other combinations).

Predicted probabilities from saturated models are always between zero and one. This is because they are equal to the observed relative frequencies in the data. Thus, if saturated, the linear probability model is as good as, and essentially the same as, any other probability model, including the logit or the probit.

# **11.U2 UNDER THE HOOD: MAXIMUM LIKELIHOOD ESTIMATION AND SEARCH ALGORITHMS**

Recall that we (or, more accurately, statistical software packages) calculate the coefficients of linear regressions using the method of OLS (ordinary least squares). When applying OLS, we obtain coefficients that lead to the smallest possible (squared) deviations of the predicted values from the actual values. OLS gives formulae for the estimated coefficients, into which we can plug the values of variables in the dataset.

The estimated coefficients of logit and probit models are obtained using a different method, called **maximum likelihood estimation**. We can think of maximum likelihood estimation as another way to get coefficients that give the best fit to the data. It is a more widely applicable method than OLS, but it requires more assumptions to work.

Maximum likelihood estimation starts with assuming a theoretical distribution for the dependent variable (*y*) conditional on the explanatory variables (*x*1*, x*2*, ...*). That theoretical distribution is called the likelihood function. It is a conditional distribution so it tells how likely certain values of *y* are if we observe specific values of *x*1*, x*2*, ...* Hence the name likelihood. The principle of maximum likelihood estimation is that it produces coefficient values that make the theoretical distribution the most likely distribution for the observed data.

The likelihood is first specified for each observation separately, and then for the entire dataset. Consider a logit model with two explanatory variables, *x*<sup>1</sup> and *x*2. The likelihood of observing a particular value *y<sup>i</sup>* for observations *i* with particular values *x*1*<sup>i</sup>* and *x*2*<sup>i</sup>* is the probability that we observe that particular *<sup>y</sup>* value conditional on observing those particular *<sup>x</sup>* values. It is *<sup>P</sup>*[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*1*i, <sup>x</sup>*2*i*] = *<sup>Λ</sup>*(*β*<sup>0</sup> <sup>+</sup>*β*1*x*1*<sup>i</sup>* <sup>+</sup> *<sup>β</sup>*2*x*2*i*) if *<sup>y</sup><sup>i</sup>* happens to be one; it is *<sup>P</sup>*[*<sup>y</sup>* <sup>=</sup> <sup>0</sup>*|<sup>x</sup>*1*i, <sup>x</sup>*2*i*] = <sup>1</sup> *− <sup>P</sup>*[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*1*i, <sup>x</sup>*2*i*] = <sup>1</sup> *− <sup>Λ</sup>*(*β*<sup>0</sup> <sup>+</sup> *<sup>β</sup>*1*x*1*<sup>i</sup>* <sup>+</sup> *<sup>β</sup>*2*x*2*i*) if *y<sup>i</sup>* happens to be zero.

To write down the likelihood for an observation in a single formula, we can apply a little trick that combines these two probabilities. This trick makes use of the fact that *y* is a binary variable with values <sup>0</sup> or <sup>1</sup>, and thus <sup>1</sup> *− <sup>y</sup>* <sup>=</sup> <sup>1</sup> when *<sup>y</sup>* <sup>=</sup> <sup>0</sup>. Written this way, the likelihood of observing a particular value of *y<sup>i</sup>* is

$$\ell_i = P[y = 1|x_{1i}, x_{2i}]^{y_i} (1 - P[y = 1|x_{1i}, x_{2i}])^{(1-y_i)} \quad (11.15)$$

This formula simply says that the likelihood of observing the particular value for *y<sup>i</sup>* is equal to:

- *•* the probability that *<sup>y</sup>* is one if *<sup>y</sup><sup>i</sup>* is one (the first part is raised to the power of one, the second part to the power of zero, so the second part equals one);
- *•* the probability that *<sup>y</sup>* is zero if *<sup>y</sup><sup>i</sup>* happens to be zero (the first part is raised to the power of zero and is thus equal to one, the second part to the power of one).

From the likelihood of a particular observation, we can get to the likelihood of all observations in the data by realizing that the latter is the joint probability of each individual probability. If observations are independent, as we assume they are in cross-sectional data, then the joint probability is simply the product of all individual probabilities. So the likelihood of observing the particular *y* values in the dataset conditional on having the particular *x* values is

$$L = \prod \ell_i = \prod (P[y = 1|x_{1i}, x_{2i}]^{y_i} (1 - P[y = 1|x_{1i}, x_{2i}]))^{(1-y_i)}) \quad (11.16)$$
 $\prod$  means multiplying the things after it (similar to summing, only here it's

where the symbol ∏ means multiplying the things after it (similar to summing, only here it's multiplication).

The goal is to find the coefficients inside those *<sup>P</sup>*[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*1*i, <sup>x</sup>*2*i*] = *<sup>Λ</sup>*(*β*<sup>0</sup> <sup>+</sup>*β*1*x*1*<sup>i</sup>* <sup>+</sup>*β*2*x*2*i*) that give the highest value of this *L*. It turns out that this goal is easier if we try to find the coefficients that make the log of this *L* the largest (as the log is a monotonic function, whatever makes log *L* the largest, makes *L* the largest, too):

$$\log L = \sum \log \ell_i = \sum (y_i \log P[y = 1|x_{1i}, x_{2i}] + (1 - y_i) \log(1 - P[y = 1|x_{1i}, x_{2i}])) \quad (11.17)$$
as out that this maximum likelihood problem does not yield a solution that is a formula, unlike the

It turns out that this maximum likelihood problem does not yield a solution that is a formula, unlike the OLS problem. Instead, iterative algorithms are used to find the coefficients that make the likelihood the largest. These are called search algorithms as they search for the best values of the coefficients. We'll introduce algorithms more generally in Chapter 13, Section 13.12.

There are various search algorithms we can use. The most intuitive but often least practical is grid search that tries every possible value combination of the coefficients (or, to be more precise, divides the range of potential coefficient values into intervals, called grids, and tries values in each grid). Other algorithms start with a starting value for the coefficients and examine whether the likelihood increases if the values are changed in one direction or the other. We do not discuss the details of search algorithms; statistical software applies methods that are well suited to the estimation problem at hand.

Fortunately, both the logit and the probit are "well behaved" for maximum likelihood estimation so that good search algorithms always find the best coefficients. It also turns out that OLS is also a maximum likelihood estimation, and also a well-behaved one, if the theoretical distribution of *y* conditional on *x*1*, x*2*, ...* is normal; in that case the maximum likelihood estimates are exactly the same as the OLS estimates of the coefficients.

Besides coefficient estimates, maximum likelihood gives estimates for standard errors as well. It does not in general give an intuitive measure of fit such as R-squared. There are likelihood-based measures of fit that are somewhat more difficult to interpret; of them, we briefly discussed pseudo R-squared.

The important things to recall from this rather technical section is that the logit and probit coefficients and their appropriate standard errors are straightforward to obtain using statistical software. The underlying method is quite complicated, but modern computers can easily deal with it. The method is called maximum likelihood, and the solution to the method is found by appropriate search algorithms.

# **11.U3 UNDER THE HOOD: FROM LOGIT AND PROBIT COEFFICIENTS TO MARGINAL DIFFERENCES**

Marginal differences show how, on average, a unit difference in a right-hand-side variable is associated with a difference in the probability of the left-hand-side variable (conditional on all other right-handside variables included in the model). They are analogous to the interpretation of linear regression coefficients. Here we give some detail on how we can obtain marginal differences once the coefficients of a logit model or a probit model are obtained (via maximum likelihood estimation, see the previous subsection).

Consider again a probability model with two right-hand-side variables, *x*<sup>1</sup> and *x*2, each of which is continuous. With some calculus we can derive the marginal difference associated with *x*1. Let's start with differences in the probability associated with unit differences in *x*1, which is the partial derivative of the conditional probability:

$$\frac{\partial P[y = 1|x_1, x_2]}{\partial x_1} \quad (11.18)$$

In the logit model that translates to

$$\frac{\partial P[y = 1|x_1, x_2]}{\partial x_1} = \frac{\partial \Lambda(\beta_0 + \beta_1 x_1 + \beta_2 x_2)}{\partial x_1} = \beta_1 \lambda(\beta_0 + \beta_1 x_1 + \beta_2 x_2) \quad (11.19)$$

where *λ*(*.*) is the first derivative of the logistic function *Λ*(*z*) = *exp*(*z*) 1+*exp*(*z*) , and it turns out to equal *λ*(*z*) = <sup>1</sup> .

1+*exp*(*z*) The way that the probability of *y* = 1 is associated with a unit difference in *x*<sup>1</sup> is the logit coefficient of the variable times a number that comes from a function that contains all other coefficients and variables as well. This number is less than one so the marginal difference is smaller than the coefficient, but how much smaller depends on the value of the variable as well as all other variables.

The marginal difference is the average of all these differences in the dataset. To emphasize that this average is across all observations in the data, we add the *i* subscript to the variables:

$$\text{MargDiff}(x_1) = \frac{1}{n} \sum \frac{\partial P[y = 1|x_{1i}, x_{2i}]}{\partial x_{1i}} = \beta_1 \frac{1}{n} \sum \lambda(\beta_0 + \beta_1 x_{1i} + \beta_2 x_{2i}) \quad (11.20)$$

where we moved *β*<sup>1</sup> in front of the sum because it is the same for all observations, and to highlight that we can think of marginal differences as the respective coefficients multiplied by the average of a complicated function that involves all coefficients and all variables in the model.

Marginal differences in probit models are derived in an analogous way, with the partial derivatives taken with respect to the appropriate *Φ* function. Recall that *Φ*(*.*) is the cumulative standard normal distribution function; its first derivative is *φ*(*.*), the standard normal density function.

$$\frac{\partial P[y = 1|x_1, x_2]}{\partial x_1} = \frac{\partial \Phi(\beta_0 + \beta_1 x_1 + \beta_2 x_2)}{\partial x_1} = \beta_1 \varphi(\beta_0 + \beta_1 x_1 + \beta_2 x_2) \quad (11.21)$$

Similarly to the logit case, this derivative depends not only on the corresponding probit coefficient *β*<sup>1</sup> but also on the value of *x*<sup>1</sup> and all other coefficients and variables on the right-hand side. It, too, varies across observations with different values of *x*<sup>1</sup> and *x*2. The marginal difference is, again, the average of these partial derivatives,

$$\text{MargDiff}(x_1) = \frac{1}{n} \sum \frac{\partial P[y = 1|x_1, x_2]}{\partial x_1} = \beta_1 \frac{1}{n} \sum \varphi(\beta_0 + \beta_1 x_1 + \beta_2 x_2) \quad (11.22)$$
with binary right-hand-side variables we cannot take derivatives. In their case differences

Note that with binary right-hand-side variables we cannot take derivatives. In their case differences are computed: *<sup>P</sup>*[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*<sup>1</sup> <sup>=</sup> <sup>1</sup>*, <sup>x</sup>*2] *− <sup>P</sup>*[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*<sup>1</sup> <sup>=</sup> <sup>0</sup>*, <sup>x</sup>*2]. These differences, again, depend on all coefficients and variables. The corresponding marginal difference is the average of these differences.

The standard errors of marginal differences are hard to compute as there are complicated nonlinear functions involved, with many coefficients. The most straightforward method is to do bootstrap: estimate models and calculate marginal differences in bootstrap subsamples and take their standard deviation across the subsamples. Statistical software that produces marginal differences with logit and probit models also computes the corresponding bootstrap standard errors.