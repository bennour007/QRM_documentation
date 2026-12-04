![](_page_0_Picture_0.jpeg)

# **24 Appropriate Control Groups for Panel Data**

**How to estimate the counterfactual using pre-intervention outcomes in comparative case studies and event studies**

#### **Motivation**

A country experienced a major natural disaster in the recent past. You want to estimate the effect on total GDP in the year of the disaster, and the following few years. You have data on GDP and other macro variables for the country and several other countries for several years before and after the disaster. It's straightforward to show how total GDP changed after the disaster. But how should you use this data to estimate the counterfactual: how total GDP would have changed in the country without the natural disaster?

Success in team sports depends on many things, and the work of the coach, or manager, is likely one of them. When a team performs below expectations, replacing the manager is one of the options teams can consider. You want to estimate the expected effect of replacing a manager in professional football (soccer). You have data on all games for several seasons from the league you are interested in, and you have data on the managers working for the teams in this league. How would you use this data to estimate the effect of manager replacement on team performance? In particular, how would you estimate the counterfactual: how the performance of low-performing teams would have changed if the manager hadn't been replaced?

When using xt panel data to estimate the effect of an intervention by diff-in-diffs or FD or FE methods, we compared all treated subjects to all untreated subjects in the data we had. But there may be reasons to select only some of the untreated subjects to form a control group. The control group should help in getting a good estimate of the counterfactual non-treated outcome: what would have become of outcome *y* for the treated observation, or observations, if they hadn't been treated.

This chapter discusses how data analysts can select a subset of the *x* = 0 observations in their data that are the best to learn about the counterfactual, and when that needs to be a conscious choice instead of using all available observations in the data. We introduce two methods. The first one is the synthetic control method, which creates a single counterfactual to an intervention that affects a single subject. The second one is the event study method, which helps trace the time path of the effect on many subjects that experience an intervention at different time points. Event studies are FD or FE panel regressions with a twist. Besides introducing the method, we discuss whether and how we can choose an appropriate control group and how we can include them in event study regressions.

This chapter includes two case studies. First, in **Estimating the effect of the 2010 Haiti earthquake on GDP**, using the haiti-earthquake dataset, we use the synthetic control method to quantify the impact of the natural disaster that hit the country. Second, we come back to football managers, whom we briefly examined in Chapter 2. In the case study **Estimating the impact of replacing football team managers**, we apply an event study method to analyze the effect of replacing a manager, after low performance in the middle of a season, on subsequent team performance, using the football dataset.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* identify comparative case study situations that permit synthetic control analysis;
- *•* estimate the effect of a single intervention using the synthetic control method;
- *•* identify situations that permit event study analysis using xt panel data;
- *•* carry out an event study analysis using xt panel data after selecting an appropriate control group.

# **24.1 When and Why to Select a Control Group in xt Panel Data**

With observational xt panel data, we can use diff-in-diffs or FD or FE regression to estimate the effect of an intervention (Chapters 22 and 23). Typically, we use all observations in the data for these methods. When estimating the effect of a binary treatment variable, this means that we use all observations with *x* = 0 to learn about the counterfactual. Most of the time, those other observations include cross-sectional subjects that were never treated as well as time periods of treated subjects (those that were treated at some point) in which they weren't treated.

Whether that's a good choice depends on whether the parallel trends assumption holds for all those other observations. Recall that this assumption postulates that the change of outcome *y* among untreated observations is the same, on average, as what the average change in *y* would have been among treated observations, had they not been treated (see Chapter 22, Section 22.3, and Chapter 23, Sections 23.6 and 23.9).

Sometimes the parallel trends assumption holds when considering all *x* = 0 observations in the data. Other times, though, it holds only for some of the *x* = 0 observations in our data. In this second case, we should keep only some of the *x* = 0 observations, for which the parallel trends assumption holds. But how can we know whether the assumption holds for all, or only some of the observations, and, in the second case, how can we select the observations for which it holds?

In this chapter we consider situations in which data analysts can select a subset of the *x* = 0 observations in their data that has a better chance of satisfying the parallel trends assumption. This amounts to selecting the **control group**: a group of untreated observations that we use to learn about the counterfactual average outcome of the treatment group. We start with the conceptually most straightforward case, with a single cross-sectional subject treated in a single time period.

# **24.2 Comparative Case Studies**

The first method we introduce in this chapter can help answer a very specific question: what was the effect of an intervention (binary *x*) on *y* that happened in a specific subject *i* (country, region, firm)? Such situations are called **comparative case studies**. In social science, "case study" often means examining one event. They are comparative because we want to know not only what happened there after the intervention but also the counterfactual: what would have happened without the intervention. To say something about the counterfactual, we need a control group of other observations.

Take the example of one of the best-known comparative case studies. The state of California introduced taxes on tobacco and restricted tobacco use in indoor places in 1988. The study investigated the effect of these policies on cigarette sales. Cigarette sales decreased substantially after 1988 in California. But the trend was negative even before 1988. How much of the negative trend after 1988 was due to the policies introduced in 1988, and how much of it would have happened anyway?

The best way to answer such a question is to estimate an explicit counterfactual: the value of *y* that we think we would have observed had the intervention not taken place. Thus, for this comparison, we would have two time series for the time periods after the intervention: one for the observed *y*, and one for the counterfactual *y*. Comparing these two can answer our question. But what's the best way to construct that second, counterfactual time series?

# **24.3 The Synthetic Control Method**

The idea of this method is to construct a single control subject that gives us the counterfactual time series of *y*. The constructed subject is called a **synthetic control**. It's a control because it serves to estimate the counterfactual – it's a control group with one element. It's synthetic, because it is not an actual observed subject. Instead, it is one that is constructed from multiple observed subjects. Those other subjects are called the **donors**; their set is called the **donor pool**.

The synthetic control is created using information before the intervention. It's created so that it's as similar to the treated subject as possible before the intervention. Then we compare the outcomes after the intervention between the treated subject and the synthetic control. This comparison is the estimate of the effect.

To be more precise, the synthetic control method uses panel data with multiple time periods. This data includes observations on the treated subject as well as observations on the donor pool. The donor pool comprises the subjects that the analyst chooses for the method to consider. From the subjects in the donor pool, the method creates a single synthetic subject. That single synthetic subject is a weighted average of the subjects in the donor pool.

The method relies on an optimization algorithm to calculate the weights making sure that the values of the outcome variable and the observed confounder variables before the event are similar between the treated subject and the synthetic control. Which variables we want to include here is our choice. But it's always about their pre-intervention values. We usually want the average preintervention values of the outcome and the confounders to be similar between the treated subject and the synthetic control. Most of the time it's impossible to create a synthetic control such that all average pre-intervention values of the outcome and the confounders are the same. Instead, the method creates a synthetic control for which those values are as close to the values for the treated subject as possible.

In practice, the method tends to put zero weight on many subjects in the donor pool and picks only a few with a positive weight. As a result, the synthetic control is an average of a few subjects in the donor pool, and it is as similar to the treated subject as possible in terms of the pre-intervention values of the outcome and the observed confounders.

For example, in the California tobacco control example, the donor pool may consist of all other states in the USA, the outcome variable would be cigarette sales, and the observed confounder variables may include GDP per capita, cigarette price, or per capita beer consumption, as well as cigarette sales before 1988. Of the many states, the method puts nonzero weight on only a handful of states. Thus, synthetic California is made up of a little bit of each of those handful of states, such as Colorado and Connecticut.

Recall that the parallel trends assumption is not testable, but we usually assess it by comparing pre-trends: average *y* among treated and untreated subjects before the intervention. The synthetic control method is designed to make the pre-intervention value of *y* as close as possible between the treated subject and the synthetic control. Thus, if done well, the method results in pre-trends that are very close. Of course, this does not guarantee that the parallel trends assumption also holds. But that's about the best we can do with observational data.

For the synthetic control method, data analysts need to choose the donor pool and the variables whose pre-treatment values they want to make as similar as possible. They also need to set the time period for which the before-intervention values are considered. A different donor pool, a shorter or longer before-intervention time period, or different variables, may all result in different synthetic controls and different effect estimates.

The synthetic control method has the advantage that data analysts have to make those decisions in an explicit way, and those decisions become natural parts of the description of the analysis. Once these calls are made, the method does not rely on the analyst's selection of control units. Thus, the synthetic control method offers a transparent way to estimate the effect of a single event using observational data.

#### **Review Box 24.1 Synthetic control method to estimate the effect of a single event**

- *•* <sup>A</sup> comparative case study uncovers the effect of a single event, or intervention, on variable *<sup>y</sup>* for a single subject, by asking how the outcome would have changed without the event.
- *•* The synthetic control method estimates the effect in a comparative case study framework.
- *•* The synthetic control method creates a single control subject from a donor pool of many untreated subjects,
  - *◦* as a weighted average of the subjects in the donor pool;
  - *◦* by assigning weights to each subject in the donor pool;
  - *◦* making sure that the pre-intervention values of *<sup>y</sup>* and observed confounder variables are similar.
- *•* The effect is estimated by comparing the observed *<sup>y</sup>* in the treated subject with the *<sup>y</sup>* value constructed from the synthetic control.
- *•* Data analysts need to choose the donor pool, the pre-intervention variables, and the length of the pre-intervention time period. Then, the donors to the control group and their weights are selected by the algorithm.

# **24.A1 CASE STUDY – Estimating the Effect of the 2010 Haiti Earthquake on GDP**

#### *Question, data, synthetic control*

In January 2010, a strong earthquake hit the Caribbean island country Haiti, with an epicenter very close to the country's capital. Over 100 000 people died in the earthquake. Haiti is a mid-sized country (almost 10 million inhabitants in 2009) with a high population density, comprising half of an island in the Caribbean. It is a poor country, with a total GDP of 7 billion US dollars in 2009, or a GDP per capita of 710 US dollars at market exchange rate.

The question of this case study is the effect of the 2010 earthquake in Haiti on the total GDP of Haiti. This is a comparative case study: its goal is to estimate the effect of one intervention in one country. This case study follows a published study; see the references at the end of this chapter. We use the data made available by the authors of the study, and we use their specification of the synthetic control method.

The earthquake could affect total GDP through various mechanisms. Beyond the death toll, it led to a decrease in the population of Haiti by causing many survivors to emigrate. It destroyed infrastructure, which made economic, and any other, activity difficult. It also led to diseases and malnutrition of many survivors, decreasing their productivity in addition to all other consequences.

The real question of the analysis is not whether the earthquake decreased total GDP in Haiti: it certainly did. Instead, one question is the magnitude of the negative effect. The other question is how much of the negative effect was permanent: has Haiti returned to the level or growth of GDP it could have had without the earthquake?

The outcome variable, *y*, is total GDP, at constant US prices of 2010. The post-intervention time is 2010 through 2015.

To start, let's plot the time series of *y* in Haiti. Figure 24.1 shows the time series from 2004 through 2015; we have marked 2010, the year of the earthquake, with a vertical line. The graph shows a substantial drop in 2010, from 7 billion to 6.6 billion US dollars, and some growth in total GDP in subsequent years.

![](_page_4_Figure_8.jpeg)

**Figure 24.1** Total GDP in Haiti

**Note:** Total GDP, US dollars, constant prices of 2010, in billions.

**Source:** haiti-earthquake dataset.

While the time series of GDP in Haiti tells us what happened to *y* after the earthquake, it doesn't tell us what would have happened to it without the earthquake. In other words, we don't know the counterfactual. Figure 24.1 suggests a substantial drop in the year of the earthquake that appears persistent, but we don't know what to compare it to. Should it be to the level in 2009? Should it be to a trend line that's a continuation of the positive trend before 2009? If yes, how should we continue it? To learn how much of the drop in Haitian GDP was due to the earthquake, and how persistent that drop was, we need a time series of counterfactual GDP.

The synthetic control method offers to estimate that counterfactual. It is an algorithm that creates a synthetic control subject as the weighted average of the donor pool. The counterfactual outcome is the outcome of this synthetic control subject: the average outcome variables of the donor subjects, using the previously calculated weights. In Section 24.2 we described the decisions we have to make for the method. The decisions that we made following the study we reference below are as follows.

The donor pool is 22 countries that have GDP per capita below USD 4000 in 2009 (PPP) and data available for all variables we use, from 2004 through 2015. These 22 countries are Bangladesh, Benin, Burkina Faso, Burundi, Cambodia, Cameroon, Kenya, Kyrgyz Republic, Liberia, Madagascar, Mali, Moldova, Mozambique, Nepal, Nicaragua, Rwanda, Senegal, Sierra Leone, Sudan, Tanzania, Togo, and Uganda.

The pre-intervention time period is 2004 through 2009. The set of confounder variables comprises key geographical and macro-economic variables: land size, population, GDP per capita, exports, imports, consumption, gross capital formation, and inflation. All variables are at yearly frequency; the method will consider their average across the pre-intervention years. Instead of its pre-intervention average, we include the value of total GDP (our *y* variable) in three selected pre-intervention years (2005, 2007, and 2009).

The synthetic control method chose 5 of the 21 countries to have nonzero weight: Burundi (23%), Cameroon (21%), Moldova (9%), and Togo (47%), plus Liberia with 0.2%. The next figures show the results, in two ways. First, Figure 24.2a shows the time series of total GDP in Haiti and the synthetic control country. Second, Figure 24.2b shows the log difference between those two, to approximate the percent loss of GDP.

![](_page_5_Figure_7.jpeg)

**Figure 24.2** The effect of the 2010 earthquake on the total GDP of Haiti. Synthetic control estimate

**Note:** Total GDP, constant USD prices of 2010, in billions. Synthetic Haiti: synthetic control country (23% Burundi, 21% Cameroon, 0.2% Liberia, 9% Moldova, 47% Togo).

**Source:** haiti-earthquake dataset.

Both Figures 24.2a and 24.2b are informative, and it's best to examine the two together. The left panel gives more context, while the right panel is better able to tell the story in numbers.

According to the results, the 2010 earthquake had a severe and permanent negative effect on Haitian GDP. In 2010, Haitian GDP dropped to about 10 percent below what it would have been without the earthquake. That initial drop proved to be permanent: Haitian GDP remained 10 percent below the synthetic control GDP for the next two years. Then, GDP increased, but the gap with counterfactual GDP widened further.

Note that, even though our method aimed to create a synthetic control that matches the pretrend in GDP, it didn't achieve that perfectly. Total GDP in Haiti grew a little less than in the synthetic control even before the earthquake. But that difference in pre-trends is tiny compared to what happened in 2010. Thus, the 10% decline in GDP is likely due to the earthquake itself. It's more difficult to tell to what extent the further decline after 2013 is the result of the earthquake. Even without that further decline, though, the decline due to the earthquake appears to have been permanent. The synthetic control method thus helped us create a counterfactual and quantify the impact of the earthquake.

How robust are the conclusions of this analysis? The counterfactual time series of GDP is as good as the countries the method chooses. Here the countries with substantial weights are Togo, Burundi, and Cameroon, all African countries, chosen because of their pre-2010 level of GDP and other macroeconomic variables. They are different, in many ways, from Haiti. They are on a different continent, they have different economic structures, and their export markets are different, too. Note that the synthetic control included not a single Central American or Caribbean country, and the donor pool contained only one because the others had either too high GDP or had no appropriate data available. Indeed, this problem is quite general when we want to create counterfactuals from other countries. There are just so many countries on Earth to choose from, and all are different in many ways.

This concludes our case study. It illustrates how we can carry out a synthetic control analysis to estimate the effect of a single event for a single country. The donor pool was selected according to a simple criterion, and we created the synthetic control country using pre-intervention values of those variables. The algorithm gave positive weights to a few of the donor countries and zero weight to the rest. We showed the effect estimates by comparing the time series of Haitian GDP to the time series of the GDP estimate of the synthetic control. This case study illustrates both the strength and the limitations of the synthetic control method.

### **24.4 Event Studies**

After considering comparative case studies with a single intervention affecting a single subject, we turn to interventions with more than one treated subject. We continue to consider binary causal variables that can change from 0 to 1 but not the other way around. Some subjects become treated at one point in time; others may remain untreated. Importantly, different subjects may become treated in different time periods.

In Chapters 22 and 23, we discussed methods that we can use to estimate the effect of such interventions: diff-in-diffs and its generalizations, FD and FE regressions. In this section we introduce the event study method, which is best viewed as a twist to those methods.

The event study method is not really a separate method. It means reorganizing the data, and then using the familiar FD or FE regression, with lags and leads. Recall that, in xt panel data, each observation is identified by which subject it belongs to (index *i* ), and which time period it belongs to (index *t*). *t* denotes natural time: the year, the month, the day, of the observation. With different subjects becoming treated at different times, *xit* turns from zero to one at different values of *t*.

The essence of the **event study method** is to re-define time in the data. Instead of natural time, we define and use **event time**: time around the intervention. Pre-intervention time periods are labeled with negative numbers: *−*1 stands for one time period before the intervention, *−*2 for two periods before, and so on. The time period when the intervention happens is usually labeled as event time zero, and time periods following that are labeled with positive numbers: +1 for one time period after the intervention, +2 two periods after, and so on. However, sometimes the event happens between two observations. In this case, some data analysts define time zero as the first time period after the intervention, +1 as the second time period, and so on. This can be a little confusing, but it has the advantage of keeping the frequency at one unit. The alternative solution, preferred by other data analysts, is to skip zero, and have +1 follow *−*1. This has the advantage of being clear about before and after, but it leads to a jump in the event time, which can lead to problems when using statistical software. In the end, it's the data analyst's choice whether to include zero as an event time period

and give it some meaning, or make event time jump from *−*1 to +1. Let's start with a simple case, in which all subjects become treated at some point. Here we don't have a control group of subjects that never become treated. Defining event time for subjects that become treated at one point is straightforward. It would be less straightforward with a control group of subjects who don't become treated; we'll discuss that in subsequent sections.

Without a control group, we do within-subject comparisons, analogously to a single after–before diff instead of a diff-in-diffs. In this case the event study estimates describe the patterns of preintervention changes and post-intervention changes in the outcome variable. If we see no changes right before a subject becomes treated, or those changes are similar to the usual trend or seasonality, we may conclude that those pre-intervention changes are a good counterfactual: without the intervention the outcome would have changed similarly. However, when we estimate significant pre-intervention changes, we have a problem: subjects were selected into the treatment after their outcomes changed in specific ways. Thus, even without the intervention, their subsequent outcomes may have changed differently, and the pre-intervention changes are not a good counterfactual. Thus, uncovering what tends to happen before as well as after the intervention can be useful.

To estimate the effect of the intervention, we need to specify an xt panel regression in first differences (FD) or fixed effects (FE). Let's write down an FD **event study regression** without confounder variables. Using data with only observations that become treated (for a time period between *smin* and *smax*), it is

$$\Delta y_{it}^F = \mathbf{a} + \sum_0^{s_{max}} \beta_s D_{is} + \sum_{s_{min}}^1 \gamma_s D_{i(-s)} \quad (24.1)$$

In this regression, the *Dis* variables are binary indicators for each event time period *s* (*D* stands for dummies). So, for example, *Di*<sup>1</sup> = 1 if the observation is for subject *i* and event time 1. Just as with any other xt panel regression, we can add other right-hand-side variables if we want to.

*β*0 shows the average change in the year of the intervention, *β*<sup>1</sup> shows the average change one year after, and so on, with *β<sup>s</sup>max* showing the change *smax* years after. *γ*<sup>1</sup> shows the average change one year before the intervention, and *γ<sup>s</sup>* shows the average change *smin* years before. *smax* and *smin* are the choices of the data analyst. *α* shows the average change across all other years: those after *smax* and those before *smin*. Data analysts may choose to cover all event time periods with the *D* dummies, in which case we wouldn't have an intercept in the regression (or leave one event time period out for a reference).

Just as with any FD regression, we can include covariates here, as well as their lags. For simplicity, we continue examining regressions without covariates. All interpretations would be similar with covariates, except we would condition on their values if we included them.

As an example, consider the effect of receiving an environmental certification, such as the ISO 14001, on toxic emissions by chemical firms. Firms choose whether and when to apply for a certification, so there is self-selection here. Suppose that we have yearly balanced panel data (say, for the 2009–2018 period) on the emission levels of many companies, none of which were certified in the beginning, but all became certified in one year or another within this time window. Let's define the event time as zero in the year when the firm got certified, negative before that, and positive after that. Suppose all firms in the data got certified between 2012 and 2016. Here we have seven pre-intervention years observed if certified in 2016, and fewer years if certified earlier. We have six post-intervention years observed if certified in 2012, and fewer years if certified later.

Suppose that we want to estimate the (log) change in emissions one year before the certification, in the year of the certification, and one to two years after the certification. The regression that can estimate those would have four dummies: three for event times 0 to 2, and one for event time *−*1: (Δ ln *yit*) *<sup>E</sup>* <sup>=</sup> *<sup>α</sup>* <sup>+</sup> *<sup>β</sup>*0*Di*<sup>0</sup> <sup>+</sup> *<sup>β</sup>*1*Di*<sup>1</sup> <sup>+</sup> *<sup>β</sup>*2*Di*<sup>2</sup> <sup>+</sup> *<sup>γ</sup>*1*D<sup>i</sup>*(*−*<sup>1</sup>). Here *<sup>s</sup>max* <sup>=</sup> <sup>2</sup> and *<sup>s</sup>min* <sup>=</sup> <sup>1</sup>.

In this example, *α* shows the trend: the average change in all other event time periods. *β*<sup>0</sup> shows the change in toxic emissions (in log points) in the year when companies got certified, on average, in addition to the trend (*α*); *β*<sup>1</sup> shows the average change one year after certification in addition to trend, *β*<sup>2</sup> two years after, and *γ*<sup>1</sup> shows the average change one year before certification in addition to trend. This specification makes sense if the change in toxic emissions deviates from its trend only in the *−*1 year to +2 year window around the certification.

Note that we would get the exact same results in this example if we left natural time as it was, without transforming it into event time, and we specified an FD regression with a contemporaneous term, two lags, and a lead. And that's true for all event studies: we can get the exact same estimates from an appropriately specified regression using xt panel data with natural time. So what's the difference, and when and why would we want to use this event time transformation?

One advantage is that the notation in event study regressions is more intuitive. Negative indices on the *D* binary indicators refer to changes before the intervention; positive indices refer to changes after the intervention. In contrast, when leaving time in natural units, changes before the intervention are captured by lead terms, while changes after the intervention are captured by lag terms. This is a minor advantage for experienced data analysts, but may be a great help for the audience to understand the results of the analysis.

Second, an apparent disadvantage is that the event time is not straightforward to define for subjects that never become treated. However, as we'll see, we can turn this into an important advantage: defining event time for untreated subjects forces us to think about the control group in an explicit way. It leads to conscious and transparent decisions about which untreated subjects to include in the control group and how.

Third, a disadvantage of the event study transformation is that it becomes more cumbersome to include variables that are related to natural time, such as time dummies for aggregate trends (Chapter 8).

With these advantages and disadvantages, the event time transformation is not always the best choice. We'll return to when to go for it after we discuss control group selection. But first, we illustrate the method using treated subjects only in our case study.

#### **Review Box 24.2 Event studies**

- *•* Event studies are a method to analyze the effect of an intervention (binary causal variable, or treatment) using xt panel data with subjects, some of which become treated during the time period covered in the data.
- *•* Event studies re-define time around the intervention: this is called event time.
- *•* Event studies provide a straightforward way to describe pre-intervention changes and postintervention changes among treated subjects.

## **24.B1 CASE STUDY – Estimating the Impact of Replacing Football Team Managers**

#### *Question, data, event study with treated teams only*

In this case study we explore the extent to which replacing the manager of an underperforming football (soccer) team leads to better team performance. Football managers are best thought of as coaches with a broad responsibility. When a professional football team performs below expectation, one of the options the team can consider is replacing its manager. The expected effect of manager replacement is obviously interesting for the teams themselves, but it also helps sports bettors and fans to form expectations about team performance.

Besides football, or sports more generally, this question is relevant for all organizations with a person in a managerial role with high potential impact on the performance of the organization, including for-profit companies, non-governmental organizations, and governments and municipalities. Analyzing sports is helpful because we have good measures of performance. For sports fans, it's also interesting in its own right.

Here is a thought experiment that helps clarify the intervention and what we mean by an effect. Take many teams that have performed below expectations for some time, say six games, during the season. Replace the manager in half of them with a new manager who is available. Record the performance of the teams for some time again, say 12 games. The average treated outcome is the average performance among teams whose managers were replaced. The average untreated outcome is the average performance among teams whose managers weren't replaced. The difference between these averages shows the average effect of replacing a manager.

Note a few details in this thought experiment. First, the subjects are not random teams: they are teams that have underperformed for some time. Second, new managers must come from somewhere: they should be available to replace the managers that left. And third, manager replacement takes place during the season, not at the end of the season. The first choice makes our thought experiment in line with our question: it's about replacing a manager due to inadequate team performance not for some other reason. Second, we need to keep in mind that the replacements should come from a pool that is relatively limited, and this is a constraint that may make the effect less positive. The third choice is for making the intervention more specific and linking our thought experiment to our measurement strategy. When managers are replaced between seasons, many other things may change, including, most importantly, the players themselves. Focusing on replacement within seasons isolates the intervention from other potential changes.

Before jumping into the analysis, let's think about what effects we can expect and why. We may expect a positive effect: the new manager shakes up the team, gives confidence, thus performance improves compared to what it would be without replacing the manager. But we may also expect a negative effect, or no effect, in the short run, even if the effect is positive in the longer run, because that positive effect may take time to build. Alternatively, replacing the manager may have no effect on team performance, neither in the short run nor in the long run. In this case, performance after replacing a manager would be the same as what it would have been, had the manager not been replaced. A version of this case is mean reversion: after a run of bad luck, things go back to normal, which would seem like an improvement, whether the manager is replaced or not. A manager that is replaced even though that had no real effect would be a little like a sacrifice to bring good weather. Some sports analysts call this possibility ritual scapegoating. But note that all, or some, of the effects we listed may happen simultaneously. In particular, mean reversion and a positive longterm effect may exist at the same time. In this complex case, we would expect team performance to increase even without replacing the manager, but replacing the manager improves it even more in the long run.

Our data is observational, without randomized interventions. So the most important question is the sources of variation in the causal variable: why is it that some teams replace their managers in the middle of a season, while others don't? And are those sources endogenous or exogenous?

Performance below expectations is an important source of variation in whether a manager is replaced. It's also endogenous, as past performance is likely related to future performance – for example, through mean reversion. Another source is whether a suitable manager replacement is available when the team wants to replace its manager. This may be an exogenous source. Conflicts between managers and others in the management team may also be a source of variation, and it's likely an endogenous source. Thus, of the various sources of variation, most are likely endogenous. But there may be exogenous sources as well, which is encouraging, because it makes estimating the effect of manager replacement possible, at least in principle.

We use the football dataset in this case study. It comes from the English Premier League (EPL), one of the top professional football (soccer) leagues in the world. Our data includes all games in 11 seasons (2008/9 through 2018/9) and who the team manager was at each game. We constructed this data from two tidy data tables, one on team–games and one on managers; we explained the source and construction of this data in the **Identifying successful football managers** case study in Chapter 2. (Note that in each season there are 20 teams, and teams from the second division replace the bottom three performers after each season. Within each season, each team plays with every other team twice.)

One row in the data table we use for this case study is a team–game observation: one team playing one game. Thus, each game is featured twice in this data table, once for each of the two teams. There are 8360 observations in the data, 760 in each season (38 games for each of the 20 teams in a season). The number of team–seasons is 220: each of the 11 seasons had 20 teams. There are 36 teams altogether in this data; 7 played in each of the 11 seasons in the EPL, 2 played in only one of the 11 seasons, and the rest played in more than one but less than 11 seasons. The most important variables are the team and season identifiers, the game number for the team (starting with one at the beginning of each season and ending with 38), the identifier of the manager, and the points the team achieved (0 for loss, 1 for draw, 3 for win).

In our data, about one quarter of the games end with a draw (1 pt), while the rest are won by one of the teams. This implies an average point per week rate of 1.38.

We created a binary variable that denotes a manager change within the season. There are 94 manager changes in the data. To be able to analyze pre-intervention changes and post-intervention changes in performance, we need manager changes with enough games the team played both before and after it. We decided to analyze 12 games before and 12 games after the change, within the same season. Thus, we selected only changes that occurred between game 13 and game 26 of the 38 games each team played in each season, and we didn't select games that were preceded or followed by another manager change within 12 games. This resulted in 33 of the 94 manager changes meeting the analysis criteria; these 33 manager changes are the interventions we analyze. Figure 24.3 shows the number of interventions by game in the season in our data. There are no interventions before the 13th game and after the 26th game, because we defined interventions having at least 12 games before and 12 games after the manager change. The number of interventions between the 13th and the 26th game is distributed relatively evenly.

![](_page_11_Figure_5.jpeg)

**Figure 24.3** The numbers of manager changes by game number

**Note:** The numbers of interventions by game week. Interventions are manager changes with 12 games before and after in the season without another manager change.

**Source:** football dataset. English Premier League, 11 seasons from 2008–2009 to 2018–2019. N=33 manager changes.

With the interventions selected, let's define the event time variable. We set event time for +1, +2, ..., +12, for the games with the new manager and *−*1, *−*2, *. . .*, *−*12, for games before the new manager took over. Note that we decided not to have zero here, because manager changes happen between games.

We examine points, our performance measure, for 1 to 12 games before the intervention and 1 to 12 games after the intervention. The way we defined interventions makes sure that we have observations for all of these 24 event time periods for all interventions: a balanced panel in terms of event time.

Figure 24.4 shows those averages (over the 33 cases) by event time. It adds four lines for averages of 6 games: *−*12 to *−*7, *−*6 to *−*1, <sup>+</sup>1 to <sup>+</sup>6, and <sup>+</sup>7 to <sup>+</sup>12. The graph includes a vertical dashed line at zero where there are no data points.

![](_page_12_Figure_5.jpeg)

**Figure 24.4** Average points before and after manager replacement

**Note:** Average points (wins 3 pts, draws 1 pt, losses 0 pt; over 33 events) before and after manager change by event time (games before/after the manager change). Six-week average lines added.

**Source:** football dataset. English Premier League, 11 seasons, balanced panel of 12 games before and after the 33 manager changes. N=792 team-games.

The figure shows three important patterns in pre-intervention outcomes. First, teams that ended up replacing their manager had lower points than average already 7 to 12 to games before the event: an average of 1.16 points compared to the overall average of 1.38. Second, they then experienced a drop to an average of 0.71 points for the next six games. And, third, even among those six games, they achieved only 0.15 points in the game immediately preceding the manager change. This pattern suggests that managers tend to be changed for below-average performing teams sliding into even worse performance, and the change itself happens after a lost game (or, exceptionally, a draw). When thinking about a control group to estimate a counterfactual, we need to keep these patterns in mind.

It turns out that this phenomenon, the drop in average outcome before the intervention, is a common feature of interventions. It's also called the **pre-intervention dip** or **Ashenfelter's dip** after the economist who first discovered it and understood its importance.

After the manager change, performance tends to bounce back to close to the overall league average (1.38), or slightly below that, and stays around that level for at least 12 games (1.36 points in the first 6 games; 1.29 points for the next six games).

So we see a substantial increase in average performance after managers are replaced. But the pre-intervention changes are substantial, too, suggesting strong selection into which team replaces a manager and when. That is of course not surprising. But it also means that we can't get a good estimate of the effect of manager replacement by analyzing this sample, consisting only of teams that replaced their managers.

The question, of course, is the counterfactual: how average performance would have changed if the managers weren't replaced. To answer this question, we need to select an appropriate control group.

# **24.5 Selecting a Control Group in Event Studies**

Examining pre-intervention trends in *y* using the event study approach can reveal important preintervention changes. To have a chance of satisfying the parallel trends assumption, we need a control group with similar pre-intervention changes in *y*. But the observations that could make up the control group don't have an intervention. How can we find subjects with pre-intervention changes that are similar to what we see in the treated group, if those subjects didn't experience an intervention?

In the comparative case studies, the answer is straightforward: examine what happened to potential control subjects before the point in calendar time when the intervention happened in the treated subject (1988 in the California tobacco tax example, 2010 in the Haiti earthquake). However, with many subjects becoming treated at different times, that would be cumbersome.

Instead, therefore, many data analysts select the control group by focusing on the average patterns of pre-intervention outcome changes in the treatment group, and possibly other variables. In effect, this means defining **pseudo-interventions**: points in time for untreated subjects that are preceded by changes in *y* that are, on average, similar to actual pre-intervention changes among treated subjects.

Let's go back to our example of chemical firms receiving an environmental certification, and the effect of this certification on subsequent toxic release. Suppose that we see that firms that become treated are larger than average, and they had a more negative pre-treatment trend. That more negative pre-treatment trend means that they reduced their toxic release more than average through the entire pre-treatment time period. Suppose, moreover, that these firms reduced their toxic release even more in the year before they got certified. An appropriate control group would consist of firms with a similar pattern of pre-treatment emissions beside being from the same industry and of the same size.

This approach to selecting a control group is similar, in spirit, to the synthetic control method: the control group is defined to provide similar pre-intervention patterns. We use no data after the intervention to define the control group.

With the appropriate control group, and a pseudo-intervention time for each control subject, we can define event time for them just as we did for treated subjects. Then we can estimate an event-time regression to estimate average changes in *y* before and after the intervention, separately for treated and untreated subjects. Building on the event study regression we specified for treated subjects only, we would add an interaction term to the dummy variables of pre-intervention and post-intervention time periods:

$$\begin{aligned}\Delta y_{it}^E = a + \sum_0^{s_{\max}} \beta_s D_{is} + \sum_{s_{\min}}^1 \gamma_s D_{i(-s)} \\+ \eta_{treated} i + \sum_0^{s_{\max}} \delta_s_{treated} i \times D_{is} + \sum_{s_{\min}}^1 \varphi_s_{treated} i \times D_{i(-s)}\end{aligned}\quad (24.2)$$

In this regression, the *β* coefficients show the average post-intervention changes among untreated subjects – for them, these are the average changes after their designated pseudo-interventions. The effect estimates are the *δ* coefficients: they show the average difference in post-intervention changes between treated and untreated subjects, corresponding to the time period of the treatment (*δ*0), the first time period after the treatment (*δ*1), and so on.

*α* is the trend among untreated subjects, while *η* is the difference between the trends among treated and untreated subjects. If the control group was selected appropriately, the trend before the intervention will be the same in the two groups. If, in addition, the post-treatment dummies cover all time periods in which the changes are different, the overall trends should be very similar in the remaining event time periods. Thus, *η* should be close to zero. The *γ* coefficients show differences in pre-intervention changes from trend among untreated subjects (their pre-pseudo-intervention changes), and the *φ* coefficients show how those differ for treated subjects. Again, the *φ* coefficients should be close to zero if the control group selection was successful, in the sense that it has similar changes before the pseudo-interventions as the actual pre-intervention changes among treated subjects, on average.

#### **Review Box 24.3 Selecting a control group for event studies**

- *•* Selecting a control group of untreated subjects is necessary to estimate the counterfactual: what would have happened to treated subjects without the treatment.
- *•* In event studies, we define the control group by defining pseudo-interventions.
- *•* Pseudo-interventions are event time periods for untreated subjects that are preceded by changes in outcomes that are similar, on average, to pre-intervention changes in outcomes among treated subjects.

# **24.B2 CASE STUDY – Estimating the Impact of Replacing Football Team Managers**

#### *Event study analysis with a control group of pseudo-interventions*

In the first part of our case study we identified 33 manager changes in the data that were preceded and followed by 12 games with the same manager in the same season. We defined event time around the changes: *−*12 to *−*1 before, and <sup>+</sup>1 to <sup>+</sup>12 after, leaving out zero. We plotted average performance (points) for each event time separately, and in six-game intervals, in Figure 24.4. We identified three important patterns in pre-intervention performance: points were slightly lower than average 7–12 games earlier (1.16 instead of 1.38); this was followed by a strong dip so that points 1–6 games earlier were substantially lower (to 0.71); the game before the manager change was a loss for almost all teams (point average 0.15).

We saw a large increase in average performance after the manager change, back to the overall average. Because of the strong pre-intervention patterns in performance, we can't simply attribute these post-intervention changes to the manager change. Instead, we need an explicit estimate of the counterfactual: how would post-intervention performance have changed if the manager hadn't been replaced.

To have a counterfactual estimate, we need a control group. A good control group would consist of 24-game intervals within a season for teams that didn't replace their managers during this time. The middle of these 24-game intervals would be the time of the pseudo-intervention. For this control group to have the potential to give a good counterfactual estimate, it needs to exhibit the same average patterns before the pseudo-intervention as the average pre-intervention patterns we documented for manager changes. Those patterns were lower than average points 12 to 7 games preceding the intervention, even lower average points 1 to 6 games before the intervention, and a lost game (or, rarely, a draw) just before the intervention.

To define such a control group, we searched for 24-game intervals for teams in seasons without any manager change. In particular, we searched for games that were preceded and followed by 12 games or more in the season and met three criteria. Average points per game for 7 to 12 games before them was between 5 and 8 points over 6 games (average points per game: 0.83–1.33); the dip for the 1 to 6 games before was between a total dip of 1 to 8 points over 6 games (average points per game: 0.17 to 1.33); and the game before had zero points (i.e., the team lost).

These criteria made sure that the six-game averages were almost exactly the same as the corresponding six-game pre-intervention averages in the treatment group. This selection resulted in 132 candidates for the pseudo-interventions and the 24-game-window around them. Some of them had overlaps with each other, for the same team in the same season. When there was more than one candidate game within the same season for the same team, we selected the first one in the season. The result was 67 pseudo-interventions, each with 12 games before and after them with the same manager.

We made many choices when we selected this control group. The results of these choices were a close replication of the pre-intervention patterns, averaged within the control group of teams that did not replace their managers. We could have made different choices, and some alternative choices could have achieved similar results in terms of pre-intervention patterns. But the choices we made were transparent. You are invited to check the robustness of the results to different choices when selecting the control group.

Figure 24.5 shows the results. It is similar to Figure 24.4 but here we add the average points for the control group by their event time (games before and after the pseudo-intervention).

The figure shows that the pre-intervention patterns are very similar in the two groups, on average. That's by construction: we selected pseudo-interventions to make this happen. The only notable discrepancy we see is a larger spread of the point averages by event time around the six-game averages in the control group (the dots around the lines). That's especially visible for game

*−*3, where the average points value is 1.2 in the control group and 0.8 in the treatment group. Looking at post-intervention changes, the treatment and control averages are very similar, again. Pre-intervention averages are similar by construction. But nothing in the definition of the control group used data from after the intervention, or pseudo-intervention. The post-pseudo-intervention averages are our estimates of the counterfactual: how team performance would have changed if the manager had not been replaced. According to our results, they would have changed the same way.

![](_page_16_Figure_6.jpeg)

**Figure 24.5** Average points before and after manager change and pseudo-intervention

**Note:** Average points (wins 3 pts, draws 1 pt, losses 0 pt) by event time (games before/after the management change). Six-week average lines added. Interventions: blue dots and lines. Pseudo-interventions: green dots and lines.

**Source:** football dataset. English Premier League, 11 seasons, balanced panel of 12 games before and after 33 manager changes and 67 pseudo-interventions. N=2400 team-games.

We can estimate the same results in a regression. Regression estimates complement the visualization by giving numeric estimates together with standard errors. To produce simple and easy-to-interpret results, we aggregated event time into six-game intervals. Each intervention and pseudo-intervention is preceded by two of those six-game intervals, and followed by another two of those six-game intervals. Thus, for each intervention and pseudo-intervention, we have four observations.

This is a balanced xt panel dataset, with 100 team–season observations (33 interventions and 67 pseudo-interventions), each observed 4 times. We specified an FD regression for this data. Here the change in points is the change between the six-game averages. For each team–season observation we have three changes in the data. The FD regression approach implies that differences between average team performance don't matter; it's the changes that are compared across teams (Chapter 23).

First we estimated a regression separately for the actual manager changes: <sup>33</sup> *×* <sup>3</sup> <sup>=</sup> <sup>99</sup> observations (three first differences from the four time periods). Then we estimated an analogous regression for the pseudo-interventions: <sup>67</sup> *×* <sup>3</sup> <sup>=</sup> <sup>201</sup> observations. The third regression combines them, including the interaction with treatment. The regression includes the following binary variables: *treat* for team–season with actual manager changes (the treatment group), *post*<sup>1</sup>*−*<sup>6</sup> for 1 to 6 games after the intervention, or pseudo-intervention, and *post*<sup>7</sup>*−*<sup>12</sup> for 7 to 12 games after the intervention, or pseudo-intervention. The formula for this combined regression is

$$\Delta y^E = \beta_0 + \beta_1 post_{1-6} + \beta_2 post_{7-12} + \beta_3 treat + \beta_4 treat \times post_{1-6} + \beta_5 treat \times post_{7-12} \quad (24.3)$$

Here the intercept, *β*<sup>0</sup> , shows the average change in points in the reference time period, from 7– 12 games before to 1–6 games before, for pseudo-interventions. *β*<sup>1</sup> shows the average change in points from 1–6 games before to 1–6 games after, in addition to *β*<sup>0</sup> . *β*<sup>2</sup> shows the average change in points from 1–6 games after to 7–12 games after, again, in addition to *β*<sup>0</sup> . Thus, the change from 1–6 games before the pseudo-intervention to 1–6 games after it is *β*<sup>1</sup> + *β*<sup>0</sup>

*β*3 shows the difference between the treatment and control group in terms of average point change from 7–12 games before to 1–6 before. If we selected the control group well, this should be close to zero.

The effect estimates are *β*<sup>4</sup> and *β*<sup>5</sup> . They show the difference between treated and control in average point changes from the six-game-interval before to the six-game-interval after, and the change from the six-game-interval after to the next six-game interval.

Table 24.1 shows the results of the regressions. The first column shows the estimates for the treatment group, the second column for the control group, and the third column for the two together. When estimating the regressions separately for the control group (column 2), the estimates are identical to the corresponding coefficients in the regression that combines treated observations (column 3). Treatment group estimates (column 1) are identical to the sums of the coefficients on the corresponding variables and their interaction with the treated variable. Standard errors are clustered at the season–team level to allow for serial correlation.

**Table 24.1** The effect of replacing managers: FD regressions with changes between six-game-average points

| Variables                  | (1)<br>Treatment  | (2)<br>Control    | (3)<br>Treatment + control |
|----------------------------|-------------------|-------------------|----------------------------|
| <i>post 1 – 6</i>          | 1.11**<br>(0.19)  | 1.06**<br>(0.09)  | 1.06**<br>(0.09)           |
| <i>post 7 – 12</i>         | 0.37*<br>(0.16)   | 0.34**<br>(0.09)  | 0.34**<br>(0.09)           |
| <i>treated</i>             |                   |                   | −0.00<br>(0.10)            |
| <i>treated × post 1–6</i>  |                   |                   | 0.04<br>(0.20)             |
| <i>treated × post 7–12</i> |                   |                   | 0.04<br>(0.18)             |
| Constant                   | −0.45**<br>(0.10) | −0.45**<br>(0.03) | −0.45**<br>(0.03)          |
| Observations               | 99                | 201               | 300                        |
| R-squared                  | 0.33              | 0.42              | 0.39                       |

**Note:** Treatment: manager change within the season; control: pseudo-intervention; see text for more detailed definitions. Clustered standard error estimates in parentheses. \*\* *p <*0.01, \* *p <*0.05.

**Source:** football dataset. English Premier League, 11 seasons, balanced panel of 12 games before and after 33 manager changes and 67 pseudo-interventions.

The coefficients in column (1) show that average points dropped by 0.45 between 7–12 and 1–6 games before manager change in the treated group (the constant), it increased by 0.66 (*−*<sup>0</sup>*.*<sup>45</sup> <sup>+</sup> 1*.*11) for the first six games after the change, and it decreased from the first six games to the next six games after the intervention by 0.08 (*−*<sup>0</sup>*.*<sup>45</sup> <sup>+</sup> <sup>0</sup>*.*37). Column (2) shows that the corresponding changes were very similar in the control group around the pseudo-intervention: *−*<sup>0</sup>*.*45, *−*<sup>0</sup>*.*<sup>45</sup> <sup>+</sup> <sup>1</sup>*.*<sup>06</sup> = +0*.*61, *−*<sup>0</sup>*.*<sup>45</sup> <sup>+</sup> <sup>0</sup>*.*<sup>34</sup> <sup>=</sup> *−*<sup>0</sup>*.*11. To better see these calculations, you are invited to compare them to the numbers shown in Figure 24.5.

The post-intervention changes are very similar in the treatment and control groups. The coefficient estimates are close if estimated separately (columns 1 and 2), and the interaction terms, which show their differences explicitly, are small (column 3). These results are, of course, the same as we have seen in Figure 24.5.

What can we conclude for our question: the effect of replacing a manager within the season? Our results suggest that game performance is expected to improve after changing manager: comparing six games before and after the intervention, we found a large improvement. However, we found the exact same average improvement among teams that experienced a similar pattern of declining performance but didn't replace their manager.

Does this mean that replacing the manager has no effect on team performance? If the control group gives a good counterfactual estimate, the answer is yes: replacing the team manager doesn't improve team performance, on average. That would still allow for a few replacements to produce positive, above average effects, but then also some replacements would produce below-average, here negative, effects.

But this is not a controlled experiment. We estimated the counterfactual from pseudointerventions from observational data: teams that experienced similar average decline in their performance but didn't replace their managers. Why they didn't replace their manager, we don't know. Maybe they did something else to improve performance. Maybe they expected performance to bounce back, because they knew it wasn't because of the manager. (For instance, a losing streak was understood to come from playing top teams in a row.) These would be endogenous sources of variation in manager replacement, and they would lead to our control group not giving a good estimate of the counterfactual. But some of the reasons why such teams didn't replace their managers may be due to exogenous reasons, such as the unavailability of a suitable replacement, or random decisions on team boards. Ideally, it would be great to condition on the endogenous sources of variation, or, even better, focus on the exogenous sources, as instrumental variables (Chapter 21, Section 21.9).

In any case, our results don't provide any evidence supporting the notion that team performance is expected to improve after replacing a manager in the middle of a season. That may be because our counterfactual isn't good, and we would need better data to get a better control group. However, the results are informative even if they aren't good estimates of the average effect of replacing managers. In particular, they point to the importance of mean reversion. Bad periods are often followed by average ones, which are a lot better. As bad periods often yield managerial change, this could be seen as a causal effect, even if all changes are caused by other things. Any attempt to estimate the true effect of manager change has to address mean reversion.

What did we learn from this case study about the event study approach? We saw how we can use it to study the causal effect of interventions affecting several subjects at different time periods. We showed how to create event time and present pre-intervention changes and post-intervention changes with the help of the event time. Finally, we discussed how to select a control group, by defining pseudo-interventions that follow the same average changes as the pre-intervention changes for treated subjects. It is worth noting that both the synthetic control and the event study methods are related to matching: we use some algorithm to find control subjects. In the matching methods we saw in Chapter 21, we sought control subject(s) for each treated subject. For the event study here, we took a related but different route, and found a group of control subjects that are on average similar to the treated subjects.

Finally, note that we made many decisions during this analysis. Some of those were arbitrary to some extent, in the sense that we could have made other decisions that would have been equally sensible. In particular, we could have defined a different window around interventions and pseudo-interventions instead of 12 games before and after. We could have looked at different aggregates of event time, instead of the six-game averages. We could have chosen averages for each game before the intervention to be similar in the control group. We could have chosen different ranges to select our control group. But we made all of those decisions in a transparent way. We should carry out a thorough robustness check to see if we get the same main result of zero post-intervention differences with different, but equally sensible, decisions. We leave this as a data exercise.

### **24.6 Main Takeaways**

When estimating the effect of an intervention using xt panel data, sometimes it's better to select a subset of non-treated observations to serve as a control group.

- *•* To estimate the effect of an intervention for a single subject, we can estimate the counterfactual using the synthetic control method.
- *•* With an intervention affecting many subjects at different times, we can carry out an event study with the help of a control group of comparable pseudo-interventions.

# **PRACTICE QUESTIONS**

- **1.** What's a comparative case study? Give an example.
- **2.** What's the donor pool for the synthetic control method? In a typical case, are all members of the donor pool used to construct the synthetic control? Give an example.
- **3.** What kind of causal variables in what kind of data can be used in an event study method? Give an example.
- **4.** What's the difference between natural time and event time in xt panel data? Give an example.
- **5.** What's a pseudo-intervention in an event study, and what do we use pseudo-interventions for? Give an example.
- **6.** A control group of pseudo-interventions has similar pre-intervention average changes in the outcome variable as the intervention group. Is this a good thing? Why or why not? Does this make the effect estimate good? Why or why not?
- **7.** What's mean reversion, and why does it make effect estimation hard? Give an example.
- **8.** Consider our Haiti earthquake case study. We know that total GDP fell by 0.4 billion US dollars in the year of the earthquake. Why can't we say that the effect of the earthquake was a 0.4 billion dollar decrease? Why do we need a (synthetic) control to measure the effect instead?
- **9.** Consider our Haiti earthquake case study. With the results of the synthetic control method, how would you estimate the effect for 2011 if you knew the GDP of Haiti, Burundi, Cameroon, Liberia, Moldova, and Togo in 2011?
- **10.** Consider our Haiti earthquake case study, and Figure 24.2. Explain how the left and right panels of the figure are related.
- **11.** Suppose that you want to estimate the effect of the German unification in 1990 on the GDP of West Germany. Explain how you would set up a synthetic control method to do that.
- **12.** Consider our football manager replacement case study. Explain why mean reversion is a problem there, what we did about it, and whether our solution solved the problem.
- **13.** Suppose that you want to estimate the effect of shortening the work week to four days on employee performance in a large company with several offices. All offices introduced the four-day work week within the same year, but in different months. You have monthly data on employee performance in all offices. Describe an event study that could estimate the effect, and discuss whether you think it would give a good estimate.
- **14.** Suppose that you want to estimate the effect of retirement on food expenditures, using panel data on many people who worked at baseline and retired at some point. Define event time for

this data, write down a regression (in first differences without a control group) that can estimate pre-intervention changes and post-intervention changes, and interpret its coefficients.

- **15.** Consider our case study **How does a merger between airlines affect prices?** in Chapter 22. To estimate the effect of the merger, we used data on all markets before and after the merger took place. Alternatively, we could have used only some of the markets in the control group. Explain when and why that would make sense, and give a simple example of doing it.

# **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the same haiti-earthquake dataset that we used in the **Estimating the effect of the 2010 Haiti earthquake on GDP** case study. Carry out robustness checks: estimate the effect with at least three other specifications, using a shorter time period before the intervention, using a narrower set of donor pool countries, and using different variables. Visualize your estimates similarly to Figure 24.2b. Compare your results to the findings in the case study, and discuss your results. [\*]
- **2.** Use the same haiti-earthquake dataset that we used in the **Estimating the effect of the 2010 Haiti earthquake on GDP** case study. Estimate the effect of the earthquake on total population and GDP per capita. Visualize your estimates similarly to Figure 24.2b. Discuss your results. [\*\*]
- **3.** Use the data provided by Abadie et al. (2015) and replicate their estimate of the effect of German reunification on West German per capita GDP using their synthetic control method. In particular, verify the composition of the synthetic control West Germany and replicate their Figure 3. [\*\*]
- **4.** Use the same football dataset that we used in the case study **Estimating the impact of replacing football team managers**. Carry out robustness checks. Instead of examining 12 games before and after the intervention, examine a different window and consider different averages instead of six-game averages. Select the balanced panel of interventions accordingly; reproduce the equivalent of Figure 24.4; define appropriate pseudo-interventions and select a control group of them; and estimate the effect of manager replacement with the help of this control group. Reproduce Figure 24.5 and Table 24.1, interpret and discuss the results, and compare them to the results in our case study. [\*\*]
- **5.** Use the same football dataset that we used in the case study **Estimating the impact of replacing football team managers**. Estimate the effect of replacing the manager using the unbalanced panel. In particular, define treatment as the replacement of the manager whenever it happens during the season. If a team replaces its manager more than once in a season, consider the first replacement only, and drop all games after the second manager replacement. Reproduce the equivalent of Figure 24.4; define appropriate pseudo-interventions and select a control group of them; and estimate the effect of manager replacement with the help of this control group. Reproduce Figure 24.5 and Table 24.1, interpret and discuss the results, and compare them to the results in our case study. [\*\*]

# **REFERENCES AND FURTHER READING**

Perhaps the best-known synthetic control study is Abadie et al. (2010). This study examined the effect of the increased tobacco tax in California in 1988 on subsequent cigarette sales, the example we used in our chapter. Another important introduction to the method is Abadie et al. (2015). A nice paper using the synthetic control method is Alrababa'h et al. (2019), who study the effect of the arrival of Mohamed Salah, an Egyptian striker, at Liverpool FC, on social attitudes towards Muslims.

Our **Estimating the effect of the 2010 Haiti earthquake on GDP** case study is based on the study

of Best & Burke (2019). We used the same data source and followed their approach. Our case study of replacing football managers is related to a few papers, such as Paola & Scoppa (2012), Besters et al. (2016), and Buinsfold & ter Weel (2003).

Our example of the effect of firms adopting environmental certification was inspired by a series of studies analyzing this effect in various countries, such as Gomez & Rodriguez (2011) for

Spain.