# **18 Forecasting from Time Series Data**

**How to use time series data for predictions with the help of trends, seasonality, serial correlation, and predicted values of other variables**

### **Motivation**

Your task is to predict the number of daily tickets sold for next year in a swimming pool in a large city. The swimming pool sells tickets through its sales terminal that records all transactions. You aggregate that data to daily frequency. How should you use the information on daily sales to produce your forecast? In particular, how should you model trend, and how should you model seasonality by months of the year and days of the week to produce the best prediction?

Your task is to predict how home prices will move in a particular city in the next months. You have monthly data on the home price index of the city, and you can collect monthly data on other variables that may be correlated with how home prices move. How should you use that data to forecast changes in home prices for the next few months? In particular, how should you use those other variables to help that forecast even though you don't know their future values?

In the previous chapters we discussed the logic and practice of prediction without specifying whether the data we use is cross-sectional or time series. At the same time, our case studies used cross-sectional data and applied the estimated patterns of association in such data to predict a target variable in some future live data. Sometimes our prediction problem requires using time series data. The fundamental logic of prediction is the same whatever kind of data we use. But prediction using time series data can have specific issues that require specific solutions.

This chapter discusses forecasting: prediction from time series data for one or more time periods in the future. The focus of this chapter is forecasting future values of one variable, by making use of past values of the same variable, and possibly other variables, too. We build on what we learned about time series regressions in Chapter 12. We start with forecasts with a long horizon, which means many time periods into the future. Such forecasts use information on trends, seasonality, and other long-term features of the time series. We then turn to short-horizon forecasts that forecast *y* for a few time periods ahead. These forecasts make use of serial correlation of the time series of *y* besides those long-term features. We introduce autoregression (AR) and ARIMA models, which capture the patterns of serial correlation and can use it for short-horizon forecasting. We then turn to using other variables in forecasting, and introduce vector autoregression (VAR) models that help in forecasting future values of those *x* variables that we can use to forecast *y*. We discuss how to carry out cross-validation in forecasting and the specific challenges and opportunities the time series nature of our data provide for assessing external validity.

We use two case studies in this chapter. The first one is **Forecasting daily ticket volumes for a swimming pool**, and it uses the swim-transactions dataset. This case study illustrates the use of trend, and, especially, of seasonality, in forecasting for many time periods ahead. The second one is **Forecasting a home price index**, which uses the monthly time series case-shiller-la dataset. This case study illustrates how we can apply ARIMA models of serial correlation in the target variable, and VAR models that include other variables, too, in forecasts for a few time periods ahead.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* build time series regression models to make forecasts for long time horizons by capturing trends, seasonality, and predictable events;
- *•* build time series regression models to make forecasts for short time horizons by capturing the patterns of serial correlation with the help of ARIMA;
- *•* build vector autoregression (VAR) models to use the predicted values of *<sup>x</sup>* variables in forecasting *<sup>y</sup>*;
- *•* use cross-validation for time series to select the best forecasting model.

# **18.1 Forecasting: Prediction Using Time Series Data**

**Forecasting** is a special case of prediction that uses time series data to predict the future values of a *y* variable. Typically, we use data on *y* available through time period *T* to forecast its values for later time periods. We want to make the forecast using data up to time period *T*, and we want to predict the value of the target variable for multiple time periods ahead, for *T* + 1, *T* + 2, *. . .*. Thus, we use data

$$y_1, y_2, \dots, y_T \quad (18.1)$$

to make forecasts

$$\hat{y}_{T+1}, \hat{y}_{T+2}, \dots, \hat{y}_{T+H} \quad (18.2)$$

We use the term **forecast horizon** for the length of the time period we want to forecast for; in the formula above, that's *H*. When we forecast for a few time periods, so that *H* is a small number, we say that we forecast for a short horizon. When *H* is a large number, we say that we forecast for a long horizon.

Note that the forecast horizon is defined in terms of the number of time periods for which we prepare our forecast and not some objective length of time. Thus, it depends on the frequency of the time series (we introduced time series frequency in Chapter 2, Section 2.3). For example, forecasting for three months ahead would be a long-horizon forecast for hourly time series data, while it would be a short-horizon forecast for monthly time series data.

Sometimes we use other variables besides past values of *y* to make the forecast. Typically, we know the values of those other variables to time *T*, just like the values of the *y* time series:

$$x_1, x_2, \dots, x_T \quad (18.3)$$

We covered several important features of time series data in Chapter 12. Time series observations have a natural order and frequency (daily, monthly, and so on). The most important features of time series variables are potential trends, seasonality, random walk-like characteristics, and serial correlation. Discussing forecasting needs this separate chapter because those features raise specific issues related to model building, cross-validation, and holdout sample evaluation.

#### **Review Box 18.1 The basics of forecasting**

- *•* Forecasting is a special case of prediction.
- *•* Forecasting makes use of time series data on *<sup>y</sup>*, and possibly other variables *<sup>x</sup>*.
- *•* The original data used for forecasting is a time series from <sup>1</sup> through *<sup>T</sup>*, such as *<sup>y</sup>*1*, <sup>y</sup>*2*, ..., <sup>y</sup><sup>T</sup>*
- *•* The forecast is prepared for time periods after the original data ends, such as <sup>ˆ</sup>*y<sup>T</sup>*+1*,* <sup>ˆ</sup>*y<sup>T</sup>*+2*, ...,* <sup>ˆ</sup>*y<sup>T</sup>*+*<sup>H</sup>*.
- *•* The length of the live time series data (here *<sup>H</sup>*) is the forecast horizon.
- *•* Short-horizon forecasts are carried out for a few observations after the original time series; long-horizon forecasts are carried out for many observations.

# **18.2 Holdout, Training, and Test Samples in Time Series Data**

We discussed in Chapters 13 through 17 that we should build models on training samples, select the best predictor model using k-fold cross-validation, and evaluate the final predictive model using a holdout sample. So far, the holdout sample has been a random subsample of the original data, and the training and test samples have been randomly selected, too, using the remainder of the original data.

However, when forecasting from time series, things are more complicated. Typically, in time series data, it usually matters whether an observation is before another one and whether two observations are close to each other. True, we may have time series variables whose values aren't related to each other across time and whose ordering doesn't matter: percentage returns to company stocks were an example for that in Chapter 12, Section 12.A1. But that's rare. In most forecasting analyses when creating holdout, test, and training sets, we need to take into account the characteristics of time series variables. If we were to select them in a random fashion, we would remove observations from their neighborhoods, and we would put them together without paying attention to how far they were from each other in the original time series data.

Instead, therefore, it is good practice to take uninterrupted time series segments as samples. Thus we would select a holdout time series, and divide the rest between training and test time series. From a holdout set, we want to know how our forecast performs on the live data. Thus, it makes sense for the holdout time series to be as close to the live data as possible: at the end of our original time series data. By the same intuition, we may want our test time series to follow our training time series, although we'll see that that's not always the best choice.

The length of the holdout and test sets should depend on the forecasting horizon. Again, the principle is that we want our holdout and test samples to tell us what to expect in the live data forecasting situation. Therefore, it makes sense for these samples to be as long as the length of the forecasting horizon. If we want to forecast for six time periods, we want the holdout set to be a time series of the last six observations in the original data, and we want the test samples to be time series with six consecutive observations. If we want to forecast for the next year using daily data, we want both the holdout and the test sets to cover an entire year.

In fact, there are several ways to select training and test samples for cross-validation in time series data. We discuss two approaches here, which have their advantages and disadvantages. Each approach starts with setting aside the last time periods as a holdout set. Then, each selects non-overlapping time series for the test sets. The two approaches differ in the training sets.

The first approach is inserting test sets. It uses all remaining observations for the training sets, allowing for the training time series to continue after a test time series. The advantage of this approach is that it uses all observations in the work set for each fold (training + test set combination). Its disadvantage is that it disrupts the training time series. Thus, this approach is recommended when we don't want to make use of previous observations for the forecast. That's the case for long-horizon forecasts, with many time periods to predict for.

The second approach is rolling windows. For each test set, it uses only the observations before the test set for the training set. In order to make the training time series have the same length, we start the training time series later for later test sets. The advantage of this approach is that it doesn't disrupt the training time series, and yet it produces training sets of the same size across folds. Its disadvantage is that it doesn't use all observations in the work set for each fold (training + test set combination). This approach is recommended when we do want to make use of previous observations for the forecast, typically when we have a short forecast horizon.

Figures 18.1 and 18.2 show stylized examples for the two approaches. Our two case studies will illustrate both approaches.

![](_page_3_Figure_5.jpeg)

**Figure 18.1** Time series forecast cross-validation with inserted test sets

**Note:** Colors denoting sets: green: training set, dark blue: test set, yellow: holdout set.

![](_page_3_Figure_8.jpeg)

**Figure 18.2** Time series forecast cross-validation with rolling windows

**Note:** Colors denoting sets: green: training set, dark blue: test set, yellow: holdout set; gray: observations not used.

With the appropriate holdout and test samples selected, we can evaluate the forecasts as usual, by computing MSE or its square root, RMSE. One thing to keep in mind when calculating these measures here is that they are now averages over time. For example, when forecasting for one year using monthly data, the MSE is an average of the forecast errors over 12 months. When forecasting for one year using daily data, the MSE is an average of the forecast errors over 365 days. By doing so, we give equal weight to how good our forecast is at different time periods (one day ahead versus 365 days ahead). That is consistent with a loss function that assigns the same loss to the different forecast time periods. If, instead, our forecast were to be used in a decision for which closer time periods matter more than time periods further out, we should use a modified loss function that gives larger weights to shorter horizon errors. In contrast, if our forecast were to be used in a decision for which longer horizons matter more, we would put more weight on longer horizon errors.

### **Review Box 18.2 Training, test, and holdout samples in forecasting**

Consider a forecast for horizon *H* (e.g., 12 months, or 365 days).

- *•* For the holdout set, reserve the last *<sup>H</sup>* time periods in the original data and use the rest as the work set.
- *•* From the work set, select *<sup>k</sup>* test sets as non-overlapping, uninterrupted time series of length *<sup>H</sup>*.
- *•* For each test set, select the corresponding training set in one of the following two ways:
  - *◦* Inserted test sets (for forecasts that don't use serial correlation): select all other observations, including those after the test set.
  - *◦* Rolling window training–test sets (for forecasts that use serial correlation): select the time series preceding the test set, in such a way that all training sets are of equal length.

# **18.3 Long-Horizon Forecasting: Seasonality and Predictable Events**

When forecasting for a long time horizon (many periods ahead), we want to make use of features in the data that matter in the long run. The most important of such features are trend, seasonality, and the random walk property; we discussed each of these in Chapter 12, Sections 12.2 and 12.3. A time series has a trend if it tends to change in one direction. Seasonality means regularly occurring differences. A time series follows a random walk or a more general unit-root process if its change is completely random so its spread increases with time.

In Chapter 12, our goal was to use time series data to uncover patterns of association between *y* and *x*. For such analyses, these features created challenges, potentially leading to spurious association or biased standard error estimates. Thus, we discussed models that would address these features to eliminate, or mitigate, their influences. But here our goal is different: we want to predict future values of *y*. For forecasts, some of those features turn out to be great help.

The most helpful of such features is seasonality. That is especially true for forecasts with a daily or higher frequency such as hours or minutes. While we tend to think of seasonality as regular differences across seasons of the year, regular differences related to days of the week or hours of the day can be just as important for time series of high frequency. Besides such regular cycles, there may be specific time periods that tend to be different in regularly recurring ways, such as holidays.

For example, traffic at internet sites tends to have regular differences between hours of the day and between days of the week, and perhaps between months of the year, too. In addition, specific days of the year may see exceptionally high traffic (e.g., for web stores, "cyber Monday," the Monday after Thanksgiving weekend in the USA) or exceptionally low traffic (e.g., widely observed holidays for work-related websites such as data repositories).

The simplest way to model seasonality in regressions is to include seasonal binary variables, also known as season dummies (Chapter 12, Section 12.2) for months, days of the week, holidays, hours of the day, and so on. A regression-based prediction with *y<sup>t</sup>* on the left-hand side and season dummies representing *S* number of seasons on the right-hand side is

$$\hat{y}_t = \hat{\beta}_0 + \sum_{s=1}^{S-1} \hat{\beta}_s s_{\text{season}_{st}} \quad (18.4)$$

Here *seasonst* is one if time period *t* is in season *s*, and it's zero otherwise. As usual, we include one fewer season dummies than the number of seasons (11 dummies for the 12 months, 6 dummies for the 7 days of the week, and so on). Here <sup>ˆ</sup>*β*<sup>0</sup> is predicted *y* for the reference season (month, day), and <sup>ˆ</sup>*β*<sup>0</sup> <sup>+</sup> <sup>ˆ</sup>*β<sup>s</sup>* is predicted *y* for season *s*.

This is of course quite a restricted model, predicting the same *y* for all time periods in the same season. For example, with daily data and day-of-week dummies, this model predicts the same *y* for all Mondays, the same *y* for all Tuesdays, and so on. For models with both month dummies and dayof-week dummies, we would make predicted *y* differ between Mondays and Tuesdays by the same amount in every month, except at different levels.

But the same modeling framework allows for using more complicated seasonal patterns in forecasting. In particular, we can allow for the differences at various levels of seasonality to differ: day-of-the-week differences to be different in various months, for example. To capture such difference, we need to interact the dummies of different levels: month dummies with day-of-the-week dummies, day-of-the-week dummies with hour-of-day dummies, and so on.

Another kind of seasonality is regularly recurring specific time periods, such as holidays, or days or hours of specific events that are scheduled on known dates and times (e.g., scheduled web maintenance, scheduled sports events). We can model such specific time periods similarly to regular seasonality, by including dummy variables in the regression.

The important thing to keep in mind here is that we can use patterns for prediction only if we can identify those patterns not only in the original data but in the live data, too. That is true for specific events as well: we can use them in prediction only if we know when they would happen ahead of time. Thus, for example, we can't use the effects of unpredictable events on *y*, such as pandemics, natural disasters or political crises, for prediction. We may be able to identify observations that are affected by such events in the original data, but we won't be able to tell which, if any, observations would be affected by such events in the live data. Therefore, we shouldn't include variables that denote unpredictable events in our model. Instead, we should treat variation in *y* due to such events as irreducible prediction error (Chapter 13, Section 13.3). Examples for predictable events that we can have in a forecast include holidays or events that are scheduled well in advance.

### **18.4 Long-Horizon Forecasting: Trends**

Trends are also potentially important in any forecast, especially long-horizon (many periods ahead) forecasts. Recall from Chapter 12, Section 12.2, that a variable has trend if it has a tendency to increase or decrease. When our goal is prediction, we may model a trend in two ways: estimating the average change or fitting a trend line.

The first way to model a trend starts by transforming the *<sup>y</sup>* variable into changes (*Δy<sup>t</sup>* <sup>=</sup> *<sup>y</sup>t−<sup>y</sup><sup>t</sup>−*<sup>1</sup>) – we covered this approach in Chapter 12, Section 12.2. We may transform *y* into relative changes, too, which can be approximated by log changes (*<sup>Δ</sup>* ln(*y*)*<sup>t</sup>* <sup>=</sup> ln(*y*)*<sup>t</sup> −* ln(*y*)*<sup>t</sup>−*<sup>1</sup>). Then we estimate a linear trend as

$$\widehat{\Delta y} = \hat{a} \quad (18.5)$$

*Δy* c <sup>=</sup> *<sup>α</sup>*<sup>ˆ</sup> (18.5) where we omitted the *<sup>t</sup>* subscript after *Δy* c because the change is predicted to be the same (*α*ˆ) wherever we are in the time series (whatever the value of *t* is).

That's a prediction of how *y* changes from one time period to the next one. It's not a prediction of *y* in any particular time period. To get that, we need to add the predicted change to some baseline level. And that baseline level is the last observation in our original data: *yT*. Thus,

$$\hat{y}_{T+1} = y_T + \widehat{\Delta}y \quad (18.6)$$

$$\begin{aligned}\hat{y}_{T+1} &= y_T + \widehat{\Delta}y & (18.6) \\\hat{y}_{T+2} &= \hat{y}_{T+1} + \widehat{\Delta}y = y_T + 2 \times \widehat{\Delta}y & (18.7)\end{aligned}$$

$$\hat{y}_{T+2} = \hat{y}_{T+1} + \widehat{\Delta y} = y_T + 2 \times \widehat{\Delta y} \quad (18.7)$$
...

$$\hat{y}_{T+H} = y_T + H \times \widehat{\Delta y} \quad (18.8)$$

<sup>ˆ</sup>*y<sup>T</sup>*+*<sup>H</sup>* <sup>=</sup> *<sup>y</sup><sup>T</sup>* <sup>+</sup> *<sup>H</sup> <sup>×</sup> Δy* c (18.8) This is extra work indeed, but it's quite intuitive. To predict *y* when our model predicts *Δy*, we add the predicted *Δy* to the last observation in the data we have, then we add the predicted *Δy* to that prediction, and so on.

The second way of modeling trend involves fitting a **trend line** on the level of the variable. The trend line is a function of time itself. The simplest trend line is linear in time, with an intercept and a slope multiplying the time variable:

$$\hat{y}_t = \hat{a} + \hat{\delta}t \quad (18.9)$$

Here *α*ˆ is predicted *y* when *t* = 0, and ˆ*δ* tells us how much predicted *y* changes if *t* is increased by one unit. To get the value of predicted *y*, we simply use the estimated *α*ˆ and ˆ*δ* coefficients and the value of *t*. This model captures a linear trend, but we can generalize it to capture potential nonlinear trends, by including polynomials or piecewise linear splines, or even more complex functions.

There is an important difference between models that capture trend as changes and models that capture trend by fitting a trend line. When we model changes, we assume that *y* continues from the last observation and increases by the same amount each time. If the last observation in our data happens to be an unusually large or small *y* value, a trend modeled as change would continue from that unusual value. In contrast, with a trend line, we assume that *y* remains close to the trend line. If the last observation was an unusual value, that would not matter much for the forecast, because the forecast would be the trend line. Neither approach is inherently better than the other. When *y* is a random walk with a drift (see Chapter 12, Section 12.3), modeling the trend as a change is the right solution. In general we should let our model selection tools decide on whether changes or trend lines give a better forecast.

When we have trend in the *y* variable, the role of estimation error increases for forecasts that are further ahead in the future. When we model the trend as a change, any estimation error will compound as we add the estimated changes to get forecasts further ahead. When we estimate a trend line, its estimation error will have a more severe consequence further ahead, because an estimation error in the slope of the trend line leads to larger prediction errors further ahead.

Note that if *y* follows a random walk (with or without a drift), the prediction error tends to grow as we forecast further ahead even more than suggested by a trend. That's because the irreducible component of the prediction error grows, too, for a random walk. Indeed, random walks are said to be unpredictable after too many steps. What that really means is that the irreducible prediction error becomes very large, and thus the prediction interval becomes very wide.

Thus, when producing long-term forecasts, seasonality is our friend if we can model it as stable differences – e.g., as regressions of *y<sup>t</sup>* on season dummies, including, possibly, interactions between different kinds of seasonality. Trends are more problematic because they lead to less and less precise predictions for forecasts further ahead, due to increasing estimation and model errors. Random walks are the most problematic to forecast for the long horizon, because not only their estimation error but also their irreducible error grows for time periods further ahead.

### **Review Box 18.3 Forecasting for the long run using seasonality and trends**

- *•* Seasonal differences and differences related to predictable events can be a great help in forecasting.
- *•* We can model trend as a change, e.g., *Δy* c <sup>=</sup> *<sup>α</sup>*ˆ. Then we forecast *<sup>y</sup>* values by adding predicted changes to the last observation in the original time series (to *yT*).
- *•* Alternatively, we can model trend as trend line, e.g., <sup>ˆ</sup>*y<sup>t</sup>* <sup>=</sup> *<sup>α</sup>*<sup>ˆ</sup> <sup>+</sup> <sup>ˆ</sup>*δt*.
- *•* An estimated trend leads to larger prediction error further ahead.

# **18.A1 CASE STUDY – Forecasting Daily Ticket Volumes for a Swimming Pool**

#### *Question and data*

Our first case study is forecasting swimming pool ticket sales in an outdoor swimming pool in Albuquerque (ABQ, in short), the largest city in New Mexico, USA. In particular, we want to predict the number of tickets sold (ticket volume) for each day for one year in the future. We use the swim-transactions dataset in this case study.

The data is transaction level ticket sales for each swimming pool in the city, available because of the open data policy of the city. This is Big Data: an admin (transaction) data with a lot of observations (over 1.5 million transactions), and it is collected automatically from point of sales or POS terminals (i.e., ticketing systems operating at the pool). The raw data is from January 1999 to November 2017; we use the data from January 1, 2010 to December 31, 2016. For each transaction, we know the number of tickets sold, the date and time of the transaction, the name of the swimming pool, the type of the ticket (such as adult or senior), and a special category used for discounts and events.

For this case study we selected one large outdoor swimming pool, called Sunport. You are invited to replicate this prediction analysis for other pools as a data exercise.

Like most Big Data, transaction data is not collected for the purpose of analysis (see Chapter 1, Section 1.5). We identified two main problems, and asked the data managers at the city to help with their domain knowledge. First, some values are negative for the number of tickets sold. The managers of the dataset informed us that negative amounts are likely to be corrections to entries made earlier; some of those entries had to be corrected because they were errors, and others because they were free tickets for attending specific events. Importantly, this adjustment could happen on the same day of the event or at a later day.

The second problem is that in a few cases (about one percent of the entries), the number of tickets is extremely large, with the largest number being 2762 tickets sold at once (at a single pool at a single point in time). The data managers informed us that the headcount is added at the end of the day, end of the weekend, or end of the week for large events, and such events typically include many spectators.

Hence, we focused on ticket types that reflect normal business: adult, senior, teen, child, and toddler issued under normal circumstances. Out of the 114 thousand transactions, we dropped 9 thousand transactions with this decision. Most of these are spectator tickets, but they also include military tickets. Most transactions have a few tickets – the average is 1.4. However, some transactions involve groups with dozens of tickets at once. Negative values and large positive values among these ticket types imply corrections, so we kept them.

We aggregated the transaction-level data into daily frequency. The *y* variable in this data is the number of tickets sold; we'll also refer to it as ticket volume or simply volume. Our daily time series data has 2522 observations spanning 7 years. In each year, there are a few days, for which the swimming pool is closed. Thus, our data is a time series with daily frequency and with a few gaps. We divided this data into a work set with years 2010 to 2015 and a holdout set with year 2016.

To get a feel for the strength of trends and seasonality, let us first look at the graphs of daily sales, first for just one year, 2015, in Figure 18.3a, then for the other five years in our work set 18.3b. The figures suggest that there is strong seasonal variation in daily volumes, but there is no visible trend.

While the plotted time series show the importance of monthly seasonality within years, they are not ideal to capture the magnitude of those seasonal differences. Moreover, they are not good at showing within-week seasonality. To capture those differences, we created box plots by months of the year and by days of the week. Figures 18.4a and 18.4b show the results.

![](_page_8_Figure_7.jpeg)

**Figure 18.3** Seasonality in the number of tickets sold

**Source:** swim-transactions dataset. Daily time series, 2010 to 2016, N=2522 (work set 2010–2015, N=2162).

The figures show strong monthly seasonality, with a lot more visitors in the summer, especially in June and July, and a lot fewer visitors in other months, especially in October through February. Daily seasonality is also important. Weekends are typically busier than weekdays, and Fridays tend to have especially low volumes (as some events are scheduled for Friday).

![](_page_9_Figure_3.jpeg)

**Figure 18.4** Monthly and daily seasonality in the number of tickets sold

**Note:** Box plots.

**Source:** swim-transactions dataset. Daily time series, 2010 to 2016, N=2522 (work set 2010–2015, N=2162).

Because seasonal differences are strong both across months and across days, we should ask whether these two levels of seasonality are related. In other words, are day-of-the-week differences the same in different months or different? A heatmap is a useful tool to explore patterns of association along two dimensions, such as seasonality by month and day. A **heatmap** is a threedimensional figure shown in two dimensions, with the third dimension visualized by colors, with darker colors meaning higher values. Here the horizontal axis is days of the week, the vertical axis is months of the year, and the color shows daily ticket volumes averaged over the years.

Figure 18.5 shows average daily volumes for the 2010–2015 period by day of the week and months. The bottom left cell is looking at all Mondays in January and taking the average of tickets sold; the top right cell is looking at Sundays in December.

The most important message from the heatmap is that day-of-the-week differences are different in summer months than in other months. The low volumes on Fridays are present for the school year but not for summer months, and volumes on Sundays are more similar across months than other days.

After sample design, let's turn to model building. We specified four models. The simplest one, M1 has a trend and monthly binary variables, M2 adds day-of-the-week binary variables, M3 adds holidays as a set of binary variables for each holiday. Model M4 also has day-of-the -week binary variables interacted with a binary variable for school holidays, as another kind of seasonality. M5 also has weekend dummy times monthly binary variables to capture the interaction of monthly and daily seasonality that we documented. Finally, we specified model M6, which is same as Model 4, except it has *y* in logs.

![](_page_10_Figure_2.jpeg)

**Figure 18.5** Heatmap for ABQ Sunport swimming pool data

**Note:** 2010–2015 average values.

**Source:** swim-transactions dataset. Daily time series, 2010 to 2016, N=2522 (work set 2010–2015, N=2162).

Our Model 7 is the result of a model-building algorithm called **Prophet**. Prophet is a time series prediction tool that builds and tests models in an automated fashion, allowing for a lot of flexibility in the modeling choices. In particular, Prophet is an algorithm that automatically builds a regression model with trend and seasonality. It assumes that trend, seasonality, and irregular events, as groups of variables may be added linearly. The model is able to find change points for trends and interactions between trend and seasonality. We used Prophet to build a model using information on year, month, and day or the week, without specifying school holidays. Thus, M7 uses less information but allows for more flexible functional forms than models M3 through M6. You are invited to use Prophet for prediction adding the holidays as a data exercise.

To select the best of these models, we carried out 6-fold cross-validation. The test sets were 2010,..., 2015, and the corresponding training sets included all other years in the work set, both preceding and following the test set (the inserted test sets approach, see Section 18.2). Table 18.1 summarizes the models and shows the cross-validated RMSE for each. According to the results, our best forecasting model is M5: it includes a linear trend, dummies for months, school holidays and days of the week, and it includes the interaction of days of the week with school holidays and, separately, with months. By their cross-validated RMSE, the close second best is M4 (the one without the day-of-the-week and month interactions). Apparently, M3 and M4 slightly underfit the test data and so does Prophet, because school holidays are important. Comparing models M2 and M7 that use the same information, Prophet (M7) gives a better prediction.

**Table 18.1** Model features and RMSE

|              | trend | months | days | holidays | school*days | days*months | RMSE  |
|--------------|-------|--------|------|----------|-------------|-------------|-------|
| M1           | X     | X      |      |          |             |             | 32.35 |
| M2           | X     | X      | X    |          |             |             | 31.45 |
| M3           | X     | X      | X    | X        |             |             | 31.45 |
| M4           | X     | X      | X    | X        | X           |             | 27.61 |
| M5           | X     | X      | X    | X        | X           | X           | 26.90 |
| M6 (log)     | X     | X      | X    | X        | X           |             | 30.99 |
| M7 (Prophet) | X     | X      | X    |          | N/A         | N/A         | 29.47 |

**Note:** Trend is linear trend, days is day-of-the-week, holidays: national US holidays, school\*days is school holiday (mid-May to mid-August and late December) interacted with days of week. RMSE is cross-validated. **Source:** swim-transactions dataset. Daily time series, 2010–2016, N=2522 (work set 2010–2015, N=2162).

To evaluate the actual fit of our winning model, we estimated model M5 on the entire work set and applied its prediction to the holdout set. The RMSE on the holdout set is RMSE=24.57. This is actually smaller than the cross-validated RMSE across the test sets, which is good news, as it suggests that the patterns of association behind our prediction remained stable for the test set (see more about this later, in Section 18.9). Figure 18.6 shows the time series of our forecast together with the time series of actual ticket volumes in 2016.

The figure shows that our forecast captures the shape of monthly and daily seasonality in the holdout set, which suggests, again, that those patterns are quite stable. At the same time, it also shows that our forecast doesn't typically capture especially high or especially low volumes. To see it more clearly, Figure 18.7a shows actual versus predicted ticket volumes for August 2016.

As a final diagnostic step, Figure 18.7b shows RMSE on the holdout set for each month in 2016. This figure suggests that our model performs similarly across months, which is a good sign, except that it makes larger errors in December – possibly related to variations in the daily schedule during the Christmas break. That shows a problem: to produce better forecasts for Decembers, we may need to incorporate the precise days of the Christmas break into our model.

This concludes our case study. The goal of the case study was to predict daily ticket volumes for a particular open-air swimming pool. We used administrative transaction-level data for seven years, which we aggregated to daily data after some cleaning. From this data we reserved the last year as our holdout set and used the rest as our work set. From the work set, we selected complete years as test sets and all other observations as the corresponding training sets, including those following the corresponding test set.

We specified various models to capture trend and seasonality. For seasonality, we included months, days of the week, and school holidays, and we interacted these for some of our more complicated models. We also specified a model for log volumes instead of volumes as the target variable, and we used the Prophet tool for automatic model building. In the end, we found that our hand-built model with interacted seasonality and school holidays was the best. From among the models that didn't include school holidays, the Prophet-built model was the best. Finally, we evaluated the best prediction on our holdout set and found that it captured the patterns of seasonality reasonably well, but it pointed to a problem with predicting ticket volumes in December.

![](_page_12_Figure_2.jpeg)

**Figure 18.6** Daily swimming pool ticket volume forecasts

**Note:** Predictive model M5, see text for details.

**Source:** swim-transactions dataset. Daily time series, 2010–2016, N=2522 (holdout set is 2016, N=366).

![](_page_12_Figure_6.jpeg)

(b) Monthly RMSE in 2016

(a) Predicted versus actual in August 2016

**Figure 18.7** Prediction diagnostics on the holdout set (2016)

**Note:** Holdout predictions, Model M5.

**Source:** swim-transactions dataset. Daily time series, 2010 to 2016, N=2522 (holdout set is 2016, N=366).

What can we conclude from our results? First, we found that seasonality is indeed a very important pattern for long-horizon forecasts, including predictable special time periods (in this case school holidays). Second, we found that the best model captured the interaction between different levels of seasonality and holidays. Third, from among the models that didn't use holidays, the model selected by the automated Prophet tool was the best, but it was not the overall best model because of the importance of holidays. Fourth, we found that our best prediction gave a reasonably good fit on the holdout time series, suggesting that the seasonal patterns behind the prediction remained stable. Finally, we used diagnostic tools to identify a weakness of our prediction model (bad fit in December) that could motivate building a better model.

# **18.5 Forecasting for a Short Horizon Using the Patterns of Serial Correlation**

When the forecast horizon is short (i.e., we forecast few periods ahead), short-run characteristics of time series can help in the forecast besides seasonality and trend. These are dependence of the values of *y* between neighboring time periods, and dependence with contemporaneous or lagged values of some *x* variables. In this section, and the next few sections, we continue focusing on time series data with a single *y* variable. We'll discuss how to use other variables in subsequent sections.

Recall from Chapter 12, Section 12.6, that the correlation across time between observations of the same *y* variable is called **serial correlation**, or **autocorrelation**. With positive serial correlation we expect a higher than average value of *y<sup>t</sup>* if its value was higher than average in earlier time periods (*y<sup>t</sup>−*<sup>1</sup>, *<sup>y</sup><sup>t</sup>−*<sup>2</sup>, *. . .*). With negative serial correlation, we expect a lower than average value of *<sup>y</sup><sup>t</sup>* if its value was higher than average in earlier time periods.

That feature of time series variables becomes very helpful for short-horizon forecasts. With serial correlation, we can get a better forecast ˆ*y<sup>T</sup>*+<sup>1</sup> if we take that serial correlation into account, because we know the value of the previous observation, *yT*. The same is true for ˆ*y<sup>T</sup>*+<sup>2</sup>, although typically to a smaller extent. In time series, the further away observations are, the weaker the serial correlation. Thus, serial correlation tends to help more, the closer the forecast time period to our last observation.

Besides serial correlation, seasonality and trends may also matter in the short run. So we should take them into account when building our forecasting model. Note the asymmetry here: serial correlation matters for short-horizon forecasts only, while trend and seasonality matter for both short-horizon forecasts and long-horizon forecasts.

In order to use serial correlation for forecasting, we need to build it into our model and estimate it. We discuss such models in the next two sections.

# **18.6 Modeling Serial Correlation: AR(1)**

**Autoregressive models**, abbreviated as **AR models**, aim to capture the patterns of serial correlation in a variable in time series data. AR models are linear regressions in which the value of a variable *y* at time *<sup>t</sup>* is regressed on its lags, that is its past values, *<sup>y</sup><sup>t</sup>−*<sup>1</sup>, *<sup>y</sup><sup>t</sup>−*<sup>2</sup>, *. . .* The simplest autoregressive model includes one lag only, and is called **AR(1)**:

$$y_t^E = \beta_0 + \beta_1 y_{t-1} \quad (18.10)$$

Here *β*<sup>0</sup> means average *y* in time periods when *y* was zero in the previous time period; *β*<sup>1</sup> measures how much higher *y* is on average if it was one unit higher in the previous time period. And *β*<sup>1</sup> is also the coefficient of first-order serial correlation. That's because the slope coefficient of a simple linear regression is equal to the correlation coefficient between the left-hand-side variable and the right-hand-side variable if the standard deviation of the two variables is the same (Chapter 7, Section 4.U1). And here those standard deviations are the same because the variables themselves are the same, only one is a lagged observation. Thus, *β*<sup>1</sup> is the serial correlation coefficient. As all correlation coefficients, it's less than one and greater than negative one (negative values indicate negative serial correlation).

For a one-period-ahead forecast from an AR(1) model with estimated coefficients <sup>ˆ</sup>*β*<sup>0</sup> and <sup>ˆ</sup>*β*<sup>1</sup> , we plug in the value of *y* observed at *T*:

$$\hat{y}_{T+1} = \hat{B}_0 + \hat{B}_1 y_T \quad (18.11)$$

Forecasting to *T* + 2 would need *y<sup>T</sup>*+<sup>1</sup> in the formula. But when making the forecast, our last observation is *yT*. Therefore, instead of *y<sup>T</sup>*+<sup>1</sup>, we need to use its predicted value, ˆ*y<sup>T</sup>*+<sup>1</sup>:

$$\hat{y}_{T+2} = \hat{B}_0 + \hat{B}_1 \hat{y}_{T+1} = \hat{B}_0 + \hat{B}_1 (\hat{B}_0 + \hat{B}_1 y_T) = \hat{B}_0 (1 + \hat{B}_1) + \hat{B}_1^2 y_T \quad (18.12)$$

And so forth with longer time horizons. Because *β*<sup>1</sup> is less than one (in absolute value), its square is smaller, and higher powers are even smaller. Thus, the contribution of <sup>ˆ</sup>*β*<sup>1</sup> gets smaller and smaller as we predict further ahead, to reach practically zero after a while. We see in this model what's true in general: serial correlation tends not to add to forecasts far ahead in time.

We can specify an AR(1) model when *<sup>y</sup>* is in changes not levels, too (*Δy<sup>t</sup>* <sup>=</sup> *<sup>y</sup><sup>t</sup> − <sup>y</sup><sup>t</sup>−*<sup>1</sup>). Then, to make a forecast, we need to add the predicted changes to the last *y<sup>T</sup>* value we have, as we have seen in Section 18.4.

When using an AR(1) model for prediction, the prediction error is bound to be larger, the longer the forecast horizon. That's true whether we have the original AR model estimated in changes of *y* or levels of *y*. This is because at longer horizons we use variables in the model that are forecasts themselves (e.g., ˆ*y<sup>T</sup>*+<sup>1</sup> when forecasting ˆ*y<sup>T</sup>*+<sup>2</sup>). Hence, when substituting for those predicted values, we use the estimated coefficients, which have estimation error.

### **18.7 Modeling Serial Correlation: ARIMA**

The AR(1) model captures a specific kind of serial correlation. It estimates that serial correlation between adjacent observations is <sup>ˆ</sup>*β*<sup>1</sup> , serial correlation between observations that are two time periods apart is ˆ*β* 1 , and so on. But real-life time series variables may have other patterns of serial correlation.

In this section we briefly introduce **ARIMA** models that are generalizations of the AR(1) model and can approximate any pattern of serial correlation. We have a more detailed introduction, with formulae, in Under the Hood section 18.U1.

ARIMA models are put together from three parts: AR, I, and MA. AR stands for autoregression, I stands for being integrated, and MA stands for moving average. In this section, we summarize the key ideas, and Under the Hood section 18.U1 offers a detailed and formal discussion.

The first part of ARIMA is **AR**: an autoregressive model. In the previous section we discussed AR(1), which is a regression whose right-hand-side variable is the first lag of the left-hand-side variable. But we can include further lags on the right-hand side of the regression. The result is an AR(p), which predicts *y<sup>t</sup>* using up to *p* of its own lags. Forecasting from AR(p) models is a generalization of forecasting from AR(1) models. The main difference is that the estimated coefficients in those additional lags play a role.

The last part of an ARIMA model is an **MA** model. MA models capture serial correlation in *y* in a way that is different from AR models. While AR models are good when serial correlation becomes smaller for longer lags in a gradual fashion, MA models are good when the serial correlation drops suddenly to zero after some lags. The letter *q* in the notation MA(q) refers to details in the model that also capture the number of lags after which serial correlation drops.

Putting together AR and MA models yield **ARMA** models. They have both an AR part with one or more lagged *y* variables on the right-hand side and an MA part. An ARMA(p,q) model has *p* lags for the AR model and captures *q* lags of serial correlation in the MA model.

The middle part of an ARIMA model is the letter I in the middle. That stands for whether the ARMA model is written in terms of *y* itself or its change, *Δy*. The general notation of the parameters of an ARIMA model is ARIMA(p,d,q): *p* is for AR, *q* is for MA, and *d* is for I. The technical term for I is "integrated." If the model is meant to capture serial correlation in *y*, it's not integrated and thus *d* = 0. If the model is meant to capture serial correlation in its change (*Δy*), it's said to be integrated and thus *d* = 1. In principle, we could have *d* = 2 for the change of the change, and so on, but those are rare in practice. Thus, most ARIMA(p,d,q) models are either ARIMA(p,0,q) models or ARIMA(p,1,q) models. An ARIMA(p,0,q) is an ARMA(p,q) model written in terms of *y*; an ARIMA(p,1,q) model is an ARMA(p,q) model written in terms of *Δy*. For example, an AR(1) model written out in terms of *y* is an ARIMA(1,0,0) model; an AR(1) model written out in terms of *Δy* is, instead, an ARIMA(1,1,0) model.

For a prediction purpose, the principles of selecting the best ARIMA(p,d,q) model are no different from the principles of selecting any other model. We can specify models that are different in terms of the *p, d,* and *q,* and examine their cross-validated RMSE. In practice, when we specify an ARIMA model, the first thing to decide on is whether to specify the model in terms of changes or levels of *y*: whether *d* = 0 or *d* = 1. Then we decide on whether and how we want to model trend and seasonality, and the last question is to decide on the *p* and *q* parameters of the ARIMA part. The larger *p* and/or *q*, the more complex the model as it has more coefficients to estimate. As usual, model complexity presents a trade-off between underfitting and overfitting the data.

Besides specifying and cross-validating ARIMA models by hand, we can make use of a search algorithm for *p*, *d*, and *q*. Such a search algorithm is called **auto-arima**. See more details about auto-arima in Under the Hood section 18.U2.

#### **Review Box 18.4 Forecasts using serial correlation and ARIMA models**

- *•* In the short run (forecasting few periods ahead), serial correlation in *<sup>y</sup>* can be a great help in forecasting. In the long run, serial correlation tends not to help.
- *•* ARIMA models capture complicated patterns of serial correlation in flexible ways and can therefore produce better forecasts at short horizons.
- *•* ARIMA models are characterized by three parameters, *<sup>p</sup>*, *<sup>d</sup>*, and *<sup>q</sup>*, denoting an AR(p) part, an MA(q) part, and they may be specified in terms of *y* (then *d* = 0) or *Δy* (then *d* = 1).

# **18.B1 CASE STUDY – Forecasting a Home Price Index**

### *Question, data, forecasting from y only, with ARIMA models*

The second case study in this chapter, **Forecasting a home price index**, aims to forecast the home price index for the city of Los Angeles in California, USA. We use the case-shiller-la dataset. The data is a monthly time series of the S&P/Case–Shiller Greater Los Angeles Home Price Index between 2000 and 2017. With 18 years of monthly data, we have 216 observations.

A price index shows average market prices relative to a benchmark period. Here prices are compared to January 2000. The value of the price index in January 2000 is 100. In January 2017, its value was 254 meaning that home prices were 154% higher, on average, than in January 2000. Note that the data includes both the price index and its seasonally adjusted version. We work with the price index itself not its seasonally adjusted version, because forecasting the index itself is what can be relevant in decision making.

The goal of this case study is to forecast the price index for one year. With the monthly data at hand, this would be a 12-period forecast horizon, in which we are interested in the price index at time *T* + 1, *T* + 2, ..., *T* + 12. This is a relatively short horizon forecast, where serial correlation may matter as much as seasonality, especially for the first few months.

The time series of the index on the entire 2000–2017 time period is shown in Figure 18.8.

![](_page_16_Figure_9.jpeg)

**Figure 18.8** The Case–Shiller home price index, Los Angeles

**Source:** case-shiller-la dataset. Monthly time series, 2000–2017, N=216.

Looking at the time series we see no visible evidence of seasonality. Overall, there is positive trend in the data with a major downturn in 2007–2009. The trend appears exponential prior to the downturn, corresponding to the home price bubble of the 2000s. After the downturn, prices remained stagnant between 2009 and 2012, increased steeply in 2012 and 2013, and continued to increase in a linear fashion at a lower rate afterwards. The price index increased substantially from the beginning of the time period to its end, meaning that it had a positive trend overall. However, the trend is not linear, nor exponential, and there is no simple line that would appropriately describe its path.

Recall that our goal is to forecast the home price index for 12 months. To evaluate a 12-period forecast we need a 12-month long holdout time series and 12-month long test time series. We take the 12 months in 2017 as our holdout set and use 2000 to 2016 as work set. In our last section we look at year 2018 as our holdout set as an alternative.

In the work set time series of 2000–2016, we created four rolling window training–test splits from the rest of the time series. In particular, we took one-year test sets of 2013, 2014, 2015, 2016. The training sets are always 13 years before the test set; for example, it is 2000 to 2012 for the 2013 test set, and 2003 to 2015 for the 2016 test set. This rolling windows training–test split is in the spirit of Figure 18.2 in Section 18.2. We calculated cross-validated RMSE the usual way: we calculated MSE in each test set, took their average across the test sets, and took its square root. We considered several models and tested them with 4-fold cross-validation.

We considered six models. The target variable is *p*, the price index itself, for models M1 through M4. For model M5 the target variable is *Δp*; for model M6 it's ln *p*. We include trend in M1 and M4 as a trend line, and we include a constant in M5, which also captures a trend as its target variable is ∆*p*. We include season dummies in all models except for M2. M1 and M5 are benchmark models that don't use the patterns of serial correlation for forecasting; all other models include an ARIMA part to fit the patterns of serial correlation. To capture the best-fitting ARIMA model for each specification, we used the auto-arima algorithm to select ARIMA(p,d,q) parameters for different models.

The summary of models and cross-validated RMSE results are shown in Table 18.2. The results suggest that M4 is the best model. M4 has the price index as its target variable, it includes a trend line, season dummies, and it makes use of the patterns of serial correlation with an ARIMA(2,0,0), which is nothing else than a simple AR(2).

| Table id M1 | 18.2 target p | Home price ARIMA NO | index trend X | prediction from season X | ARIMA AR | I | models MA | RMSE 31.9 |
|-------------|---------------|---------------------|---------------|--------------------------|----------|---|-----------|-----------|
| M2          | p             | YES                 |               |                          | 1        | 1 | 2         | 9.5       |
| M3          | p             | YES                 |               | X                        | 1        | 1 | 0         | 4.1       |
| M4          | p             | YES                 | X             | X                        | 2        | 0 | 0         | 2.2       |
| M5          | dp            | NO                  | X             | X                        |          |   |           | 18.8      |
| M6          | lnp           | YES                 |               | X                        | 0        | 2 | 0         | 7.2       |

**Note:** Case–Shiller home price index for Los Angeles. 4-fold cross-validated RMSE.

ARIMA features chosen by auto-arima.

**Source:** case-shiller-la dataset. Monthly time series, 2000–2017, N=216 (work set is 2000–2016, N=204).

Having chosen the best forecasting ARIMA model, we can evaluate its performance on the holdout set. Here we use year 2017 as our holdout set. The holdout set fit turns out to be very good. It has *RMSE* = 1*.*3, which is one third of the average test set RMSE. Figure 18.9a shows the predicted time series for 2017 together with the actual time series of the price index. Figure 18.9b shows the interval prediction (Chapter 13, Section 13.2). The 80% prediction interval has a fan shape, corresponding to the fact that the prediction error gets larger for forecasts at later time periods.

![](_page_18_Figure_2.jpeg)

**Figure 18.9** Predicted vs. actual home price index, Los Angeles in 2017

**Note:** Best ARIMA model trained and cross-validated on work set, prediction for the holdout set.

**Source:** case-shiller-la dataset. N=216 (work set is 2000–2016, N=204, holdout set is 2017, N=12).

The point predictions fit the holdout time series very well. They are very close to the actual price index time series until the last time periods. In the last months of the holdout set, the prediction is lower than the actual price index, because, in 2017, the price index didn't decrease from its trend as much as it did at the end of the years in the work set. At the same time, the prediction interval becomes very wide after a few months. That reflects that patterns of the home price index time series changed considerably during the 17 years used as the work set, and thus the forecast is uncertain. The point predictions turn out to fit this holdout set very well, but prediction interval suggests that we should not expect the same to happen in other years.

### **18.8 VAR: Vector Autoregressions**

The time series models considered so far use past values of *y*, and season dummy variables. They do not make use of other variables. Yet we can often produce better forecasts with the help of other variables, at least for short forecast horizons. The main problem when producing forecasts of *y* with the help of an *x* variable is that we need forecasts of the *x* variable as well. For example, when we want to use *x<sup>T</sup>*+<sup>1</sup> to forecast *y<sup>T</sup>*+<sup>2</sup>, we don't know the value of *x<sup>T</sup>*+<sup>1</sup>. Instead, we need to forecast it, and for that, we need a model.

**Vector autoregression**, abbreviated as **VAR**, is a method that incorporates other variables in time series regressions and can use those other variables for forecasting *y*. A VAR is a set of time series regressions. A VAR has as many regression equations as there are variables, with each variable as a dependent variable in one of the regressions. The right-hand side of each regression has the lags of all of the variables. Thus, all regressions have the same right-hand-side variables.

The simplest VAR model has *y* and one *x* variable, and it includes one lag of each. Because it has one lag, this is called a VAR(1) model. To estimate such a model, we need time series data that includes the same number of observations and the same frequency for the *x* and *y* variables. This simple VAR model is a set of two time series regressions, with the lags of both variables on the right-hand side of each equation:

$$y_t^E = \beta_{10} + \beta_{11}y_{t-1} + \beta_{12}x_{t-1} \quad (18.13)$$

$$x_t^E = \beta_{20} + \beta_{21}y_{t-1} + \beta_{22}x_{t-1} \quad (18.14)$$

Here the *β*10, *β*11, and *β*<sup>12</sup> are the coefficients in the first VAR regression; the *β*20, *β*21, and *β*<sup>22</sup> are the coefficients in the second VAR regression.

For a one-period-ahead forecast of our target variable *y*, we don't actually need the coefficients from the second regression – only from the first one:

$$\hat{y}_{T+1} = \hat{\beta}_{10} + \hat{\beta}_{11}y_T + \hat{\beta}_{12}x_T \quad (18.15)$$

However, for forecasting *y* further ahead, we do need all coefficient estimates. That is because such forecasts use forecast values of *x* as well as *y*. A two-period-ahead forecast of *y* from a VAR(1) is

$$\hat{y}_{T+2} = \hat{\beta}_{10} + \hat{\beta}_{11} \hat{y}_{T+1} + \hat{\beta}_{12} \hat{x}_{T+1} \quad (18.16)$$

where <sup>ˆ</sup>*y<sup>T</sup>*+<sup>1</sup> <sup>=</sup> <sup>ˆ</sup>*β*<sup>10</sup> <sup>+</sup> <sup>ˆ</sup>*β*11*y<sup>T</sup>* <sup>+</sup> <sup>ˆ</sup>*β*12*xT*, and <sup>ˆ</sup>*x<sup>T</sup>*+<sup>1</sup> <sup>=</sup> <sup>ˆ</sup>*β*<sup>20</sup> <sup>+</sup> <sup>ˆ</sup>*β*21*y<sup>T</sup>* <sup>+</sup> <sup>ˆ</sup>*β*22*xT*. Forecasts for *T* <sup>+</sup> 3, *T* <sup>+</sup> 4, *. . .*, are analogous.

As we can see, when making forecasts for more than one time period ahead, VAR models use forecasts of both the *y* and *x* variables. That means that they use the estimated coefficients from all of their equations to help such forecasts. That's the only way to make use of *x* variables: we don't know their future values, so we need to forecast those future values if we want to use them to forecast *y*. But that also means that many coefficients go into the *y* forecast, making the model more complex and resulting in larger estimation error and model error. In exchange, by using *x* variables, we can hope to reduce the otherwise irreducible error component of forecasts (recall that "irreducible" means we can't reduce it without using other information).

A VAR can have mode lags on the right-hand side: a VAR(2) has two lags of all variables on the right-hand side of each of its equations, a VAR(3) has three lags, and so on. And, of course, a VAR can have two or more variables, and, thus, two or more equations. There are four important characteristics of a VAR:

- *•* A VAR has a regression for each of the variables.
- *•* The right-hand side of each equation has all variables.
- *•* Right-hand-side variables are in lags only.
- *•* All right-hand-side variables in all regressions have the same number of lags.

When building a VAR model, first we decide what other variable or variables to include. We want variables that make a big difference in forecasting *y*, in the sense that their inclusion would lead to a great reduction of the otherwise irreducible prediction error. But we have to be economical with our choice. Including an additional variable into a VAR can increase its complexity a lot, and we want to avoid specifying too complex a model.

The second decision we always need to consider with time series regressions is whether to include the variables in levels or changes (or relative changes, possibly approximated by log changes). This decision should be based on whether the variables follow random walks: if they do, we should take changes (or relative changes). We have more than one variable in a VAR model, and some may follow a random walk while others may not. It is nevertheless good practice to include all variables in the same way: all in levels or all in changes.

The third decision is how many lags to include. Recall that this is a single choice with VAR models: we include the same number of lags of all variables in all equations. The more variables we include, and/or the more lags we include, the more complex the VAR model. The simple VAR(1) model with two variables that we wrote out earlier has six coefficients to estimate. A VAR(2) with two variables has two lags, and it would add two coefficients to each equation, resulting in ten coefficients altogether. A VAR(1) with three variables would have 12 coefficients (four in each of its three equations). A VAR(2) with three variables would have 21 coefficients. And so on. The trade-off with model complexity is the same as always: a more complex model may avoid underfitting the data, but it is more likely to overfit the data. In practice, we should select the number of lags by cross-validation – by comparing the cross-validated RMSE of VAR models that differ in the numbers of lags.

### **Review Box 18.5 VAR: vector autoregression**

- *•* VAR models are a set of time series regressions with more than one variable.
- *•* VAR models have a regression for each variable; the lagged values of all variables are entered on the right-hand side of each equation, with the same number of lags everywhere.
- *•* A VAR(1) model with two variables *<sup>y</sup>* and *<sup>x</sup>* is
  - *◦ <sup>y</sup><sup>t</sup> <sup>E</sup>* <sup>=</sup> *<sup>β</sup>*<sup>10</sup> <sup>+</sup> *<sup>β</sup>*11*y<sup>t</sup>−*<sup>1</sup> <sup>+</sup> *<sup>β</sup>*12*x<sup>t</sup>−*<sup>1</sup>
  - *◦ <sup>x</sup><sup>t</sup> <sup>E</sup>* <sup>=</sup> *<sup>β</sup>*<sup>20</sup> <sup>+</sup> *<sup>β</sup>*21*y<sup>t</sup>−*<sup>1</sup> <sup>+</sup> *<sup>β</sup>*22*x<sup>t</sup>−*<sup>1</sup>
- *•* As with any time series regression, VAR models can have their variables in levels (logs) or changes (log changes) and can include trend lines and season dummies.
- *•* We can use *<sup>x</sup>* variables to help predict *<sup>y</sup>* with the help of VAR models. For time periods further ahead, VAR models use predicted values of the *x* variables when predicting *y*.

### **18.B2 CASE STUDY – Forecasting a Home Price Index**

#### *Using other variables in the forecast with VAR*

We specified VAR models with two additional variables for our case study. The first additional variable is the monthly unemployment rate: the number of unemployed divided by the number of people in the labor force (employed+unemployed). The unemployment rate may be thought of as an indicator for the business cycle. During economic booms the unemployment rate is low; during economic downturns the unemployment rate tends to be high. Unemployment rate is available for the entire state of California not for the city of Los Angeles, so we use that.

The second additional variable we include is total employment: the number of people who work for pay. Besides being another indicator of the business cycle, total employment is also an indicator of population: total employment can increase both due to the business cycle and population growth. We use total employment (in thousand people) instead of population itself because the latter is available at a yearly frequency only, while total employment is available at a monthly frequency. Similarly to the unemployment rate, we use total employment for the entire state of California.

Home prices, the business cycle, and population growth affect each other in complicated ways. For example, boom times may attract more population and raise home prices, a growing population in itself may increase home prices, and changes in home prices may affect immigration and thus population growth. Our goal is not to disentangle those relationships. Instead, we want to use the unemployment rate and total employment variables to help predict home prices. Thus, what we need is stability: the patterns of association between these variables should remain the same.

Figures 18.10a–d show the time series of unemployment rate, its month-to-month change, and total employment, and its month-to-month log change. The unemployment rate shows large swings with the business cycle. Total employment shows similar cyclical features but it also has a strong positive trend. There is strong seasonality in both time series.

![](_page_21_Figure_3.jpeg)

**Figure 18.10** Time series of the two new variables: unemployment rate and total employment

**Source:** case-shiller-la dataset. Monthly time series, 2000 to 2017. N=216.

We include the *y* variable, price index, in changes (*Δp*) in the VAR due to its trend. To conform to the fact that *y* is in differences, we enter the unemployment rate as a difference (*Δunemp*), too, and total employment as log difference (*Δ* ln *emp*) – total employment has a trend, too. The formula for our model, the VAR(1) with month dummies, is:

$$\begin{aligned}\Delta p_t^E &= \beta_{10} + \beta_{11}\Delta p_{t-1} + \beta_{12}\Delta \ln emp_{t-1} + \beta_{13}\Delta unemp_{t-1} + \sum_{m=1}^{11} \theta_{1m} D_m \\ \Delta \ln emp_t^E &= \beta_{20} + \beta_{21}\Delta p_{t-1} + \beta_{22}\Delta \ln emp_{t-1} + \beta_{23}\Delta unemp_{t-1} + \sum_{m=1}^{11} \theta_{2m} D_m \\ \Delta unemp_t^E &= \beta_{30} + \beta_{31}\Delta p_{t-1} + \beta_{32}\Delta \ln emp_{t-1} + \beta_{33}\Delta unemp_{t-1} + \sum_{m=1}^{11} \theta_{3m} D_m\end{aligned}\quad (18.17)$$

where the *D<sup>m</sup>* are the month dummies, of which we include 11 and leave one out for the reference category. Note that while this is the simplest VAR model with three variables and month dummies, it already has <sup>3</sup> *×* (<sup>1</sup> <sup>+</sup> <sup>3</sup> <sup>+</sup> <sup>11</sup>) = <sup>45</sup> coefficients. A more complex model would have even more coefficients. In a sense, this VAR model builds on our previous model M3, which was an ARIMA(1,1,0) with seasonality. When evaluating the fit of our VAR model, model M3 is a useful benchmark.

The cross-validated RMSE result for the VAR is *RMSE* = 4*.*4. This is larger than the best predicting M4 model that used the time series of the price index itself. It is smaller than the RMSE of the more natural comparison model M3 (RMSE of M3 and M4 are in Table 18.2). Thus, it turns out, that the VAR model that uses the unemployment rate and total employment overfits the data. As a result, it does not give a better prediction than the time series model that used the home price index only.

# **18.9 External Validity of Forecasts**

As with any prediction, forecasting from time series data is using information in the original data to guess the actual *y* values in the live data. We build fine-tuned models and select the best from them using sophisticated modeling and cross-validation techniques, and we can evaluate model performance using the holdout set. All of that uses the original data we have. Our methods help find the best model and evaluate its performance not in training sets but in the various test sets, and, thus, they can find the best model that fits the population, or general pattern, our original data represents.

That's all very well, but what we care about is how our forecasts will perform on the live data. As usual (see Chapter 13, Section 13.11), if external validity is high, the best predictive model in the population, or general pattern represented by the original data is also the best predictive model in the live data. And that happens if things are stable. More precisely, that happens when the forecast is stable, which means stability of all of the patterns of association that are used in the forecast. Thus, for high external validity we need those patterns to be stable.

Here, too, forecasting from time series introduces additional challenges but also provides some new opportunities. The additional challenge is due to the fact that now the prediction is not for one point in time in the future but many different points in time: *T*+1, *T*+2, all the way to *T*+*H*. This is an additional challenge because we can expect different degrees of external validity at different future time periods. The patterns in the original data and the live data may be very close to each other in time period *T* + 1, but they may be less close in time period *T* + *H*. When evaluating forecasts, we usually take an MSE that is averaged over the forecast horizons. We do that to select and evaluate models that are good over the entire forecast horizon we care about. But that's all in the original data. How different the patterns are close versus far off may itself change in the future. And that's something that we can't take into account when building, selecting, or evaluating our forecasting models.

At the same time, evaluating forecasts in time series data provides additional opportunities to assess external validity. Following good practice, the training–test split of the data for cross-validation is not random: it results in uninterrupted test time series. We can use this feature of time series crossvalidation to get some insight into how stable our forecasts are. For example, we may find that the same model is the best in all test sets, and it produces similar RMSE in those test sets. This would be reassuring, supporting the stability of our forecasts across time. Of course, this wouldn't in itself prove that things will remain stable for the live data, too. But it would be a good sign. Or, in contrast, we may find that the best model is different in the different test sets, and/or the fit is very different in the different test sets. Such findings would raise concerns with the stability of our forecasts. If the best model is different across test sets, or the fit of a single model varies widely across test sets, we should be worried. These are signs of instability, signaling low external validity of our forecast.

### **Review Box 18.6 External validity of forecasts**

- *•* External validity of forecasts may vary across observations within the same live time series: it's likely higher for forecasts for the near future and lower for forecasts further ahead.
- *•* Comparing the fit of forecasts across different test time series can give useful information about stability and thus external validity.

# **18.B3 CASE STUDY – Forecasting a Home Price Index**

#### *External validity*

To investigate the potential external validity of the predictions from our models, let's look at their RMSE for the four folds. Table 18.3 shows the results. First, the winning model M4 has the lowest RMSE in three of the four folds, and it has the second lowest RMSE in fold 2. Second, the RMSE of model M4 is quite stable across the folds. Note that the other models are less stable in this respect. Thus, the evidence across test time series suggests that patterns of association behind our chosen prediction are quite stable, and, thus the external validity of our prediction may be high. Moreover, our selected model did a very good job at predicting the home price index on the holdout set of 2017. That suggests that the stability of our prediction extended to the holdout set, too.

**Table 18.3** Home price index model fit on test sets

|          | Fold1 | Fold2 | Fold3 | Fold4 | Average |
|----------|-------|-------|-------|-------|---------|
| M1       | 14.90 | 17.58 | 34.44 | 48.58 | 31.9    |
| M2       | 14.83 | 8.39  | 6.23  | 5.52  | 9.5     |
| M3       | 6.68  | 1.39  | 3.29  | 3.22  | 4.1     |
| M4       | 2.22  | 1.96  | 2.88  | 1.20  | 2.2     |
| M5       | 33.94 | 9.79  | 10.44 | 7.39  | 18.8    |
| M6       | 2.49  | 4.95  | 9.22  | 9.54  | 7.2     |
| M7 (var) | 13.30 | 5.85  | 3.52  | 4.28  | 7.8     |

**Note:** Case–Shiller home price index for Los Angeles. RMSE in each test set for each model (rolling windows, four folds).

**Source:** case-shiller-la dataset. Monthly time series, 2000–2017, N=216 (work set is 2000–2016, N=204).

Yet stability across our four test years and one holdout year doesn't necessarily mean stability in future years, too. Unfortunately, in most cases we don't know how things might change in the future. But here we could do something more.

This case study was prepared in the spring of 2018. We used data available at that time, running till the end of 2017. In the fall of 2019, we revisited the case study, with an additional year of data available, and we used data from 2018 as an alternative holdout sample to see how our prediction works there.

Figure 18.11 repeats the prediction exercise with the best M4 model, with 2018 being the holdout set.

![](_page_24_Figure_4.jpeg)

**Figure 18.11** Prediction on new holdout

**Note:** Model M4 estimated on the 2000–2017 time series and predicted for the holdout set of 2018. Years 2015 through 2018 shown on graph.

**Source:** case-shiller-la dataset. 2000–2018, N=228 (work set is 2000–2017, N=216, holdout set is 2018, N=12).

These results are very different from what we had when we looked at year 2017 as the holdout set (Figures 18.9a and 18.9b). The prediction for 2018 turned out to be not so good. To be more precise, our prediction was still very good for the first few months. But then the actual price index stopped increasing, and, at the end of the year, even dropped a little. Yet our model predicted increase throughout the year plateauing in the last few months only.

What happened? Looking at the time series of the home price index in years 2013 through 2018 helps answer this question. The four years of 2013–2016 were our test sets for model selection; year 2017 was the original holdout set, year 2018 is the new holdout set. The time series looked quite similar during all years that we used as test sets: close-to-linear increase that slowed down in the last months, picking up its trend again at the beginning of the following year. We have selected the model that performed best on these test years, and we have seen its good performance in 2017, too. But 2018 turned out to be different from the previous few years. The price index slowed down earlier in the year, and eventually it stopped increasing altogether.

Our model couldn't fit this pattern, because this pattern was new. Thus, even though all indicators of our prediction using data up to 2017 suggested high external validity, external validity turned out to be not so high for 2018. Indeed, the stability of the patterns of a time series within a time period is no proof of stability beyond that time period. Note that this forecast is still within the prediction interval. That's a strong argument for showing prediction intervals together with point predictions. Here the rather wide prediction interval is a sign that forecast errors of this magnitude may happen.

This concludes our case study. Our goal was to predict the home price index in Los Angeles for 12 months, using monthly data starting with 2000. We have specified several models using trend, seasonality, and patterns of serial correlation of the price index. Of them, we found a best predicting model that was relatively simple and performed well across all folds. We also found that using two other variables, the unemployment rate and total employment, didn't help predicting the home price index. When evaluating the prediction of the selected best model on the holdout set, we found that it performed very well. However, we found that the prediction interval around the forecast was very wide, suggesting that the forecast error may be much larger than what we saw in our holdout year. Indeed, when we revisited the case study later and used a later year as a holdout set, we found that the prediction performed substantially worse. We concluded that the external validity of our prediction may be lower than what the stability of the prediction suggested in the test sets and the first holdout set, and the rather wide prediction interval was justified by the large uncertainty of our forecast.

On the methods side, this case study illustrated the use of cross-validation with uninterrupted time series as test sets and equal-length time series preceding those test sets as training sets. It also illustrated the use of auto-arima, a tool for model building and selection for time series forecasts. We have also built and estimated a VAR model with two other variables, although it appeared to overfit the data, giving worse cross-validated RMSE than the models that used the time series of the target variable only. We have used the stability of forecasts across test sets and on the holdout set to assess the stability of the forecast and thus its potential external validity. However, when we looked at an additional year, we have seen that stability across years in the data doesn't necessarily mean stability for future years. Finally, we have seen that presenting the prediction interval can be a good way to convey the large uncertainty of a forecast.

# **18.10 Main Takeaways**

Forecasts use time series data to predict *y* for one or more time periods ahead.

- *•* For long-horizon forecasts, trend and seasonality are the most important features.
- *•* For short-horizon forecasts, serial correlation can be important, too.
- *•* When using *<sup>x</sup>* variables to help forecast *<sup>y</sup>*, we need to forecast the values of *<sup>x</sup>*, too, and use those in forecasting *y*.

# **PRACTICE QUESTIONS**

- **1.** Give an example for a long-horizon forecast and an example for a short-horizon forecast.
- **2.** How do you forecast *y* for two periods ahead, using a model that gives prediction for *Δy*? Explain each step; you may write out a specific model and use it in your answer.
- **3.** Give an example of forecasting when external validity is likely to be low, and another example when external validity is likely to be high.

- **4.** What are ARIMA models good for, and what are the abbreviations in the name?
- **5.** How can we produce a two-period-ahead forecast from an AR(1) model? Write down the formula and explain it.
- **6.** Write down a VAR(1) model with two variables, *y* and *x*. Explain how you would use the estimated coefficients of this model to forecast ˆ*y<sup>T</sup>*+<sup>1</sup> and ˆ*y<sup>T</sup>*+<sup>2</sup>.
- **7.** How can you use the results of time series cross-validation to assess the external validity of your forecast?
- **8.** Using time series data on monthly sales of pre-packaged ice cream from 15 years, you want to forecast sales for the next 12 months. Ice-cream sales are trending upwards, in an exponential way, and they exhibit monthly seasonality. Write down a model that may make sense to use for forecasting and explain why it makes sense.
- **9.** In the ice-cream sales example above, describe how you would evaluate your forecasts.
- **10.** In the ice-cream sales example you may want to use another variable to help your forecast. Give an example for such a variable and explain why it may make sense to include it. Write down a model that you could use for this forecast.
- **11.** You want to forecast weekly sales in a movie theater for four weeks. Describe a model that would make use of serial correlation, seasonality, and holidays. What kind of data would you need to carry out that forecast?
- **12.** Using the movie theater weekly sales example, explain step by step how you would carry out model selection and prediction if you had data from 200 previous weeks.
- **13.** You want to forecast the monthly industrial price index for 6 months, using time series data for 240 months. Describe the two ways of splitting the original data into evaluation, training, and test sets. Which one would you choose here and why?
- **14.** Using the industrial price index forecasting example, specify three ARIMA models of increasing complexity. Explain how you would choose the best forecasting model from them and how you would evaluate it.
- **15.** In the industrial price index example, give an example for how you could reduce each of the three components of the forecast error.

# **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the daily time series based on the swim-transactions dataset that we employed in the **Forecasting daily ticket volumes for a swimming pool** case study. Specify a model that includes month dummies and a school holiday dummy, both interacted with day-of-the-week. Evaluate the forecast performance of this model using the same cross-validation that we had in the case study and compare your results to what we had for the other models. Discuss your findings. [\*]
- **2.** Use the daily time series based on the swim-transactions dataset that we employed in the **Forecasting daily ticket volumes for a swimming pool** case study. Specify models that are similar to what we had in the case study, except enter the *y* variable in logs. When making your forecasts of *y* apply the appropriate transformation (Chapter 14, Section 14.5). Find the best

predicting model using appropriate cross-validation, evaluate its performance on the holdout data, and compare your results to what we had in the case study. Discuss your findings. [\*\*]

- **3.** Use the daily time series based on the swim-transactions dataset that we employed in the **Forecasting daily ticket volumes for a swimming pool** case study. Pick a different swimming pool. Aggregate the data into daily time series, dropping observations if you think it necessary. Document and argue for your decisions. Then, using the daily time series data, carry out the same forecasting exercise that we did in the case study, including the various models of seasonality. Compare your results to what we had and discuss your findings. [\*\*]
- **4.** Use the case-shiller-la dataset that we used in the **Forecasting a home price index** case study. Specify the same ARIMA models that we employed in the case study and evaluate their performance randomly selected test sets for cross-validation instead of the time series cross-validation we applied. Compare your results and discuss your findings. [\*]
- **5.** Use the home price index for a different city of your choice and carry out the same forecasting exercise that we did in the **Forecasting a home price index** case study. Compare your results to what we had for Los Angeles and discuss your findings. [\*\*]

### **REFERENCES AND FURTHER READING**

For a more advanced textbook on modeling time series data and forecasting, a very good choice is Hyndman & Athanasopoulos (2019) available at https://otexts.org/fpp3/. It is also the reference for auto-arima.

The reference paper for Prophet is Taylor & Letham (2018). The package has a Github site https: //facebook.github.io/prophet/ where well-structured documentation can be read.

## **18.U1 UNDER THE HOOD: DETAILS OF THE ARIMA MODEL**

An ARIMA(p,d,q) model can capture the patterns of serial correlation in a *y* variable in a flexible way. The middle part, *d*, stands for whether the model aims to capture serial correlation in *y* itself (then *d* is 0), or in its change, ∆ *y* (then *d* is 1).

We'll introduce the ARIMA model with several formulae. The novel thing in these formulae is the innovation term. The innovation term is the difference between the value of variable *y* at time *t* and its expected value (*y E t* ). Thus, *y<sup>t</sup>* is *y E <sup>t</sup>* plus the innovation term *et*:

$$y_t = y_t^E + e_t \quad (18.18)$$

The content of the innovation term is quite simple: what's new in *y<sup>t</sup>* on top of what was expected of it. It's called an innovation term because *y E* is based on previous *y* observations. Thus, today's *y* value is what we expected of it based on what we knew yesterday, plus what's new today: the innovation.

Note that we have already seen this innovation term in a specific example, the random walk, in Chapter 12, Section 12.3. There, we defined the random walk as a variable that changes completely randomly, so that its value at time *<sup>t</sup>* is equal to its previous value plus a random term: *<sup>y</sup><sup>t</sup>* <sup>=</sup> *<sup>y</sup><sup>t</sup>−*<sup>1</sup> <sup>+</sup> *<sup>e</sup>t*. That random term *e<sup>t</sup>* is the innovation; for the random walk, *y E <sup>t</sup>* <sup>=</sup> *<sup>y</sup><sup>t</sup>−*<sup>1</sup>.

Let's start with the formula for an AR(p) model in *y*; it's an ARIMA(p,0,0). Its formula is easy, since AR(p) is a model for the expected value of *y*, so that *y* itself is the AR(p) part plus the innovation:

$$y_t = \beta_0 + \beta_1 y_{t-1} + \cdots + \beta_p y_{t-p} + e_t \quad (18.19)$$

Next, let's look at an AR(p) model that is specified not in terms of the levels of *y* but its changes. It's an ARIMA(p,1,0) model:

$$\Delta y_t = \beta_0 + \beta_1 \Delta y_{t-1} + \cdots + \beta_p \Delta y_{t-p} + e_t \quad (18.20)$$

We kept the notation to be the same as in the ARIMA(p,0,0) formula, but the interpretation of the coefficients and the innovation term are different here: for example, *β*<sup>0</sup> captures the trend, and *e<sup>t</sup>* captures how the change in *y* is different from what we would expect from it based on the AR(p) part of the model.

The trickier part is the MA model. An MA(1) model is a linear combination of two consecutive innovations:

$$y_t = e_t + \theta e_{t-1} \quad (18.21)$$

Note that this is not a regression model. Thus, we can't interpret *θ* as a regression coefficient. Instead, it is the moving average coefficient: the current value of *y* is the linear combination of this period's innovation and last period's innovation, and *θ* is what multiplies last period's innovation. In MA(1) models, *|<sup>θ</sup>| <sup>&</sup>lt;* <sup>1</sup>. Also note that, despite the name moving average, this is not an average because the coefficients on *<sup>e</sup><sup>t</sup>* and *<sup>e</sup><sup>t</sup>−*<sup>1</sup> don't add up to one. Instead, it's a slightly more general thing than an average: it's a linear combination. Finally, because this is not a regression, we need some other technique than OLS to estimate *θ*. Indeed, it's usually estimated via maximum likelihood (see Chapter 11, Section 11.12).

The MA(q) model (an ARIMA(0,0,q)) is a generalization of the MA(1):

$$y_t = e_t + \theta_1 e_{t-1} + \cdots + \theta_q e_{t-q} \quad (18.22)$$

And, similarly to an AR model, we can specify an MA model for the changes in *y*, which would be an ARIMA(0,1,q).

MA models are best thought of as models of specific patterns of serial correlation. An MA(1) model implies that the first-order serial correlation is *Corr*(*yt, <sup>y</sup><sup>t</sup>−*<sup>1</sup>) = *<sup>θ</sup>/*(<sup>1</sup> <sup>+</sup> *<sup>θ</sup>* ). That's a little complicated, but the important thing here is that it has *θ* in it and nothing else. The first-order serial correlation is zero if *θ* is zero, it's positive if *θ* is positive, and it's negative if *θ* is negative. Moreover, because *θ* is less one (in absolute value), the first-order serial correlation is stronger, the larger *θ* is (in absolute value). Even more importantly, if *y<sup>t</sup>* is an MA(1), its second-order serial correlation is zero, and so are all other serial correlations: *Corr*(*yt, <sup>y</sup><sup>t</sup>−*<sup>2</sup>) = <sup>0</sup>, *Corr*(*yt, <sup>y</sup><sup>t</sup>−*<sup>3</sup>) = <sup>0</sup>, *. . .*. This is in contrast to an AR(1) model, which implies serial correlations that decrease with the distance but don't drop to zero. Thus, the AR and MA models can capture patterns of serial correlation that are very different. That's the idea behind combining them: with the combination of AR and MA modeling, we can capture patterns of serial correlations in a flexible way.

Putting these together, an AR(p) and an MA(q) yield an ARIMA(p,0,q) model:

$$y_t = \beta_0 + \beta_1 y_{t-1} + \cdots + \beta_p y_{t-p} + e_t + \theta_1 e_{t-1} + \cdots + \theta_q e_{t-q} \quad (18.23)$$

$$\Delta y_t = \beta_0 + \beta_1 \Delta y_{t-1} + \cdots + \beta_p \Delta y_{t-p} + e_t + \theta_1 e_{t-1} + \cdots + \theta_q e_{t-q} \quad (18.24)$$

Forecasting from ARIMA models is a generalization of forecasting from AR(1) models, with two differences. The first difference is that, with more than one AR term, the estimated coefficients in those additional lags play a role. The second difference is in using the MA terms. In essence, the innovations are estimated from the model as differences from actual *y* values and what's implied for them by the model, and the values of the estimated innovations are used for the forecasting. However, the innovation forecasts themselves are all zero because we forecaesst future *y* values using our model, so we do not predict any difference in actual *y* and the predicted *y* that would be needed for the MA part. Thus, after forecasting several periods ahead, the MA terms don't play a role anymore. In contrast, the AR terms may still matter, as they use the predicted values of *y*. That is, at least, in principle; in practice, even the AR part of the ARIMA models doesn't matter much after a few time periods because the estimated serial correlation becomes practically zero.

# **18.U2 UNDER THE HOOD: AUTO-ARIMA**

ARIMA(p,d,q) models have a set of parameters that may be selected in various ways. One such option is using auto-arima algorithms, which select and estimate *p, d, q*. We used the algorithm in the R package ARIMA developed by Hyndman & Athanasopoulos (2019). The algorithm first looks at serial correlation and first differentiates (once or twice) if unit root cannot be rejected. This determines *d* = 0,1,2. After that, a step-wise search is used to pick *p* and *q*. In particular, it starts by trying out the most common models: ARIMA(0,d,0), ARIMA(2,d,2), ARIMA(1,d,0), and ARIMA(0,d,1), and the best model is picked by the AIC using the entire work set (see Chapter 13, Section 13.8).