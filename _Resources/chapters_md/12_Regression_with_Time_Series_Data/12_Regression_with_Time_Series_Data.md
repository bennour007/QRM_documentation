# **12 Regression with Time Series Data**

**How to carry out regression analysis with time series data, what special problems it may have, and how to address those problems**

### **Motivation**

You are considering investing in a company stock, and you want to know how risky that investment is. In finance, a relevant measure of risk relates returns on a company stock to market returns: a company stock is considered risky if it tends to move in the direction of the market, and the more it moves in that direction, the riskier it is. You have downloaded data on daily stock prices for many years. How should you define returns? How should you assess whether and to what extent returns on the company stock move together with market returns?

Heating and cooling are potentially important uses of electricity. To investigate how weather conditions affect electricity consumption, you have collected data on temperature and residential electricity consumption in a hot region. How should you estimate the association between temperature and electricity consumption? How should you define the variables of interest, and how should you prepare the data, which has daily observations on temperature and monthly observations on electricity consumption? Should you worry about the fact that both electricity consumption and temperature vary a lot across months within years, and if yes, what should you do about it?

Time series data is often used to analyze business, economic, and policy questions. Time series data presents additional opportunities as well as additional challenges for regression analysis. Unlike cross-sectional data, it enables examining how *y* changes when *x* changes, and it also allows us to examine what happens to *y* right away or with a delay. However, variables in time series data come with some special features that affect how we should estimate regressions, and how we can interpret their coefficients.

In this chapter we discuss the most important features of time series variables, such as trends, seasonality, random walk, and serial correlation. We explain why those features make regression analysis challenging and what we can do about them. In particular, we discuss why it's usually a good idea to transform both *y* and *x* variables into differences, or relative differences. We introduce two methods to get appropriate standard error estimates in time series regressions: the Newey– West standard error estimator and including the lagged *y* variable on the right-hand side. We also discuss how we can estimate delayed associations by adding lags of *x* to a time series regression, and how we can directly estimate cumulative, or long run, associations in such a regression. We also discuss how to present time series data graphically, especially when interested in comparing multiple variables.

The first case study, **Returns on a company stock and market returns**, uses the stocks-sp500 dataset to estimate the extent to which monthly returns on a technology company stock in the USA move together with the Standard and Poor's 500 stock market index. This case study illustrates simple time series regression with relative changes as variables. The second case study in this chapter, **Electricity consumption and temperature**, uses the arizona-electricity dataset to examine residential electricity consumption and temperature in a particularly hot city: Phoenix, Arizona, in the United States. This case study illustrates how to handle and interpret seasonality and lagged associations, and how to estimate standard errors in time series regressions.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* identify questions and data that call for and lend themselves to time series regression analysis;
- *•* identify issues in time series data that may affect regression analysis;
- *•* specify and estimate regressions that address the issues of time series data;
- *•* present the results of time series regression analysis in an informative way;
- *•* interpret the results of time series regressions and their relationship to the questions of the analysis.

## **12.1 Preparation of Time Series Data**

As introduced in Chapter 1, time series data has observations that refer to the same unit but different points in time. Variables in time series data show measurements at those different points in time. Examples include the daily price of company stock; monthly price and quantity sold of a single product on a single market; and quarterly observations of inflation, GDP, and other macroeconomic variables of a single economy.

Before estimating a regression with time series data, we need to understand some concepts specific to time series data. We also need to address problems with time series data on top of the usual issues we discussed in Chapter 2.

Observations in time series data are usually denoted by *t*, and are typically numbered from 1 through *T*. The notation of a variable *y* in a time series is usually *yt,t* = 1*,* 2*, ..., T*. The difference between time series observations is the **frequency of the time series**; it can vary from seconds to years. Time series with more frequent observations are said to have higher frequency: monthly frequency is higher than yearly frequency, but it is lower than daily frequency.

Time series frequency may also be irregular with gaps in-between. **Gaps in time series data** can be viewed as missing values of variables. But they tend to have specific causes. Data from the stock market is not available for weekends and other days when the market is closed; sales of a retail store are not available for days when the store is closed. Often, we can ignore such gaps and pretend that the time series has no gaps so that, for example, Monday is the day after Friday, just like Tuesday is the day after Monday. When we want to explore whether gaps make a difference, it's good practice to create one or more binary variables denoting the changes that occur over gap periods.

To run a regression of *y* on *x* in time series data, the two variables need to be at the same time series frequency. When the time series frequencies of *y* and *x* are different, we need to adjust one of them. Most often that means aggregating the variable at higher frequency (e.g., from weekly to monthly). With flow variables, such as sales, aggregation means adding up; with stock variables and other kinds of variables, such as prices, it is often taking an average (recall our discussion of flow and stock variables in Chapter 2, Section 2.1).

Consider an example of a retailer that wants to examine sales of a product at various prices. That comparison involves two variables: sales, which is a flow variable and price, which is not a flow variable. If sales are measured per week and price is measured per day, the time series frequencies are not the same, and we need to do something. Here we need to aggregate price to weekly frequency, and the best choice is to take the average price. If, on the other hand, sales are at daily frequency and price is at weekly frequency, it is sales that we need to aggregate to weekly frequency, and this means creating total weekly sales by adding up the daily values within each week.

Once variables are at the same time series frequency, the next step is to plot the time series. With two time series variables *y* and *x*, we may show the two on the same graph. That may require using two different vertical axes with different scales.

Plotting the time series of variables helps assess whether they have **extreme values**. Just as we can see extreme values on a histogram, a time series graph shows them too, here as a spike (or trench). Indeed, many time series may have a few extreme values. As we saw in Chapter 5, Section 5.A1, it is very rare to have the S&P500 stock market price index change by more than 5% a day. Yet, on October 19, 1987, the S&P500 fell 20.5%.

As usual, whether to do anything to extreme values and, if yes, what to do with them, is a choice we have to make. Let's re-iterate our advice that we gave earlier in Chapter 3, Section 3.4. We should keep observations with extreme values in the data unless we are sure they are an error, or we decide that it's better to analyze the data without extreme values because that's a better way to answer our question.

In practice, we make that second choice more often if it's about the *x* variable. Excluding observations with non-erroneous extreme values of the *y* variable is rarely a good choice. In any case, we should make conscious choices about extreme values, document such choices, and carry out robustness checks with other alternatives if our choice is not evidently the best one.

For example, we may analyze the daily sales of an ice cream parlour together with weather forecast data from the preceding days, to help predict the next day's sales based on today's weather forecasts. Eventually, we want to run a regression, in which *y* is sales and *x* is the forecast of highest temperature. Suppose that, after plotting the two time series, we realize that on one summer day, our data shows unusually low sales. Further investigation reveals that there was a power outage at noon that day that led to shutting down sales for the rest of the day. This is not an error, and it is our *y* variable, so the general advice is to keep this observation. Yet we may also argue that it doesn't belong in the data. What to do is not obvious. One choice here is to carry out the analysis in two ways: with or without this observation. Most likely that decision won't make any difference in our main result of how weather forecasts help predict next day's sales. Including a separate right-hand-side variable for special time periods such as a power outage is a good solution; but it helps prediction only if we know when they would occur.

### **Review Box 12.1 Time series data preparation**

- *•* Figuring out the right frequency is essential. Sometimes, aggregation is necessary.
- *•* Gaps in time series are frequent. We often ignore them or create binary variables to denote them.
- *•* Extreme values are easy to spot on time series graphs. As usual a good solution is to keep them in the data; we may include binary variables to denote them.

## **12.2 Trend and Seasonality**

There are several features of time series data that have consequences for regression analysis. In this section, we introduce those features. We'll discuss their consequences for regressions in Section 12.5.

A fundamental feature of time series data is that variables evolve with time. They may hover around a stable average value, or they may drift upwards or downwards. A variable in time series data follows a **trend** if it tends to change in one direction; in other words, it has a tendency to increase or decrease. Because of such systematic changes, later observations of trending variables tend to be different from earlier observations.

A time series variable follows a positive trend if its change is positive on average. It follows a negative trend if its change is negative on average. A change in a variable, also called the first difference (FD) of the variable, is denoted by <sup>Δ</sup> (Δ*y<sup>t</sup>* <sup>=</sup> *<sup>y</sup><sup>t</sup> − <sup>y</sup><sup>t</sup>−*<sup>1</sup>). A positive trend and a negative trend are defined as follows:

Positive trend: 
$$E[\Delta y_t] > 0$$
 (12.1)

Negative trend: 
$$E[\Delta y_t] < 0$$
 (12.2)

We say that the trend is **linear** if the change is the same on average as time passes. We say the trend is **exponential** if the relative change in the variable is the same on average as time passes. As usual, we can calculate such relative changes directly, in percentage changes, or approximate them as log changes. In terms of the variable itself, an exponential trend means larger and larger increases as time passes.

Linear trend: 
$$E[\Delta y_t] \approx \text{constant over time}$$
 (12.3)

Exponential trend: 
$$E\left[\frac{\Delta y_t}{y_{t-1}}\right] \approx \text{constant over time}$$
 (12.4)

Variables in business and economics often follow an exponential trend due to the multiplicative nature of the mechanisms behind them. Typical examples include prices (price changes are often in percentages, be they temporary sales or permanent increases due to inflation) or national income (growth rates in GDP tend to be relatively stable percentages).

Besides a potential trend, another important property of many time series variables is **seasonality**. Seasonality means that the value of the variable is expected to follow a cyclical pattern, tracking the seasons of the year, days of the week, or hours of the day.

Similarly to trends, seasonality may be linear, when the seasonal differences are constant. Seasonality may also be exponential, if relative differences (that may be approximated by log differences) are constant. Many economic activities follow seasonal variation over the year, and through the week or day. Seasonality in most economic variables is relative: gasoline sales may tend to be higher by, say, 20% in summer months; CO<sup>2</sup> emission in a European economy may be lower, on average, by 30% in spring months.

### **Review Box 12.2 Trend and seasonality in time series variables**

A time series variable *y* follows a trend if it changes on average: its later values tend to be different from its earlier values.

- *•* Linear trend: *<sup>E</sup>*[Δ*yt*] *≈ constant over time*
- *•* Exponential trend: *<sup>E</sup>*[ Δ*yt yt* ] *≈ constant over time*

A time series variable *y* has seasonality if it tends to follow a cyclical pattern (varying with seasons of the year, days of the week, hours of the day).

## **12.3 Stationarity, Non-stationarity, Random Walk**

Understanding trends and seasonality is important because they make regression analysis challenging. They are examples of a broader concept, non-stationarity. **Stationarity** means stability; non-stationarity means the lack of stability. Stationary time series variables have the same expected value and the same distribution at all times. Trends and seasonality violate stationarity because the expected value is different at different times. With a positive trend, the expected value increases over time; with a negative trend, the expected value decreases over time; with seasonality, the expected value follows a regular cycle.

Another common kind of non-stationarity is the **random walk**. Time series variables that follow a random walk change in random, unpredictable ways. Whatever the current value of the variable and whatever its previous change was, the next change may be anything: positive or negative, small or large. As a formula, *y<sup>t</sup>* follows a random walk if its value at time *t* equals its previous value plus a completely random term, which we denote by *et*:

$$y_t = y_{t-1} + e_t \quad (12.5)$$

The random term (*et*) is independent across time: its value next time is independent of what it was this time. But the random walk variable itself, *yt*, is not independent across time. Its value next time is heavily dependent on its value last time.

Because at each time period a new random term is added, a random walk variable may end up anywhere after a long time, wherever it started. Another, related result of these random changes is that the spread of the variable increases through time. The name random walk describes the intuition. As a two-dimensional analogy, imagine a drunken sailor leaving a bar in an unknown port town. Each of his steps is completely random. Initially, he will be around his starting point. We can't predict where exactly he will be, but he won't be very far away in the first few instances. However, as time passes, his location could be farther and farther away. After a long time, a random walker may end up being very far, but may actually be close if randomly returned toward the point of origin. We just don't know. Random walks are non-stationary as they violate another aspect of stability: their spread increases with time.

Figure 12.1 shows five random walk series starting from the same point. These are simulated time series: we generated them to illustrate the concept. Each random walk series wanders around randomly. Some start diverging upwards or downwards and then continue in either direction after such deviations. Others don't experience large falls or increases and hover more closely to their starting values. As time passes, the different random walks tend to be farther away from each other. This illustrates the non-stationary nature of random walks: the standard deviation calculated over an interval increases with time.

![](_page_5_Figure_3.jpeg)

**Figure 12.1** Five artificially generated random walk series

**Source:** Randomly generated.

Random walks may have trends, which are called drifts. A **random walk with drift** is nonstationary on two counts: both its expected value and its spread change with time. It turns out many real-life variables are well approximated by random walks, with or without drifts. These include the price of stocks and stock-market indices, exchange rates, and measures of technological progress. An important feature of random walk series is that they are impossible to predict (apart from their potential drift). As each step is completely random, independent of all previous steps, there is no way to use information from the past to predict the next steps. Another of their important features is that, after a change, they don't revert back to some value or trend line but continue their journey from that point.

In general, time series variables that have this random walk-like property are called variables with a **unit root**. In Under the Hood section 12.U1, we briefly discuss how we can detect unit root in a time series variable. The important message about such variables is that it's usually best to analyze their changes not their levels; we'll discuss this in more detail in Section 12.5.

### **Review Box 12.3 Non-stationarity in time series variables**

Variables in time series data may be non-stationary in several ways. The most common forms of non-stationarity are:

- *•* Trend: expected value increases or decreases with time.
- *•* Seasonality: expected value is different in periodically recurring time periods.
- *•* Random walk and other unit-root series: variance increases with time.

## **12.A1 CASE STUDY – Returns on a Company Stock and Market Returns**

### *Question and data; preparation and exploration; visualization of time series*

Our first case study asks how changes in the price of a company's stock are related to changes in market prices. Relative changes in prices are called returns: for example, an increase in price of 2% is a 2% return. Thus our question is how the returns on one company stock are related to market returns. This question is a frequent one asked in financial analysis. Answering it helps investors decide whether, and to what extent, the risks of investing in the company stock are related to the market risks. A company stock is riskier than the market if returns on the company stock tend to be even more positive when the market return is positive and even more negative when the market return is negative. The more so, the riskier the company stock. A core insight of finance is that investing in riskier stocks should be compensated by higher expected returns.

In this case study we examine how returns on the Microsoft company stock are related to the market returns. For market returns, we use returns on the Standard and Poor's 500 index (S&P500), which is a (weighted) average of 500 company stock prices listed on the New York Stock Exchange and Nasdaq.

When analyzing returns, we need to choose the time window for which the returns are calculated. That choice should be driven by the decision situation that will use the results of our analysis. In finance, portfolio managers often focus on monthly returns. Hence, we choose monthly returns to analyze. For comparison, we'll show results for daily returns, too; as a data exercise you are invited to analyze returns defined for other time windows.

![](_page_6_Figure_8.jpeg)

**Figure 12.2** Stock prices, daily time series

We use the stocks-sp500 dataset. It consists of daily data on the closing price of one company stock, Microsoft, and the S&P500. The data covers 21 years starting with December 31, 1997 and ending with December 31, 2018. This is time series data at daily frequency. The data has gaps as there are no observations for the days the markets are closed, such as weekends and holidays. The frequency of the Microsoft time series and the S&P500 time series is the same, including the gaps. We ignore those gaps for this case study and simply take returns between two consecutive days the markets were open. Both time series include 5284 days.

We'll analyze monthly returns, but let's start with visualizing the original time series of daily prices. Figure 12.2 shows the daily time series of the Microsoft stock price and the S&P500 index over this 21-year-long period.

There are ups and downs in each series, and the overall trend is positive in each. This is good to know, but our analysis requires monthly data as opposed to daily data. We now turn our attention to the monthly time series. We have defined the monthly time series of prices as the closing price on the last day of each month. Figure 12.3 shows the monthly time series of prices.

![](_page_7_Figure_5.jpeg)

**Figure 12.3** Stock prices, monthly time series

**Note:** Closing price on the last day of the month of the Microsoft company stock and the S&P500 stock market index.

**Source:** stocks-sp500 dataset. December 31, 1997 to December 31, 2018. N=253.

The monthly price time series look similar to the corresponding daily series, without the upsand-downs within months. The trends are positive overall, mostly driven by the second half of the time period. In addition, both time series follow a random walk. The results of Phillips–Perron unit root tests are p-values of 0.99 (Microsoft) and 0.95 (S&P500), telling us not to reject the null hypothesis of a unit root (random walk) in either case (i.e., there may very well be a random walk in these series). As we will discuss later in Section 12.5, trends and random walks pose problems for regression. This is one reason why we only focus on returns instead of prices.

The question of our analysis is about returns: percent changes of prices. Monthly returns are the percent changes of prices between the last days of each month. With the 253 last-day-of-month observations, we calculated 252 monthly returns. Figure 12.4 shows the monthly time series of the percent returns.

![](_page_8_Figure_3.jpeg)

**Figure 12.4** Monthly returns time series

**Note:** Percent change of closing price between last days of the month of the Microsoft company stock and the S&P500 stock market index.

**Source:** stocks-sp500 dataset. December 31, 1997 to December 31, 2018, monthly frequency. N=252.

These figures show no trends. The Phillips–Perron test rejects its null hypothesis for both time series, with p-values less than 0.001. Thus the time series of monthly returns don't follow random walks, either. Monthly returns appear to fluctuate around zero, and the fluctuations tend to be larger for the return on the Microsoft stock than on the S&P500 index. In fact, the fluctuations are around the average return, which is small but positive for both, as displayed in Table 12.1.

Table 12.1 summarizes the most important statistics of the two monthly returns variables. The range is [-34.4,40.8] for Microsoft; it's less than half as wide, [-16.9,10.8], for the S&P500. We could see the same on Figure 12.4. The mean of the Microsoft monthly returns is 1.1%: it's 0.5% for the S&P500. The standard deviation is more than twice as large for returns on Microsoft: 9.1% versus 4.3%.

**Table 12.1** Descriptive statistics on monthly returns

| Variables                         | Min    | Max  | Mean | Std. dev. | N   |
|-----------------------------------|--------|------|------|-----------|-----|
| Monthly returns on Microsoft (%)  | − 34.4 | 40.8 | 1.1  | 9.1       | 252 |
| Monthly returns on the S&P500 (%) | − 16.9 | 10.8 | 0.5  | 4.3       | 252 |

**Note:** Monthly percentage returns on the Microsoft stock and the S&P500 index.

**Source:** stocks-sp500 dataset. December 31, 1997 to December 31, 2018, monthly frequency N=252.

The most important conclusion of the exploratory analysis is that the time series of monthly returns don't follow trends or random walks. Monthly returns are higher, on average, for Microsoft than for the S&P500 index, and they vary more. That also means that prices themselves follow a positive trend (hence their average change is positive), which is steeper for Microsoft. Returns on the Microsoft company stock are not only higher on average, but they also vary in a wider range, with a larger standard deviation. In a sense, that shows higher risk for the Microsoft company stock. However, recall that finance theory tells us that what matters is not simply how much returns vary, but how they vary in relation to market returns. To uncover that, we need to run a regression.

## **12.4 Time Series Regression**

Regression with time series data is defined and estimated the same way as with other data. But we add something to our usual notation here: the **time index** of the variables, such as *y<sup>t</sup>* and *xt*. This additional notation serves two purposes. First, it reminds us that the regression is on time series data, which will allow for additional interpretation of its coefficients. Second, later we'll add observations from other time periods to the regression, and there it's essential to record the time period to know what's what. With this new notation, a linear regression with one explanatory variable on time series data is the following:

$$y_t^E = a + \beta x_t \quad (12.6)$$

Instead of levels of *y* and *x*, we can regress the change in *y* on the change in *x*. A change in a variable is also called **first difference**, as it is a difference between time *<sup>t</sup>* and time *<sup>t</sup> −* <sup>1</sup>, the first preceding time period. (A second difference would be between *<sup>t</sup>* and *<sup>t</sup> −* <sup>2</sup>, and so on.) We use the Δ notation to denote a first difference:

$$\Delta y_t = y_t - y_{t-1} \quad (12.7)$$

A linear regression in differences is the following:

$$\Delta y_t^E = \alpha + \beta \Delta x_t \quad (12.8)$$

At a basic level, the coefficients have the same interpretation as before, except we can use the "when" word to refer to observations: *α* is the average left-hand-side variable when all right-hand-side variables are zero, and *β* shows the difference in the average left-hand-side variable for observations with different Δ*xt*.

But the regression coefficients have another, more informative, interpretation when the variables denote changes. Starting with the intercept: *α* is the average change in *y* when *x* doesn't change. The slope coefficient on Δ*x<sup>t</sup>* shows how much more *y* is expected to change when *x* changes by one more unit. Note the word "more" before how much *y* is expected to change in the interpretation of the slope. It is required there because we expect *y* to change anyway, by *α*, when *x* doesn't change. The slope shows how *y* is expected to change when *x* changes, in addition to *α*.

Besides first differences, we often have **relative changes** in regressions denoting how the value changed relative to its previous value. Often, we express such relative changes in percentages, which are then **percentage changes** so that a value of +1 means a 1 percent increase, and a value of –1 means a 1 percent decrease. With percentage differences in *y* or *x*, or both, the interpretation of the regression coefficients is a straightforward modification to first differences. A linear regression in percentage changes is the following:

$$\text{pctchange}(y_t)^E = \alpha + \beta \text{pctchange}(x_t) \quad (12.9)$$

where

$$pctchange(y_t) = 100\% \frac{y_t - y_{t-1}}{y_{t-1}} \quad (12.10)$$

Here *α* shows the expected percentage change in *y* when *x* doesn't change, and *β* shows how much more *y* is expected to change, in percentage points, when *x* increases by one more percent.

Finally, just as with cross-sectional regressions, we can approximate relative differences by log differences, which are here **log change**: first taking logs of the variables and then taking the first difference, for example, Δ ln(*yt*) = ln(*yt*) *−* ln(*y<sup>t</sup>−*<sup>1</sup>). With time series data, we don't actually have to make use of the **log approximation** because we can directly compute relative, and percentage changes (in contrast with cross-sectional data, see Chapter 8, Section 8.2). Nevertheless, data analysts often use log differences in time series regressions – it is easy to carry out and is often a good approximation.

### **Review Box 12.4 Linear regression with changes in time series data**

- *•* With time series data, we often estimate regressions in changes.
- *•* We use the <sup>Δ</sup> notation for changes:

$$\Delta x_t = x_t - x_{t-1} \quad (12.11)$$

- *•* The regression in changes is

$$\Delta y_t^E = a + \beta \Delta x_t \quad (12.12)$$

- *◦ <sup>α</sup>*: *<sup>y</sup>* is expected to change by *<sup>α</sup>* when *<sup>x</sup>* doesn't change.
- *◦ <sup>β</sup>* : *<sup>y</sup>* is expected to change by *<sup>β</sup>* more when *<sup>x</sup>* increases by one unit more.
- *•* We often have variables in relative or percentage changes, or log differences that approximate such relative changes.

## **12.A2 CASE STUDY – Returns on a Company Stock and Market Returns**

#### *Time series regression with monthly returns*

The main question of this case study is how returns on a company stock are related to market returns. To answer that question, we have estimated a simple regression with the percentage monthly returns on the Microsoft stock (*MSFT*) on the percentage monthly returns on the S&P500 index *(SP500)*:

$$pctchange(MSFT_t)^E = \alpha + \beta pctchange(SP500_t) \quad (12.13)$$

The result of this regression is presented in Table 12.2.

The intercept estimate shows that returns on the Microsoft stock tend to be 0.54 percent when the S&P500 index doesn't change. Its 95% confidence interval is [*−*0.34,1.44], which contains zero. This intercept estimate shows that, on average, the returns on Microsoft were 0.5% when the S&P500 didn't change during the 21-year period we examined. That can be interpreted as 0.5% extra returns on the Microsoft stock, compared to the market returns. But the confidence interval is wide and contains zero, so we can't say with high confidence that the Microsoft stock has positive extra returns in the general pattern represented by our data of 1998–2018.

**Table 12.2** Returns on Microsoft and market returns: Simple regression results

| Table 12.2 Returns on Microsoft | and market returns: Simple regression results |
|---------------------------------|-----------------------------------------------|
| Variables                       | Microsoft returns                             |
| S&P500 returns                  | 1.26**                                        |
| Constant                        | 0.54                                          |
| Observations                    | 252                                           |
| R-squared                       | 0.36                                          |

**Note:** Dependent variable: monthly percentage returns on the Microsoft stock; explanatory variable: monthly percentage returns on the S&P500 index. Robust standard errors in parentheses.

\*\* *p <* 0*.*01, \* *p <* 0*.*05.

**Source:** stocks-sp500 dataset. December 31, 1997 to December 31, 2018, monthly frequency.

The slope estimate shows that returns on the Microsoft stock tend to be 1.26% higher when the returns on the S&P500 index are 1% higher. The 95% confidence interval is [1.06,1.46]. This interval doesn't include one, thus we can be more than 95% confident that the slope coefficient is larger than one in the general pattern represented by our data. Note that asterisks next to the coefficients show the p-values for testing whether the coefficient is zero. That's what statistical software test by default. Instead, the more interesting question here is whether the coefficient is larger than one. Even without carrying out that test in a formal way, the 95% CI helped answer this question.

![](_page_11_Figure_9.jpeg)

**Figure 12.5** Returns on Microsoft and market returns: scatterplot and regression line

**Note:** Monthly percentage returns on the Microsoft stock and the S&P500 index. Scatterplot, regression line and the 45 degree line for comparison.

**Source:** stocks-sp500 dataset. December 31, 1997 to December 31, 2018, monthly frequency. N=252.

Finally, note that the R-squared is 0.36, which is a lot less than one. Thus, it's not that the Microsoft price increases by 1.26% whenever the S&P500 increases by 1%. That happens on average, but sometimes the Microsoft price change is even larger, it is sometimes smaller, and it is sometimes in the opposite direction. Apparently, there are a lot of ups and downs in the Microsoft stock price that are independent of how the market moves.

We can visualize this time series regression in two ways. The first one is the usual scatterplot with the regression line; Figure 12.5 shows them, together with the 45 degree line.

The regression line shows a strong positive association. The slope of the line is more than 45 degrees. The scatterplot also shows the wider range and larger standard deviation for returns on Microsoft than returns on the S&P500.

The second visualization of the regression makes use of the time series nature of the data; it overlays the two time series on each other. In principle, this second visualization can show directly whether, in what direction, and by how much the two time series move together. A positive slope coefficient would mean that the two series tend to have ups and downs in the same direction; a negative slope coefficient would mean that the ups and downs tend to be in opposite directions. Figure 12.6 shows the two time series together, both for the entire 1998–2018 time period and the last two years, 2017–2018. Note that these figures show two time series on the same graph, which raises the question of whether to plot them on the same scale, with a single *y* axis, or on two different scales, with a separate *y* axis for each (shown on the left and right side of the figure). Here we opted for a single *y* axis, because the magnitudes of the two time series are directly comparable: both are percentage changes. Moreover, the magnitudes are not only comparable, but our question is about comparing them directly.

![](_page_12_Figure_6.jpeg)

**Figure 12.6** Stock and market returns over time

**Note:** Monthly percentage returns on the Microsoft stock and the S&P500 index.

**Source:** stocks-sp500 dataset. December 31, 1997 to December 31, 2018, monthly frequency. N=252.

The regression slope coefficient estimate is 1.26, so these figures should show that ups and downs tend to go together. But that is hard to see for the entire 1998–2018 time period, because it shows too many ups and downs on the same figure (252 of them). It's a lot more visible on the figure that zooms in on the last two years. That figure also shows that, while the ups and downs tend to be in the same direction, that's not always the case. Moreover, when they move in the same direction, the Microsoft ups and downs tend to be larger, but that's not always the case, either. These facts are in line with a slope coefficient estimate that is greater than one, together with an R-squared that is a lot less than one.

Before concluding our case study, let's carry out some robustness checks and examine two more questions: whether the results are robust to how we measure changes, and whether we get similar results if we examine a different time series frequency. Table 12.3 shows the benchmark regression results, with monthly percent returns in column (1); column (2) shows the results when returns are monthly log changes, while columns (3) and (4) show the same regressions with returns calculated at daily frequency. Because the log changes are two orders of magnitude smaller than the corresponding percentage changes, and this may be important for the intercept estimates, we show four digits on this table.

| Table 12.3 Variables S&P500 returns | Returns on Microsoft (1) Monthly pct change 1.2636** (0.1030) | and market returns: (2) Monthly log change 1.2403** (0.1003) | alternative measurements (3) Daily pct change 1.1000** (0.0243) | (4) Daily log change 1.0951** (0.0236) |
|-------------------------------------|---------------------------------------------------------------|--------------------------------------------------------------|-----------------------------------------------------------------|----------------------------------------|
| Constant                            | 0.5396                                                        | 0.0026                                                       | 0.0266                                                          | 0.0002                                 |
|                                     | (0.4529)                                                      | (0.0045)                                                     | (0.0202)                                                        | (0.0002)                               |
| Observations                        | 252                                                           | 252                                                          | 5283                                                            | 5283                                   |
| R-squared                           | 0.3573                                                        | 0.3627                                                       | 0.4492                                                          | 0.4465                                 |

**Note:** Dependent variable: returns on the Microsoft stock; explanatory variable: returns on the S&P500 index. The returns are defined differently for the four regressions: monthly percentage changes for (1); monthly log changes for (2); daily percentage changes for (3); daily log changes for (4). Robust standard errors in parentheses.

*∗ ∗ <sup>p</sup>*<0.01, *∗<sup>p</sup>*<0.05. **Source:** stocks-sp500 dataset. December 31, 1997 to December 31, 2018.

Comparing columns (1) and (2) reveals that using log differences instead of percentage changes makes little difference in terms of the slope coefficient: it's 1.24 instead of 1.26, and the standard error estimates are similar, too. At the same time, the intercept estimates are different. Our benchmark results, repeated in column (1), suggest excess returns of 0.5% (with a very wide confidence interval). The intercept with log changes, in column (2), suggests half as large excess returns, of 0.26 percent (corresponding to a log change of 0.0026). While the point estimates are different, the confidence intervals are wide, so the conclusion about excess returns that we can infer from both regressions is very uncertain.

When estimating the regression using daily returns, we get a smaller slope coefficient, 1.1 instead of 1.26 (columns 3 and 1). The 95% confidence interval doesn't contain one, even with the smaller point estimate in column (3), so we can be quite confident that the Microsoft stock is risky in the general patterns represented by the data in terms of daily returns as well as in terms of monthly returns. Naturally, the intercept estimate is a lot smaller for daily returns, and its confidence interval, too, contains zero. Finally, when using log changes for measuring returns, we get very similar results for the slope and also for the intercept, using daily frequency data (columns 3 and 4). These findings are very similar to what we have seen for monthly returns.

Taken together, the results of these robustness checks suggest that defining returns in terms of percent changes or log changes makes little difference for our main question, the slope coefficient in the regression. It matters somewhat for the intercept estimates, but those are very imprecisely estimated anyway. At the same time, choosing the time series frequency is important for the slope coefficient. In our case, a higher time series frequency led to a smaller coefficient estimate, although it, too, is above one, and its 95% CI is entirely above one, too.

This concludes our case study. Our question was how returns on the Microsoft company stock move together with market returns, measured by returns on the S&P500 index. Using data on monthly percentage returns from 21 years, we have estimated a slope coefficient of 1.26 (95% CI [1.04,1.48]). This means that returns on the Microsoft stock tend to be larger than average by 1.26% in months when returns on the S&P500 is larger than average by 1%. This estimate is larger than one, suggesting that the Microsoft stock is risky: its price tends to move in the same direction as the market, only even more so. Along the way we also estimated that the returns on Microsoft tend to be larger than the market returns, but that conclusion, based on the intercept estimate, is less certain to hold in the general pattern.

Note that what we estimated is very close to what is known as the **"beta" of an asset** in finance. That beta is the **slope coefficient** of a regression almost like ours, except that returns there are measured above the risk-free rate. That may make a difference, because the risk-free rate tends to change through time, too. In any case, the finance "beta" is the slope coefficient in a simple regression of time series data. Hence its name. Similarly, the **intercept coefficient** of the relevant regression is known as "alpha" in finance, measuring extra return, also called excess return. We, as all data analysts, denote the intercept and slope coefficients of a simple regression by the Greek letters *α* and *β*, regardless of the content of the variables. But it's good to remember that the finance usage of these Greek letters is more specific.

This case study illustrated some of the important questions we need to address for time series regressions. The first task was to determine the time series frequency for the regression. We opted for monthly frequency because that conforms to the decision frequency of many investors. Our results with daily frequency showed that this decision mattered for the regression estimates. The second task was to define returns. We chose percentage changes, a quite natural choice, because percentage returns are the unit of interest for investments. Our additional results have shown that an alternative measure, log changes, yields very similar results, at least in terms of the slope coefficient estimates. It turns out that using changes in the regression made sure that the time series don't have trends and are not random walks, even though the original time series of prices had both trend and followed a random walk. And that was important to get good estimates, a topic that we'll discuss in the next section.

## **12.5 Trends, Seasonality, Random Walks in a Regression**

Trends, seasonality, and random walks can present serious threats to uncovering meaningful patterns in time series data. Fortunately, we know how to detect them. In this section we also discuss what to do about them.

Consider a simple time series regression in levels and not changes, *y E <sup>t</sup>* = *α* + *βxt*. If both *y* and *x* have a positive trend, the slope coefficient *β* will be positive whether the two variables are related or

not. That is simply because in later time periods both tend to have higher values than in earlier time periods.

Associations between variables only because of the effect of trends are said to be **spurious**, also called **spurious regression** or **spurious correlation**.

For example, a regression of the price of college education in the USA on global cocoa production over the past few decades would result in a positive slope coefficient even though these two may not be related in any fundamental way. Similarly, two variables with trends of opposite signs produce negative slope coefficients, even if the variables are not related. For example, the revenues of the print industry have a negative trend over the past years, while the revenues of the wine industry have a positive trend. Regressing one on the other would yield a negative slope coefficient whether the two are related or not.

A good solution to trends is replacing variables in the regression with their changes: first differences in case of linear trends and relative changes, or their approximation, log differences, if the trend is exponential. The first difference of a variable with a linear trend has no trend; the relative change of a variable with an exponential trend has no trend. In fact, that's what we did in our **Returns on a company stock and market returns** case study. Instead of stock prices, which have an exponential trend, we included percentage returns, which are their relative changes, in the regressions.

Similarly to trends, seasonality in both *y* and *x* in a regression introduces a spurious association. For example, monthly expenditures on ice cream and beer are positively correlated because both are higher in summer months, yet the consumption of the two is unlikely to be related in any fundamental way (one is rarely consumed together with the other).

What can we do with seasonality in a regression? Unlike with trends, transforming variables into first differences doesn't help here. For example, if *y* tends to be higher in the summer months, it is also expected to increase from spring to summer. Thus, seasonality in *y* would show up in seasonality in Δ*y*, too. Instead, we can do one of two things.

Often, a good solution to seasonality is including binary season variables in the regression; these are called **season dummies**. With monthly data that would mean including 11 binary variables for each of 11 of the 12 months, leaving one out as the reference category. Often, that takes care of linear seasonality if *y* is in levels or first differences, and it takes care of exponential seasonality if *y* is in logs, relative changes, or log differences.

Another good solution to handle seasonality is transforming variables into differences between time periods that are at the same point of the seasonal cycle. With seasonality within a year, these are called **year-over-year differences**. With monthly data, year-over-year differences would mean changes between the same month in the previous year (say, last November) to the current month (this November). Taking such differences takes care of trends, too. However, they introduce overlaps into the time series; for example, a November-to-November change would be followed by a Decemberto-December change in the data, and the two would differ by one month only and would have 11 months in common. Such overlaps introduce additional problems with regressions, which we would have to deal with. Coefficients on such variables are also a little tricky to interpret. Therefore, we don't do such transformations in this textbook. Instead, we deal with seasonality by including season dummies in regressions.

Note that the reason why trends and seasonality in both *y* and *x* introduce a spurious association is often some common cause behind *y* and *x*, even if that common cause is quite distant sometimes. Using the terminology of Chapter 10, Section 10.4, these common cause variables confound the relationship. The negative association between the number of printed newspapers (decreasing) and the number of people using ride-sharing to travel within cities (increasing) is most likely spurious in the sense that there is no direct mechanism of causation between them. But technological progress is behind each trend. Similarly, the positive association between ice cream consumption and beer consumption across months of the year in moderate climates is spurious in the sense that most people don't consume the two together, and few think to substitute one with the other. But consumption of both is related to the weather. Whether or not we can identify such common causes, having trend or seasonality in variables on both sides of the regression affects the coefficient estimates.

In contrast with trends and seasonality, when both *y* and *x* follow a random walk without drift or seasonality, the regression coefficient estimates are expected to be the same as what they would be without random walks. However, with random walks, the usual standard error estimates are off by a large margin. Typically, the SE estimates are too small, which may suggest a statistically significant association where there isn't one. Moreover, there is no easy fix to that problem to get good SE estimates.

So what can we do about random walks? It turns out that taking first differences is a good solution here, too. When *y<sup>t</sup>* follows a random walk, Δ*y<sup>t</sup>* is stationary. To see this, just look at the formula of the random walk: when we subtract *<sup>y</sup><sup>t</sup>−*<sup>1</sup>, we end up with *<sup>y</sup><sup>t</sup> −<sup>y</sup><sup>t</sup>−*<sup>1</sup> <sup>=</sup> *<sup>e</sup>t*. By the definition of the random walk, that *e<sup>t</sup>* term is completely random, independent across time, so it is stationary. Moreover, taking a first difference solves the problem of a trend at the same time, so the difference is stationary even if the original variable is a random walk with drift.

Thus, it is good practice to have variables as changes (relative changes, percentage changes, log changes) in time series when we want to estimate average associations or effects (levels may be fine for prediction, as we'll explain in Chapter 18). Analyzing changes saves us from spurious regressions because of trends, and it saves us from biased standard error estimates because of random walks. Moreover, time series regressions in changes produce readily interpretable results. That is true even if the variables have no trend or random walk.

Analyzing percentage returns instead of prices in our **Returns on a company stock and market returns** case study took care of the random walk properties of the time series variables besides their trends. The variables didn't have any seasonality to begin with. Thus, the regressions we estimated were free from the problems we covered in this section.

### **Review Box 12.5 Trends, seasonality, and random walks in time series regressions: problems and solutions**

### Problems:

- *•* If both *<sup>y</sup>* and *<sup>x</sup>* follow trends, a regression in levels, *<sup>y</sup> E <sup>t</sup>* = *α* + *βxt*, produces spurious results, showing an association even if there isn't one.
- *•* If both *<sup>y</sup>* and *<sup>x</sup>* have seasonality, a regression in levels or changes produces spurious results, showing an association even if there isn't one.
- *•* If both *<sup>y</sup>* and *<sup>x</sup>* follow a random walk, the usual standard error and confidence interval estimates in a regression in levels, *y E <sup>t</sup>* = *α* + *βxt*, are biased.

#### Solutions:

- *•* Estimating regressions in changes, or relative or log changes, tends to solve the problems with trends and random walks.
- *•* To address seasonality, we include season dummies. Less frequently, we analyze year-over-year changes.

## **12.B1 CASE STUDY – Electricity Consumption and Temperature**

#### *Question and data*

The second case study in this chapter examines residential electricity consumption in the state of Arizona in the USA, and its association with the weather, more precisely, temperature. Most of Arizona has a hot and dry, desert-like climate. Our question is how monthly energy consumption is related to monthly temperature. Answering this question can help in making long-run predictions of electricity consumption for various scenarios of monthly temperature. It can also help understand what drives electricity consumption: to what extent electricity consumption is related to temperature, presumably through air-conditioning and heating.

The data has two sources. We downloaded residential electricity consumption data for Arizona from the US Energy Information Administration (EIA) website. This is monthly time series data of total electricity usage in all states of the USA from 2001 through 2018. We downloaded temperature data from the National Oceanic and Atmospheric Administration (NOAA). That source has monthly aggregates of temperature data (more on the variables later) for individual weather stations across the USA. In Arizona alone, more than 100 stations are included in the data. A few stations have measurements from 1989 through 2018, but most stations have substantially shorter time coverage, starting in later years or ending in earlier years. We use data from a single weather station, Phoenix Airport.

All of our variables are in monthly frequency. However, note the discrepancy between the level of spatial aggregation in the two data sources: electricity consumption is for the entire state of Arizona, while weather data is for Phoenix only. Luckily for our analysis, 60% of the state population lives in the Phoenix metropolitan area. Thus, while weather in Phoenix may not be representative of all electricity consumers in Arizona, it covers at least 60% of them. Moreover, the second and third largest cities of Arizona are quite close to Phoenix, covering yet more population.

This is typical of a decision that data analysts have to make very often. By using weather data from more locations, we could get better measurement of the average weather exposure of the entire state of Arizona. But given the population concentration in and around Phoenix, it is probably good enough to work with the weather in Phoenix.

The weather data includes "cooling degree days" and "heating degree days" per month. These aim at measuring the number of days when most residents would use energy for cooling or heating, in a way that captures how hot or how cold those days are. The cooling degree days measure takes the average temperature within each day, subtracts a reference temperature (65 *◦* F, or 18 *◦*C), and adds up these daily values. If the average temperature in a day is, say, 75 *◦* F (24 *◦*C), the cooling degree is 10 *◦* F (6 *◦*C). This would be the value for one day. Then we would calculate the corresponding values for each of the days in the month and add them up. Days when the average temperature is below 65 *◦* F have zero values. For heating degree days it's the opposite: zero for days with 65 *◦* F or warmer, and the difference between the daily average temperature and 65 *◦* F when lower. For example, with 45 *◦* F (7 *◦*C), the heating degree is 20 *◦* F (11 *◦*C). In essence, cooling degree days and heating degree days are daily temperatures transformed in a simple way and then added up within a month.

All variables are at monthly frequency. The electricity data starts at 2001 and ends in the early months of 2018, while the weather data starts at 1989 and ends in early 2018. The combined data starts at January 2001 and ends in December 2017. There are altogether 204 months.

Figures 12.7a and 12.7b show the time series of electricity consumption, first in levels and then in logs. There is an upward trend until 2008 but no trend afterwards. Together with the upward trend, the spread of electricity consumption appears to increase, too, but less so in logs. This suggests that the trend is closer to an exponential trend than a linear trend. Most visible is the strong seasonality: electricity consumption is much higher in the summer months than in the spring and the fall, and there is a smaller peak in the winter months, too. The magnitude of the seasonal variation increases with time in terms of levels, but it's similar over time in terms of logs.

![](_page_18_Figure_4.jpeg)

**Figure 12.7** Residential electricity consumption in Arizona

**Note:** Monthly residential electricity consumption, state of Arizona, USA.

**Source:** arizona-electricity dataset. January 2001–December 2017. N=204.

We'll have two right-hand-side variables in our regression: the monthly sum of cooling degree days and the monthly sum of heating degree days. For better interpretation in the regressions, we transformed the sums into monthly averages. Formally, let *F<sup>i</sup>* be the average temperature for a given day of the month, and *M* is the number of days in the month:

$$CD = \sum_i \frac{\max(F_i - 65, 0)}{M} \quad (12.14)$$
 $\min(65, F_i - 0)$ 

$$HD = \sum_i^M \frac{\min(65 - F_i, 0)}{M} \quad (12.15)$$

Figures 12.8a and 12.8b show the two time series. The graphs don't suggest any trend or increased spread in these variables. At the same time, both show strong seasonality, with average cooling degree values of 30 in July and August (meaning 95 *◦* F daily average temperatures) and low, practically zero, values in December and January. Heating degrees are zero from May through September, and their peak in December and January is only at around 10 degrees (referring to 55 *◦* F daily average temperature). Summers are very hot in Phoenix, Arizona, and winters are cool but mild.

![](_page_19_Figure_3.jpeg)

**Figure 12.8** Arizona monthly cooling and heating degree day averages

**Note:** Degree days averaged per month, Phoenix, Arizona, USA.

**Source:** arizona-electricity dataset. January 2001–December 2017. N=204.

This exploratory data analysis revealed the following. Electricity consumption has a positive trend, especially in the first few years, and the trend is better approximated as exponential as opposed to linear. We haven't detected trend or increased spread in cooling degrees or heating degrees. All variables have strong seasonality.

Based on these findings, what kind of a time series regression should we estimate? Recall that our advice is to estimate time series regressions in changes, as a default choice. In what follows, we'll proceed accordingly. The left-hand-side variable of the regression will be log changes of electricity consumption. The right-hand-side variables will be heating and cooling degrees as changes from the previous month. Note that the right-hand-side variables don't follow any trend, so there is no obvious need to estimate the regression in changes. You will be invited to carry out the analysis without taking differences as a data exercise (regressing ln *Q* on the temperature variables). As it turns out, the results of that regression are very similar to the results of the regression in changes that we'll estimate.

In contrast to trends, we have strong seasonality in all variables. When estimating our regression, we'll have to address that seasonality. Following our advice, that will mean including month dummies in the regression. As we'll see, the regression estimates with and without season dummies are different, and we'll have to think about what those differences mean for the question of our analysis.

## **12.6 Serial Correlation**

After trend and seasonality, the third property of many times series we consider in this chapter is **serial correlation**. Serial correlation means correlation of a variable observed at some time with the previous values of the same variable. Previous observations of a time series variable are called its **lagged values**, or simply its **lags**. Thus, serial correlation is correlation between the observation of a variable and a lagged observation of the same variable.

Serial correlation does not violate stationarity. It is perfectly possible for a time series to have serial correlation but have no trend, seasonality, or any other kind of non-stationary feature.

Most often, serial correlation involves correlation between adjacent observations in the time series. That is called **first-order serial correlation**. Second-order serial correlation means correlation between observations that are two time periods away from each other. Third- and higher-order serial correlations are defined analogously. Serial correlation is characterized by the correlation coefficient. The first-order serial correlation coefficient of variable *y* is the correlation between its value at time *<sup>t</sup>*, *<sup>y</sup>t*, and its first lag, *<sup>y</sup><sup>t</sup>−*<sup>1</sup>:

$$\rho_1 = \text{Corr}[y_t, y_{t-1}] \quad (12.16)$$

The second- and higher-order serial correlation coefficients are defined analogously, *ρ*<sup>2</sup> = *Corr*[*yt, <sup>y</sup><sup>t</sup>−*<sup>2</sup>], *<sup>ρ</sup>*<sup>3</sup> <sup>=</sup> *Corr*[*yt, <sup>y</sup><sup>t</sup>−*<sup>3</sup>], and so on.

Note that, while the broader concept of serial correlation makes sense both for stationary and nonstationary time series, we focus on stationary time series. Without stationarity, the ingredients of correlation coefficients (covariance, standard deviation) may change over time. This means that, if a time series variable is non-stationary, its first-order, second-order, and higher-order correlation coefficients may change with time. In contrast, if a time series variable is stationary, its first-order correlation is the same across time, its second-order correlation is also the same across time, and so on. In stationary time series variables, serial correlation depends only on how far the observations are from each other, not on where they are in the time series. So, for example, *<sup>ρ</sup>*<sup>1</sup> <sup>=</sup> *Corr*[*yt, <sup>y</sup><sup>t</sup>−*<sup>1</sup>] = *Corr*[*y<sup>t</sup>−*<sup>1</sup>*, <sup>y</sup><sup>t</sup>−*<sup>2</sup>] = *Corr*[*y<sup>t</sup>−*<sup>2</sup>*, <sup>y</sup><sup>t</sup>−*<sup>3</sup>], …, and *<sup>ρ</sup>*<sup>2</sup> <sup>=</sup> *Corr*[*yt, <sup>y</sup><sup>t</sup>−*<sup>2</sup>] = *Corr*[*y<sup>t</sup>−*<sup>1</sup>*, <sup>y</sup><sup>t</sup>−*<sup>3</sup>] = *Corr*[*y<sup>t</sup>−*<sup>2</sup>*, <sup>y</sup><sup>t</sup>−*<sup>4</sup>], …. More generally, a stable pattern of serial correlation (which includes no serial correlation at all) is also necessary for stationarity. A time series variable whose serial correlation changes with time would be non-stationary even if it had neither trend, nor seasonality, nor a random walk-like increase in spread.

Figures 12.9a and 12.9b show two stationary time series variables – both are simulated data. Both are stationary, with mean zero. The left panel has no serial correlation (*ρ*<sup>1</sup> = 0); the right panel has strong serial correlation (*ρ*<sup>1</sup> = 0*.*8). Each time series fluctuates around its mean. In Figure 12.9a the serially uncorrelated variable does not spend much time on one side of the average: a positive deviation is not particularly likely to be followed by another positive deviation. In contrast, the serially correlated variable in Figure 12.9b spends more time on one side of the average before returning to it. Here, a positive deviation is likely to be followed by another positive deviation, and a negative deviation is likely to be followed by another negative deviation.

For a positively serially correlated variable, if its value is above average this time, it is more likely that it will be above average next time, too. For a negatively serially correlated variable, if its value is above average this time, it is less likely that it will be above average next time.

A time series variable without any serial correlation is called serially uncorrelated. For a serially uncorrelated variable, its value this time has no information about what to expect for its value the

![](_page_21_Figure_2.jpeg)

**Figure 12.9** Two simulated time series variables with different serial correlation

**Note:** Two simulated time series variables, both stationary – one serially uncorrelated, the other strongly serially correlated, with *ρ*<sup>1</sup> = 0*.*8. N=100.

next time. It turns out that returns on the stocks of large companies are serially uncorrelated, and so are market indices such as the S&P500.

But why should we care about serial correlation in variables? First, when a variable is serially correlated, its present value may help predict its value in the near future. Here serial correlation can be very useful. We'll return to that use of serial correlation in Chapter 18, which discusses forecasting with time series data. Second, serial correlation creates issues with regressions whatever we use them for. That makes serial correlation an issue. What kind of an issue and what we can do with that issue is the subject of the next section.

## **12.7 Dealing with Serial Correlation in Time Series Regressions**

Serial correlation of variables in time series data does not lead to biased regression coefficients. But it makes the usual standard error estimates wrong. When the dependent variable is serially correlated, both the simple SE and the heteroskedasticity robust SE are wrong – sometimes very wrong, with a large bias. To be more precise, it is serial correlation in the residual of the regression that is problematic. Note that the residual is nothing other than the dependent variable after its conditional expectation is subtracted. Thus, we will loosely – although not correctly – talk about serial correlation in the dependent variable instead of serial correlation in the residuals. As we'll see in our case study, the two aren't necessarily equal. However, focusing on the dependent variable makes us err on the safe side, as serial correlation tends to be stronger, or similar, in the dependent variable than in the residual.

Let us think back to our **Returns on a company stock and market returns** case study. Why did we not worry about all this? The answer is simple: because daily returns have very little serial correlation. Neither *yt*, nor *x<sup>t</sup>* have substantial serial correlation in the regression, and thus the residual has no serial correlation either. As a result, the usual standard error estimates are fine.

Estimating a regression in differences, or relative (percentage, log) differences often reduces the problem of serial correlation. Our stock price example was an extreme case, in which both the single stock price and the market index time series had random walk (with drift), and random walks are extreme in terms of serial dependence. The time series of the (percentage) difference of both time series had no serial correlation at all. With less extreme serial dependence, taking a difference may mitigate, but not eliminate serial correlation. In fact, with no serial correlation in the time series in levels, taking a difference can introduce some extra serial correlation. But that extra serial correlation is rarely very severe.

When we do worry about serial correlation, we have several solutions to get good standard error estimates. In this chapter we discuss two of them.

The first solution is to estimate standard errors that are robust to serial correlation. **Newey–West standard errors** are a good solution. Their practical use is similar to the White robust standard error estimates we considered for cross-sectional regressions: all coefficients are the same, only the standard errors are different.

The Newey–West procedure incorporates the structure of serial correlation of the regression residuals into the calculation of the standard errors. This is in contrast to the simple SE and the heteroskedasticity-robust SE estimates that we considered earlier as those assume zero serial correlation. Newey–West standard errors are fine in the presence of serial correlation as well as without it. They are also fine with heteroskedasticity as well as without it. We may think of them as one step beyond the previously considered robust SE estimation: they are robust not only to heteroskedasticity but serial correlation as well.

For a technical reason, the Newey–West standard error estimation process requires that we define how many "lags" it should consider. These lags refer to a way of modeling the structure of serial correlation in the dependent variable. Usually a few lags are fine. To be on the safe side, we may experiment with many lags – especially if the time series is long enough – and pick the most conservative (i.e., largest) standard error. How many lags are enough is hard to tell, but we might consider a full period of seasonal variation (e.g., 4 for quarterly data, 12 for monthly data).

The second solution is including the **lagged dependent variable** in the right-hand side of the regression. The idea is to specify a regression that incorporates all serial correlation of the left-handside variable in the regression and produces residuals that are serially uncorrelated. For example, if *y* has nonzero first-order serial correlation, *Corr*[*yt, <sup>y</sup><sup>t</sup>−*<sup>1</sup>]*, ̸*<sup>=</sup> <sup>0</sup> and we are interested in the regression *y E <sup>t</sup>* = *α* + *βxt*, we instead estimate the regression *y E <sup>t</sup>* <sup>=</sup> *<sup>α</sup>* <sup>+</sup> *βx<sup>t</sup>* <sup>+</sup> *γy<sup>t</sup>−*<sup>1</sup>. The correlation of *<sup>y</sup><sup>t</sup>* and *<sup>y</sup><sup>t</sup>−*<sup>1</sup> is included in the regression so it is not in the residual anymore.

In contrast with estimating Newey–West SE, this procedure makes the coefficient estimates different. In principle, then, the coefficient estimates with the lagged dependent variable are better. But they are very different only if serial correlation in *y* is very strong. That is rare when our variables are in differences. Thus, when having changes in the regression, as we advised earlier, we usually have similar coefficient estimates with or without having lagged *y* in the regression. But the standard errors are better with that lag.

Usually, including one lag of the dependent variable takes care of the problem. But sometimes it doesn't, and we may need to include more lags of *<sup>y</sup>* in the regression, such as *<sup>y</sup><sup>t</sup>−*<sup>2</sup>, *<sup>y</sup><sup>t</sup>−*<sup>3</sup>, and so on. One way to proceed is first including many lags (such as three or four), look at their p-values, and then include only the ones with significant coefficients. That procedure turns out not to be ideal. There are more systematic procedures, known as lag order selection, but those are beyond the scope of our textbook.

### **Review Box 12.6 Serial correlation**

A time series variable is serially correlated if its values from different time periods are correlated. Most common is first-order serial correlation: *Corr*[*yt, <sup>y</sup><sup>t</sup>−*<sup>1</sup>].

Problem and solution:

- *•* If *<sup>y</sup>* is serially correlated, the usual standard errors of regressions are wrong.
- *•* One solution is to estimate Newey–West standard errors instead; they are robust to serial correlation (and heteroskedasticity).
- *•* Another solution is to model serial correlation within the regression and include lagged *<sup>y</sup>* on the right-hand side: *y E <sup>t</sup>* <sup>=</sup> *<sup>α</sup>* <sup>+</sup> *βx<sup>t</sup>* <sup>+</sup> *γy<sup>t</sup>−*<sup>1</sup>.

## **12.B2 CASE STUDY – Electricity Consumption and Temperature**

#### *Time series regression, seasonality, serial correlation*

Let's turn to estimating the regression that can answer our question in this case study. We denote electricity consumption by *Q* (for quantity), the monthly average of cooling degrees as *CD*, and the monthly average of heating degrees as *HD*. We will estimate the regression in changes; as we noted after exploring the data, that's our default choice with time series regressions, even if, here, it makes little difference because there is trend only in the left-hand-side variable. Here Δ ln *Q<sup>t</sup>* will denote the first difference of the log of consumption. We will estimate two regressions, one without season dummies and one with season dummies. The regression without the season dummies has the following formula:

$$(\Delta \ln Q_t)^E = \beta_0 + \beta_1 \Delta CD_t + \beta_2 \Delta HD_t \quad (12.17)$$

The regression with season dummies adds 11 binary variables for each month (we left out January as the reference category):

$$(\Delta \ln Q_t)^E = \beta_0 + \beta_1 \Delta CD_t + \beta_2 \Delta HD_t + \gamma_1 Feb_t + \cdots + \gamma_{11} Dec_t \quad (12.18)$$

To handle possible serial correlation and heteroskedasticity, the regressions have Newey–West standard error estimates. Table 12.4 shows the results.

| Table 12.4 Electricity Variables Δ CD Δ HD month = 2, February month = 3, March month = 4, April month = 5, May month = 6, June month = 7, July month = 8, August month = 9, September month = 10, October month = 11, November month = 12, December | consumption and temperature – baseline (1) Δ ln Q 0 031 ∗∗ ( 0 001 ) 0 037 ∗∗ ( 0 003 ) | regression (2) Δ ln Q 0 017 ∗∗ ( 0 002 ) 0 014 ∗∗ ( 0 003 ) − 0 274 ∗∗ ( 0 020 ) − 0 122 ∗∗ ( 0 023 ) − 0 184 ∗∗ ( 0 026 ) 0 033 ∗ ( 0 014 ) 0 081 ∗∗ ( 0 030 ) 0 058 ∗∗ ( 0 014 ) − 0 085 ∗∗ ( 0 015 ) − 0 176 ∗∗ ( 0 016 ) − 0 246 ∗∗ ( 0 028 ) − 0 242 ∗∗ ( 0 031 ) 0 067 ∗∗ ( 0 025 ) |
|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Constant                                                                                                                                                                                                                                             | 0 001                                                                                   | 0 092 ∗∗                                                                                                                                                                                                                                                                                  |
|                                                                                                                                                                                                                                                      | ( 0 002 )                                                                               | ( 0 013 )                                                                                                                                                                                                                                                                                 |
| Observations                                                                                                                                                                                                                                         | 203                                                                                     | 203                                                                                                                                                                                                                                                                                       |

**Note:** *Q* is electricity consumption, *CD* and *HD* are daily average cooling and heating degrees. Δ denotes first difference. Newey–West standard error estimates in parentheses. \*\* *p*<0.01, \* *p*<0.05.

**Source:** arizona-electricity dataset. January 2001–December 2017.

There are 203 observations in each regression: these are the changes calculated using data for 204 months.

The slope coefficient estimates are different across the two regressions. Let's start with the first one, without season dummies. When cooling degrees increase by one degree from the previous month and heating degrees do not change, electricity consumption increases by 3.1%, on average. When heating degrees increase by one degree and cooling degrees do not change, electricity consumption increases by 3.7% on average. The 95% confidence interval is tight around both coefficients: <sup>3</sup>*.*1% *±* <sup>0</sup>*.*2% and <sup>3</sup>*.*7% *±* <sup>0</sup>*.*6%. The regression constant is practically zero, implying no trend in electricity consumption through this time period.

Let's turn to the results with season dummies. First, let's interpret the coefficients on the season dummies. They show the average difference in the *y* variable in a month compared to the reference month when all other variables are the same in the regression. That's a little tricky here, because the *y* variable is a log change. The reference month is January; the regression constant shows that, when cooling and heating degrees stay the same, electricity consumption increases by about 9% from December to January. The other season coefficients compare to this change. Thus, for example, the coefficient on the February variable suggests that the January to February change is approximately 28% lower than in the reference month, December to January. That was +9%, so electricity consumption decreases by about 19% on average to February from January when cooling and heating degrees stay the same.

The seasonal pattern is quite clear: residential electricity consumption tends to increase in December and January (being the reference month, the change estimate for January is the regression constant) as well as May, June, and July; it tends to decrease in other months; and all this is when cooling and heating degrees don't change. This suggests that the month-to-month changes in residential electricity consumption are not fully captured by our measures of cooling and heating degrees. There are many potential reasons, including other uses of electricity or cooling and heating needs not fully captured by our temperature measures.

Now let's turn to interpreting the coefficients in the cooling and heating degree variables. Comparing the same months across years in Arizona, electricity consumption tends to increase by 1.7% more when average monthly cooling degrees increase by one degree Fahrenheit more (and heating degrees change the same way). Comparing the same months across years in Arizona, electricity consumption tends to increase by 1.4% more when average monthly heating degrees increase by one degree Fahrenheit more (and cooling degrees change the same way).

Why are the coefficients about half as large when we include the month dummies, and what does that mean? Mechanically, the difference is due to the fact that both electricity consumption and temperature are strongly seasonal across the year in Arizona. Thus, apparently, part of the association between electricity consumption and our measures of temperature is attributable to months. But does that mean that month-to-month changes in residential electricity consumption are due to factors other than changes in temperature? Maybe, but not necessarily. As we indicated above, the strong season coefficients may show changes in electricity consumption due to other uses of electricity (lighting, entertainment). That can lead to smaller coefficient estimates on cooling and heating degrees if those extra uses happen to increase in months when heating and cooling needs increase too, e.g., in holiday seasons.

But it is also possible that the season coefficients pick up cooling and heating uses of electricity that our measures of cooling and heating degrees don't capture. That may happen if there are strong nonlinearities: a large increase of cooling or heating degrees associated with disproportionately large increases in electricity consumption. You will be invited to explore this possibility among the data exercises. And let's not forget that in our data the temperature is measured at the airport of Phoenix, while electricity consumption is for the entire state of Arizona. Month dummies may capture changes in temperature elsewhere.

Before moving on, let's spend some time on how we estimated standard errors. The SEs in Table 12.4 are Newey–West estimates; thus, they are correct whether there is serial correlation or not and whether there is heteroskedasticity or not. For educational purposes, let's look at two other ways to estimate SE. Column (1) in Table 12.5 shows the simple SE estimates that are wrong if there is serial correlation or heteroskedasticity. Column (2) shows the Newey–West SE estimates that are correct either way. Column (3) shows the other solution to serial correlation: including lagged *y* on the right-hand side of the regression. This solution is correct whether there is serial correlation or not. All three regressions include the 11 season dummies and a constant, but we don't show their coefficient estimates for simplicity.

| Variables             | (1)                | (2)                | (3)                |
|-----------------------|--------------------|--------------------|--------------------|
|                       | Simple SE          | Newey–West SE      | Lagged dep. var    |
|                       | $\Delta \ln Q$     | $\Delta \ln Q$     | $\Delta \ln Q$     |
| $\Delta$ CD           | 0.017**<br>(0.002) | 0.017**<br>(0.002) | 0.017**<br>(0.002) |
| $\Delta$ HD           | 0.014**<br>(0.002) | 0.014**<br>(0.003) | 0.014**<br>(0.002) |
| Lagged $\Delta \ln Q$ |                    |                    | −0.002<br>(0.062)  |
| Month dummies         | Yes                | Yes                | Yes                |
| Observations          | 203                | 203                | 202                |
| R-squared             | 0.951              |                    | 0.951              |

**Note:** *CD* and *HD* are daily average cooling and heating degrees. Month dummies included but not shown; standard error estimates in parentheses. (1) Simple SE estimates, (2) Newey–West SE estimates, (3) simple SE estimates with lagged dependent variable. \*\* *p <* 0*.*01, \* *p <* 0*.*05.

**Source:** arizona-electricity dataset. January 2001–December 2017.

The estimated coefficients should be the same in columns (1) and (2), and they are. The SE estimates should be different if there is serial correlation, but they, too, are very similar. In column (3), where we include the lagged dependent variable to deal with serial correlation, neither the coefficient estimates, nor the SE estimates need to be the same as before, but they are, again, very close. In column (3) we see why that's so: conditional on the change in cooling degrees and heating degrees (and the season dummies), the lagged change in monthly electricity consumption is not related to its current change.

Thus, serial correlation turns out not to be an issue with our regression. But we didn't know this when we started the analysis. In fact, the serial correlation in the log change of electricity consumption is not zero: *Corr*(Δ ln *<sup>Q</sup>t,* Δ ln *<sup>Q</sup><sup>t</sup>−*<sup>1</sup> <sup>=</sup> <sup>0</sup>*.*4). However, when we condition on all the right-hand-side variables, that serial correlation disappears and doesn't cause any problems with estimating the standard errors.

## **12.8 Lags of x in a Time Series Regression**

An important advantage of regression analysis using time series data is its ability to uncover associations across time. For example, we may ask what we can expect to happen for a dependent variable one or two time periods after an explanatory variable changes. These are called **lagged associations**, or if they show true effects, **lagged effects**.

Having lags is very useful when it takes time for an effect to materialize. A technology investment may take years to elevate profitability. A jump in oil prices will take months or years to influence economic activity. A change in social policy may take years to affect unemployment or health outcomes.

The time series regression in first differences with a single right-hand-side variable *x* and its two lags has the form

$$\Delta y_t^E = \alpha + \beta_0 \Delta x_t + \beta_1 \Delta x_{t-1} + \beta_2 \Delta x_{t-2} \quad (12.19)$$

Note the change in notation. *β*<sup>0</sup> does not denote the intercept anymore; *α* does. *β*<sup>0</sup> is the coefficient on Δ*xt*. The reason is that, when it is included in the regression, this Δ*x<sup>t</sup>* can be thought of as lag zero. Then, the explanatory variable lagged by one time period, <sup>Δ</sup>*x<sup>t</sup>−*<sup>1</sup>, has coefficient *<sup>β</sup>*<sup>1</sup> because it's the first lag, and so on. Regressions with lags are one reason why we show the *t* subscript for the variables. Here the expected change in *y* at time *t* is conditional on the change in *x* measured at the same time *<sup>t</sup>* as well as at one time period earlier, at *<sup>t</sup> −* <sup>1</sup>, and at two time periods earlier, at *<sup>t</sup> −* <sup>2</sup>.

The coefficients in this regression can tell us how *y* is expected to change after a one-time change in *x*, i.e., when *x* changes in one time period but not afterwards. *β*<sup>0</sup> shows the contemporaneous association: what to expect in the same time period. *β*<sup>1</sup> shows the once-lagged association: what to expect in the next time period. Finally, *β*<sup>2</sup> shows the twice-lagged association: what to expect two time periods later.

More precisely, *β*<sup>0</sup> shows how many units more *y* is expected to change within the same time period when *x* changes by one more unit (and it didn't change in the previous two time periods). *β*<sup>1</sup> shows how much more *y* is expected to change in the next time period after *x* changed by one more unit – provided that it didn't change at other times. Finally, *β*<sup>2</sup> shows how much more *y* is expected to change two time periods after *x* changed by one more unit – provided that it didn't change at other times.

The same coefficients can tell us how much *y* is expected to change in total as the result of a one-time change in *x*. After a change in *x* by one unit, we expect *y* to change by *β*<sup>0</sup> , then by *β*<sup>1</sup> , and then by *β*<sup>2</sup> . The **cumulative association** or **long-run association** with a one-time change in *x* is

$$\beta_{cumul} = \beta_0 + \beta_1 + \beta_2 \quad (12.20)$$

We can easily compute this from the estimated coefficients. However, computing its standard error would be difficult. Primarily for this reason, it often makes sense to use a trick that allows us to get the sum of the coefficients directly. This trick involves transforming the righthand-side variables by taking more differences and adding these transformed variables into the regression:

$$\Delta y_t^E = \alpha + \beta_{cumul} \Delta x_{t-2} + \delta_0 \Delta(\Delta x_t) + \delta_1 \Delta(\Delta x_{t-1}) \quad (12.21)$$

It turns out that *βcumul* in this regression is exactly the same as *βcumul* in the previous regression. You'll be invited to show that in a practice question.

The other two right-hand-side variables are quite strange: they are differences of variables that are already in differences. Their coefficients are hard to interpret. But that's OK because the goal of the whole exercise is to get an estimate of *βcumul*, together with its standard error. If we are interested in the exact pattern of the lagged effects, we should go back and estimate the original regression. In practice we often estimate both, which also helps check if we transformed the variables correctly to get the cumulative effect. Note that this trick also generalizes to having more lags as well as more right-hand-side variables.

### **Review Box 12.7 Lags of** *x* **in a time series regression**

- *•* Including lagged values of *<sup>x</sup>* in a time series regression helps uncover what tends to happen to *y* after *x* changes, with lags.
- *•* A time series regression with a single *<sup>x</sup>* variable and its two lags is

$$\Delta y_t^E = \alpha + \beta_0 \Delta x_t + \beta_1 \Delta x_{t-1} + \beta_2 \Delta x_{t-2}$$

- *◦ <sup>β</sup>*<sup>0</sup> shows the average change in *y* (in addition to its potential trend) when *x* increases by one unit;
- *◦ <sup>β</sup>*<sup>1</sup> shows the average change in *y* (in addition to its potential trend) one time period after *x* increases by one unit;
- *◦ <sup>β</sup>*<sup>2</sup> shows the average change in *y* (in addition to its potential trend) two time periods after *x* increases by one unit.
- *•* The cumulative association, or cumulative coefficient, shows the average change in *<sup>y</sup>* adding up all the changes:

$$\beta_{cumul} = \beta_0 + \beta_1 + \beta_2$$

- *◦* To get the estimated *<sup>β</sup>cumul*, we can simply add up the estimated slope coefficients.
- *◦* Or, with a trick, we can estimate this *<sup>β</sup>cumul* and its standard error directly.

## **12.B3 CASE STUDY – Electricity Consumption and Temperature**

#### *Lagged associations*

To explore potential lagged associations, we estimated the regression with up to two lags of each of the two temperature variables. Table 12.6 shows two displays of the regression. Column (1) shows the coefficient estimates of each lagged *x* variable. Column (2) shows the cumulative coefficient.

The regression conditions on month dummies, too but we don't show the month coefficients to save space, and we don't show the regression constant either. Note that the regression in column (2) also includes the necessary further differenced variables, but we don't show their coefficients because we won't interpret them.

| Table 12.6 Electricity consumption Variables Δ CD Δ CD 1st lag Δ CD 2nd lag Δ HD Δ HD 1st lag Δ HD 2nd lag Δ CD cumulative coeff Δ HD cumulative coeff | and temperature – (1) Δ ln Q 0 020 ∗∗ ( 0 002 ) 0 006 ∗∗ ( 0 002 ) 0 001 ( 0 002 ) 0 019 ∗∗ ( 0 003 ) 0 011 ∗∗ ( 0 003 ) 0 000 ( 0 003 ) | lagged associations (2) Δ ln Q 0 027 ∗∗ ( 0 005 ) 0 030 ∗∗ ( 0 007 ) |
|--------------------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------|
| Observations                                                                                                                                           | 201                                                                                                                                      | 201                                                                  |
| R-squared                                                                                                                                              | 0 957                                                                                                                                    | 0 957                                                                |
| Month binary variables                                                                                                                                 | Yes                                                                                                                                      | Yes                                                                  |

**Note:** The regressions include month dummies. For the content of the variables see Table 12.4.

Standard error estimates in parentheses; \*\* *p<*0*.*01, \* *p<*0*.*05.

**Source:** arizona-electricity dataset. January 2001–December 2017.

Perhaps surprisingly, we find some positive lagged association for both cooling and heating degrees. Why would there be lagged associations here? They may show the actual effect of temperature from the month before: some people may respond to a temperature increase by increasing air-conditioning more if temperature increased in the previous month, on top of its increase this month. Alternatively, these lagged associations may capture something about temperature that our measures miss. They may show the effect of changes in temperature elsewhere in the state that are preceded by changes in temperature in Phoenix. Or, perhaps, the electricity needs of, say, cooling, are nonlinear and disproportionally higher when the temperature is really high. Such high-temperature days tend to happen in the summer, in months that follow months that were also warmer than average. That may make it look as if the past month mattered for electricity consumption this month, whereas we see that only because we don't incorporate nonlinearity in our measure of cooling and heating degrees. You are invited to explore potential nonlinear associations as a data exercise.

This concludes our case study. From a substantive viewpoint, it established that temperature is strongly associated with residential electricity consumption in Arizona. Electricity consumption is substantially higher in summer months that are hotter than average and in winter months that are cooler than average.

Some of our results are puzzling. Besides the strong seasonal effects, we found lagged associations. Most likely, more refined data would help uncover the effect of temperature on residential electricity consumption and solve those puzzles. It may be better to analyze data from smaller regional aggregates with closer geographic match of the temperature and electricity data. Perhaps it would be more important to use data on daily, or even hourly, frequency of electricity use and temperature. Nevertheless, even this relatively simple analysis provides useful information about how temperature may affect residential electricity consumption.

On the methods side, we saw that the trend in electricity consumption is unlikely to cause trouble because it's only in the dependent variable but not in the explanatory variables. Nevertheless, we analyzed the data in changes, and that saved us from the trouble of thinking about potential trends in temperature. (As a data exercise, you will be invited to carry out the analysis in levels as opposed to changes and confirm that the conclusions are similar.) We have uncovered strong seasonality in all variables, and when we included binary month variables, we obtained smaller coefficient estimates on the temperature variables. While we couldn't fully explain that difference in the estimates, this result showed that seasonality can greatly affect our results. Finally, this case study illustrated the many things we need to address when performing regression analysis with time series data.

## **12.9 The Process of Time Series Regression Analysis**

Time series analysis shares a great deal of tasks and tools with the analysis of cross-sectional data, such as data preparation and cleaning or variable selection. There are, however, additional issues, and these affect the process of work and the scope of decisions to make. In this final section, let us review the most important steps, issues, and solutions.

First, we need to understand the time series frequency of each variable we'll work with. We need to deal with gaps if necessary, and we need to make sure that all variables have the same time series frequency. This may require aggregating variablesto a lower frequency (e.g., daily to monthly, quarterly to yearly). When aggregating variables, we need to sum flow variables such as daily sales to get monthly sales. For stock variables, such as population or price, we need to take a single value, such as the period average or the last value. We need to make sure the length of the time series is the same for all variables.

The second step is exploratory data analysis, the results of which often send us back to data cleaning. Here it is good practice to start with plotting all time series variables in time series graphs with time on the horizontal axis, using the original time series frequency of the data. Typically, this means plotting each time series separately. Plotting the series helps identify the most important features of each time series variable, such as trends, seasonality, changing spread, or extreme values. We can perform simple tests to see if the variable has trend (is its difference, or relative difference zero?) or random walk (e.g., with the help of a Phillips–Perron unit root test).

It is often a good choice to transform the variables to changes (first differences) or relative or percentage changes; the latter we may approximate by taking the log and then the difference. It is always a good choice to work with changes (or relative changes) if our key variables have trend or random walk.

The next step is to specify the regression. If we have seasonality in the *y* and *x* variables, we need to handle that; including seasonal dummies in the regression usually does the trick. The other aspect of specifying regressions is whether to include lags of the explanatory variables or not. It is good practice to try including lags and see if they matter. If they do, keep lags in the regression. If they do not, drop them. With lags in the regression we can use the trick we learned above to directly estimate cumulative (long-run) associations and their standard errors.

Finally, when estimating a regression, we have to get the standard errors right. In time series data that means handling serial correlation on top of heteroskedasticity. Detecting serial correlation is not that straightforward; we haven't covered the necessary tools in this chapter. Instead, we suggest to do things in a way that works anyway: estimating regressions with Newey–West SE, or including a lagged dependent variable and estimate the usual robust SE.

Finally, when interpreting the results of a time series regression, we have to pay attention to all estimates that matter. If it has trend or seasonality, *y* is expected to change accordingly even if *x* doesn't change. Thus, the slope coefficient estimates that measure what happens when *x* changes, estimate change in *y* in addition to what we would expect due to a trend or seasonality.

### **Review Box 12.8 Time series regressions step by step**

- *•* Decide on the time series frequency; deal with gaps if necessary.
- *•* Plot the series. Identify features and issues.
- *•* Handle trends by transforming variables (levels, changes, relative changes).
- *•* Specify a regression that handles seasonality, usually by including season dummies.
- *•* Include or don't include lags of the right-hand-side variable(s).
- *•* Handle serial correlation.
- *•* Interpret coefficients in a way that pays attention to potential trend and seasonality.

## **12.10 Main Takeaways**

Regressions with time series data allow for additional opportunities, but they pose additional challenges, too.

- *•* Regressions with time series data help uncover associations from changes and associations across time.
- *•* Trend, seasonality, and random walk-like non-stationarity are additional challenges.
- *•* Do not regress variables that have trend or seasonality; without dealing with them they produce spurious results.

## **PRACTICE QUESTIONS**

- **1.** Interpret the intercept and the slope coefficient of the time series regression *y E <sup>t</sup>* = *α* + *βxt*.
- **2.** Interpret the intercept and the slope coefficient of the time series regression Δ*y E <sup>t</sup>* = *α* + *β* Δ*xt*.
- **3.** Interpret the intercept and the slope coefficient of the time series regression (Δ ln(*yt*))*<sup>E</sup>* = *α* + *β* Δ ln(*xt*).
- **4.** When do we say that a time series variable has a trend? Give an example.

- **5.** When do we say that a time series variable has seasonality? Give an example.
- **6.** When do we say that a time series variable follows a random walk? Give an example.
- **7.** You are regressing *y* on *x* in time series data, and both variables have positive trends. What problem does that cause? What can you do about it? Give an example.
- **8.** You are regressing *y* on *x* in time series data, and both variables have seasonality. What problem does that cause? What can you do about it? Give an example.
- **9.** Consider a time series regression in levels and with one lag. Write down this regression, then the corresponding regression with the cumulative coefficient, and show the correspondence between the coefficients of the two regressions.
- **10.** Using weekly national time series data on the log change of gasoline sold and the log change of gasoline price, estimate a regression with one lag of the price variable (the right-hand-side variable). The estimated slope coefficients are *−*0.4 and *−*0.2. Write down the regression and interpret its coefficients.
- **11.** Using the same data and regression as in the previous question, calculate the cumulative (long-run) coefficient of association. Interpret this coefficient. Does it tell you the long-run effect of increasing gasoline prices on gasoline consumption?
- **12.** In daily time series data, the maximum temperature in London is regressed on the number of British tourists in Rome, Italy. The slope coefficient is positive. Interpret this coefficient and try to make sense of it. In particular, can you conclude that British tourists escape the heat in London?
- **13.** Yearly time series of the value of housing stock in a city is regressed on yearly time series of income per capita in the city, with both variables in log differences. How would you estimate the standard error of the regression coefficients and why?
- **14.** In a yearly time series, the log change of total cigarette consumption is regressed on the log change in the average price of cigarettes in a country. The slope coefficient is –0.2. Interpret this number. Is it a good estimate of the price elasticity of demand?
- **15.** The number of observations is not the same in all regressions of the case study. Explain why.

## **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the stocks-sp500 dataset and reproduce the analysis of the **Returns on a company stock and market returns** case study with another stock. Compare your findings with the case study findings. [\*]
- **2.** In finance, "beta" is the measured regression return above the risk-free rate. Download the risk-free rate as treasury yield from https://finance.yahoo.com/quote/%5EIRX?p=%5EIRX or https://fred.stlouisfed.org/series/TB3MS. Calculate the excess return for each month as return – risk-free rate. Regress the excess return of MSFT on excess return of the index. Compare your results with the case study results. [\*]
- **3.** Using the arizona-electricity dataset, investigate nonlinearity in the associations. Discuss your results. [\*]
- **4.** Using the arizona-electricity dataset, look at the proportion of days with more than 90 degrees Fahrenheit of highest temperature and the proportion of days with less than 70

Fahrenheit. Estimate regressions that are analogous to the case study, interpret and discuss your results, and compare them with the case study results. [\*]

- **5.** Using the arizona-electricity dataset, reproduce the analysis of electricity consumption and temperature using levels as opposed to differences of the variables (you may take the log of *Q*). Interpret and discuss your results. Compare your results with the case study results. [\*]

## **REFERENCES AND FURTHER READING**

A nice textbook on applied time series analysis with a focus on forecasting is Hyndman & Athanasopoulos (2019). An advanced text with applications is Shumway & Stoffer (2017). For more on financial econometrics, see Tsay (2010).

## **12.U1 UNDER THE HOOD: TESTING FOR UNIT ROOT**

In this section we briefly introduce how we can tell if a time series variable has a unit root; for example, whether it follows a random walk. There are tests developed for this purpose; they are called **unit root tests**. There are several tests, of which we recommend to use the most widely applied test, the **Phillips–Perron test**. Its simplest form is based on the following model:

$$x_t = a + \rho x_{t-1} + e_t \quad (12.22)$$

This model represents <sup>a</sup> random walk if *<sup>α</sup>* <sup>=</sup> <sup>0</sup> and *<sup>ρ</sup>* <sup>=</sup> <sup>1</sup>. It's <sup>a</sup> random walk with drift if *<sup>α</sup> ̸*<sup>=</sup> <sup>0</sup> and *ρ* = 1. The Phillips–Perron test has hypothesis *H*<sup>0</sup> : *ρ* = 1 against the alternative *H<sup>A</sup>* : *ρ <* 1.

Statistical software calculate the p-value for this test. When the p-value is large (e.g., larger than 0.05), we don't reject the null, concluding that the time series variable may follow a random walk (perhaps with drift).