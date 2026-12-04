# **23 Methods for Panel Data**

**When, why, and how to carry out regression analysis using panel data with multiple time periods**

### **Motivation**

You want to know how the industrial production of your country is affected by changes in the import demand of your country's largest trading partner. You have time series data on the industrial production of your country and total imports of its trading partner. How should you estimate this effect? Is there a way to get a reasonably precise effect estimate when your time series is not very long? In particular, can you use similar time series from similar countries to get a good and more precise estimate of the effect for your country?

You want to quantify the effects of immunization against measles. Among other potential effects, you want to know whether, and to what extent, immunization saves the lives of young children. You have access to data on immunization rates and child mortality from many countries from many years. How should you use this data to get a good estimate of the effect?

This chapter introduces the most widely used regression methods to uncover the effect of an intervention when observational time series (tseries) data or cross-section time series (xt) panel data is available with more than two time periods. We discuss the potential advantages of having more time periods in allowing within-subject comparisons, assessing pre-intervention trends, and tracing out effects through time. We then review time series regressions, and discuss what kind of average effect they can estimate, under what conditions, and how adding lags and leads can help uncover delayed effects and reverse effects. Then we discuss when we can pool several similar time series to get a more precise estimate of the effect. This is xt panel data with few cross-sectional units, and we discuss how to use such data to estimate an effect for a single cross-sectional unit.

In the second, and larger, part of the chapter, we turn to xt panel data with many cross-sectional units and more than two time periods, to estimate an average effect across the cross-sectional units. We introduce two methods: panel fixed-effects regressions (FE regressions) and panel regressions in first differences (FD regressions). Both can be viewed as generalizations of the diff-in-diffs method we covered in Chapter 22. We explain when estimates from each kind of regression give a good estimate of the average effect, and show how adding lags and leads can help uncover delayed effects, differences in pre-trends, and reverse effects. We discuss adding binary time variables to deal with aggregate trends of any form in FE or FD regressions, and how we can treat unit-specific linear trends in FD regressions. We discuss clustered standard error estimation that helps address serial correlation and heteroskedasticity at the same time. We briefly discuss how to analyze unbalanced panel data, and close the chapter by comparing FE and FD regressions.

This chapter includes two case studies. The first one, **Import demand and industrial production**, aims to uncover the effect of US import demand on the industrial production of Thailand with the asia-industry dataset. To get more precise estimates, it also combines Thai data with time series data from other countries. The second case study, **Immunization against measles and saving children**, examines the effect of increased vaccination rates of infants on their chances of survival. In this case study we employ a country–year panel from the worldbank-immunization dataset to illustrate FE and FD panel regressions.

### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* understand when and why to do pooled time series regressions to estimate effects, carry them out, and interpret their results;
- *•* carry out fixed-effects (FE) regression analysis on xt panel data and interpret its results;
- *•* carry out first-differenced (FD) regression analysis on xt panel data and interpret its results;
- *•* assess the extent to which the results of FE and FD regressions give good estimates of the average effect of a causal variable.

# **23.1 Multiple Time Periods Can Be Helpful**

In the previous chapter (Chapter 22), we introduced diff-in-diffs, a method to estimate the average effect of an intervention using observational panel data with two time periods. **Diff-in-diffs** gives a good effect estimate of the average effect on the treated units if the parallel trends assumption holds: outcome *y* changed, on average, among untreated units the same way as it would have changed among treated units without the intervention. This is a less strict assumption than random assignment, as the average level of actual untreated *y* and counterfactual untreated *y* may be different with diffin-diffs – only their change must be the same. We can't directly evaluate this assumption as it is about a counterfactual change. But, as we have seen, examining pre-intervention trends in *y* can help assess its validity (Chapter 22, Section 22.3). To do so we need more than two time periods: we need many of them before the intervention.

Diff-in-diffs estimates the effect at a single point in time: in the after, or endline, time period. When exactly we measure the effect is not important if the effect is immediate and stays the same. But that's rare. In most real-life situations, the effect may kick in after some delay, it may take some time to build up fully, and it may be more or less persistent, sometimes fading away in the longer run. In such cases, having a single endline time period is not enough to tell the full story. To be able to estimate how an effect plays out in time, we need more time periods.

Consider our diff-in-diffs case study in Chapter 22, Section 22.A1, in which we wanted to uncover the effect of the merger between two airline companies on prices. To estimate the effect we compared treated and untreated markets across two years, 2011 and 2016. In fact, we had access to more years. We used data from those years to examine pre-intervention trends (Chapter 22, Section 22.A2). We used the several years in the data to pick the before and after time periods carefully: the merger was first discussed in 2012, and it was completed in 2015, so we took the entire year of 2011 as the "before" time period, and the entire year of 2016 as the "after" time period. The 2016 data allowed us to estimate a short-term effect, one year after the merger was completed. We would have had to use additional years to estimate more delayed effects.

Another case when we need data from multiple time periods is when an intervention is scattered through time: some subjects become treated at one point, some other subjects at another point, and so on. For example, when assessing the effect of the opening of large malls in small towns on the survival of small downtown shops, two-period diff-in-diffs can be applied if the the mall openings were concentrated around the same time. In contrast, if malls opened in different years in different towns, scattered over a decade or more, the situation is unsuited for two-period diff-in-diffs. Instead, we would need data from small towns with many time periods, and we would need a more general method.

In this chapter, we introduce such more general methods. When using data from a single subject and multiple time periods, we use time series regression methods (see Chapter 12). When using xt panel data with multiple time periods from many cross-sectional units, we need new kinds of regressions. In the end, the xt panel regressions and pooled time series will look similar. However, they are used for different purposes and different kinds of data. Pooled time should be used when our question regards a single subject, and we have few similar subjects in the data. In contrast, xt panel regressions are designed to estimate average effects for many subjects.

# **23.2 Estimating Effects Using Observational Time Series**

Let's start with estimating an effect from a single time series. This kind of data allows for **withinsubject comparisons** only. The effect we can estimate from a single time series is an average effect across time for the same subject. This approach is useful when we care about a single country or shop, or the intervention happens at one place only.

Recall from Chapter 12 that we can have a **time series regression** specified in levels as well as changes. In either case we write out the *t* index to all variables. This notation is more complicated than what we had with cross-sectional data (*y <sup>E</sup>* without any index). One reason to use this more complicated notation is to make clear that we have time series observations that call for special care. The other reason is to clarify which variable is measured at which time period. Here we have changes in *x* related to changes in *y* at the same time period. With lags and leads, which we'll discuss later, we'll look at different time periods within the regression, too.

When specified in levels, the time series regression is

$$y_t^E = a + \beta x_t \quad (23.1)$$

where *α* is the average *y* when *x* = 0; *β* shows how much larger *y* is, on average, when *x* is larger by one unit.

Alternatively, we can specify a time series regression in terms of changes in *y* and changes in *x*:

$$\Delta y_t^E = a + \beta \Delta x_t \quad (23.2)$$

Once again, <sup>Δ</sup> denotes change – e.g., <sup>Δ</sup>*y<sup>t</sup>* <sup>=</sup> *<sup>y</sup><sup>t</sup> − <sup>y</sup><sup>t</sup>−*<sup>1</sup>. The regression coefficients have a different interpretation than in a regression in levels. When the left-hand-side variable is Δ*y*, *α* estimates the trend: the average change in *y* when *x* doesn't change. *β* shows how much *y* changes, on average, and in addition to the trend, when *x* increases, or decreases, by one unit.

When our goal is to estimate the effect of *x* on *y*, it usually makes more sense to specify the time series regression in changes. That way we can avoid estimating spurious effects due to trends and random walks (Chapter 12, Section 12.5). This is different from how we should proceed when our goal is prediction: there, whether we should have a model in levels or changes should be determined by the predictive performance of the different models (Chapter 18). From now on, we focus on time series regressions specified in changes.

The regression formula can be applied whether *x* is binary or quantitative, and the interpretation we have just given is always correct. When *x* is binary, its change can be +1 (changed from untreated to treated), *−*<sup>1</sup> (changed from treated to untreated), or <sup>0</sup> (remained untreated or remained treated). Of the four possible treated–untreated transitions, the estimate of *β* combines two (increase or decrease), and compares it to the combination of the other two (two ways to remain the same).

When does ˆ*β* in this regression give a good estimate of the effect of a change in *x* on *y*? We can apply what we learned in Chapter 19, Section 19.12: variation in ∆*x* should be exogenous. In other words, whatever makes *x* change at time *t* should be independent of all other things that would make *y* change at time *t*. Here this is a within-subject criterion: changes in *x* and *y* are for the same subject. This criterion is also a version of the parallel trends assumption for diff-in-diffs (Chapter 22, Section 22.3). The reformulated parallel trends assumption for within-subject comparisons with a binary *x* variable is the following: in time periods when the treatment status changed (∆*x<sup>t</sup> ̸*<sup>=</sup> <sup>0</sup>), *<sup>y</sup>* would have changed the same way, on average, had the treatment status remained the same, as it changed in time periods when the treatment status did remain the same.

Consider the example of a company selling gasoline that wants to uncover how much the gasoline it sells in a specific market is affected by the price it charges. The company may have weekly data on the price it charged for gasoline (*x*) and the amount of gasoline it sold (*y*). A regression of change in log quantity, ∆ ln(*y*), on the change in log price, ∆ ln(*x*), gives a good estimate of this effect if variation in ∆ ln(*x*) is exogenous. That would be the case if prices had the tendency to change when nothing else changes that would affect demand for gasoline. But that's unlikely: the price this company charges likely changes in similar directions, and by similar magnitudes, to the price its competitors charge, due to common costs, such as changes in the wholesale price of gasoline. And what price the competitors charge affects the quantity this company sells. Thus, the prices of competitors are confounders. However, the price variable may be exogenous if measured relative to the competitors, or if we include the prices of competitors in the regression. The requirement of exogenous variation is about within-subject variation: why the company changes its price (relative to its competitors) differently in different time periods should be independent of what other things may affect the quantity it sells.

As we discussed in Chapter 12, time series data tend to have their specific issues, of which the most important are **trends** and **seasonality**. These present additional threats to exogeneity: trends or seasonality shared by *x* and *y* would lead to spurious effect estimates. With *x* and *y* already specified as changes, trends are unlikely to cause a problem. To address seasonality, adding season dummies is usually a good solution. Thus, while trends and seasonality are additional threats to internal validity of a causal estimate from time series data, we have tools to handle them.

Before we move on, let's recall the way we should estimate standard errors in time series regressions. Recall from Chapter 12, Section 12.6, that it's serial correlation that we need to worry about here: observations of the left-hand-side variable (conditional on the right-hand-side variables) are correlated across time. **Serial correlation** matters because it may lead to biased standard error estimates. We recommended two ways to address this problem: estimate **Newey–West standard errors** or include the lag of the dependent variable in the regression. Later in this chapter, when we discuss regressions using panel data with time series on a lot of subjects, we'll consider a third solution, too.

### **Review Box 23.1 Time series regressions to estimate effects**

- *•* A time series regression can be specified in levels, with *<sup>y</sup><sup>t</sup>* regressed on *<sup>x</sup>t*. However, we suggest to estimate time series regressions not in levels but in changes.
- *•* A time series regression in changes, such as <sup>∆</sup>*<sup>y</sup> E <sup>t</sup>* = *α*+*β*∆*xt*, can uncover the effect of a change in *x* on how *y* changes within the same time period.
- *•* A time series regression can uncover an average effect across the span of the times series for the single subject.
- *•* For *<sup>β</sup>* to uncover the effect, <sup>∆</sup>*<sup>x</sup>* needs to be exogenous: time periods with different changes in *x* would have experienced the same change in *y*, had *x* changed the same way for them.

# **23.3 Lags to Estimate the Time Path of Effects**

One advantage of using data with multiple time periods is that we can estimate the time path of effects, such as immediate effects, effects in the near future, and **long-run effects**. To capture those in a **time series regression**, we need to include appropriate **lags** of ∆*x*. We have introduced the use of lagged right-hand-side variables in a time series regression in Chapter 12, Section 12.8. Here we review this question when our goal is to estimate an effect.

With lags, we can estimate effects within the same time period (*β*<sup>0</sup> below), effects one time period later (*β*<sup>1</sup> ), and so on – provided, as usual, that *x* changes in an exogenous fashion. The time series regression that can estimate effects for up to *K* time periods has *K* lags of ∆*x*:

$$\Delta y_t^E = \alpha + \beta_0 \Delta x_t + \beta_1 \Delta x_{t-1} + \cdots + \beta_K \Delta x_{t-K} \quad (23.3)$$

Then, by adding up the coefficients on all lags, we can estimate the long-run effect on *y* of a one-unit change in *x*. Or, as we introduced in Chapter 12, Section 12.8, we can modify the right-hand-side variables to get a direct estimate of the long-run effect. With *K* lags of ∆*x*, that is

$$\Delta y_t^E = \alpha + \beta_{cumul} \Delta x_{t-\kappa} + \delta_0 \Delta(\Delta x_t) + \cdots + \delta_{\kappa-1} \Delta(\Delta x_{t-(\kappa-1)}) \quad (23.4)$$

where *<sup>β</sup>cumul* <sup>=</sup> *<sup>β</sup>*<sup>0</sup> <sup>+</sup> *<sup>β</sup>*<sup>1</sup> <sup>+</sup> *· · ·* <sup>+</sup> *<sup>β</sup> <sup>K</sup>* above. *<sup>β</sup>cumul* shows the **cumulative effect:** the total change in *<sup>y</sup>* within *K* time periods after a unit change in *x*, on average. When variation in ∆*x* is exogenous, *βcumul* shows the total effect of ∆*x<sup>t</sup>* on ∆*y* over the long run. We do not interpret the coefficients on the other variables here; in fact, we usually don't show them in the regression output.

# **23.4 Leads to Examine Pre-trends and Reverse Effects**

Exogeneity of ∆*x<sup>t</sup>* is key in estimating an effect in a time series regression. Unfortunately, as always, the exogeneity assumption is impossible to assess directly, as it is about how *y* would have changed in time periods with different *x* changes if *x* had changed the same way instead. While we can't tell how *y* would have changed, we can examine how *y* did change in the previous time period, or several time periods earlier. To do so, we need to include **lead terms** of ∆*x* in the regression. The simplest such regression in differences with no lags but *L* leads is the following:

$$\Delta y_t^E = a + \beta \Delta x_t + \gamma_1 \Delta x_{t+1} + \cdots + \gamma_L \Delta x_{t+L} \quad (23.5)$$

The lead terms are ∆*x<sup>t</sup>*+<sup>1</sup> through ∆*x<sup>t</sup>*+*<sup>L</sup>*. Their coefficients, *γ*<sup>1</sup> through *γ<sup>L</sup>* , show how *y* tends to change one through *L* time periods before *x* changes. They show that, because ∆*y<sup>t</sup>* is one time period before <sup>∆</sup>*x<sup>t</sup>*+<sup>1</sup>, two time periods before <sup>∆</sup>*x<sup>t</sup>*+<sup>2</sup>, *. . .* Thus *<sup>γ</sup>*<sup>1</sup> <sup>=</sup> *· · · <sup>γ</sup><sup>L</sup>* <sup>=</sup> <sup>0</sup> would show that, regardless of how *<sup>x</sup>* changes, *y* tends to change the same way one through *L* time periods earlier. That would support the version of the parallel trends assumption we need here: it's analogous to examining **pre-intervention trends**, or **pre-trends** in diff-in-diffs regressions (Chapter 22, Section 22.3).

A specific case of endogenous change in *x* would be a **reverse effect**: *y* affecting *x* instead of, or besides, *x* affecting *y* (we introduced **reverse causality** in Chapter 19, Section.19.14). With observations from multiple time periods, we can actually capture this reverse effect. The idea is that we can estimate the reverse effects if it takes time. In that case, as a result of the reverse effect, a change in *x* would tend to follow a change in *y*. If that happens within one time period, ∆*yt*, a change in *y* at *t*, is associated with ∆*x<sup>t</sup>*+<sup>1</sup>, a change in *x* one time period later. And the coefficient on it would capture that reverse effect.

Consider our example of the gasoline retailer and the time series regression to uncover the effect of price on quantity sold. The retailer may reduce its price when it sees its sales go down more than expected. This would be a reverse effect: when we want to uncover the effect of changing price on sales, here a change in sales affects price. That may be interesting to uncover in itself. Moreover, that may bias our effect estimate if the drop in sales that prompts the retailer to reduce its price would in itself affect further changes in sales. But we can capture this reverse effect because it takes time: the negative change in sales would precede a negative change in price. That would be captured in our regression by including the **lead term** on the price change (∆*x<sup>t</sup>*+<sup>1</sup>). If the lead term's coefficient is zero, we don't need to worry about a reverse effect, just as we wouldn't need to worry about preexisting trends. If its coefficient is not zero, we have conditioned on it in this regression, just like we would condition on an observable confounder variable. If conditioning on the lead term captures the entire reverse effect, the remaining variation in ∆*x<sup>t</sup>* could be exogenous. If it captures part of it only, we can get closer to an unbiased estimate.

Thus, including one or more lead terms in the regression can have multiple benefits. It can check pre-trends as well as a reverse effect. When the coefficients on the lead terms are zero, we have evidence for exogenous variation in the causal variables. When they are not zero, we do have issues with exogeneity. But, by conditioning on the lead term, we get closer to exogeneity.

### **Review Box 23.2 Lags and leads in time series regressions to estimate delayed effects**

- *•* A time series regression, in differences, with *<sup>K</sup>* lags and *<sup>L</sup>* leads, has the form

$$\Delta y_t^E = \alpha + \beta_0 \Delta x_t + \beta_1 \Delta x_{(t-1)} + \cdots + \beta_K \Delta x_{(t-\kappa)} + \gamma_1 \Delta x_{(t+1)} + \cdots + \gamma_L \Delta x_{(t+L)} \quad (23.6)$$

- *•* The lag terms help capture delayed effects.
- *•* The lead terms help capture differences in pre-trends and reverse effects.

# **23.5 Pooled Time Series to Estimate the Effect for One Unit**

Despite the advantages of estimating effects from time series, single time series are rarely used to estimate effects in practice. That is primarily because time series are rarely long enough. In addition, often there isn't enough variation in ∆*x*, especially if we condition on trend, seasonality, and confounder variables. These issues tend to result in imprecise estimates that can change with small changes in the data and produce wide confidence intervals.

In our example of gasoline price and quantity, the price the company charges may change very similarly to the price changes of its competitors, most of the time. As a result, a relative price measure may change very little most of the time. With weekly data spanning, say, 10 years, the time series would have over 500 observations. In effect, though, the number of observations with large changes in the relative price may be a lot smaller. Suppose that the company changes its price together with its competitors 9 out of 10 times, and only once would it change its price differently for some reason. In practice, that would mean that we have around 50 such changes in our data. In effect, that means that we would have 50 observations we can use in the time series to estimate the effect of relative price changes. That is better than nothing, but it is far from 500. Most likely, we would end up with a very wide confidence interval for an effect estimate, which may offer limited help for decision making.

Unfortunately, even long time series tend to be less helpful than we may think. The economic and social environment keeps changing. As a result, observations from the distant past are not very helpful for uncovering an effect that's relevant for future decisions. This puts further limits on the number of observations we can use for estimation. For example, in our gasoline price and sales example, the gasoline retailer may have data on weekly observations from 50 years back, resulting in over 2500 observations not 500. However, 50, or even 20 years ago, the demand for gasoline may have been very different, and the structure of competition may have been very different, too. Thus, an average effect estimate that includes observations from the distant past tends to be less informative about what to expect now and in the future.

One solution to having too few observations in a time series is to combine time series from several subjects (cross-sectional units). The result is a data table with **pooled time series**. Each cross-sectional unit is denoted by index *i*; each time period by *t*. For example, when trying to estimate the effect of increasing the price of gasoline on gasoline sales for a particular market, we may pool time series data on prices and sales from about a dozen markets. This is cross-section time series **(xt) panel data**. But it has only a few cross-sectional units.

This solution can help if we are interested in the effect for a single subject. Here we pool those additional subjects to get a more precise effect estimate for the subject of interest. This solution is good if the estimates for the additional subjects would be good approximations to the effect for the subject we are interested in.

The simplest pooled time series regression estimates a single intercept and a single slope. Most often, though, we include separate intercepts for each *i*. Doing so allows for trends to be different across *i*.

$$\Delta y_{it}^E = \alpha_i + \beta \Delta x_{it} \quad (23.7)$$

Here *β* shows the average change in *y*, across time and units *i*, when *x* increases by one unit. This estimate is conditional on *i*-specific trends: even if different subjects had different trends, this would not affect our estimate. We can freely add **lags**, **leads**, and other variables to this regression, just as in the case of a single time series. We should also estimate standard errors that are robust to serial correlation. Here that would require including a lagged left-hand-side variable (∆*y<sup>i</sup>*(*<sup>t</sup>−*<sup>1</sup>)): **Newey– West standard** error estimates are complicated to estimate with pooled time series.

An important question is how to select the subjects to pool if we want to estimate the effect for a single subject. We want those other subjects to be as similar to the subject of interest as possible, in terms of the average effect we are after. While we don't know the effect for the different subjects, we can estimate them, using the same time series regressions. It is good practice to use those estimates, together with **domain knowledge**, to select the other time series to pool. Our case study provides an example for this solution.

### **Review Box 23.3 Pooled time series to estimate effects for one unit**

- *•* When interested in the effect of *<sup>x</sup>* on *<sup>y</sup>* for a single unit, we can pool additional time series from similar units to obtain more precise estimates.
- *•* It is good practice to allow for different intercepts for the different units while estimating a single slope coefficient to estimate an average effect.

# **23.A1 CASE STUDY – Import Demand and Industrial Production**

### *Question, data, single time series estimates, pooled time series estimates*

In this case study we ask how the import demand of the USA affects industrial production in Thailand. This is a causal question, although it's not after the effect of an explicit intervention. There is no one person or committee or institution that would choose the level of import demand, and thus no such decision is informed by learning this effect. Instead, this question asks what happens in a mid-sized open economy when something changes in the big country that is its major trading partner. If something happens to the US economy that affects its import demand, it would probably affect the industrial production of smaller countries because a good part of those countries' production is for the US market. As part of global supply chains, exports from Thailand also end up as imports in the USA indirectly, often through China. This is one of the mechanisms by which US import demand may affect Thai industrial production. How large the overall effect is can be important for economic policy makers in Thailand, to plan ahead for changing circumstances and prepare predictions under various scenarios.

The causal variable *x* is total imports into the USA. It is an approximation of import demand of the USA. In principle, it's an imperfect proxy of demand because it may be affected by things that happen in Thailand, on top of changes in US demand itself. But Thailand is such a small part of US imports that the observed variation in US imports is practically independent of Thai events. The outcome variable *y* is industrial production in Thailand. To answer our question we need data with many observations about *x* and *y*. There is only one Thailand, so we need time series data to have many observations.

We use the asia-industry dataset for this case study. It consists of monthly time series of industrial production from four countries, and total import in the USA. The data comes from the World Bank's Global Economic Monitor database. The Thai industrial production data covers about twenty years, starts from February 1998 and goes up to April 2018.

Both time series have a positive trend, at least in their first half (Figure 23.1). The trend in Thai industrial production halts at the end of 2008, with a sharp decline as the global crisis of 2008– 2009 unfolds. It rebounds by 2010 and stays relatively flat afterwards, except for a one-time large decline in the end of 2011. It is not a data error, but the impact of a natural event – a massive flooding undermined production. The positive trend in US imports stops, too, at the end of 2008, with a large drop that lasts until 2010, and it flattens out afterwards. Let's note three facts: there is trend in both series, at least for some time; there is one extreme event that we see both in US imports and Thai industrial production; and the time series look different before that extreme event and after. Both time series are seasonally adjusted by the data provider. As a result, we do not have to worry about seasonality.

![](_page_8_Figure_2.jpeg)

**Figure 23.1** Thai industrial production and US total imports: individual time series

**Source:** asia-industry dataset. Monthly data, seasonally adjusted, February 1998–April 2018. N=243.

Based on the features of the time series, we specified the following time series regression to estimate the effect of US import demand on Thai industrial production:

$$\begin{aligned} \Delta \ln(ipTHA)_t = & \mathbf{a} + \beta_0 \Delta \ln(impUSA)_t + \beta_1 \Delta \ln(impUSA)_{t-1} + \cdots \\ & + \beta_4 \Delta \ln(impUSA)_{t-4} + \varphi \Delta \ln(ipTHA)_{t-1} \end{aligned} \quad (23.8)$$

The variables are in (log) differences in equation (23.8), to make sure that trends don't confound the effect estimates. We allowed for four lags so that a one-time change in US imports can have an effect on how Thai industrial production changes through four months. We included a lagged dependent variable to take care of serial correlation. We didn't include season dummies because both series are already seasonally adjusted. We included all time periods, even the crisis of 2010. We have positive and negative changes in US imports in the data, but we estimate an average effect through its increases and decreases. You are invited to try alternative specifications to see how the results change.

Column (1) of Table 23.1 shows the results of this regression. It doesn't show each of the ˆ*β* estimates. Instead, it shows the estimated **cumulative coefficient**. The estimate shows that, after a one percent increase in US imports, Thai industrial production increases by 0.4 percent, on average, accumulated over the next four months. If we assume that variation in the change of total US imports is exogenous with respect to the change in Thai industrial production, this is the estimate of the average effect through this 20-year period. The standard errors are relatively large so the 95% confidence interval of this estimate is quite wide, [0.02,0.78], allowing for a practically zero effect and a large effect of an elasticity close to 0.8.

To gain more precise effect estimates, we pooled three additional time series: the industrial production of Malaysia, the Philippines, and Singapore. Columns (2) through (4) show the individual time series estimates of the same cumulative effect for the three other countries. Column (5) shows the estimates from the pooled regression, in which each country has its own intercept, as in equation (23.7).

**Table 23.1** US imports and industrial production in Thailand and three other countries

| Table 23.1 Variables USA imports log cumulative Industrial log change, Malaysia Philippines Singapore | US imports and industrial (1) Thailand change, 0.400* coeff. (0.190) production − 0.119 lag (0.065) | production in (2) Malaysia 0.358** (0.112) − 0.460** (0.059) | Thailand and three (3) Philippines 0.556** (0.185) − 0.242** (0.064) | other countries (4) Singapore 0.367 (0.289) − 0.376** (0.061) | (5) Pooled 0.437** (0.103) − 0.315** (0.031) 0.000 (0.004) − 0.001 (0.004) 0.002 (0.004) |
|-------------------------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------|--------------------------------------------------------------|----------------------------------------------------------------------|---------------------------------------------------------------|------------------------------------------------------------------------------------------|
| Constant                                                                                              | 0.002                                                                                               | 0.004*                                                       | 0.001                                                                | 0.005                                                         | 0.003                                                                                    |
|                                                                                                       | (0.003)                                                                                             | (0.002)                                                      | (0.003)                                                              | (0.004)                                                       | (0.003)                                                                                  |
| Observations                                                                                          | 238                                                                                                 | 238                                                          | 238                                                                  | 238                                                           | 952                                                                                      |
| R-squared                                                                                             | 0.070                                                                                               | 0.231                                                        | 0.140                                                                | 0.183                                                         | 0.123                                                                                    |

**Note:** Time series regression estimates; dependent variable is change of log industrial production in each country; four lags of the change in log US imports. Standard error estimates in parentheses. \*\* *p <*0.01, \* *p <*0.05.

**Source:** asia-industry dataset, monthly time series, seasonally adjusted, February 1998–April 2018. N=243.

The effect estimates vary somewhat across countries, but they are pretty similar to the Thai estimate. Together with the fact that they are all open economies in the same geographic area, this suggests that pooling these countries makes sense. The pooled regression estimate is very similar to the Thai estimate, but its standard error is about half as large. The resulting 95% confidence interval is [0.24,0.64].

But is this a good estimate of the effect we are after? Yes, if the change in US imports is exogenous – i.e., that changes in US imports are independent of things that would make industrial production change in Thailand and the other Asian countries. As a start, reverse effects are unlikely: Thailand and the other countries are probably too small to affect the total volume of US imports.

There may be other kinds of omitted confounders, such as financial market events, technology shocks, and innovations, that affect the US economy and thus US imports and, independently, industrial production in these Asian countries. In contrast, changes in the world economy that affect industrial production in Asian countries through US import demand are fine. One such mechanism could be an increased worldwide demand for natural rubber that would increase US rubber imports from Thailand, too. Our time series starts with 1998, after the Asian crisis of 1997, so that's not affecting our estimates. But the crisis of 2008–2009 does. The crisis may have affected industrial production through various channels besides import demand, for example, through the role of financial markets (a confounder). As a data exercise, you'll be invited to estimate the effect without the crisis months. You will also be asked to include lead terms to check for other potential violations of parallel trends. Both of these produce results that are similar to, or only slightly smaller than, the main results. This supports – although, of course, doesn't prove – the exogeneity of US imports.

What have we learned from this case study? From a substantive point of view, we have an estimate that may be confounded by omitted unmeasured variables, but our domain knowledge supports evidence for a causal effect. Taking it as a good approximation to the expected effect, we can conclude that the industrial production of Thailand is quite responsive to import demand from the USA. A 1% increase (decrease) in US import demand is expected to be followed by a 0.4% increase (decrease) in Thai industrial production within the following four months. With pooling Thai data with similar countries, we could narrow down the confidence interval to 0.24%–0.64%, so that we may expect an impact within this range for countries like Thailand. There is no clear evidence of causality, but with these results and some domain knowledge about southeast Asian economies, we have some confidence in fluctuations in US demand causing fluctuations in Thai output. Importantly, US demand does not only directly affect Thai imports. The USA imports a great deal from China and Japan, which are both export destinations of Thailand and other southeast Asian economies. This indirect link is a mechanism of causal effect.

From a methods point of view, we learned that we can estimate the effect of economic events in a large country on its smaller trading partners. We relied on the realistic assumption of no reverse causality based on the relative size (about 1 : 50) of the two economies. Other confounders may be a threat to exogeneity, but our domain knowledge suggests that should play a limited role. We also emphasized the role of mechanisms: US demand indirectly affecting Thai exports. We have also made good use of all that we learned about time series regressions in Chapter 12 to specify a regression that is not affected by spurious effects and to get good standard error estimates. Finally, we have seen that pooling a few time series from similar cross-sectional units can give meaningful, and substantially more precise, estimates even if we are interested in the effect for one cross-sectional unit only.

# **23.6 Panel Regression with Fixed Effects**

In the previous section, we pooled time series from a few subjects to estimate the expected effect of a causal variable *x* on outcome *y* in one of the subjects. In the remainder of the chapter we consider a different situation, in which the question is the effect of *x* on *y* averaged across many subjects. This is the same kind of question that a diff-in-diffs analysis can answer (see Chapter 22). Here we discuss what we can do when we have more than two time periods for each subject in the data.

The **pooled time series** is a useful starting point. One way to view panel data with multiple time periods is as if they were pooled time series. We can specify the regression in levels or changes, we can include leads and lags, and we should worry about trends, serial correlation, and seasonality. However, in typical multi-period panel data, we have many subjects (cross-sectional units) observed only a few times. This means that time series properties are less important, while differences across subjects are more important. Thus, it makes sense to discuss regression models in this context differently from the pooled time series setup.

The first regression model that we discuss for multi-period panel data is the **fixed-effects regression** (**FE regression**). Fixed effects are separate intercepts in the regression for different cross-sectional units. In FE regressions we have *y* and *x* (in levels, not changes), and xsec FE: a separate intercept for each cross-sectional unit. The simplest linear panel regression with cross-sectional fixed effects is

$$y_{it}^E = \alpha_i + \beta x_{it} \quad (23.9)$$

The fixed effects are denoted by *αi*. These mean that the intercept is allowed to be different for different cross-sectional units.

Why do we include the fixed effects? In other words, why do we include separate intercepts for each cross-sectional unit instead of including a common intercept? The reason is the following. Suppose that subjects tend to have higher values of *y* on average due to some unobserved **confounder variable** that also affects *x*. Suppose, moreover, that the confounder affects *x* or *y* in the same way at all times. Then, with a common intercept *α*, we would have a usual linear regression as in cross-sectional data, and the coefficient *β* would be estimated with **omitted variables bias**. However, with the inclusion of the fixed effects, we can avoid, or mitigate, that bias. That's because including fixed effects means conditioning on all variables that don't change through time. We provide an argument in the following paragraphs, and we'll also return to this question later, in Section 23.12.

Technically, the inclusion of the cross-sectional **fixed effects** acts as a transformation of the *y* and *<sup>x</sup>* variables into differences from their cross-sectional means: *<sup>y</sup>it −* ¯*y<sup>i</sup>* and *<sup>x</sup>it −* ¯*xi*, where ¯*y<sup>i</sup>* and ¯*x<sup>i</sup>* are average values of *y* and *x* across all time periods within cross-sectional unit *i*. Indeed, it can be shown that the *β* in the model *y E it* <sup>=</sup> *<sup>α</sup><sup>i</sup>* <sup>+</sup> *βxit* is exactly the same as the *<sup>β</sup>* in the model (*yit −* ¯*yi*) *<sup>E</sup>* = *<sup>α</sup>* <sup>+</sup> *<sup>β</sup>*(*xit −* ¯*xi*).

As a result, in the FE regression, *β* shows how much larger *y* is, on average, compared to its mean within the cross-sectional unit, where and when *x* is higher by one unit compared to its mean within the cross-sectional unit. Or, to say it differently: compare two observations that are different in terms of the value of *x* compared to its *i*-specific mean. On average, *y* is larger, compared to its *i*-specific mean, by *β*, for the observation with the larger *x* value, compared to its *i*-specific mean. That's a **within-subject comparison**, and it's not affected by whether one subject has larger average *y* or *x*. That's why it's not affected by whether an unobserved confounder affects *y* or *x* in the same way in all time periods (and thus their average values).

Consider an example related to the case study we started in Chapter 19. There the question was the effect of eating more fruit and vegetables on blood pressure, and we saw, among other things, that family income is related to both blood pressure and how much fruit and vegetables people eat. Now consider a related question: how family income affects people's fruit and vegetable consumption. Instead of the cross-section, suppose that we have **xt panel data**: people are followed for 10 years, and their income and fruit and vegetable consumption is measured every year.

In a fixed effects regression, we would be able to estimate how much more fruit and vegetables people eat (compared to their 10-year average) when their income is higher than their average 10-year income. That comparison is free from the effect of confounders that may be related to average income and average fruit and vegetable consumption over those 10 years. For example, some personality traits, such as being future-oriented, tend to lead to higher incomes and may affect lifestyle choices, including eating more fruit and vegetables. Thus, when simply comparing people with more income, differences between them confound the effect of income itself and personality differences. However, with fixed effects in the regression, personality differences between people don't play a role, because we compare years when incomes are different from their within-family averages.

Before moving on let's note two technical issues about FE panel regression. First, the R-squared of FE regressions can be misleading. In fact, there are two ways to compute an **R-squared** for a FE regression. The first way, which makes more sense, treats the FE regression as a regression of meandifferenced variables: *<sup>y</sup>it −* ¯*y<sup>i</sup>* regressed on *<sup>x</sup>it −* ¯*xi*. This is a within-subject comparison, and thus this R-squared is sometimes called **within R-squared**. But there is another way to compute the R-squared, because an FE regression can also be viewed as a regression with many **binary variables** for each cross-sectional unit (denoted by *α<sup>i</sup>* in equation (23.9)). Running the regression with many fixed effects will lead to an R-squared calculation that includes those binary variables. This second way of calculating R-squared can lead to much higher values. Statistical software often reports this second version, but it's very misleading, as it doesn't tell us how much of the variation in *y* is explained by *x*. Instead, it tells us how much of the variation in *y* is explained by *x* as well as by the *i*-specific intercepts. For that reason, we should always be precise about what kind of R-squared we present with FE regression results. Moreover, we suggest presenting the within R-squared as that's the more informative statistic.

The other issue is that we do not present a regression intercept with FE regressions. There are as many *α<sup>i</sup>* intercepts as the number of cross-sectional units. Some software calculate the average of those intercepts and presents that in regression tables. Such an average intercept makes sense, but its interpretation is different from the usual interpretation of a single intercept, and its presentation may erroneously suggest that the regression has a single intercept as opposed to fixed effects.

## **23.7 Aggregate Trend**

Trends are a potential problem in time series regressions as well as in panel regressions. Luckily, xt panel data allows for a flexible way to condition on aggregate trends of any form.

An **aggregate trend** is a trend in *y* or *x* that is shared across all cross-sectional units in the data. The term trend is used broadly here: aggregate trends may include cycles, too. Examples include global economic conditions for cross-country panel data, or industry conditions for panel data of firms in an industry.

With **xt panel data**, we can condition on an aggregate trend, whatever form it has, including nonlinear trends or even ups and downs. To do so, we need to include **time dummies**: binary variables for each time period. These are sometimes called **time fixed effects**, but we prefer the time dummy name to avoid confusion with the individual intercepts in the FE regression. A FE panel regression with time dummies can be written with separate intercepts (*θt*) for each time period:

$$y_{it}^E = a_i + \theta_t + \beta x_{it} \quad (23.10)$$

The notation shows the symmetry between cross-sectional FE and time FE – as time dummies are called sometimes. Note that, just like with any series of dummy variables, we would need to leave out a reference time period.

The interpretation of the slope coefficient is more complicated in such regressions. *β* shows how much larger *y* is, on average, compared to its mean within the cross-sectional units as well as its mean across units in the actual time period, where and when *x* is higher by one unit compared to its mean within the cross-sectional unit and its mean across units in the actual time period. Or, to say it differently, *β* shows how much larger *y* is, on average, compared to its mean within the cross-sectional units when *x* is higher by one unit compared to its mean, conditional on the aggregate trend both in *x* and *y*.

Consider our example of the effect of family income on fruit and vegetables consumption. Including year dummies would capture the aggregate trend, which may be important to condition on. Average family income tends to increase due to economic growth, fruit and vegetables consumption tends to increase due to changing attitudes, and these two trends together would result in a spurious association if we didn't condition on them. Having year dummies allows for the trend to have any form.

### **Review Box 23.4 Fixed-effects regression**

- *•* The fixed-effects (FE) regression without covariates, using xt panel data with more than two time periods, is

$$y_{it}^E = \alpha_i + \theta_t + \beta x_{it} \quad (23.11)$$

- *•* Both *<sup>x</sup>* and *<sup>y</sup>* are in levels (as opposed to first differences).
- *• <sup>α</sup><sup>i</sup>* are the cross-sectional FE; *<sup>θ</sup><sup>t</sup>* are the coefficients on time dummies, also known as time FE.
- *• <sup>β</sup>* shows how much larger *<sup>y</sup>* is, on average, compared to its mean within the cross-sectional units and its mean within the time period, where and when *x* is higher by one unit compared to its mean within the cross-sectional unit and its mean within the time period. (It's also correct to say aggregate trend instead of "mean within the time period." Also, it's correct to say long-run mean within *i* instead of "mean within the cross-sectional units" if the panel is long enough.)
- *•* The cross-sectional FE regression can get us closer to estimating the effect of *<sup>x</sup>* on *<sup>y</sup>* by conditioning on confounders that don't change; with time dummies we can condition on aggregate trends of any shape.

# **23.B1 CASE STUDY – Immunization against Measles and Saving Children**

#### *Question, data, and FE regressions*

In this case study, we want to uncover the effect of vaccination against measles on the survival chances of young children. The causal variable is the vaccination rate. It's not a direct policy variable, but it's the result of policy decisions, including whether to make vaccination against measles compulsory, how to enforce that, and how to make sure vaccination is available to all children. The effect on child survival is only one of the effects of vaccination, although an important one. Understanding this effect helps assess the benefits of policies that can increase the vaccination rate.

Measles is a contagious disease that leads to high fever, cough, and rashes. It may lead to death, too, especially among children that are malnourished or have a weakened immune system. Measles is caused by an airborne virus, and there is no known treatment for the disease. However, there is a vaccine that is known to prevent it with high efficacy. The recommendation is to administer the vaccine first at 12 months of age, and repeat it at 5 years of age. In most rich countries, the vaccine is part of compulsory immunization and covers the large majority of the population. In poorer countries, the measles vaccine is often administered together with other medications and nutritional supplements.

Figure 23.2a shows the rate of immunization against measles in the seven regions of the World, among children of age 12 to 23 months old. We labeled two regions, South Asia and sub-Saharan Africa, where the immunization rate was especially low in 1998. Both regions experienced a large increase in immunization against measles. By 2017, the end of our time series, South Asia approached the other five regions. But the increase stopped in 2010 in sub-Saharan Africa, where the immunization rate has stagnated at around 70% since.

The other panel, Figure 23.2b, shows the survival rate of children aged zero to five in the same seven regions. Here we see stable and constant improvement in all regions, including sub-Saharan Africa that started below 85% and South Asia that started at 90%. By 2017, child survival rate was above 90% in all regions.

![](_page_14_Figure_4.jpeg)

**Figure 23.2** Immunization against measles and child survival rate in seven regions of the world

**Note:** Immunization rate: percentage of children of age 12 to 23 months who received vaccination against measles. Child

survival rate: 100% minus the percentage of children of age 0 to 5 years who died in the given year.

**Source:** worldbank-immunization dataset. Annual data, 1998–2017, aggregated to seven geographical regions. N=140.

Immunization against measles may increase the child survival rate both directly, and indirectly through a spillover by decreased contagion. The direct effect is preventing measles for the children who receive immunization, while the spillover effect is decreasing the likelihood of transmitting measles to non-immunized children. Decreasing the chances of measles increases survival chances among weak and malnourished children. The direct effect may be reinforced by the medications and nutrients that children tend to receive together with immunization in poor countries. Note that the direct effect implies a pattern through time: immunization is administered when children are one year old, and their survival chances are included in our survival measure (age 0–5 years) for four more years but not longer. The spillover effect may also work for longer horizons, by decreasing contagion. In addition, the other medications and dietary supplements that are administered with the measles vaccine in poor countries may also have effects of their own. Our data allow for estimating these effects combined, not separately.

What is a meaningful thought experiment to measure the effect of measles immunization on child survival? Since the mechanisms include spillover effects, it would be best to randomize not across individuals, but communities (see Chapter 20, Section 20.10). Also note that we are interested in the effect of an increase in immunization rate, a quantitative causal variable. Thus, one meaningful thought experiment would be to consider communities with possibly different levels of immunization, and randomly select some of them to receive an increase in immunization, others to receive a large increase, yet others no increase. Then, we would measure child mortality in those communities for several years. The average effect is the difference in child survival between groups of communities that were assigned different increases in the immunization rate, normalized by the size of the increase and averaged over the groups. This thought experiment is clearly infeasible: nobody would assign immunization rates, or policies that affect immunization rates, randomly across communities.

Instead, we attempt to estimate this average effect using observational panel data. The data is at the level of countries: it satisfies the criterion of the thought experiment of including communities not individuals. We could probably do better using a larger number of smaller communities, as that would yield more data and more variation in *x*, but here it's cross-country data we have. Finally, we need data that spans many years, to allow for effects to be measured years later.

The data we use is a country–year panel collected from the World Development Indicators maintained by the World Bank, which covers almost all countries for many years. We kept years 1998 through 2017 and all countries in the data. We use five variables. The outcome variable is the child survival rate: the percent of children of age 0 to 5 who survive to age 5. We calculated it from the child mortality rate (percent of deaths among 0–5-year-old children), and we denote it as *surv*. The causal variable is the immunization rate against measles: the proportion of 12–23-month-old children who received the measles vaccine. We denote this variable as *imm*. In addition, we use two other variables: population in millions (*population*), and GDP per capita (*GDPpc*, measured in constant 2011 US dollars using purchasing power parity conversion rates).

Our data covers 192 countries through 20 years. Of these, 172 have observations for all variables for all 20 years, and we use this balanced panel for our analysis. The result is a data table with 3440 observations (<sup>172</sup> *×* <sup>20</sup>).

We have estimated two FE regressions to uncover the effect of immunization against measles on child survival. Both versions have both country FE and year dummies. The first regression has nothing else; the second regression includes the potential confounders log GDP per capita and log population. The 172 countries in the data have valid observations for GDP per capita and population through all 20 years. Thus, this is a balanced panel. We use population as the weight in all regressions, because our question is about the effect on individual children. Standard errors estimated in an appropriate way, the details of which we'll discuss in Section 23.8. Table 23.2 shows the results.

The slope parameter estimate on immunization is 0*.*077 without conditioning on any confounders in the data (column (1)), and it drops to 0*.*038 when we condition on GDP per capita and population (column (2)). For this second estimate, the 95% confidence interval is [0*.*016*,* 0*.*060]. This coefficient estimate means that when we compare years with the same GDP and population, in years when the immunization rate is higher by 10 percentage points than its average rate within a country, child survival tends to be 0.38 percentage points higher than its average within the country, conditional on aggregate trends in the world. We can expect it to be 0.16 to 0.6 percentage points higher in the general pattern represented by our data.

| Table 23.2 The effect of Variables Immunization rate ln GDP per capita ln population Year dummies | measles immunization on child (1) Survival rate 0.077** (0.010) Yes | survival. FE regressions (2) Survival rate 0.038** (0.011) 1.593** (0.399) 12.049** (1.648) Yes |
|---------------------------------------------------------------------------------------------------|---------------------------------------------------------------------|-------------------------------------------------------------------------------------------------|
| Observations                                                                                      | 3440                                                                | 3440                                                                                            |
| R-squared                                                                                         | 0.717                                                               | 0.848                                                                                           |
| Number of countries                                                                               | 172                                                                 | 172                                                                                             |

**Note:** Within R-squared presented for FE regressions. Appropriate standard error estimates in parentheses. \*\* *p <*0.01, \* *p <*0.05.

**Source:** worldbank-immunization dataset; balanced yearly panel, years 1998–2017 in 172 countries.

# **23.8 Clustered Standard Errors**

With more than two time periods, we have to worry about serial correlation when estimating the right standard errors. Recall that we suggested estimating Newey–West standard errors for single time series or including the lagged dependent variable for single or pooled time series. We have to do something with serial correlation here, too. However, in **xt panel data** with many cross-sectional units we have a simpler, and potentially more powerful, solution: **clustered standard errors**.

Standard errors clustered at the level of cross-sectional units treat cross-sectional units as independent but time series observations as non-independent. The basic idea is that the clustered standard error estimation uses the many cross-sectional observations to estimate the patterns of serial correlation that are shared by all cross-sectional units. For example, it estimates and uses the correlation coefficient between the first time series observation and the seventh time series observation separately from the correlation coefficient between the second time series observation and the eighth time series observation, because we have the cross-sectional observations to do so. For this to work well, clustered standard errors need many cross-sectional units. How many is enough depends on the details. But 30 or more can be a general rule of thumb.

Clustered standard errors are robust in two aspects. They are fine in the presence of any kind of serial correlation, and they are also fine without any serial correlation. They are also fine in the presence of heteroskedasticity as well as homoskedasticity.

The standard errors in the **FE regressions** presented in Table 23.2 in the case study are estimated in the appropriate way: they are all clustered at the country level. This means that they are robust to both **serial correlation** and **heteroskedasticity**. Table 23.3 repeats the results for the FE regression that include log GDP per capita and log population, as covariates. The coefficient estimates are the same as in Table 23.2 and the standard errors in column (1) are also the same since they are the appropriate clustered standard errors. However, in column (2) below, we have the biased simple standard errors, which would be the default option for most statistical software. The simple SE estimate is much smaller, by more than a factor of five, which would imply a misleadingly narrow confidence interval.

**Table 23.3** Clustered SE versus biased simple SE in a FE panel regression

| Variables Immunization rate ln GDP per capita ln population | (1) Clustered SE 0.038** (0.011) 1.593** (0.399) 12.049** (1.648) | (2) Simple SE 0.038** (0.002) 1.593** (0.071) 12.049** (0.227) |
|-------------------------------------------------------------|-------------------------------------------------------------------|----------------------------------------------------------------|
| Observations                                                | 3440                                                              | 3440                                                           |
| R-squared                                                   | 0.848                                                             | 0.848                                                          |
| Number of countries                                         | 172                                                               | 172                                                            |

**Note:** Measles immunization and child survival, FE panel regression estimates. Within R-squared presented for FE regressions. Standard error estimates in parentheses. \*\* p*<*0.01, \* p*<*0.05. **Source:** worldbank-immunization dataset; balanced yearly panel, years 1998–2017 in 172 countries.

We should avoid estimating simple standard errors in xt panel regressions. Sometimes, including a lagged dependent variable does the trick, as we recommended in Section 23.5. That's recommended when the time series is long (more than 20 time periods); otherwise, it may raise other complications that are beyond the scope of this textbook. In typical xt panel data, with many cross-sectional observations, the best choice is to estimate clustered SE.

### **Review Box 23.5 Clustered SE in panel regressions**

- *•* When estimating regressions using xt panel data with more than two time periods, the standard errors need to be clustered at the level of the cross-sectional units.
- *•* Clustered standard errors are robust to serial correlation as well as heteroskedasticity.

# **23.9 Panel Regression in First Differences**

Just as with time series regressions, we can specify xt panel regressions in changes as well as levels. When using cross-section time series (xt) panel data with many cross-sectional units, data analysts call such a regression a **panel regression in first differences**, or **FD regression**. As before, the formula for changes is <sup>∆</sup>, so that, for example, <sup>∆</sup>*yit* <sup>=</sup> *<sup>y</sup>it − <sup>y</sup><sup>i</sup>*(*<sup>t</sup>−*<sup>1</sup>). The simplest FD panel regression has no other variables and has a common intercept across all *i*. The formula is similar to the pooled time series regression in equation (23.7), except that here we have a common intercept, and it is used on xt panel data for many cross-sectional units:

$$\Delta y_{it}^E = \alpha + \beta \Delta x_{it} \quad (23.12)$$

In equation (23.12), as for panel regressions in general, we write out the *it* index to all variables. Here, ∆*y E it* means how *<sup>y</sup>* is expected to change from *<sup>t</sup> −* <sup>1</sup> to *<sup>t</sup>* for cross-sectional unit *<sup>i</sup>* given how *<sup>x</sup>* changes between *<sup>t</sup> −* <sup>1</sup> and *<sup>t</sup>* for *<sup>i</sup>* and given the coefficients *<sup>α</sup>* and *<sup>β</sup>*.

Let's turn to the interpretation of the coefficients of this FD regression. *α* shows the average change in *y* where and when *x* does not change. It is an average across both cross-sectional units and time periods.

*β* shows the difference in the average change of *y* for units that experience a change in *x* during the same period. In more detail: comparing different cross-sectional units for the same time, or comparing different time periods for the same unit, *β* shows how much more *y* changes, on average, where and when *x* increases by one unit.

This somewhat awkward "where and when" highlights the fact that *β* approximates the average pattern of association across both time and the cross-section. As always, the linear specification is best thought of as an approximation to the average pattern of association if the pattern itself may be different for different values of *x* (nonlinearity), different cross-sectional units (cross-sectional heterogeneity of the association), and/or across different time periods (changing patterns of association).

Let's focus on a simple example to see what we can estimate with the help of an FD model. In this example, *x* is binary, and it changes from 0 to 1 only. It does so at different times in different cross-sectional units. We have three kinds of cross-sectional units in this case: some start untreated and become treated, some start untreated and remain untreated, and some start treated and remain treated. Examples include a panel of firms that introduced flexible work hours in different years; a panel of countries that introduced bans on smoking in public spaces in different years; a panel of small towns where a large supermarket chain opened a store in different months.

In this example, *β* shows how *y* changes, on average, in the time period when *x* becomes one. Thus, it can estimate the immediate effect of treatment (if ∆*x* is exogenous). If, for example, the effect takes place with a delay, ˆ*β* would be zero, whatever the size of the eventual effect. Similarly, if the effect takes place gradually, first increasing *y* a little, and then more, ˆ*β* would capture that first small increase only. We'll show how to include lags in FD models to capture delayed effects in the next section.

### **Review Box 23.6 Panel regressions in first differences (FD)**

- *•* Simple FD regression using xt panel data:

$$\Delta y_{it}^E = \alpha + \beta \Delta x_{it} \quad (23.13)$$

- *• <sup>β</sup>* shows how much more *<sup>y</sup>* changes, on average, for observations with a one unit higher increase in *x*. It's an average both across different cross-sectional units and different time periods.
- *•* When <sup>∆</sup>*xit* is exogenous, *<sup>β</sup>* shows the average effect of a change in *<sup>x</sup>* within the same time period.

# **23.10 Lags and Leads in FD Panel Regressions**

Often, we want to estimate not only immediate effects but longer-run effects, too. Multiple time periods allow us to capture the time path of the effects by including lags of ∆*x* in the regression. The linear panel regression in first differences with *K* lags can be written the following way:

$$\Delta y_{it}^E = \alpha + \beta_0 \Delta x_{it} + \beta_1 \Delta x_{i(t-1)} + \cdots + \beta_K \Delta x_{i(t-\kappa)} \quad (23.14)$$

Again, *α* shows the trend in *y*: average change in *y* when *x* does not change and did not change in the previous *K* time periods either. *β*<sup>0</sup> is the contemporaneous slope. Here it shows how much more *y* changes, on average, for observations with a larger change in *x* in the same time period but the same change in all *K* preceding time periods. *β<sup>k</sup>* is the slope on lag number *k* (*k* = 1*,* 2*, . . . , K*). It shows how much more *y* changes, on average, for observations with a one unit higher increase in *x* in the *k*th preceding time period but with the same change of *x* in the current time period as well as all *K* preceding time periods except for the *k*th.

When can we give *β* coefficients a **causal interpretation**? More precisely, when are the *β* coefficients good estimates of the average treatment effect? When the relevant version of the parallel trends condition holds: if the current and all lagged *x* variables (*x*1*, x*2*, . . . , xK*) changed the same way, *y* would have changed the same way, too, on average. Note that this is a general version of the parallel trends assumption, and, if it holds, the estimated effects are good approximations of ATE.

If the causal interpretation is correct, the slope on the contemporaneous change in *x* (*β*<sup>0</sup> ) shows the immediate effect of ∆*x* within the same time period. The slope on the once lagged change in *x* (*β*<sup>1</sup> ) shows the effect of ∆*x* one time period after its change. The slope on the twice lagged change in *x* (*β*<sup>2</sup> ) shows the effect of ∆*x* two time periods after its change. And so on: the slope on the *K*-lagged change in *x* (*β <sup>K</sup>*) shows the effect ∆*x K* time periods after its change.

With a causal interpretation of a regression with lags, the most important effect to learn is the cumulative effect, or long-run effect of the change of *x*. That is the sum of the immediate effect and all lagged effects:

$$\beta_{cumul} = \beta_0 + \beta_1 + \cdots + \beta_K \quad (23.15)$$

As with single time series, we can make the software give us the cumulative coefficient directly, without us having to add up numbers, also giving us the appropriate standard error that we can use to create a confidence interval around the cumulative effect. As in time series (equation (23.4)), the trick in a regression with *K* lags is to include the *K*th lag and the differences of the previous lags: the cumulative coefficient is then the one on the *K*th lag. When variables are in first differences, the *K*th lag is in difference, and the previous lags are differences of the difference. The formula for panel regression is

$$\begin{aligned}\Delta y_{it}^E &= \alpha + \beta_0 \Delta x_{it} + \beta_1 \Delta x_{i(t-1)} + \cdots + \beta_K \Delta x_{i(t-K)} \\ &= \alpha + \beta_{cumul} \Delta x_{i(t-K)} + \gamma_0 \Delta(\Delta x_{it}) + \gamma_1 \Delta(\Delta x_{i(t-1)}) \\ &\quad + \cdots + \gamma_{K-1} \Delta(\Delta x_{i(t-K+1)}) \\ \text{with } \beta_{cumul} &= \beta_0 + \beta_1 + \cdots + \beta_K\end{aligned}\quad (23.16)$$

Data with multiple time periods allows us to examine pre-intervention trends, or pre-trends, too: what happened to *y* before an intervention, or more generally, before a change in the causal variable *x*. It's the same concept as with diff-in-diffs. Recall from Chapter 22, Section 22.3, that examining preintervention trends can help assess the parallel trends assumption: whether the outcome would have changed among treated subjects without the intervention as it changed among untreated subjects.

We can also add lead terms to an FD regression to examine pre-trends and capture reverse effects, just like with single time series (presented in equation (23.6)). An FD panel regression with *K* lags and *L* leads looks like this:

$$\Delta y_{it}^E = \alpha + \beta_0 \Delta x_{it} + \beta_1 \Delta x_{i(t-1)} + \cdots + \beta_K \Delta x_{i(t-K)} + \gamma_1 \Delta x_{i(t+1)} + \cdots + \gamma_L \Delta x_{i(t+L)} \quad (23.17)$$

The *γ* coefficients on the lead terms are zero if, prior to time periods when *x* may change, *y* tends to change the same way regardless of whether and how much *x* actually changes. That would be evidence for similar pre-trends, as well as no reverse effect. Of course, zero coefficients on the lead terms are not decisive evidence for exogeneity in themselves, as other confounders may play a role. But they are important evidence. When the coefficients are not zero, including those lead terms can mitigate the bias in the effect estimates.

### **Review Box 23.7 Lags and leads in FD panel regressions**

- *•* Panel regression in first differences with *<sup>K</sup>* lags:

$$\Delta y_{it}^E = \alpha + \beta_0 \Delta x_{it} + \beta_1 \Delta x_{i(t-1)} + \cdots + \beta_K \Delta x_{i(t-K)} \quad (23.18)$$

- *•* The cumulative coefficient is

$$\beta_{cumul} = \beta_0 + \beta_1 + \cdots + \beta_K \quad (23.19)$$

- *• <sup>β</sup>cumul* shows how much more *<sup>y</sup>* tends to increase in total within the next *<sup>K</sup>* time periods, after a one-time increase of *x* by one more unit.
- *•* When <sup>∆</sup>*<sup>x</sup>* is exogenous (contemporaneous and lagged), *<sup>β</sup>cumul* shows the effect of a one-unit change of ∆*x* on ∆*y*, on average, over *K* time periods.
- *•* We can estimate differences in pre-trends across cross-sectional units, and potential reverse effects, by including lead terms in the regression: ∆*x<sup>i</sup>*(*t*+1), ∆*x<sup>i</sup>*(*t*+2), *. . .*

# **23.B2 CASE STUDY – Immunization against Measles and Saving Children**

#### *FD regressions*

Let's estimate the effect of the immunization rate on the child survival rate with FD panel regressions. We start with the simplest FD regression, with left-hand-side variable *Δsurv* (year-to-year change in the survival rate of children below age 5, in percentage points), and right-hand-side variable *Δimm* (year-to-year change in the immunization rate of children of age 1 to 2 years, in percentage points). Then we estimate FD regressions with lags and leads. Similarly to the FE regressions above, we use population as the weight in all regressions, because our question is about the effect on individual children.

Table 23.4 shows the results of four FD regressions. In each regression, the left-hand-side variable is the change in child survival rate in percentage points. In the first regression we include the contemporaneous change in the immunization rate; in the second one we include its five lags, too; in the third one we have the same five lags but use the transformation to get a direct estimate of the cumulative effect. The fourth regression adds three lead terms in the change of immunization rate.

First, note the numbers of observations. In column (1) we have 3268 observations: with 20 years of data for 172 countries, we have <sup>172</sup> *×* <sup>19</sup> <sup>=</sup> <sup>3268</sup> year-to-year changes. In columns (2) and (3) we include 5 lags, and that uses up the first five observations of *Δimm* in each country. As a result, we have <sup>172</sup> *×* <sup>14</sup> <sup>=</sup> <sup>2408</sup> observations in total. In column (4) the last three years are used up by the lead terms, reducing the number of observations to <sup>172</sup> *×* <sup>11</sup> <sup>=</sup> <sup>1892</sup>.

| <b>Table 23.4</b> The immediate and lagged effect of measles immunization on child survival |                                                      |                                                      |                                                      |                                                      |
|---------------------------------------------------------------------------------------------|------------------------------------------------------|------------------------------------------------------|------------------------------------------------------|------------------------------------------------------|
| <b>Variables</b>                                                                            | <b>(1)</b><br><b><math>\Delta \text{surv}</math></b> | <b>(2)</b><br><b><math>\Delta \text{surv}</math></b> | <b>(3)</b><br><b><math>\Delta \text{surv}</math></b> | <b>(4)</b><br><b><math>\Delta \text{surv}</math></b> |
| $\Delta imm$                                                                                | 0.009**<br>(0.002)                                   | 0.010**<br>(0.002)                                   |                                                      |                                                      |
| $\Delta imm$ lag 1                                                                          |                                                      | 0.010**<br>(0.002)                                   |                                                      |                                                      |
| $\Delta imm$ lag 2                                                                          |                                                      | 0.011**<br>(0.002)                                   |                                                      |                                                      |
| $\Delta imm$ lag 3                                                                          |                                                      | 0.009**<br>(0.002)                                   |                                                      |                                                      |
| $\Delta imm$ lag 4                                                                          |                                                      | 0.007**<br>(0.002)                                   |                                                      |                                                      |
| $\Delta imm$ lag 5                                                                          |                                                      | 0.006**<br>(0.002)                                   |                                                      |                                                      |
| $\Delta imm$ lead 1                                                                         |                                                      |                                                      |                                                      | 0.008**<br>(0.002)                                   |
| $\Delta imm$ lead 2                                                                         |                                                      |                                                      |                                                      | 0.007**<br>(0.002)                                   |
| $\Delta imm$ lead 3                                                                         |                                                      |                                                      |                                                      | 0.005<br>(0.003)                                     |
| $\Delta imm$ cumul                                                                          |                                                      |                                                      | 0.053**<br>(0.010)                                   | 0.054**<br>(0.008)                                   |
| Constant                                                                                    | 0.188**<br>(0.024)                                   | 0.136**<br>(0.018)                                   | 0.136**<br>(0.018)                                   | 0.125**<br>(0.018)                                   |
| Observations                                                                                | 3268                                                 | 2408                                                 | 2408                                                 | 1892                                                 |
| R-squared                                                                                   | 0.013                                                | 0.078                                                | 0.078                                                | 0.093                                                |

**Note:** FD panel regression estimates. The regressions that show the cumulative effect estimates include lags of the further differenced right-hand-side variable. Clustered standard error estimates in parentheses.

\*\* *p <*0.01, \* *p <*0.05.

**Source:** worldbank-immunization dataset. balanced yearly panel, years 1998–2017 in 172 countries.

Focusing on the coefficients of interest, column (1) shows that child survival tends to increase by 0.09 percentage points more when immunization against measles increase by 10 percentage points more. Column (2) shows lagged associations: that lives tend to be saved in the years following an increase in immunization. (The fourth and fifth lag coefficients are smaller; further lags would have even smaller coefficients.) The coefficient of the fifth lag in column (3) shows the cumulative association: within five years of an increase in immunization by 10 percentage points, child survival tends to increase by approximately 0.53 percentage points, 95% CI is [0.035,0.071]. (You may check that the cumulative coefficient is indeed equal to the sum of all coefficients in column (2).)

The estimate of the cumulative coefficient is virtually the same in column (4) despite including the lead terms. At the same time, some of the coefficients on the lead terms are positive, indicating positive pre-trends: immunization rates tend to increase after child survival rates have already increased. These pre-trends are weaker than the cumulative effect estimates, and conditioning on them doesn't change the results, but their existence raises the possibility that the true effect of immunization is smaller than our estimate here.

But how close is our estimated coefficient of approximately 0.05 to the actual average effect? The time path of the lagged effects supports the causal interpretation, but the positive pre-trends are a problem. We'll investigate this question further later, after we introduce a few tools to address trends in FD regressions.

# **23.11 Aggregate Trend and Individual Trends in FD Models**

In contrast with the simple **FE regressions**, simple **FD regressions** capture aggregate trends, at least linear **aggregate trends**: the intercept in an FD regression is the estimate of the average change in *y*. However, similarly to FE regressions, we can add time dummies to FD regressions, too. Those time dummies can capture nonlinear aggregate trends.

The formula of a FD regression with *K* lags and time dummies (time FE) is the following:

$$\Delta y_{it}^E = \theta_t + \beta_0 \Delta x_{it} + \beta_1 \Delta x_{(t-1)} + \cdots + \beta_K \Delta x_{(t-K)} \quad (23.20)$$

In equation (23.20), *θ<sup>t</sup>* denotes the coefficients of the time dummies, or, in other words, the timespecific intercepts also known as **time fixed effects**. They capture potential nonlinearities in the aggregate trend: average changes in *y* across cross-sectional units that may be different from one time period to another time period.

While time dummies capture an aggregate trend in a completely flexible way, that does not necessarily solve all problems with trends. Besides an aggregate trend, cross-sectional units in the data may have their own trends, too. Here we don't have the opportunity to estimate flexible trends, because we have only one observation for each time period for each unit. But we can capture individual linear trends. The way to do this is similar to what we did with **pooled time series**: allow the intercept to be different across cross-sectional units. The formula for an FD regression with *K* lags, time dummies, and individual-specific intercepts to capture individual trends is

$$\Delta y_{it}^{\bar{E}} = \alpha_i + \theta_t + \beta_0 \Delta x_{it} + \beta_1 \Delta x_{(t-1)} + \cdots + \beta_K \Delta x_{(t-\kappa)} \quad (23.21)$$

The new thing in the equation is *αi*. It measures the average change in *y* in cross-sectional unit *i* across all time periods, as a deviation from the flexibly estimated aggregate trend *θt*, and when *x* does not change (and didn't change for the past *K* time periods). In effect, the *α<sup>i</sup>* denote separate intercepts for each cross-sectional unit *i*. This is the same idea as allowing for individual-specific intercepts in pooled time series regressions, see Section 23.5.

Note that with both the time dummies and subject-specific intercepts, there are too many coefficients to estimate. Thus, in practice, when the software estimates such a regression, it leaves out one of the time dummies and one of the individual intercepts. But that's a technical detail. The important thing is that the inclusion of these intercepts changes the interpretation of the coefficients of interest (here the *β* coefficients) by conditioning on aggregate trends of any form and linear individual-specific trends. In other words, we examine changes in a way that compares observations that are deviations from the aggregate trend and the individual linear trend as well.

### **Review Box 23.8 Aggregate trends and individual trends in FD panel regressions**

- *•* FD panel regressions take care of aggregate linear trends automatically, by estimating associations of changes not levels.
- *•* We can capture aggregate trends of any form by adding time dummies to FD regressions.
- *•* We can capture individual linear trends by adding individual-specific intercepts to FD regressions.

# **23.B3 CASE STUDY – Immunization against Measles and Saving Children**

### *Aggregate trends, confounders, individual trends*

We re-estimated the FD panel regressions including year dummies, potential confounders, and country-specific intercepts. Recall that year dummies in FD regressions can take care of aggregate trends that are not linear, confounders can capture time-varying measured confounder variables, and country-specific intercepts can take care of country-specific linear trends.

The focus of this case study is the effect of immunization on child survival. Thus we show the cumulative coefficient that is our estimate of the long-run effect. Table 23.5 also shows what other variables the regressions include, but it does not show the estimates themselves.

**Table 23.5** The effect of measles immunization on child survival. FD panel regression estimates with year dummies, confounders, and country-specific trends

| <b>Variables</b>               | <b>(1)<br/><math>\Delta \text{surv}</math></b> | <b>(2)<br/><math>\Delta \text{surv}</math></b> | <b>(3)<br/><math>\Delta \text{surv}</math></b> |
|--------------------------------|------------------------------------------------|------------------------------------------------|------------------------------------------------|
| $\Delta \text{imm}$ cumulative | 0.052**<br>(0.010)                             | 0.030**<br>(0.009)                             | 0.011**<br>(0.003)                             |
| Year dummies                   | Yes                                            | Yes                                            | Yes                                            |
| Confounder variables           | No                                             | Yes                                            | Yes                                            |
| Country-specific trends        | No                                             | No                                             | Yes                                            |
| Observations                   | 2408                                           | 2408                                           | 2408                                           |
| R-squared                      | 0.088                                          | 0.212                                          | 0.331                                          |

**Note:** FD panel regressions with 5 lags of all right-hand-side variables. The table shows the cumulative coefficient on the change of immunization over the 5 lags. Clustered standard error estimates in parentheses. \*\* *p <*0.01, \* *p <*0.05. **Source:** worldbank-immunization dataset; balanced yearly panel, years 1998–2017 in 172 countries.

Column (1) adds year dummies to the regression that we presented in column (3) in Table 23.4 earlier. Recall that the cumulative coefficient there was 0.053; here it is 0.052. Thus conditioning on the aggregate trend in a flexible way led to the same effect estimate as conditioning on linear aggregate trend only.

Column (2) shows that including the potential confounders of changes in GDP per capita and population makes a significant difference to the effect estimate. It's now 0.030, with 95% CI [0*.*012*,* 0*.*048]. We don't show the coefficients of the included confounders here: for GDP, they are mostly positive and their sum is statistically significant; for population they are strong and positive and statistically significant. Thus, it was omitting population growth, and, to a smaller extent, GDP growth, that made the estimates in column (1) larger than the estimates in column (2).

Note that the estimate of the cumulative coefficient is similar to the FE estimate (0.038) that also conditioned on year dummies and the confounder variables (column (2) in Table 23.2). This is in line with the fact that FE regressions tend to approximate long-run associations.

Finally, column (3) includes the country-specific linear trends (country-specific intercepts in the FD regression), along with the year dummies and the confounders. Including country-specific linear trends leads to a large drop in the cumulative coefficient. It's now 0.011, but the SE is smaller, too, so that the 95% CI is [0.005,0.017]. We don't show the estimates on the population and GDP; they are not statistically significantly different from zero. In fact, we get the same estimate on the cumulative coefficient on immunization whether we include those confounders or not. This shows that including country-specific trends captures all observed confounders.

To interpret this coefficient: a 10 percent increase in the immunization rate tends to be followed by a 0.1 percentage point increase in the child survival rate within five years in the data relative to its country-specific trend; the corresponding expected increase in child survival is 0.05 to 0.17 percentage points in the general pattern represented by the data.

This concludes our case study. What have we learned from this analysis about the effect of measles vaccination on saving children's lives? To answer this question, let's consider our best estimate, the one that conditions not only on observable confounders but country-specific trends as well (Table 23.5, column (3)). This is the estimate that we think is closest to the true effect. It says that, when ten percentage points more children receive immunization against measles, the child survival rate tends to increase by 0.05 to 0.17 percentage points relative to its country-specific trend. Or, when ten percentage points fewer children receive immunization against measles, the child survival rate tends to drop by 0.05 to 0.17 percentage points relative to its country-specific trend.

Is this the expected effect of immunization on child survival? We can't be certain. The FD panel regression model that we used to estimate it conditions on many things, the most important of which turned out to be country-specific trends. While we can't be certain that this ensures that the parallel trends assumption holds, the evidence in the data doesn't show that it's violated: including confounders in that regression made no difference, and there was no difference in the pre-trends. So, this estimate may be a good approximation to what the true effect is. Thus, while maintaining that with this observational data we can't be sure, we can say that it appears that immunization against measles indeed saves children.

What have we learned about FE and FD regressions from this case study? We have seen how we can use multiple lags in an FD regression to estimate cumulative associations. The case study illustrated that we can use FE regressions to estimate the same long-term association in a simpler way. We were able to condition on aggregate trend in a flexible way and include observed confounder variables in our FE and FD regressions.

At the same time, we have seen that the FD model can easily include country-specific intercepts to handle country-specific trends, which can make a big difference. When relevant, this suggests that the parallel trends assumption wasn't true without conditioning on these trends. Whether conditioning on them makes the assumption true remains a question, but it certainly gets us closer to satisfying it. Moreover, we could use evidence in the data, such as examining pre-trends with this regression, to get some evidence about the parallel trends assumption. In this example the evidence supported it, so we concluded, with the caveat that we can't be sure about it, that the estimate from the FD regression with additional xsec fixed-effects may be a good approximation to the true effect.

# **23.12 Panel Regressions and Causality**

In Chapter 21, we argued that it's difficult to estimate the effect of *x* on *y* by conditioning on all confounders, because typical data don't include all potential confounder variables.

However, as we argued in Section 23.6, including cross-sectional fixed effects amounts to conditioning on some kinds of unobserved confounders. To be more precise, it amounts to conditioning on all confounders, observed or unobserved, that don't change, as long as those confounders affect only the the individual-specific average values of *x* and *y*. Moreover, this is true not only for FE regressions but for FD regressions, too. All of this sounds a little complicated, but we'll devote the next section to an explanation.

Suppose that the following regression would give a good estimate of the effect of *x* on *y* by conditioning on *z*:

$$y_{it}^E = a + \beta x_{it} + \gamma z_i \quad (23.22)$$

Importantly, here *z<sup>i</sup>* differs across *i* but is the same for all *t*: it doesn't change. That is in contrast to *yit* and *xit*, both of which differ not only across *i* but also across *t*.

Suppose, moreover, that we don't observe *z<sup>i</sup>* in the data. Recall our example of the effect of family income on fruit and vegetable consumption. Both may be affected by personality traits, such as how future-oriented people are. But those personality traits are unobserved in the data. Thus, regressing fruit and vegetable consumption on income confounds the effect of income and the effect of unobserved personality traits. Suppose, however, that personality traits don't change, at least not during the years we observe people in the data. That would be an example of a confounder that doesn't change.

Now consider the FE regression. One way to understand the FE regression is that it transforms variables into mean differences: their differences from the average value of each *i* across time. That's nothing other than than the difference between the next two equations:

$$y_{it}^E = a + \beta x_{it} + \gamma z_i \quad (23.23)$$

$$\bar{y}_i^E = a + \beta \bar{x}_i + \gamma \bar{z}_i \quad (23.24)$$

When we take the difference of these two equations, *γz<sup>i</sup>* drops out because *z<sup>i</sup>* doesn't change, and so its average value within *i* is simply its value: *z<sup>i</sup>* = ¯*zi*. So

$$(y_{it} - \bar{y}_i)^E = \beta(x_{it} - \bar{x}_i) \quad (23.25)$$

But the same is true for FD regressions, which are differences between two time periods. Let's write out the original regression for times *<sup>t</sup>* and *<sup>t</sup> −* <sup>1</sup>, and take their difference:

$$y_{it}^E = a + \beta x_{it} + \gamma z_i \quad (23.26)$$

$$y_{i(t-1)}^E = \alpha + \beta x_{i(t-1)} + \gamma z_i \quad (23.27)$$

$$\Delta y_{it}^E = \beta \Delta x_{it} \quad (23.28)$$

Thus, FE regressions and FD regressions can estimate the effect of *x* on *y* without the bias due to confounders that don't change.

Confounders that do change may still matter, though. Moreover, even confounders that don't change may matter if they affect not simply the levels of *x* and *y* but their changes. That's in fact part of the parallel trends assumption: there should be nothing out there that would make *y* change differently for subjects that are different in *x* on top of the effect of *x* itself.

As a counterexample, consider family income and fruit and vegetable consumption. Suppose that personality traits affect not only the average income and average fruit and vegetable consumption of families but also their change. For example, the income of more future-oriented people may grow faster, and such people may also be quicker at incorporating new advice into their diet. That would lead to a biased effect of income both in an FE and an FD regression: fruit and vegetable consumption as well as income would increase more among families with more future-oriented members than among families with less future-oriented members, even if income had no effect itself. That would be the usual violation of the parallel trends assumption: *y* would change differently among subjects who are different in *x*, even if *x* had no effect.

To summarize, FE and FD regressions can lead to unbiased estimates of the effect of *x* on *y* even if there are unmeasured confounders, as long as those confounders don't change and affect only the levels of *x* and *y* not their changes. Conditioning on individual trends can lead to unbiased effect estimates with confounders that don't change themselves but affect changes in *x* and *y*. Confounders that change through time need to be observed and included in the FE or FD regression. We have seen that conditioning on individual trends is feasible with FD regressions: we need to include *i*-specific intercepts. There are more advanced models that allow for conditioning on individual trends in FE regressions, too, but those are beyond the scope of this textbook.

# **23.13 First Differences or Fixed Effects?**

The FE and FD panel regressions are alternative methods to estimate the average long-run effect of *x* on *y* using xt panel data with multiple time periods. Which one should we use, when, and why?

In a sense, FE and FD regressions are similar because both condition on confounders that affect the level of *y* and *x* and don't change through time. FE regressions do that by comparing values of *y* and *x* to their cross-sectional means. FD regressions do something similar by comparing values of *y* and *x* to their values in the previous time period. Confounders that affect the change in *y* or *x* still matter for both FE and FD regressions, whether the confounders themselves change through time or not.

At the same time, FE and FD regressions have their differences. Each has its advantages and disadvantages. Let's start with FD.

The main advantage of **FD regressions** is the transparent way they estimate how *y* tends to change when *x* changes, both in the same time period and in each time period afterwards. The coefficient on the contemporaneous term (∆*xit*) shows how *y* changes in the same time period; the coefficient on the first lag (∆*x<sup>i</sup>*(*<sup>t</sup>−*<sup>1</sup>)) shows how *<sup>y</sup>* changes one time period later, and so on.

But this is also the disadvantage of the FD regression: it won't estimate associations, or effects, in time periods that are not included among the lags. With a contemporaneous term (∆*xit*) only, we can hope to estimate immediate effects only; by including one lag, we can hope to estimate effects that are immediate and delayed by one time period only, and so on. Thus, to be able to estimate long-run effects with an FD regression, we need to include enough lags. But having many lags makes the number of observations small, leading to less precise estimates.

In principle, another advantage of FD regressions is that they condition on a linear aggregate trend simply by having both *y* and *x* as changes in the regression. However, this advantage is not very important in practice. That's because it is good practice to include time dummies in both the FE and FD regressions anyway, and those take care of an aggregate trend of any form in either kind of regression.

A more important advantage of FD regressions is that they offer a straightforward way to condition on linear trends that differ from cross-sectional unit to cross-sectional unit, by including xsec FE in the FD regression.

In contrast, FE regressions are a simple method of estimating long-run effects. We don't have to think about lags; we don't have to transform variables in funny ways – we simply get an estimate of the long-run effect. To be more precise, we get an estimate of the average of short-term and longterm effects. When the long-term effects kick in fast, that's a good approximation of the long-term effects themselves. A further advantage is that gaps in the data – missing observations for some years for some units – are much less of a problem for FE models, as FD models would lose two observations for every missing value.

When we are interested in how an effect plays out over time, FE regressions are a less intuitive choice. We can include lags and leads in an FE regression, too, to learn about the time path of the effect and pre-trends. It's not as intuitive as using the FD regression, but it can give a good approximation. It turns out that we can make FE regressions condition on unit-specific trends, too. That's more cumbersome than with FD regressions, and it has some limitations. We haven't discussed that method in this textbook.

To summarize, if we are interested in how the effect plays out over time, FD regressions are the good choice. If we are interested in long-run effects, we can choose either. FD regressions are still more intuitive, but it's more cumbersome to estimate long-run effects in their framework. FE regressions are simpler to estimate, although they are less intuitive, and conditioning on unit-specific trends is more difficult with them.

As usual, when there is no clear ranking between methods, it is good practice to carry out the analysis both ways. Thus, when interested in long-run effects, it's good practice to estimate both appropriate FE and FD regressions. If they point to the same conclusions, it's a sign of robustness. If not, we should understand why they differ. Maybe the FD regression didn't include enough lags; maybe the FE estimate is affected by the slow buildup of the effect; maybe losing observations in FD due to lags is important; or maybe the way the two models condition on observed confounders or unit-specific trends is different. Once we understand the difference in the results, we can make a conscious choice and estimate the effect using the better regression.

### **Review Box 23.9 First differences (FD) or fixed effects (FE)?**

FD regressions:

- *•* can uncover immediate associations without including lags;
- *•* can uncover long-run associations by including sufficient numbers of lagged right-hand-side variables and calculating the cumulative slope coefficient;
- *•* take care of linear aggregate trends without including anything else;

- *•* can take care of nonlinear aggregate trends by including time dummies;
- *•* can take care of cross-sectional unit-specific linear trends by including cross-sectional FE.

#### FE regressions:

- *•* can uncover long-run associations without including lags;
- *•* can uncover the time path of associations by including lags;
- *•* can take care of average nonlinear aggregate trends by including time dummies;
- *•* can take care of cross-sectional unit-specific linear trends in a cumbersome way.

#### Summary advice:

- *•* FD is a better choice if interested in the time path of effects;
- *•* for long-run effect estimates, both FE and FD may be a good choice, with appropriate modifications.

# **23.14 Dealing with Unbalanced Panels**

Before concluding our chapter, let's discuss the potential problems that can arise with unbalanced panel data when our goal is estimating the effect of an intervention. We discussed problems with unbalanced panel data with two time periods in Chapter 22, Section 22.6.

Recall that, in **balanced xt panel data**, all subjects (cross-sectional units) are observed at the same time periods. The time series have the same length for each subject, and there are no gaps in them, or all units have the same gaps (e.g., holidays). In contrast, in **unbalanced xt panel data**, not all cross-sectional units are observed at the same time periods (see Chapter 1, Section 1.2).

As with any kind of missing data, this raises two problems (see Chapter 2, Section 2.8). The first, and usually less severe, problem is that we have fewer observations for some units, resulting in wider confidence intervals. The second, but potentially more severe, problem is that data may not be missing at random.

If we have unbalanced panel due to data **missing at random**, we don't have to worry about biased estimation. In contrast, with non-random missing data, we have selection bias in terms of the length of observed event times: subjects for whom we observe more observations before or after the treatment may be different in terms of their potential outcomes.

Consider our **Immunization against measles and saving children** case study using countryyear panel data. An example for an unbalanced panel data would have some countries with fewer years in the data. In this case the cause would be almost surely non-random: countries with fewer observations on immunization and mortality tend to have years, in which standard data collection practices were not yet implemented or were disrupted by some crisis. In the latter case, disruption by crisis, we could expect immunization and mortality to be different, even compared to their average values within the country. Thus, by omitting those years, we would look at immunization and mortality rates in other, non-crisis years. However, the evolution of mortality and immunization before or after such a crisis may be affected by the crisis itself, thus introducing an omitted variables bias into FD or FE estimates. As a data exercise, you are invited to check if the results of our case study are different when using the unbalanced panel for the 20 years of our analysis. (The results are the same, because there are very few missing data points.)

What can we do when we have unbalanced data and we worry that it's due to non-random missing data points?

The most widely used solution is to analyze a balanced panel subset of the data. This can be achieved in two ways: including only time periods that are observed for all cross-sectional units, or including only cross-sectional units with the same number of time periods observed.

The first choice, restricting the time periods, is an appropriate solution if the time periods we exclude wouldn't matter, either because they would be similar to the ones we included, or we are not interested in them, or, more realistically, we can accept that we can't estimate them (such as very long-run effects). In fact, this is what we did in our **Immunization against measles and saving children** case study. The data starts in 1980, but only 64 of the 192 countries had non-**missing values** for immunization and child mortality from 1980 onward. Instead, we considered only the 20 years starting with 1998, for which 186 of the 192 countries had non-missing values for immunization and child mortality.

The second choice, restricting the set of cross-sectional units, has similar consequences. By doing so, we acknowledge that we can generalize the results of the analysis to subjects that are represented by the data. At the very least, we should have a good idea what kinds of subjects a restricted set represents. A good way to achieve that is to select subjects based on some observable characteristics so we have a clearer idea of what they represent, such as excluding countries based on income level, firms based on size, or employees based on tenure. That clarifies what our balanced data represents, but it doesn't make it represent other kinds of subjects.

An alternative to using the balanced panel only is to work with the entire unbalanced dataset. That is the good solution when our panel data is unbalanced due to missing values at random. It may also make sense if the proportion of missing observations is large and we want all cross-sectional units represented.

As usual, there is rarely a single best solution, and the good solutions may vary from case to case. In any case, it's good practice to check if the conclusions of the analysis are robust across alternative solutions that make sense. And, most importantly, it's good practice to make conscious decisions, based on domain knowledge and knowing the data, and to document those decisions in a transparent way.

# **23.15 Main Takeaways**

Panel data methods help us get a step closer to causality.

- *•* Data with multiple time periods can help uncover short- and long-run effects and examine pretrends.
- *•* When interested in the effects on a single cross-sectional unit, we may analyze a single time series or pool several time series of similar units.
- *•* With panel data having multiple time periods, we should use an FD regression to uncover the development of the effect over time, and an FD or an FE regression to uncover the long-run effect.

# **PRACTICE QUESTIONS**

- **1.** Write down a time series regression in first differences and one lag of the causal variable, and interpret its coefficients.
- **2.** Write down a panel regression in first differences with a causal variable and its lag. Interpret all coefficients.

- **3.** What are clustered standard errors good for in a panel regression? When should we use them?
- **4.** What are lead terms in an FD regression, and what are they good for?
- **5.** How can you condition on an aggregate linear trend in an FD regression? How about an aggregate non linear trend?
- **6.** How can you condition on an aggregate trend in an FE regression? Does that take care of a nonlinear trend, too?
- **7.** What are time fixed effects in a panel regression? What kinds of problems do they solve, and what kinds of problems do they not solve?
- **8.** An FE regression to estimate the effect of an intervention using multi-period panel data gives different estimates when you include time dummies and when you don't. Which result would you prefer and why?
- **9.** You want to estimate the effect of a change in the exchange rate on inflation in a small open economy, using monthly time series data. Write down a regression that will allow you to estimate immediate and delayed effects as well. Define the coefficient of cumulative association and interpret it.
- **10.** You want to estimate the impact of whether a company offers flexible work hours on the proportion of employees it retains. You have panel data with many companies from several years; no firm had flexible work hours in the beginning. Write down an FD regression to estimate this effect and interpret its coefficients.
- **11.** In the same example, when does the coefficient on the causal variable estimate the effect, and what exactly can it estimate?
- **12.** Using cross-country yearly panel data, the year-on-year change of log CO<sup>2</sup> emission is regressed on the year-on-year change of log GDP. The slope coefficient is 0.6. What is the proper interpretation of this coefficient without further assumptions? When can you interpret it as an effect, and what is the interpretation then?
- **13.** You want to estimate the effect of a merger between mobile telephone providers on the price they charge. You have data from several countries for several years. Such a merger took place in some countries in some years. Your outcome variable is an average combined price of mobile services in each country in each year. Write down an FE panel regression that could estimate the effect and interpret the coefficient on the causal variable. When does this give a good estimate of the effect you are after?
- **14.** The goal is to learn how gasoline sales change at a gas station if they change their price relative to the price of local competitors. You have time series data on weekly quantity sold at all the gas stations, weekly price, and weekly price of the local competitors averaged. From the two price variables, you create a relative price: the price charged by the gas station divided by the price charged by local competitors. Write down a time series regression in log changes that can estimate the effect and interpret its coefficients. When can you interpret your slope estimate as an effect, and what is its interpretation then?
- **15.** You are interested in learning if higher income makes people spend more on computers. You have a panel dataset of individuals followed between 2005 and 2015; one observation is a person–year. For each person–year, you know the annual income and the annual spending on computers (laptops, software, services). The data is from a web survey, and it is an unbalanced panel. What regression would you use to uncover the effect you are after? Describe a problem that the unbalanced nature of the panel may cause and how you would handle it.

# **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Answer the same question as in our case study **Import demand and industrial production** (how the import demand of the USA affects industrial production in Thailand) using the same asia-industry dataset, but carry out a few robustness checks. Include season dummies, exclude five months after September 2008 with the largest drops, and include lead terms. Discuss your findings and compare them with the case study results. [\*]
- **2.** Repeat the exercise in our case study **Import demand and industrial production** for a different country using the World Bank's World Development Indicators database. You may choose a country in Central or South America, or a small European country, and total imports from Germany instead of the USA. Document all the key decisions you had to take. [\*\*]
- **3.** Use the same worldbank-immunization dataset to estimate the effect of immunization on child survival employing FD regressions with seven lags instead of the five lags we had in the case study. Estimate the FD regressions, present the results analogous to the ones in Tables 23.4 and 23.5, and discuss what you find. [\*]
- **4.** Use the same worldbank-immunization dataset to estimate the effect of immunization on child survival, employing FD regressions. Carry out two robustness checks. First, use all observations in an unbalanced panel. Second, drop the observations with extreme changes in the immunization rate. For each modified sample, re-estimate the FE and FD models, present results analogous to the ones in Tables 23.4 and 23.5, and discuss what you find. [\*]
- **5.** Use the airline-tickets-usa dataset that we used in the case study in Chapter 22, but, instead of aggregating the quarterly data to years and keeping two years only, keep the quarterly data, and keep all quarters. Define a binary treatment variable that is one for observations where the merged new airlines company operated, and zero otherwise (all markets would have zero value before the time of the merger). You can choose the time of the merger as the last quarter of 2015. Estimate an FE regression and interpret its coefficient. You may consider including quarter dummies, year dummies, and observable confounders, and you may or may not use weights (average before-merger passenger number is a good candidate for weight). Argue for your modeling choices and discuss your findings. Do you arrive at the same conclusion as we did in Chapter 22, Section 22.A3 [\*\*]

# **REFERENCES AND FURTHER READING**

There are several very good advanced textbooks and handbooks on the analysis of panel data. Of them, we recommend Baltagi (2013), Matyas & Sevestre (2008), and Wooldridge (2001).