# **22 Difference-in-Differences**

**How to carry out difference-in-differences analysis with panel data or pooled cross-sectional data, and when to interpret its results as the effect of an intervention**

### **Motivation**

You want to uncover the effect of flexible work hours on employee retention: whether by giving employees more freedom to choose their work hours makes them more likely to stay with their employer. You can use observational data on firms from two years, and some firms introduced flexible work hours between those two years. How can you use this data to estimate the effect you are after?

You work for a competition authority, and you are tasked with evaluating the effect of a merger between two companies that took place a few years ago on the prices their customers face. You have transaction-level data from a few years both before and after the merger took place. You can define several markets from this data, and you find that the two companies were present in some of those markets but weren't present in others. How can you use this data to estimate the effect of the merger on prices? In particular, could you use data aggregated to market level and compare prices before and after the merger? And, can you use the data to assess whether such a comparison leads to a good estimate of the average effect of the merger?

In the previous chapters we argued that it's very difficult to estimate the effect of *x* on *y* in observational data by conditioning on all endogenous sources of variation in *x*. It turns out that there is more hope for that when our observational data allows for within-subject comparison as well as between-subject comparison. The data we need for such comparisons is cross-section time series (xt) panel data. We start with xt data with two time periods, in which subjects are observed twice. We will consider what we can do when we have more observations per subject in the following chapters.

This chapter introduces difference-in-differences analysis, or diff-in-diffs for short, and its use in understanding the effect of an intervention. We explain how to use (xt) panel data covering two time periods to carry out diff-in-diffs by comparing average changes from before an intervention to after it, and how to implement this in a simple regression. We discuss the parallel trends assumption that's needed for the results to show average effects. Finally, we discuss some generalizations of the method to include observed confounder variables, to estimate the effect of a quantitative causal variable, or to use pooled cross-sectional data instead of an xt panel, with different subjects before and after the intervention.

The case study in this chapter, **How does a merger between airlines affect prices?**, examines the effect of a merger between two major US airlines on the prices paid by customers. It uses the airline-tickets-usa dataset. This case study illustrates the use of basic diff-in-diffs analysis and its various generalizations. It also shows how we can use a big and complex dataset and transform it into a simple data table, to which we can apply the methods we learned.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* identify situations in which difference-in-differences analysis may be applied to uncover the average effect of an intervention;
- *•* carry out difference-in-differences analysis using panel data within the framework of linear regression and interpret its results;
- *•* understand when difference-in-differences analysis can give a good estimate of an effect, and what kind of evidence can help assess whether those conditions hold;
- *•* carry out difference-in-differences analysis using pooled cross-sections, interpret its results, and understand the potential role of selection.

### **22.1 Conditioning on Pre-intervention Outcomes**

In Chapter 19, we discussed how we should think about the challenges of uncovering the effect of an intervention using observational data, and what methods we may apply. In Chapter 21, we discussed what to do with observational cross-sectional data. Here we move on to discuss differencein-differences analysis, or diff-in-diffs for short, which requires cross-section time series (xt) panel data: repeated observations on many subjects. This is still observational data, but it has something that typical cross-sectional data doesn't have: the outcome variable is observed not only after the intervention but also before it.

We will define the method in the next section. Here we discuss why observing the outcome variable before the intervention helps uncover the effect and, thus, why diff-in-diffs has a better chance at uncovering effects than methods that use cross-sectional data with outcomes observed only after the intervention. In doing so, we briefly review the argument for conditioning on confounders.

Let's focus on the simple case with binary treatment, and let's use the language of potential outcomes. Some subjects are treated (*x* = 1), others are untreated (*x* = 0), and we want to uncover the effect of the treatment (the intervention) on outcome *y*. Before the intervention, all subjects were untreated. Some became treated after the intervention, others didn't.

The challenge with observational data is that the treated and untreated groups tend to be different in terms of their potential outcomes (see Chapters 19 and 21). And that's a problem, because the only way to estimate an effect is by comparing the observed outcomes of treated subjects to the observed outcomes of untreated subjects. And, with observational data, the outcomes of the untreated subjects don't usually tell us what the outcomes of the treated would have been had they not been treated (their potential untreated outcomes). Similarly, the observed outcomes of the treated subjects don't usually tell us what the outcomes of the untreated would have been had they been treated (their potential treated outcomes).

The reason is endogenous sources of variation in *x*. The variables behind such endogenous variation are the confounders. In principle, we could ensure that all variation in *x* is exogenous if we conditioned on all confounders. But conditioning on all confounders is rarely possible in real life because typical data doesn't include all confounders. Instead, real-life data has observed variables that are imperfect measures of only some of the confounders. However, if we found a variable that captured a lot of the endogenous variation, we could get close to estimating the effect we are after.

The pre-intervention observation of the outcome variable may be such a variable. The **preintervention outcome** is the untreated outcome at the time before the intervention. If we condition on the pre-intervention outcome, it amounts to comparing subjects that are similar in their potential untreated outcomes, at least as measured before the intervention. Of course, that's not the same thing as conditioning on their potential untreated outcomes after the intervention, which we would like to do. But it can be a good approximation if subjects that are similar in their pre-intervention outcomes are similar in their potential untreated outcomes after the intervention, too. And that could get us half of what we would want to condition on: potential untreated outcomes after the intervention. The other half would be conditioning on potential treated outcomes after the intervention, and we'll return to this later.

Let's discuss an example to show why this approach is needed, and how it can help. For example, we may want to uncover whether firms can retain more employees by giving them more freedom to choose their work hours. The subjects are firms, the outcome is a measure of employee retention, say, whether employees stay with the firm for two years or more after they are hired. Suppose that we have observational data that includes firms that introduced flexible work hours recently as well as firms that didn't. Simply comparing the retention rate of the two kinds of firms would give a biased estimate of the effect, because the firms that introduced flexible work hours are likely different from the firms that didn't. For example, it may be the case that firms that have to compete more for their employees are more likely to introduce flexible work hours. But such firms likely have a lower employee retention rate than other firms. This self-selection induces a negative omitted variables bias: firms that introduce flexible work hours would have lower retention rates because of self-selection, making a true positive effect look smaller or even negative.

Now suppose that we have a variable on retention rates from an earlier year, too, before the firms in the data introduced flexible work hours. That is a pre-intervention outcome. Conditioning on it would go a long way in solving the self-selection problem. Such a conditioning would amount to comparing firms with similar initial retention rates, removing the differences between firms in terms of their difficulty of retaining their employees – at least to the extent that initial retention rates capture such differences. Then, if we see that firms that introduced flexible hours achieved higher retention rates than firms that didn't introduce flexible work hours but were similar in initial retention rates, we could be more confident that this shows the effect of the intervention than comparing all firms regardless of their initial retention rates.

Data that include pre-intervention outcomes allow us to condition on them and thus get better effect estimates. One way to do this is to include the pre-intervention outcome variable as a righthand-side variable of a regression or as a variable used for matching. However, a simpler and more intuitive way to use it is to examine the change in the outcome, from before the intervention to after the intervention.

In the following sections of this chapter we'll discuss how we can estimate an effect by examining the change in the outcome variable and when this leads to a good estimate of the effect. We'll start with a formal definition of difference-in-differences analysis.

# **22.2 Basic Difference-in-Differences Analysis: Comparing Average Changes**

**Difference-in-differences analysis**, often abbreviated as **diff-in-diffs**, is perhaps the most widely used method to evaluate the effects of business and policy interventions with observational data. In this section we introduce the simplest version, basic diff-in-diffs analysis, with the aim of uncovering the effect of a binary causal variable *x* = 0 *or* 1 on outcome variable *y*.

Basic diff-in-diffs is a simple method to uncover the effect of an intervention. It amounts to comparing the average change in *y* among treated subjects and the average change in *y* among untreated subjects, from before the intervention to after the intervention. For basic diff-in-diffs, all subjects need to be observed twice, once before the intervention and once after the intervention. These values are called before values, or baseline values, and after values, or endline values. Basic diff-in-diffs analysis needs cross-section time series (xt) panel data with two time periods for each subject, which is a balanced two-period panel (we discussed these concepts in Chapter 1, Section 1.2).

Let's return to our example of uncovering the effect of flexible work hours on employee retention. To carry out diff-in-diffs analysis, we would need data on many firms, some of which introduced flexible work hours, while others didn't: these would be the treated and untreated subjects. For each firm, we would need an observation on the retention rate both before and after the year the treated firms introduced flexible work hours.

With the usual ∆ notation, the change in outcome *y* for subject *i* is

$$\Delta y_i = y_{i,after} - y_{i,before} \quad (22.1)$$

Let's denote the **diff-in-diffs estimator** of the effect of *<sup>x</sup>* on *<sup>y</sup>* as *<sup>β</sup> diff−in−diffs*. It is the difference of average changes between treated and untreated subjects. Its value estimated from data is ˆ*β* diff-indiffs. Denoting the average change among the treated subjects as ∆*ytreated* and the average change among the untreated subjects as ∆*yuntreated* in the data, the diff-in-diffs is

$$\hat{B}_{diff-in-diffs} = \Delta \bar{y}_{treated} - \Delta \bar{y}_{untreated} \quad (22.2)$$

Table 22.1 shows how these things are related: it shows the four averages, their differences, and the difference of their differences. For the change we use the delta notation. The difference-in-differences is in the lower right corner of the table.

**Table 22.1** The difference-in-differences setup

| Table 22.1 The difference-in-differences setup |                      |                                               |
|------------------------------------------------|----------------------|-----------------------------------------------|
| Untreated                                      | Treated              | Diff: Treated–Untreated                       |
| Before ¯ y untreated , before                  | ¯ y treated , before | ¯ y treated , before − ¯ y untreated , before |
| After ¯ y untreated , after                    | ¯ y treated , after  | ¯ y treated , after − ¯ y untreated , after   |
| Diff: After – Before ∆ ¯ y untreated           | ∆ ¯ y treated        | ∆ ¯ y treated − ∆ ¯ y untreated               |

We usually calculate this difference by running a regression with ∆*y* as the dependent variable and *treated* as the explanatory binary variable:

$$\Delta y^E = \alpha + \beta_{treated} \quad (22.3)$$

In this diff-in-diffs regression, the estimated *α*ˆ is the average change in *y* among untreated subjects in the data. In Table 22.1, this is ∆ *yuntreated*, in the bottom left cell.

The diff-in-diffs estimate of the effect of the intervention is ˆ*β*: it is the difference between the average change in *y* among treated subjects (*treated* = 1) and untreated subjects (*treated* = 0) in the data. Thus, it is the exact same thing as the diff-in-diffs estimate <sup>ˆ</sup>*β* <sup>=</sup> <sup>ˆ</sup>*β diff*-*in*-*diffs*. In Table 22.1, this is the bottom right cell.

But what kind of an effect can diff-in-diffs uncover? Before the intervention, all subjects were untreated. Some became treated after the intervention; others didn't. We compare the change in their outcome to the change among subjects that remained untreated. What this comparison reveals depends on how the outcomes would have changed, on average, if things turned out differently.

Diff-in-diffs gives a good estimate of the average treatment effect on the treated (ATET) if the average change among untreated subjects is a good counterfactual to the average change among treated subjects. That happens if the outcome of the treated subjects would have changed, on average, in the same way as it changed among the untreated subjects, had the intervention not taken place.

In addition, diff-in-diffs gives a good estimate of the overall average treatment effect (ATE) under two conditions. First, the previously described condition for the ATET is satisfied. Second, if the average change among treated subjects is a good counterfactual to the average change among untreated subjects. This second condition is met if the outcome of the untreated subjects would have changed, on average, the same way as the outcome would have changed for the treated subjects, had they, too, been treated.

It turns out that, most of the time, diff-in-diffs analysis focuses on estimating ATET. For that, it is the first condition that is required: changes among the untreated should be a good counterfactual to changes among the treated. Figure 22.1 shows this idea. It has two lines to show how average outcomes change: one for untreated subjects and one for treated subjects. The graph shows a third line, too, which is dashed here. One way to look at this third, dashed line is that it's simply a shifted version of the untreated line, so we can see the difference between the change among the treated and untreated. The other way to look at this line is that it is an assumption about the counterfactual change for the treated subjects: how their outcomes would have changed, on average, had they not been treated.

The figure also shows how the changes are related to the coefficients of the regression. *α* is the average change among untreated subjects; *α* + *β* is the average change among treated subjects; *β* is the difference between the two.

![](_page_4_Figure_7.jpeg)

**Figure 22.1** Difference-in-differences: illustration of average outcomes and their changes

It is good practice to estimate diff-in-diffs by a regression. One advantage is that it produces standard error estimates. As usual, we should get the software to estimate robust standard errors, which are fine whether there is heteroskedasticity or homoskedasticity. Another advantage, which we'll discuss later, is that it allows for including other right-hand-side variables to condition on confounders. But perhaps the greatest advantage is that this regression formula is also the starting point for generalized versions of diff-in-diffs. In this and the subsequent chapter, we'll discuss many such generalizations that use quantitative causal variables and/or more time periods.

Finally, a note on weights. Basic diff-in-diffs compares averages. In some cases we need weighted averages instead of simple ones. A typical case for the need to use weighted averages is when the subjects in the data are more aggregated than the subjects for which we would like to learn the effects. We may have firm-level data to estimate an effect on employees; or we may have countrylevel data to estimate an effect on people. As we said, it's best to estimate diff-in-diffs via regression. If needed, we can use weights in the regression, as we discussed in Chapter 8, Section 8.13.

For example, we may want to use weights when we want to uncover the effect of introducing flexible work hours on employee retention. The diff-in-diffs estimator of the effect would compare the average change in the fraction of retention rates between the treated firms and the untreated firms. This is firm-level data, yet our question is at the level of employees. Thus, if we want a diffin-diffs estimate of the effect on employees, we would estimate a regression that uses the number of employees as weights. These weights make firms with more employees more important when calculating average changes.

#### **Review Box 22.1 Basic difference-in-differences analysis**

- *•* Basic difference-in-differences analysis estimates the average effect of an intervention on outcome *y*:
  - *◦* by comparing the average change in *<sup>y</sup>*;
  - *◦* from a time period before the intervention to a time period after the intervention;
  - *◦* between subjects that are affected by the intervention and subjects that are not affected.
- *•* The data needs to have observations of the outcome for each subject from both time periods.

In formulae:

$$\hat{\beta}_{diff-in-diffs} = (\bar{y}_{treated, after} - \bar{y}_{treated, before}) - (\bar{y}_{untreated, after} - \bar{y}_{untreated, before})$$

In a regression:

$$\Delta y^E = \alpha + \beta_{treated}$$

# **22.A1 CASE STUDY – How Does a Merger between Airlines Affect Prices?**

#### *Question, data, and basic diff-in-diffs analysis*

The question of this case study is the effect of the merger of two firms on the markets they serve. Mergers of two firms can have various effects on the performance of the firms and the welfare of their customers. When firms merge, the new firm may become more efficient and produce the same products or services at lower costs or higher quality. That can increase the incomes of their shareholders and benefit their customers at the same time, to the extent that the efficiency gains are passed on to customers.

However, mergers can have negative effects on their customers, too. When two firms in the same market merge, the new firm has increased market power. With higher market power, this new firm thus may charge higher prices without losing as many customers as before. That would harm customers, because they would have to pay more for the same product or service. Market power, and thus mergers, may decrease the quality of service, too. In this case study we focus on the effect on prices.

In fact, competition authorities examine the expected effects of such mergers before they take place and allow them only if they conclude that such harmful effects are unlikely. Such examinations are called ex-ante merger analysis. The particular merger we examine was allowed to take place. Our question is what actually happened after the merger took place. Such an analysis is called ex-post merger analysis. Ex-post merger analyses are important because they are the only way we can actually learn about an effect: we can uncover what tends to happen only by analyzing the effects of mergers that actually took place. Information learned this way is helpful for future ex-ante merger analyses and thus decisions on future mergers.

American Airlines, one of the biggest passenger airline carriers in the United States, filed for bankruptcy in November 2011. US Airways, a competitor, announced its intent to take over American Airlines in 2012. After years of legal and regulatory deliberations, the merger was allowed in April 2015. The reservation systems of American and US Airways were merged in the second half of 2015. The question of the case study is the effect of this merger on airline prices.

Our data comes from a very large database maintained by the US Department of Transportation (DB1B data). It is a 10 percent sample of all tickets sold on the US market taken in each quarter, starting with 2010. The unit of observation in the data is an airline ticket. For confidentiality reasons, the date of each flight is unknown in the data – only the quarter is known. The variables include the airports visited including the origin and all subsequent airports, ticket price, number of passengers and airline.

The data we use is another example of Big Data. It comes from automatic ticketing system, it is complicated in nature, and it is very large. For a single quarter, the raw data on tickets has about 3–3.5 million observations. The total data used for the case study has the size of around 15 GB. Before discussing the difference-in-differences setup we define markets and make some sample design choices.

Defining the market in this setup is not straightforward. Consider two ways to fly from New York JFK to Los Angeles LAX: one nonstop, one with one stop in Chicago ORD (O'Hare). If the passenger's only goal is to get to Los Angeles, these two routes are close substitutes and can be considered in the same market. If, however, the passenger's goal is to visit their aunt in Chicago first and get to Los Angeles afterwards, the two routes are not substitutes and should not be considered in the same market. The data doesn't have any information that may help tell the two kinds of customers apart: it lumps all JFK–Chicago ORD–LAX tickets together, whether the arrival and departure in Chicago is on the same day or not. For this case study, we made the decision that the first kind of passenger is more frequent and thus considered routes with the same origin and the same final destination as one market.

Another question is one-way tickets versus return tickets. One-way tickets in the data have different first and last airports of their route. Return tickets have the same origin airport and last airport. More than one third of the tickets are return tickets. For return tickets, the final destination is not always straightforward to obtain. For this case study we made the decision to consider return tickets where the final destination is reasonably clear and drop the other return tickets.

In particular, we defined markets the following way. For one-way tickets we considered a market defined by the origin and the final destination, which is the last airport here. For return tickets, we selected routes with a clear middle airport only: routes with an odd number of airports. We dropped all other return routes. This affected many routes but less than 10 percent of the passengers. Two thirds of the routes we kept were symmetric and are almost surely return routes with the center as the destination. Asymmetric routes have different airports between the origin and the designated destination and may have a different destination in fact, but this is the less likely case and thus we decided to keep them. When interpreting the results of our analysis, we'll return to the question of market definition and whether and how that may affect the results.

In short, therefore, markets are defined by their origin airport and their destination airport, and whether they are one-way or return routes. An example for a market is origin New York JFK, destination Los Angeles LAX, one-way. This includes all non-stop flights as well as flights that stop once or twice in-between. The JFK–LAX–JFK return route is a different market, and this, too includes flights that are non-stop between JFK and LAX as well as those with one or two stops in-between.

For 2011, there are 460 public airports in the USA that are included in the data. That means <sup>460</sup> *×* 459 = 211 140 theoretical possibilities for markets, both one-way and return. Of these 422 280 possibilities, there are passengers flying in 141 712 actual markets in our data in any year.

In our data (a 10 percent representative sample of all domestic flights and their passengers), we see that most of these markets have very few passengers and a few markets have many passengers: in 2011, the median number of passengers was 7 and the mean was 170. The JFK–LAX one-way market had 31 thousand passengers in 2011, the JFK–LAX–JFK market had 38 thousand. Thus, the distribution of passengers across markets is extremely skewed.

Both small and large markets are important for the welfare of customers, but airline competition may play out very differently in them. Thus, besides its overall effect, we examined the effect of the merger in small and large markets separately. We defined small markets as those with less than 5000 passengers in a year in the data (that's about 140 passengers per day in the total represented by our data). The median number of passengers is 7 in small markets and 8000 in large markets; the means are 100 and 10 000, respectively. More than 99% of the markets are small according to this definition, with around 60% of the passengers.

Having defined our data table for the analysis, we can now introduce the difference-indifferences setup. For the difference-in-differences analysis we defined the "before" time period as year 2011 and the "after" time period as year 2016 (recall that the merger was announced in 2012 and completed in 2015).

This resulted in an unbalanced panel. There are around 140 000 markets in both 2011 and 2016; of these, 113 000 are in both years and the remaining less than 30 000 are only in one of the years. Not surprisingly, the markets that are in only one of the years are a lot smaller, with 10 passengers on average compared to 240 in the other markets. In fact, these one-year-only markets have around 1% of the passengers in a given year.

To carry out basic diff-in-diffs analysis we need a balanced panel. While our panel data is unbalanced, we can make it balanced by dropping markets that are not in the 2011 and 2016 data. This balanced panel includes almost all passengers, and covers 113 thousand (112 632) markets.

We defined a market as treated if both American Airlines and US Airways were present in it in the baseline time period, in year 2011. It is these markets where a merger would increase the market power of the new firm. In contrast, we defined untreated markets as those that had neither American nor US Airways present in the before time period. Whether a market is treated or untreated is determined by their baseline features here.

This definition of treated and untreated markets left some markets neither treated nor untreated: those with only American or only US Airways present in 2011. For the main analysis we dropped these from the data. It is possible that the merger affected these markets as well. In a data exercise you'll be invited to examine if including these markets among the treated ones leads to different conclusions.

Of the 113 thousand markets in our balanced panel data, 12 thousand are treated (14 million passengers per year in the data), 72 thousand are untreated (4 million passengers), and 29 thousand are neither treated nor untreated (6 million passengers). Evidently, the treated markets are larger, on average, than the untreated markets (1200 passengers versus 50 passengers on average). We shall return to this issue in the subsequent sections of this chapter.

The outcome variable is the average price of an airline ticket on a market. Its distribution is somewhat skewed, having a long right tail with large values but similar median and mean. We took its natural log, mostly for substantial reasons, to measure price differences in relative terms. For some markets, the data shows zero average price, which are likely errors. These markets are very small, with 1.1 passengers on average, and we dropped them from the data, resulting in N = 112 623 markets.

To uncover the effect of the merger on prices by basic diff-in-diffs, we estimated a regression. The left-hand-side variable was the change in log prices; the right-hand-side variable was a binary indicator for whether both AA and US were present on the market before the merger, and we used the number of passengers as weights. We estimated the effect for all markets and then separately for small markets (less than 5000 passengers in 2011) and large markets. The formula for the regression is below; the results are in Table 22.2:

$$(\Delta \ln p)^E = \alpha + \beta AAUS_{before} \quad (22.4)$$

The estimated intercept in column (1) shows that prices increased by 16%, on average, in untreated markets between 2011 and 2016. The 95% confidence interval is [14%, 18%]. When looking across small markets (column 2) and large markets (column 3) we see that prices increased a lot more in large markets, by 24% compared to the 14% increase in small markets. Note that prices are not adjusted for inflation here so some of the price increase is sort of natural. Still, prices increased by a lot more on large markets.

However, compared to untreated markets, prices on treated markets increased by 18% less, on average (column 1); 95% CI [*−*20%, *−*16%]. This means that on treated markets, prices actually dropped a little (*−*2%).

| <b>Table 22.2</b> Basic difference-in-differences estimate of the effect of the AA–US merger on log prices |                            |                              |                              |
|------------------------------------------------------------------------------------------------------------|----------------------------|------------------------------|------------------------------|
| <b>Variables</b>                                                                                           | <b>(1)<br/>All markets</b> | <b>(2)<br/>Small markets</b> | <b>(3)<br/>Large markets</b> |
| <i>AAUS<sub>before</sub></i>                                                                               | −0.18**<br>(0.01)          | −0.16**<br>(0.01)            | −0.26**<br>(0.03)            |
| Constant                                                                                                   | 0.16**<br>(0.01)           | 0.14**<br>(0.01)             | 0.24**<br>(0.02)             |
| Observations                                                                                               | 112 632                    | 111 745                      | 887                          |
| R-squared                                                                                                  | 0.05                       | 0.04                         | 0.09                         |

**Note:** Dependent variable: change in ln average market price. Observations: markets in the United States (origin–final destination airport pairs separately for one-way and return routes). Before period: 2011. After period: 2016. *AAUSbefore*: binary variable for both AA and US on market in 2011. Weighted by the number of passengers at baseline. Robust standard error estimates in parentheses. \*\* *p <*0.01, \* *p <*0.05.

**Source:** airline-tickets-usa dataset.

Note that we could get the same estimates from a diff-in-diffs table with the average outcome values for treated and untreated markets before and after, similar to Table 22.1 above. We show that in Table 22.3 for all markets.

| Table 22.3 Difference-in-differences | table for (1) Untreated | the effect of AA–US (2) Treated | merger on log prices (3) Difference: Treated − Untreated |
|--------------------------------------|-------------------------|---------------------------------|----------------------------------------------------------|
| Before                               | 4.92                    | 4.96                            | + 0.04                                                   |
| After                                | 5.08                    | 4.94                            | − 0.14                                                   |
| Difference: After – Before           | +0.16                   | − 0.02                          | − 0.18                                                   |

**Note:** See notes to Table 22.2. Average log price, weighted by the number of passengers at baseline.

**Source:** airline-tickets-usa dataset. N=112 632 markets.

The average values in the table don't mean much as they are averages of log prices, but their differences show relative differences. The bottom left number shows the average change on untreated markets: this is equal to the regression intercept. And the bottom right number is the diff-in-diffs estimate of the effect: it's equal to the regression coefficient on the treated variable.

So we found diff-in-diffs estimates for the effect of the merger on average price to be *−*18% across all markets, *−*16% on small markets, and *−*26% on large markets.

But are these good estimates of the effect of the merger? We'll address this question in the next section.

# **22.3 The Parallel Trends Assumption**

Diff-in-diffs gives a good estimate of the average treatment effect on the treated subjects (ATET) under one assumption: without the treatment, the outcome in the treatment group would have changed in the same way as it did in the non-treatment group. This is called the **parallel trends assumption**. The "trends" here mean the average change in the potential outcomes in the two groups.

The parallel trends assumption says that without the intervention, these changes would be the same: the trends would be parallel. This is the assumption on our Figure 22.1 above: the dashed green line is parallel to the blue line. If the assumption holds and we nevertheless see a difference in the average change in actual outcomes between treated and untreated, that difference must be caused by the intervention.

The parallel trends assumption is about how potential untreated outcomes would change: the change in average potential untreated outcomes is assumed to be the same in the treated group and the untreated group. The first potential outcome change is counterfactual; the second one is observed.

In principle, we could add one more parallel trends assumption: that potential treated outcomes would have changed the same, on average, among untreated subjects, as they did among treated subjects. With the two assumptions together, diff-in-diffs would give a good estimate of the average treatment effect (ATE). We usually don't make this second assumption, for two reasons. First, ATET is often the more interesting thing to estimate: what the effect was on those that experienced the intervention (the introduction of flexible working hours among firms that did introduce them; the effect of a merger on markets in which the merger took place). Second, as we'll see, sometimes we have data to examine how the outcome changed in earlier periods, which can help assess the first assumption (how potential untreated outcomes change), but not the second one.

Note that the parallel trends assumption is analogous to the random assignment, yet it is not the same. Random assignment amounts to assuming that the average of potential untreated outcomes is the same in the treated group and the untreated group. Random assignment is an assumption about levels. The parallel trends assumption is about changes. In fact, we can think of the parallel trends assumption as random assignment of changes in potential outcomes. The parallel trends assumption is less strict: it allows for level differences in average potential outcomes, as long as the changes are the same.

The parallel trends assumption is an assumption that is impossible to verify or falsify by analyzing our data because it is based on comparing actual and counterfactual outcomes. We can't know how outcomes would have changed on average in the treated group without the intervention. That's a counterfactual outcome.

At the same time, we can look for indirect evidence in our data to support or contradict the parallel trends assumption. The most widely examined indirect evidence is whether **pre-intervention trends**, or briefly **pre-trends**, in average outcomes are similar across treated and untreated subjects. In practice that means examining whether the time series lines, or curves, of average outcomes before the intervention are parallel between treated and untreated subjects. Such an examination is possible with data from more time periods than used for the diff-in-diffs analysis: instead of a single baseline time period, we need observed outcomes from more time periods prior to the intervention to examine its time series.

### **Review Box 22.2 The parallel trends assumption**

- *•* The parallel trends assumption: without the intervention, outcomes would have changed the same way, on average, in the treatment group and the non-treatment group.
- *•* If the assumption is true, diff-in-diffs gives a good estimate of ATET.

- *•* If, in addition, the average of outcomes in the non-treatment group would have changed the same way, had they been treated, as it changed in the treatment group, diff-in-diffs gives a good estimate of ATE, too.
- *•* The parallel trends assumption cannot be verified or falsified directly.
- *•* We can get indirect evidence on parallel trends by examining pre-intervention trends.

# **22.A2 CASE STUDY – How Does a Merger between Airlines Affect Prices?**

### *Pre-intervention trends*

In our case study, the parallel trends assumption posits that, without the merger, on average, the market prices would have changed on treated markets (both AA and US present before the merger) the same way they changed on untreated markets (neither AA nor US present before the merger).

This is an assumption that is impossible to assess directly, but examining pre-intervention trends could provide valuable information. We used the original year-quarter-level data and calculated average price for the treated and untreated markets in each quarter.

Ideally, we would have a long time series prior to the merger. Recall that the date of the intervention is ambiguous: the merger was announced in early 2012 but it took place in mid-2015. Unfortunately, our data starts in 2010 Q2. That gives only a few quarters before the announcement of the merger. It gives a few more until the merger took place in practice. Figure 22.2 shows the two time series of the log of average prices. We drew vertical lines for the two dates of interest: 2012 Q1 when the merger was announced and 2015 Q3 when the merger took place in practice.

The average price was lower in treated markets through the entire time period, but that's fine with diff-in-diffs. Both of the two lines increase before 2015, with some ups and downs that are similar, and some that are different. The treated average appears to have increased a little less. Then, right around the time the merger was finalized, the average prices started to decline considerably in both treated and untreated markets, but more so in treated markets.

Are pre-intervention trends parallel, then? Not exactly. And, by and large, untreated prices increased less until 2015 than treated prices. At the same time the two lines are a lot more similar before 2015 than after. Thus, although the evidence is not very strong, we may conclude that the trends before the intervention were not very different, and, especially, not as different as when they started to diverge after the treatment.

To gain more evidence, we have examined pre-intervention trends separately for small and large markets, too. Figures 22.3a and 22.3b show the results.

The pre-intervention lines for small markets have a similar shape to all markets, with larger differences between treated and untreated markets and larger increases and decreases (the scales of the *y* axes are different). Average prices tend to move together before 2015, with

![](_page_12_Figure_2.jpeg)

**Figure 22.2** Pre-intervention trends in log price

**Note:** Airline markets in the United States (origin–final destination airport-pairs separately for one-way and return routes). Treated: both AA and US in market in 2011; untreated: neither in market. Weighted averages by the number of passengers.

**Source:** airline-tickets-usa dataset. N=112 632 markets.

slightly less increase in treated markets. But those differences are nothing compared to the differences in the decline in prices after 2015.

The figure for large markets is very different. Prices tend to be higher in treated markets, and the lines are flatter. We see some differences in trends on large markets. Prices increased before 2015, but more so in untreated markets. Then, starting from the beginning of 2015, prices in treated large markets started to decrease while prices in untreated large markets remained flat. Here, too, prices in treated markets already tended to decrease relative to untreated markets (they increased less) before the merger was completed. But, again, the additional decrease in prices in treated markets after the merger was larger.

What can we conclude from this analysis about parallel trends? The evidence shows that preintervention trends in average log prices were somewhat different between treated and untreated markets. However, those pre-treatment differences were smaller than the differences after the merger took place in 2015. Thus, the evidence doesn't exactly support the parallel trends assumption. But it suggests that our estimates are informative about ATE: the effect of how the merger affected prices in markets where both airlines were present. Perhaps the effect wasn't as negative as we estimated, as prices in treated markets decreased somewhat relative to untreated markets even before the merger. But those different pre-trends can't explain all the negative effect estimates.

![](_page_13_Figure_2.jpeg)

**Figure 22.3** Pre-intervention trends in log price: small versus large markets

**Note:** Airline markets in the United States (origin–final destination airport-pairs separately for one-way and return routes). Treated: both AA and US in market in 2011; untreated: neither in market. Weighted averages by the number of passengers. **Source:** airline-tickets-usa dataset. N=112 632 markets.

# **22.4 Conditioning on Additional Confounders in Diff-in-Diffs Regressions**

If the parallel trends assumption is not true, we have a problem. It's the usual problem of endogeneity: treatment is endogenous, so the untreated subjects do not show what would have happened to the treated subjects without the intervention. In the context of diff-in-diffs, endogeneity means correlation with the change of potential outcomes: treated and untreated subjects are different in how potential outcomes would change among them, on average.

The usual indirect strategy to mitigate the problem is conditioning on potential confounders. As we discussed in Chapter 21, first we should think about the potential sources of variation in the treatment variable, and whether those sources are exogenous or endogenous. In the context of diff-in-diffs analysis, that means thinking about whether they are related to how potential outcomes change. After establishing endogenous sources, we should find variables in the data that can measure them.

Conditioning on confounders in a diff-in-diffs regression is straightforward, except for one additional issue. The fact that we observe observations both before and after the intervention introduces new opportunities for such conditioning, but it also raises some specific questions.

With outcome *y*, binary variable *treatment*, and observed potential confounder variables *z*1*, z*2*, . . .* in the data, the general form of the diff-in-diffs regression with additional right-hand-side variables is

$$\Delta y^E = \alpha + \beta \text{ treatment} + \gamma_1 z_1 + \gamma_2 z_2 + \cdots; \quad (22.5)$$

*β* can be interpreted as the difference in expected change in *y* between treated and untreated subjects with the same values for the *z* variables. As usual, if those *z* variables include all potential confounders and measure them perfectly, and there is no reverse causality, *β* is a good estimator for the average treatment effect. In the diff-in-diffs framework, those conditions ensure that the parallel trends assumption holds, conditional on the *z* variables. More realistically, these *z* variables capture some, but not all, of the endogenous variation in *treatment*. Then we are in the usual situation of observational analysis: we need to think about the remaining bias, and, if possible, sign it and address its magnitude (see Chapter 21, Section 21.3).

The additional issue here is timing: we have observations from both before and after the intervention. Thus, these *z* variables may be measured before the intervention (baseline values), after the intervention (endline values), or they may actually measure the change between baseline and endline. Some variables don't change during the time of the intervention. But other variables do change. For observed confounder variables that change during the intervention, should we include their baseline value, their change, or their endline value?

To answer this question, we need to think about which version of the variable is more likely to be a confounder and which version may be a bad conditioning variable (see Chapter 21, Section 21.2). In particular, endline values may be bad conditioning variables if they are parts of the effect (mechanism variable) or are caused by the treatment and the outcome at the same time (common consequence variable). Baseline values are safe from this point of view because their value is determined before the treatment. Changes may be affected by the treatment, too, but sometimes it is the change in a variable that is the confounder, not its baseline level. So changes may be confounders to include, or they may be bad conditioning variables – if we are unlucky, they are both.

To summarize, we should condition on either the baseline value or the change in a potential confounder variable, depending how it affects the treatment, but we should not condition on its endline value.

Think of our example of the effect of flexible work hours on the retention of employees. We have data on many companies for two years, none of them allowing for flexible work hours at baseline and some of them introducing flexible work hours between the two years (these are the treated companies). The outcome is the retention rate of employees at the company. The parallel trends assumption is about whether the retention rate would have changed in the same way among the treated companies, had they not introduced flexible work hours, as it changed among the untreated companies. In other words, what we are interested in is whether variation in treatment is exogenous: whether companies that introduced flexible work hours were similar to companies that didn't introduce flexible hours in regard to how the retention rate would have changed.

Variables that are endogenous sources of variation would include common cause confounders: things that affect changes in the retention rate and make companies introduce flexible work hours. An example for baseline variables that are endogenous sources is the retention rate itself. Companies that have experienced low retention rates may be more likely to introduce flexible work hours and/or other measures to retain their employees. Yet, at the same time, companies with low retention rates may be more likely to experience an increase in their retention rates simply because of mean reversion. Mean reversion is the phenomenon that, in a random sequence of values of a variable, larger-thanusual values tend to be followed by less large values that are closer to the mean (see Chapter 7, Section 7.11). This also implies that we can expect an increase after a small value and a decrease after a large value. To avoid this, we should include the baseline value of the retention rate in the right-hand side of the diff-in-diffs regression.

An example for an endogenous source that is a change between the two years is other policies that companies implemented between the two years to retain their employees. These may include increasing salaries, increasing paid leave, or introducing free coffee or fruit at the workplace. If companies that introduce flexible work hours are more likely to introduce these changes as well, they are endogenous sources of variation in treatment.

In contrast, for an example of a change variable that is a bad conditioning variable in this example, consider employee satisfaction. The satisfaction of employees is a mechanism toward their retention: more satisfied employees are more likely to stay. Thus, we shouldn't condition on the change in employee satisfaction, even if we had a measure for it.

### **Review Box 22.3 Conditioning on potentially endogenous sources of variation in a diffin-diffs regression**

- *•* In a diff-in-diffs regression using panel data with two time periods, we should condition on the baseline values of potential confounders or their change, depending on our assumptions about how the confounders affect, or are related to, the treatment variable.
- *•* Conditioning on the baseline value:

$$\Delta y^E = \alpha + \beta treated + \gamma z_{baseline}$$

- *•* Conditioning on the change:

$$\Delta y^E = \alpha + \beta treated + \gamma \Delta z$$

# **22.A3 CASE STUDY – How Does a Merger between Airlines Affect Prices?**

#### *Conditioning on potentially endogenous sources of variation*

What are the sources of variation in the causal variable? In other words, why were both AA and US present in some markets before the intervention and why weren't they present in other markets? This is a question about baseline features of markets, so we should worry about confounders at the baseline.

The size of the market is one potential source of variation, and there are many small markets and fewer large markets. Both airlines are more likely to be present in larger markets; that's indeed the case in our data. At the same time, larger markets may be more expensive if demand is higher there because the origin or destination city is larger or richer. Thus market size is a likely confounder.

The competition structure of the market is also a likely confounder. Our two airlines are more likely to be present in markets that are more competitive, almost by definition, as a market tends to be more competitive the more airlines share it. At the same time more competitive markets tend to have lower prices, and they may experience smaller price increases or larger price decreases. Thus not conditioning on how competitive the market is makes our effect estimates biased in the negative direction.

Finally, various features of the routes are potential sources of variation in the treatment variable, and many of them may be endogenous. The origin or destination airport of some markets may have been hubs for American or US Airways in 2011. Many features make a city a hub: they tend to be large airports in large cities and are spread across the country following some planning in the past. Some of those features are likely irrelevant today; others are likely more relevant.

Another feature of routes is the number of stops. It's a potential source of variation in the treatment variable: larger airlines, such as American, are more likely to service routes with more stops than smaller airlines, because they are more likely to have flights connecting such stops. But the number of stops may affect prices, too, in two opposite directions. First, with the same final destination, flights with more stops should be cheaper, because they are less convenient for passengers. At the same time, more stops may mean longer flights, and those are usually more expensive. Thus this is a potential confounder, but the direction in which it may affect the effect estimate is unclear.

Whether the market is a one-way route or a return route is another potential confounder. Large airlines, such as American, tend to price their tickets by offering one-way tickets for the same price as return tickets, while many small "low-cost" airlines offer return prices that are simply the sum of two one-way prices. Thus American's share is larger in return markets than in one-way markets. At the same time, return tickets are more expensive.

Our data has few variables. The number of passengers is a good measure of market size, a potential confounder. How competitive a market is may be measured in various imperfect ways: our data has the share of the largest carrier. Finally, we know the number of stops and whether the market is a return route. The number of stops and whether it is a return route market are features of the markets that don't change over time. The other two variables, number of passengers and share of the largest carrier, are entered at their baseline value. We took the log of the number of passengers both for substantive and statistical reasons (relative differences are more intuitive, and the distribution is very skewed).

The equation for the estimate regression is

$$(\Delta \ln p)^E = \beta_0 + \beta_1 AAUS_{before} + \beta_2 \ln \text{passengers}_{before} + \beta_3 \text{return} + \beta_4 \text{stops} + \beta_5 \text{sharelargest}_{before} \quad (22.6)$$

The results of the regressions are in Table 22.4.

Conditioning on the measured potential confounders did make a difference. All estimated effects are smaller in magnitude, by one third to one half. They are still negative and quite large in magnitude.

Are these good estimates of the effect of the merger? As usual with conditioning on observed confounders, we can never know. There may be confounder variables that are not in our data, such as unmeasured features of the routes themselves. And some of the measures we have may be imperfect, such as the share of the largest carrier to capture the strength of competition.

At the same time, conditioning on these confounders led to estimates that are in line with what we would have expected for the true effects after we analyzed pre-trends. The evidence we found there suggested that the true effect was likely negative indeed, but perhaps not as large as the basic diff-in-diffs estimates suggested. And that's exactly how the estimates change after conditioning on the observable confounders.

Thus, the true effect may be close to what we estimated, or may even be smaller negative number. But there is nothing in this data that would suggest that the merger led to an increase in prices. If customers were not harmed by effects on service quality, these results support the decision of the competition authority that allowed the merger.

**Table 22.4** Difference-in-differences estimates of the effect of AA–US merger on log prices, conditioning on confounder variables

| <b>Variables</b>                    | <b>(1)<br/>All markets</b> | <b>(2)<br/>Small markets</b> | <b>(3)<br/>Large markets</b> |
|-------------------------------------|----------------------------|------------------------------|------------------------------|
| <i>AAUS<sub>before</sub></i>        | −0.11**<br>(0.01)          | −0.10**<br>(0.01)            | −0.13**<br>(0.03)            |
| In no. passengers <sub>before</sub> | −0.00<br>(0.00)            | 0.00<br>(0.00)               | 0.06**<br>(0.02)             |
| Return route                        | 0.19**<br>(0.01)           | 0.20**<br>(0.01)             | 0.17**<br>(0.03)             |
| Number of stops                     | −0.03**<br>(0.01)          | 0.00<br>(0.01)               | −0.07**<br>(0.02)            |
| Share of largest carrier            | 0.26**<br>(0.02)           | 0.21**<br>(0.02)             | 0.43**<br>(0.07)             |
| Constant                            | −0.15**<br>(0.03)          | −0.17**<br>(0.02)            | −0.74**<br>(0.21)            |
| Observations                        | 112 632                    | 111 745                      | 887                          |
| R-squared                           | 0.14                       | 0.11                         | 0.23                         |

**Note:** Dependent variable: change in ln average market price. Observations: markets in the United States (origin–final destination airport pairs separately for one-way and return routes). Before period: 2011. After period: 2016. AAUSbefore: binary variable for both AA and US on market in 2011. Weighted by the number of passengers at baseline. Robust standard error estimates in parentheses. \*\* *p <*0.01, \* *p <*0.05.

**Source:** airline-tickets-usa dataset.

# **22.5 Quantitative Causal Variable**

We can generalize basic diff-in-diffs analysis to a quantitative *x* variable from the original setup of a binary *treatment* variable. That generalization is straightforward in the framework of regression.

Just like in basic diff-in-diffs we need two observations for each unit, one before the intervention (baseline) and one after the intervention (endline). In other words we need balanced cross-section time series (xt) panel data with two time series observations for each cross-sectional unit.

With outcome *y*, change in outcome ∆*y*, and quantitative causal variable *x*, the regression formula looks the same as with a binary *x* variable. However, the interpretation of the coefficients is slightly different.

The causal variable may be defined by baseline features of the subjects or by a change in some features. To highlight the difference between the two cases we'll denote the causal variable in the first case as *x* and in the second case as ∆*x*.

First, let's consider a quantitative causal variable determined by baseline features: *xbaseline*.

$$\Delta y^E = \mathbf{a} + \beta x_{baseline} \quad (22.7)$$

*α* shows how *y* is expected to change when *xbaseline* is zero. *β* can be interpreted as the difference in the expected change in *y* between subjects that are different in *xbaseline* by one unit at baseline. In other words, comparing two subjects that are different in *x* at baseline by one unit, we can expect *y* to change by *β* more units for the subject with the larger x value.

Second, let's consider the case with a quantitative causal variable that is a change *Δx*:

$$\Delta y^E = \alpha + \beta \Delta x \quad (22.8)$$

Here *α* shows how *y* is expected to change when *x* does not change. *β* shows the difference in the expected change in *y* between subjects with different change in *x*. In other words, comparing two subjects that are different in how much *x* changes, by one unit, we can expect *y* to change by *β* more units for the subject with the larger change in *x*.

### **Review Box 22.4 Difference-in-differences analysis with quantitative** *x*

- *•* With a quantitative causal variable *<sup>x</sup>* measured at baseline, the diff-in-diffs regression is

$$\Delta y^E = a + \beta x_{baseline}$$

Here *β* shows the expected difference in how *y* changes for subjects with a unit larger level of *x* at baseline.

- *•* With a quantitative causal variable *Δx*, which is the change in *<sup>x</sup>*, the diff-in-diffs regression is

$$\Delta y^E = a + \beta \Delta x$$

Here *β* shows the expected difference in how *y* changes for subjects with a unit larger change in *x*.

# **22.A4 CASE STUDY – How Does a Merger between Airlines Affect Prices?**

#### *Quantitative causal variable*

With basic diff-and-diffs, we defined two kinds of markets: treated ones were those with a presence of the two airlines, and untreated ones were without them. The idea was that markets where the two airlines were present were affected by the merger, while markets with neither of them weren't. But, presumably, markets in which the two airlines had a small share were less affected than markets in which they had a larger share. To capture this idea, we can define the causal variable as their combined market share at baseline.

This share variable is between zero and one. The share is zero in 72 000 of the 113 000 markets, covering 3 million of the 24 million passengers in the data for 2011. The share is one, or 100%, in 4000 markets with only 34 000 passengers. Both the zero share and the 100% share markets tend to be small in terms of passengers. The 37 000 markets with in-between shares include most of the large markets, comprising 20 million passengers in the data.

Figure 22.4 visualizes the heterogeneity of markets in terms of the market share of the two airlines at baseline. It's a histogram showing the distribution of markets, weighted by the number of passengers, at baseline. Thus, in effect, it shows how passengers were distributed across markets with different market shares of the merged companies, before the merger took place. The main message of the figures is that markets vary a lot in terms of the market share of the two airlines.

We estimated a diff-in-diffs regression with the baseline share of AA+US as the causal variable, which is a quantitative variable. We conditioned on the same confounders as earlier, and used the number of passengers at baseline as weights. The regression formula is the following:

$$(\Delta \ln p)^E = \beta_0 + \beta_1 AAUSs\hbarare_{baseline} + \beta_2 \ln \text{passengers}_{baseline} + \beta_3 \text{return} + \beta_4 \text{stops} + \beta_5 \text{sharelargest}_{baseline} \quad (22.9)$$

![](_page_19_Figure_5.jpeg)

**Figure 22.4** Market share of AA+US at baseline

**Note:** Airline markets in the United States (origin–final destination airport-pairs separately for one-way and return routes). Baseline is year 2011. The histogram is weighted by the number of passengers at baseline. **Source:** airline-tickets-usa dataset. N=112 632 markets.

The results of the regressions are in Table 22.5. The interpretation of the coefficient on the AA+US share variable is a little different from the interpretation of the binary treatment variable earlier. Considering all markets, let us compare markets where the number of passengers and the market share of the largest carrier were the same in 2011 and that are similar in whether they are return routes and how many stops they have. Prices decreased by 27% more, on average, in markets where the pre-merger share of AA and US was 100% instead of 0%. Or, to emphasize the fact that we have fine-grained share here, we can also say that prices decreased by 2.7% more, on average, in markets where the pre-merger share of AA and US was 10% more.

All estimates are similar in direction, but they are substantially stronger than we had with a binary definition of treatment, in Table 22.4. Why?

The difference comes from the fact that here we distinguish between markets where the two airlines were present with a lower market share and markets where they were present with a higher market share. If diff-in-diffs estimates reflect the pricing behavior of the merged airline, we would expect stronger effects in markets with larger shares. And that's exactly what we find.

Thus the results support the interpretation that markets more affected by the merger saw average prices decline more because the new merged company sold tickets at lower prices on average. And this interpretation is in line with the causal interpretation of the results: the merger led to lower prices.

| <b>Variables</b>         | <b>(1)</b>         | <b>(2)</b>           | <b>(3)</b>           |
|--------------------------|--------------------|----------------------|----------------------|
|                          | <b>All markets</b> | <b>Small markets</b> | <b>Large markets</b> |
| Market share before      | −0.27**<br>(0.02)  | −0.17**<br>(0.02)    | −0.42**<br>(0.05)    |
| In no. passengers before | −0.01**<br>(0.00)  | −0.01**<br>(0.00)    | 0.05*<br>(0.02)      |
| Return route             | 0.21**<br>(0.01)   | 0.21**<br>(0.01)     | 0.19**<br>(0.02)     |
| Number of stops          | −0.03**<br>(0.01)  | 0.00<br>(0.01)       | −0.07**<br>(0.02)    |
| Share of largest carrier | 0.31**<br>(0.02)   | 0.26**<br>(0.02)     | 0.47**<br>(0.05)     |
| Constant                 | −0.12**<br>(0.03)  | −0.15**<br>(0.02)    | −0.72**<br>(0.20)    |
| Observations             | 112 632            | 111 745              | 887                  |
| R-squared                | 0.15               | 0.11                 | 0.30                 |

**Note:** Dependent variable: change in ln average market price. Observations: markets in the United States (origin–final destination airport pairs separately for one-way and return routes). Before period: 2011. After period: 2016. AAUSbefore: binary variable for both AA and US on market in 2011. Weighted by the number of passengers at baseline. Robust standard error estimates in parentheses. \*\* *p <*0.01, \* *p <*0.05.

**Source:** airline-tickets-usa dataset.

# **22.6 Difference-in-Differences with Pooled Cross-Sections**

Basic difference-in-differences analysis requires balanced panel data: observations for every subject from both before and after the intervention. Sometimes our data has observations on different subjects in the before period and the after period. In our case study example of airline markets, that would mean prices observed for different markets before and after the airline merger took place. Instead of a panel, this is **pooled cross-sectional data**. In this section we discuss diff-in-diffs analysis with pooled cross-sectional data.

When we have unbalanced panel data, basic diff-in-diffs requires keeping only the balanced part of the data and dropping the subjects that are observed once only. The version of diff-in-diffs considered in this section does not require a balanced panel. Thus, this method allows us to make use of more observations in an unbalanced panel.

**Difference-in-differences with pooled cross-sections** can be computed by measuring the average outcomes in the treatment group and the non-treatment group, both before and after the intervention. The formula is the same as earlier, except that instead of treated and untreated, we use treatment group and non-treatment group to denote the two groups. The reason for this is that observations in the treatment group before the intervention are not really treated. Instead, they share the features of the observations that become treated after the intervention, so that they would be treated, too, had they been observed then:

$$\begin{aligned} \beta_{diff-in-diffs} = & (\bar{y}_{treatment, after} - \bar{y}_{treatment, before}) \\ & - (\bar{y}_{non-treatment, after}) - \bar{y}_{non-treatment, before} \end{aligned} \quad (22.10)$$

For example, we may want to analyze the effect of extracting natural gas by hydraulic fracturing (fracking) on the price of nearby houses. Our data may come from a single county with observations on house transactions: houses that are bought and sold. Fracking starts in this county at a point in time; some of the transactions took place before that, others after. Typically, the houses that are bought and sold before fracking starts are different from the houses bought and sold after it started. So the data is pooled cross-sections.

In this example, some of the houses are near the fracking site while others are far away. Houses in the treatment group are those that are near the fracking site whether they are observed before fracking started or after.

This difference-in-differences is impossible to represent as a regression on changes within subjects as we cannot compute the change in the outcome, *Δyi*, for the same subjects. Instead, we can represent this difference-in-differences in a regression using all subjects as separate cross-sectional observations.

Let's denote the outcome variable by *y*, as usual. However, here *y* itself is on the left-hand side and not its change. On the right-hand side, we'll have two binary variables, plus their interaction. The first binary variable, *treatment*, shows whether the observation belongs to the treatment group. The second binary variable, *after*, shows whether the observation is observed in the after period. The pooled xsec diff-in-diffs regression is

$$v^E = a + \beta \text{ treatment} + \gamma \text{ after} + \delta \text{ treatment} \times \text{after} \quad (22.11)$$

The intercept *α* shows average outcome for observations in the non-treatment group before the intervention. The slope coefficient on *treatment*, *β*, shows the average outcome difference between the treatment group and the non-treatment group before the intervention. The slope coefficient on *after*, *γ*, shows the average outcome difference between the time periods in the non-treatment group.

Finally, it is the coefficient of the interaction term, *δ*, that is the difference-in-differences estimate: it shows how much larger the after–before difference of average outcomes is in the treatment group than in the non-treatment group.

When we have a balanced panel, we can estimate this pooled xsec diff-in-diffs regression, and we get back the same results as with the basic diff-in-diffs regression that has the change in *y* on its left-hand side. One way to see this is taking a difference of the entire equation: substituting in one for *after*, then zero for *after*, and subtracting the second equation from the first. That would result in *Δy<sup>E</sup>* on the left-hand side, *γ* for the intercept, and the only remaining right-hand-side variable would be *treatment × after*, multiplied by the coefficient *<sup>δ</sup>*. *<sup>α</sup>* would drop out, and so would *<sup>β</sup> × treatment*, because they are both the same whether *after* is one or zero.

Just as with basic difference-in-differences analysis, parallel trends are required for the differencein-differences estimate to identify the effect of the intervention. To evaluate whether this assumption is true, we have to address a new problem in addition to the usual concerns: the subjects observed before the intervention in the treatment group represent the counterfactual average of the subjects observed after the intervention in the treatment group.

This additional problem is one of selection. It may be that the intervention changed what kind of subjects we can observe after the intervention as compared to before the intervention. This may be an issue: if the two sets of observations are different, the before-intervention average outcome of observed subjects is not a good measure of what that average would have been for subjects observed after the intervention.

For example, we have to worry about selection when we use diff-in-diffs to estimate the effect of fracking on house prices using data with observations that includes different houses before and after the intervention. This is because fracking itself may affect the composition of houses that are bought and sold, and thus it affects the selection of all houses into the sample of houses whose prices we can observe. This effect is an unwanted mechanism confounder (see Chapter 19, Section 19.14), which could bias our effect estimates.

Finally, let's discuss how we can condition on observed confounder variables in a pooled crosssectional diff-in-diffs regression. We don't want to include values of potential confounders from the after period (see Section 22.4), and we can't include the changes because we have a pooled crosssection. But we can include the baseline values.

However, it's a little more cumbersome to condition on baseline value confounders in pooled xsec diff-in-diffs regressions. To be more precise, it's cumbersome to include them in a way that is analogous to their inclusion in panel diff-in-diffs regressions (Section 22.4). There we estimated how change in the outcome differed across treated and untreated groups, conditional on the confounders. Here we have the level of the outcome on the left-hand side. What we want is how the after versus before difference in the outcome is different in the treatment group and the non-treatment group, conditional on the baseline values of the confounders. But simply including the baseline values of the confounders in the pooled xsec diff-in-diffs equation wouldn't do that. (To see the technical side of this, take the difference of the pooled xsec diff-in-diffs regression with baseline values of confounder variables; they would drop out.) Instead, we also need to include their values interacted with the *after* dummy.

### **Review Box 22.5 Difference-in-differences analysis with pooled cross-sections**

- *•* Difference-in-differences with pooled cross-sections can be computed by measuring average outcomes in the two groups in the two time periods. The formula is the same as with basic diff-in-diffs:

$$\begin{aligned}\beta_{diff\text{-}in\text{-}diffs} = & (\bar{y}_{treatment, after} - \bar{y}_{treatment, before}) \\& - (\bar{y}_{non\text{-}treatment, after} - \bar{y}_{non\text{-}treatment, before})\end{aligned}$$

- *•* However, with pooled cross-sections the averages are computed using different observations in the before and the after time period.
- *•* The regression equivalent includes observations from both before and after, and they need not be a balanced panel:

$$y^E = \alpha + \beta \text{ treatment} + \gamma \text{ after} + \delta \text{ treatment} \times \text{after}$$

where *δ* is the difference-in-differences estimator.

- *•* Confounder variables are best included in this regression as their baseline values, also interacted with the *after* dummy.
- *•* In addition to the usual concerns, here we also need to pay attention to selection into measurement (what kinds of subjects are observed before vs. after).

# **22.A5 CASE STUDY – How Does a Merger between Airlines Affect Prices?**

### *Using the entire unbalanced panel and diff-in-diffs with pooled cross-sections*

Recall that our data is an unbalanced panel: not all markets that are observed at baseline are observed at endline, and vice versa: not all markets observed at endline are observed at baseline. If we want to include those markets in the analysis, we can apply diff-in-diffs on pooled cross-sections.

It turns out that it is impossible to include the entire unbalanced panel in this estimation. That's because the treatment variable (as well as the weights) are defined in the baseline time period for all markets. A market is considered treated if both AA and US were present there in 2011, and we used the number of passengers in 2011 as weights. As a result, markets that were not observed at baseline have neither a treatment variable nor appropriate weights. Therefore, when extending our data to the unbalanced panel, this analysis includes markets that have observations from the baseline time period only, but it does not include markets that have observations from the endline time period only.

There are 22 851 markets that are observed in the after time period only; we don't use them in the analysis. They comprise about half a million passengers in the data. There are 28 665 markets that are observed in the before time period only; these are the markets that we include here but we didn't include in the previous analysis. They comprise only a hundred thousand passengers. The difference between this new, unbalanced panel and the original balanced panel is very small in terms of passengers. The pooled cross-sectional sample used for the estimation has 24 850 observations.

The regressions we estimate – again for all markets, both small and large markets – have the following form:

$$(\ln p)^E = \alpha + \beta AAUS_{before} + \gamma after + \delta AAUS_{before} \times after \quad (22.12)$$

We don't show the results of this regression; the diff-in-diffs coefficient estimates (on *AAUSbefore × after*) are practically the same as the diff-in-diffs coefficients in Table 22.2. That's not surprising, because all regressions are weighted by the (baseline) number of passengers, and the additional observations we include here have very few passengers in comparison to the entire data.

Perhaps more interesting to see is what happens when we include the observed confounders: the log number of passengers at baseline, the share of the largest carrier on the market (at baseline), whether the market is a return route, and the number of stops on the route. Following the advice we gave in Section 22.6, we include these variables directly as well as their interactions with the binary *after* variable.

The regression estimates are in Table 22.6. The diff-in-diffs coefficient estimates (on *AAUSbefore× after*) are, again, practically the same as the corresponding diff-in-diffs coefficients in Table 22.4. This shows that the way we conditioned on the observed confounder variables did indeed work the same way it did with the panel diff-in-diffs regressions. As a data exercise, you can re-estimate these pooled xsec diff-in-diffs regressions restricted on the balanced panel to see if you get the exact same results as with the panel diff-in-diffs. You can also check that simply conditioning on the confounder variables, without interacting them with the *after* variable, wouldn't result in the diff-in-diffs estimate.

**Table 22.6** Difference-in-differences estimates of the effect of AA–US merger on log prices. Pooled cross-

| Variables                            | (1)               | (2)               | (3)               |
|--------------------------------------|-------------------|-------------------|-------------------|
|                                      | All markets       | Small markets     | Large markets     |
| <i>AAUS<sub>before</sub> × after</i> | −0.11**<br>(0.01) | −0.10**<br>(0.01) | −0.14**<br>(0.03) |
| <i>AAUS<sub>before</sub></i>         | 0.43**<br>(0.02)  | 0.29**<br>(0.01)  | 0.69**<br>(0.05)  |
| <i>after</i>                         | −0.19**<br>(0.04) | −0.14**<br>(0.03) | −0.82**<br>(0.22) |
| In no. passengers before             | −0.37**<br>(0.01) | −0.29**<br>(0.00) | −0.54**<br>(0.05) |
| Return route                         | 0.84**<br>(0.02)  | 0.84**<br>(0.01)  | 0.95**<br>(0.05)  |
| Number of stops                      | 0.07**<br>(0.02)  | 0.14**<br>(0.01)  | 0.03<br>(0.04)    |
| Share of largest carrier             | −1.45**<br>(0.05) | −1.40**<br>(0.03) | −1.69**<br>(0.13) |
| In no. passengers before × after     | −0.00<br>(0.00)   | −0.00<br>(0.00)   | 0.06*<br>(0.02)   |
| Return route × after                 | 0.20**<br>(0.01)  | 0.20**<br>(0.01)  | 0.19**<br>(0.03)  |
| Number of stops × after              | 0.01<br>(0.02)    | −0.00<br>(0.02)   | 0.01<br>(0.05)    |
| Share of largest carrier × after     | 0.30**<br>(0.02)  | 0.23**<br>(0.02)  | 0.44**<br>(0.07)  |
| Constant                             | 7.85**<br>(0.06)  | 7.33**<br>(0.03)  | 9.23**<br>(0.40)  |
| Observations                         | 254 178           | 252 404           | 1 774             |
| R-squared                            | 0.68              | 0.68              | 0.56              |

**Note:** Dependent variable: change in ln average market price. Observations: markets in the United States (origin–final destination airport pairs separately for one-way and return routes). Before period: 2011. After period: 2016. Unbalanced panel, also including markets observed at baseline only. AAUSbefore: binary variable for both AA and US on market in 2011. Weighted by the number of passengers at baseline. Robust standard error estimates in parentheses.

\*\* *p <*0.01, \* *p <*0.05.

**Source:** airline-tickets-usa dataset.

This concludes our case study. What did we learn from it? On the substance side, we estimated that the merger led to a decrease in prices. When we examined pre-trends, we couldn't conclude that prices changed the same way before the merger on affected markets and unaffected markets, but the divergence in prices after the merger was a lot stronger. Thus, we concluded that maybe the true effect of the merger was smaller than our estimate, but it was likely negative. Our other results supported the same conclusion: including baseline confounder variables led to smaller negative estimates, but when we replaced the binary treatment variable with the pre-treatment share of the two airlines, we obtained stronger negative effect estimates.

Thus, we can safely conclude that this merger didn't lead to an increase in prices. However, our analysis has important limitations. First, we have no data on the quality of service, so we can't tell whether it has improved, remained the same, or deteriorated as a result of the merger. Second, our results are about the short run; we would need data from additional years after the merger to assess longer-run effects, and we would need a method to estimate such effects. We'll discuss these in the next chapter.

On the methods side, this case study illustrated how we can use publicly available Big Data to uncover the effect of an intervention. To do so, we aggregated the data to market level. An important task in that process was defining markets. Then we used our knowledge of the intervention to define the before and after time periods, and we carried out a basic diff-in-diffs analysis using the balanced panel. We then went back to the data with more time periods to investigate pre-trends. The results of that investigation weren't straightforward to interpret, but they supported the estimated negative effect nevertheless. In particular, examining pre-trends didn't exactly support the parallel trends assumption, but it clearly showed that the differences between how prices moved on treated versus untreated markets became much larger after the intervention.

The case study also showed how to include baseline values of confounders in a diff-in-diffs regression, and how to estimate diff-in-diffs replacing the binary treatment variable with a quantitative variable that is a more refined measure of the exposure to the potential effects of the merger. Finally, we illustrated how to estimate diff-in-diffs regressions using pooled xsec data, and how to include baseline values of observable confounder variables in them.

This case study was long and complicated. It included many steps and required many decisions along the way. Once we arrived at a balanced panel, carrying out the actual diff-in-diffs analysis was not hard. It was harder to get the original data in a format that was appropriate for that analysis. Even that wasn't super hard, but it was long. It required time, domain knowledge (some basic things about how the airline industry works), programming, common sense, and a constant focus on the eventual goal of the analysis. We believe that it was a good demonstration of what most data analysts experience in real life: most of the time is spent on data wrangling and thinking about the decisions along the way. Less time is needed for the actual analysis. At the same time, we had to put in more effort and thought, again, to present and interpret the results of the analysis and answer the original question on the basis of those results.

### **22.7 Main Takeaways**

Difference-in-differences (diff-in-diffs) estimates the effect of an intervention by comparing how the outcome variable changes among treated subjects versus untreated subjects.

- *•* Diff-in-diffs uses observational panel data and has a better chance to estimate the effect of an intervention than using cross-sectional data, because it conditions on pre-intervention outcomes.
- *•* Diff-in-diffs gives a good estimate of the effect if the parallel trends assumption holds.

- *•* We can't test the parallel trends assumption directly, but examining pre-intervention trends can give indirect evidence.

# **PRACTICE QUESTIONS**

- **1.** Your data is a balanced two-period xt panel. Write down the <sup>2</sup> *×* <sup>2</sup> table for basic diff-in-diffs with averages of the outcome variable and their differences. Then write down the regression for basic diff-in-diffs. What in the table corresponds to which coefficient in the regression?
- **2.** What's the parallel trends assumption, and how does it compare to the assumption of random assignment? Does one imply the other?
- **3.** Why does the parallel trends assumption make sure that basic diff-in-diffs gives a good estimate of the effect of an intervention?
- **4.** Can you tell whether the parallel trends assumption holds in a particular case? If yes, how? If not, can you examine evidence to support or contradict it?
- **5.** Write down the regression equation for diff-in-diffs on pooled cross-sections and interpret its coefficients.
- **6.** Selection into the "after" time period may be an issue with diff-in-diffs on pooled cross-sections. Why? Give an example.
- **7.** In our airline merger case study, we used the share of AA+US at baseline as a quantitative causal variable. What's the argument for using the baseline share and not the change in this share instead?
- **8.** Some states in the USA increased the minimum wage, in the same year, while others didn't. You want to learn the effect of whether and to what extent an increase in the minimum wage affects employment among teenagers. Consider two strategies to estimate this effect. The first one is estimating a regression using cross-sectional data on employment after the minimum wage increase took place. The second one is a difference-in-differences estimation. What kind of data would you need for each strategy? When would each strategy measure the effect of the intervention with high internal validity? Which strategy would you prefer and why?
- **9.** A city with a historic downtown area decided to restrict the entry of cars and trucks into the downtown area. You would like to know the effect of this policy on the prices of apartments in downtown. What kind of data do you need to estimate the effect by difference-in-differences analysis? Write down the regression equation you would use to estimate the effect and interpret its coefficients. When can this regression identify the causal effect with high internal validity?
- **10.** Children in a country are eligible for no-cost preschool starting from age four years. A few municipalities in the country extended the coverage, in the same year, to include children starting from age two years. Other municipalities did not. First, explain in words how you would use a diff-in-diffs method to estimate the effect of this policy intervention on the likelihood of whether mothers with children of age three years work for pay. What kind of data do you need to estimate the effect by difference-in-differences analysis? Write down the regression equation you would use to estimate the effect, and interpret its coefficients.
- **11.** Some countries introduced a carbon tax on gasoline sales, in the same year, while other countries did not. How would you estimate the effect of this policy intervention on CO<sup>2</sup> emission? Under what condition(s) can this method identify the effect with high internal

validity? What evidence would you use, and how would you establish if the condition(s) you described are met in this case?

- **12.** In a diff-in-diffs regression on two-period panel data on firms, the change in spending on innovation is regressed on whether the firm received a tax break for such spending. Firms were eligible for such tax breaks if they had less than 1000 employees. Write down the regression, and interpret its coefficients. When can you interpret the result as the effect of the tax breaks?
- **13.** You carry out a diff-in-diffs regression on a pooled cross-section of firms from two years. The outcome is spending on innovation; the treatment is whether the firm was eligible for a tax break for such spending, which was introduced in-between the two years in your data. Firms were eligible for such tax breaks if they had less than 1000 employees. Write down the regression and interpret its coefficients. Are there additional issues here with internal validity compared to what you would have with a two-period panel of firms?
- **14.** Tariffs on imported wines were increased in a country that itself also produces wine. The data is a pooled cross-section of two random samples collected in a large retail chain, from before and after the tariff increase, of sales of wine brands both imported and domestic. Write down the diff-in-diffs regression to measure the effect of the tariff increase on sales, and interpret its coefficients. Would you use weights here? Why or why not?
- **15.** A new low-cost airline enters some air travel markets in a large country. You have market-level data from the entire country on the number of passengers by airlines from both before and after the entry. How would you estimate the effect of the entry of the new airline on the number of passengers carried by the other airlines? When would that strategy give a good estimate of the effect?

### **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the same airline-tickets-usa dataset that we used in the case study, with the same two years, 2011 and 2016. Apply diff-in-diffs to estimate the effect of the merger in three kinds of markets, defined by how expensive they were prior to the merger. Re-do Tables 22.2 and 22.4, discuss the differences (if any), and explain why you see what you see. [\*]
- **2.** Use the same airline-tickets-usa dataset that we used in the case study, with the same two years, 2011 and 2016. Re-do the analysis with an alternative treatment definition: markets that had either AA or US (or both) present at baseline. In particular, re-do Tables 22.2 and 22.4, discuss the differences (if any), and explain why you see what you see. [\*]
- **3.** Use the airline-tickets-usa dataset, but define markets differently from the way we did for our case study. In particular, define markets as routes that have the same originating airport. Re-do Tables 22.2 and 22.4, discuss the differences (if any), and explain why you see what you see. Finally, argue for one of the two market definitions to use in the analysis. [\*\*]
- **4.** Use the same airline-tickets-usa dataset that we used in the case study, with the same two years, 2011 and 2016. Re-do the basic diff-in-diffs analysis and the diff-in-diffs on pooled cross-sections of our case study, but display more decimal digits for the results (Tables 22.2 and 22.6). See if there are differences there. Then re-do the diff-in-diffs on pooled cross-sections

restricting the data to the balanced panel, and see if those results are different at more decimal digits. Discuss what you see. [\*]

- **5.** Use the same airline-tickets-usa dataset that we used in the case study, with the same two years, 2011 and 2016. Investigate the effect of market concentration on prices. Define market concentration as the share of the largest carrier on the market. First estimate cross-sectional regressions for both 2011 and 2016 with log average price on the left-hand side, and then estimate generalized diff-in-diffs regression with the change in log average price on the market share of the largest carrier at baseline. Condition on other variables, such as the number of passengers (whether baseline value or change; argue for your choice). Interpret and discuss your results. What can you learn from this exercise about the effect of market concentration on prices? [\*\*]

# **REFERENCES AND FURTHER READING**

Difference-in-differences is a classic tool in economics and is widely discussed. Expositions include textbooks like Angrist & Pischke (2015). The idea was popularized by Card & Krueger (1994), an influential paper that looked at the employment effect of raising the minimum wage in the US state of New Jersey in 1992. The example of fracking comes from Muehlenbachs et al. (2015).

The case study was inspired by a larger literature studying mergers. Some examples examining the airline industry that use, among other tools, difference-in-differences, are Chen & Gayle (2019), Shen (2017), and Das (2019). More information on the data is available at US Bureau of Transportation Statistics website (www.transtats.bts.gov/DatabaseInfo.asp?DB\_ID=125).