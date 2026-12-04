# **21 Regression and Matching with Observational Data**

**How to use regression analysis and matching to condition on confounder variables in practice**

### **Motivation**

Many firms are owned by their founder or family members of their founder. You want to uncover whether such founder/family-owned firms are as well managed as other kinds of firms and, if there is a difference, how much of that is due to their ownership as opposed to something else. You have cross-sectional observational data on firms and their management practices, and you estimate a difference using simple regression. But is that difference due to founder/family ownership? In particular, can you use multiple regression to get a good estimate of the effect of founder/family ownership? If not, can you tell whether your estimate is larger or smaller than the true effect?

You want to estimate the effect of foreign ownership of football (soccer) clubs in Europe on their performance. You have data on all football clubs from many European countries. But foreign ownership is more prevalent in some kinds of clubs than in others, depending on the country, the division, and the size of the city of the clubs. In particular, not all countries allow foreign ownership of football clubs, and foreign ownership tends to be more prevalent in upper division clubs in larger cities. Do these issues pose a problem for your analysis? If yes, how should you address them?

In Chapter 19 we discussed that, in principle, data analysts can uncover the effect of an intervention using observational data by conditioning on confounders. We also emphasized the practical difficulties of this approach, stemming from the fact that real-life data rarely includes variables that are good measures of all potential confounders. But we argued that even though the ideal is rarely attainable, conditioning on confounder variables in the data can help understand what the true effect may be.

In this chapter we discuss how to condition on potential confounder variables in practice, and how to make sense of the results when our question is causal. We start with our old friend, the multiple linear regression (introduced in Chapter 10), and discuss how to select the variables to condition on and how to decide on their functional form. We then turn to matching, which is an intuitive alternative that turns out to be quite complicated to carry out in practice. Matching can detect a lack of common support (when some values of confounders appear only among treated or untreated observations). However, with common support, regression and matching, when applied according to good practice, tend to give similar results. We also give a very brief introduction to other methods: instrumental variables and regression-discontinuity. These methods can give good effect estimates even when we don't have all confounders in our data, but they can only be applied in specific circumstances.

This chapter reviews methods that can be used for all kinds of observational data, including crosssectional data, time series data, and panel data. However, data with a time series dimension, especially panel data, offers additional opportunities, which call for more specific methods. We'll discuss those in Chapters 22, 23, and 24.

The case study in this chapter, **Founder/family ownership and quality of management**, investigates whether the fact that a company is owned by its founder or their family affects the quality of management. The case study uses the wms-management-survey dataset, which is cross-sectional observational data from the World Management Survey that we described in Chapter 1 and used in Chapter 4. It illustrates how to think about confounders and what's measured from among them in the data, how to estimate effects by regression and matching, and how to think about whether and how our estimate may be biased relative to the true effect.

### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* formulate a thought experiment that would uncover the effect of a causal variable;
- *•* think about the sources of variation in the causal variable in the data, whether they are exogenous or endogenous sources;
- *•* estimate the effect using multiple linear regression, by selecting the appropriate right-hand-side variables and their functional form;
- *•* understand analyses using exact matching and matching on the propensity score, and understand the potential issues with such estimates;
- *•* think about how to sign the bias of an effect estimate that is due to the fact that not all endogenous sources of variation are conditioned on;
- *•* understand the idea of instrumental variables and regression-discontinuity, and identify situations in which they may be applied.

## **21.1 Thought Experiments**

Data analysts turn to observational data to answer causal questions when they can't run an appropriate experiment. Often there is not enough time or resources to carry out an experiment. Sometimes an experiment would require controlling for too many things that would make external validity too low. Sometimes an experiment would be impossible to run due to ethical concerns.

Even in such cases, with no actual experiment to run, it is good practice to think about an experiment that could help uncover the effect we are after. These are called **thought experiments**: experiments that are designed but not carried out.

It is good practice to think through a thought experiment when doing causal analysis on observational data, for several reasons.

First, a thought experiment can clarify the details of the intervention: the subjects, the treatment variable, the outcome we want to examine, and how it compares to the causal variable in the data. This helps understand what we mean by being treated and untreated and thus what the counterfactual outcome could be.

Second, it can help understand the mechanisms through which the causal variable may affect the outcome. Understanding what mechanisms may play a role is important for various reasons, including identifying the variables that we should not condition on.

Third, a thought experiment helps understand how the ideal situation compares to what we have: how a hypothetical random assignment compares to the sources of variation in the causal variable in our data.

### **Review Box 21.1 Thought experiment**

- *•* <sup>A</sup> thought experiment is an experiment that is designed in some detail but not carried out.
- *•* Thought experiments help data analysts to:
  - *◦* clarify the subjects, the intervention, the outcome, and the counterfactual outcome;
  - *◦* clarify the mechanism(s) of interest;
  - *◦* contrast random assignment with the actual sources of variation in the causal variable in their data.

## **21.A1 CASE STUDY – Founder/Family Ownership and Quality of Management**

### *Question, thought experiment, data*

In this case study we investigate whether the fact that a company is owned by its founder, or their family members, has an effect on the quality of management. In other words, we want to know whether founder/family-owned companies are better or worse managed than other firms, on average, because of their ownership.

This is a causal question, and we are after an average effect. Let's think through a **thought experiment**. The subjects of this thought experiment are companies. The intervention is a change in company ownership. For this, we need a subject pool with the same ownership, and we need to randomly assign some of them to change their ownership.

In fact, we should be more precise about the intervention and how it affects ownership. To change ownership, the owners would sell their stake to other investors – either directly, or indirectly by listing their company on a stock exchange. Thus, the effect of the intervention would be a form of ownership that can be the result of such sales.

In real life, founder/family-owned firms can and do sell their shares to other investors, whereas other forms of ownership rarely change to founder/family ownership. So the intervention works in one direction, from founder/family ownership to other ownership, but not the other. Moreover, this thought experiment puts a restriction on the form of ownership after the intervention: some types of ownership are unlikely to emerge, such as ownership by the government or municipalities. We should keep this in mind when working with observational data that includes companies with such forms of ownership.

Therefore, in the thought experiment, we would take all founder/family-owned companies, randomly choose half of them, and make them sell their stakes to whoever might want them. (This is a thought experiment so we may as well assume perfect compliance: treated companies receive offers that they don't refuse.) As a result of the intervention, untreated companies remain in founder/family ownership, while treated companies have other forms of ownership, such as other private individuals, dispersed shareholders, and private equity. With enough time elapsed after the intervention, such as one or two years, we would measure the quality of management among treated and untreated firms. The difference between their average quality scores would show the average effect of giving up founder/family ownership.

Note that the intervention in this thought experiment is the opposite of what the original question would imply. The question is about the effect of founder/family ownership, while the intervention is changing ownership from founder/family to something else. This is an additional step of thinking, which, although pretty straightforward, can lead to confusion. To avoid that, we'll focus on the opposite of the effect identified in our thought experiment: remaining founder/family-owned. Thus, we will examine the effect of founder/family ownership on the quality of management, and by that we'll mean the average effect of founder/family firms not selling their shares to other investors.

We use the wms-management-survey dataset which is cross-sectional observational data from the World Management Survey. The World Management Survey is an international project that collects data on management practices from many companies and organizations across various industries and countries. We discussed the details of this survey, along with the quality of its data, in the case study **Management quality and firm size: data collection** in Chapter 1, and we used a subset of this data in the case study **Management quality and firm size: describing patterns of association** in Chapter 4.

The data we use in this case study was collected between 2004 and 2015. It is a cross-section of 10 282 firms in manufacturing from 24 countries. Thus, this is observational cross-sectional data. As we described in Chapter 1, Section 1.8, the survey aimed to get a representative sample of firms of medium size within the included countries. The countries themselves are not a representative sample of the world: they are mostly rich countries, including the USA and countries from Western Europe, complemented by large Latin American countries and India.

The outcome variable is the management score. Recall from Chapter 1 that this score is the average of 18 scores that measure the quality of specific management practices. Each score is measured on a 1 through 5 scale, with 1 for worst practice and 5 for best practice.

The causal variable is founder/family ownership. The ownership variable in the data is quite detailed, with 11 categories. From the many categories we created a binary variable that is 1 if the firm is founder-owned or family-owned and 0 otherwise. As we argued in the thought experiment, we are interested in ownership categories that could be the result of founders or their families selling their shares. Thus we dropped observations that were owned by the government. We also dropped observations with missing ownership data and with "other" ownership type.

The result is a cross-sectional data file with 9569 companies in manufacturing, from 24 countries. Of these, 4353 are owned by their founder or family (45%).

## **21.2 Variables to Condition on, Variables Not to Condition On**

After defining the causal variable and the outcome variable and describing an appropriate thought experiment, we should turn to the sources of variation in the causal variable. Recall from Chapter 19, Section 19.12, that we distinguish two types of variation in the causal variable *x*. Exogenous sources are variables that are independent of potential outcomes, while endogenous sources are variables that are related to potential outcomes.

Eventually, the goal of our analysis will be to use exogenous sources in *x*. In observational data, one way to ensure that, at least in principle, is conditioning on all endogenous sources of variation – these are the confounders. (Under rare circumstances, we may have other ways to ensure that, see later in Sections 21.9 and 21.10.) Taking stock of all potential sources of variation in *x* and thinking about whether each is endogenous or exogenous are the necessary first steps towards that goal.

As we discussed in Chapter 19, Section 19.12, this is still a thinking exercise, without examining the variables in our data. But this thinking should be based on an understanding of where the data came from and domain knowledge about the potential mechanisms that may drive variation in the causal variable.

In Chapter 19, Section 19.13, we distinguished three types of variables that are endogenous sources of variation, which we should condition on. These confounder variables are:

- *•* Common cause: the variable affects *<sup>x</sup>* and *<sup>y</sup>*.
- *•* Mechanism of reverse causality: *<sup>y</sup>* affects *<sup>x</sup>* through this variable.
- *•* Unwanted mechanism: *<sup>x</sup>* affects *<sup>y</sup>* through this variable, but we don't want to consider it when estimating the effect of *x* on *y*.

In Chapter 19, Section 19.16, we listed three kinds of **bad conditioners**: variables that data analysts should not condition on when attempting to uncover the effect of *x* on *y*:

- *•* An exogenous source of variation in *<sup>x</sup>*.
- *•* A mechanism that we want to include in the effect to be uncovered.
- *•* Common consequence: both *<sup>x</sup>* and *<sup>y</sup>* affect the variable.

The result of the thinking exercise is a list of the exogenous and endogenous sources of variation in the causal variable. We may visualize that by drawing a causal map (Chapter 19, Section 19.9). This list, or causal map, describes our assumptions of the causal relations between latent variables: variables that we can think about, but which may or may not be measured in our data.

The next step is to relate those variables to variables in our data. These are the variables we can condition on. Typical real-life observational data doesn't have good measures of all of the variables we want to condition on. This is in contrast to the ideal of ceteris paribus comparison. While imperfect, conditioning on what we can observe can still give us valuable results. In the next sections we discuss how to do that in practice and how to interpret the results.

## **21.A2 CASE STUDY – Founder/Family Ownership and Quality of Management**

### *Sources of variation in ownership, causal map, observable variables to condition on*

The causal variable (*x*) in our case study is the binary founder/family ownership variable: 1 if owned by the founder or their family and 0 otherwise. In order to decide on which *z* variables to condition on in this observational cross-sectional data, let's first think about sources of variation in *x*.

One source of variation in ownership is whether the firm started as founder/family-owned to begin with. Alternative ways to start a firm include spin-offs, joint ventures, or affiliates of other firms, including multinationals. But what could explain how a firm starts? Let's focus on the product the firm wants to sell and the technology needed to produce that. Some technologies require a lot more investment than others, and firms with such expensive projects are more likely to include outside investors from the start. The technology that the firm uses is thus a source of variation in ownership. It's likely to be an endogenous source: different kinds of production technologies make different management practice more or less favourable, but the sign of the association is not obvious.

Whether firms start as founder-owned or involve outside owners from the beginning may also depend on cultural and institutional factors in a society. This may be an especially important source of variation in data collected from many countries, or within countries in which values and institutions vary. The same cultural and institutional factors may affect the quality of management practices. Thus they are likely endogenous sources of variation in ownership, too. In particular, some traditional cultural and institutional factors (such as the role of trust in society) make founder/family ownership more likely but, at the same time, they may lead to a lower quality of management.

Besides how firms started, the other broad set of variables that affect current ownership is what happened between the time they started and the time we observed them in the data. Many firms start as founder-owned; then some remain in the ownership of their founders or their families, while other are sold to other investors. Whether founder/family shares are sold to other investors depends on supply (whether owners want to sell) and demand (whether investors want to buy). Thus it is a good starting point to think about potential supply and demand factors that may affect observed ownership.

Some of those supply factors are likely **exogenous sources of variation**. For example, life events and changes in family circumstances, such as the number and gender of the children of the founder, affect family ownership in the next generation, but they are unlikely to affect the quality of management through other mechanisms.

In contrast, cultural norms are **endogenous sources of variation** in the willingness to sell family ownership. Founders and their families may be more likely to want to keep their ownership in more traditional societies. At the same time, firms in such societies may be slower to adopt better management practices. This is another example of how cultural values in a society can be endogenous sources of variation in ownership. Institutions, such as urban financial centers, would also help facilitate take-overs as well as educate managers.

Most of the demand factors are likely endogenous, too. One endogenous demand factor is strong competition on the product market. Stronger competition may lead to a higher quality of management and, at the same time, may make a firm a more desirable target for takeover by a competitor. Another endogenous source may be firm size: larger firms tend to be better managed, as we have seen in the case study **Management quality and firm size: describing patterns of association** in Chapter 4. In fact, firm size may be an effect of management quality: better managed firms may be more successful and grow larger. But size may be a demand factor, too, as investors may be more interested in buying larger firms. Thus, it is likely an endogenous source of variation in ownership. Similarly, the age of the firm is related to demand factors: the older the firm, the more time outside investors had to acquire it. It's also an endogenous source of variation: better managed firms tend to be more likely to stay in business for a longer time. Thus, firm size and age may be mechanisms of reverse causality.

Based on these thoughts, we identify the following sources of variation in founder/family ownership:

- *•* Family circumstances may affect whether a company remains in founder/family ownership, such as whether the founder has children, their number, gender, and so on. This is an exogenous source of variation.
- *•* How complex is the technology the firm uses. Some kinds of technologies make founder/family ownership more likely; they may negatively or positively affect the quality of management.
- *•* Cultural and and institutional factors in the society. The factors that positively affect founder/ family ownership may likely negatively affect the quality of management.
- *•* Competition. Negatively affects founder/family ownership, positively affects the quality of management.
- *•* Firm size and age may be mechanisms of reverse causality (better managed firms may stay in business and grow larger and may, in turn, attract outside investors).

We summarize these assumptions in the causal map shown in Figure 21.1.

![](_page_6_Diagram_6.jpeg)

**Figure 21.1** Founder/family ownership: sources of variation in observational data. Causal map

Most of these are latent variables. Which, if any, of the variables in the data can measure these latent variables? The few variables we have are the following: employment, age of firm, proportion of employees with college education (except for management), whether the firm faces moderate or strong competition in the market of its main product, in which industry the firm operates (standard industrial sector classification within manufacturing, with 2 digits), and the country in which the firm operates.

Of these, industry can be used as a measure of how complex a technology the firm uses and how competitive the product market is. Our data has 20 industry groups, such as "food and related products" and "electronic and other electrical equipment." These are rather broad categories, so industry is a useful but imperfect measure of product market and technology. Another useful but imperfect measure of the complexity of technology is the share of college-educated workforce. The number of competitors on the product market is also a useful but imperfect measure of the strength of competition.

The country where the firm is located is a measure of cultural and and institutional factors in the society. If countries were homogeneous culturally and institutionally, conditioning on country would take care of these confounders. Instead, it's an imperfect measure because there are differences even within some countries, especially within large and diverse ones.

The number of employees is a good but imperfect measure of firm size (sales or assets would add more information). Age of the firm turns out to be missing for 14 percent of the observations. We specified three binary variables to measure age: whether the firm is young (less than 30 years old), whether it is old (older than 80 years), and whether age is missing – middle age (30 to 80 years old) is the reference category.

Finally, let's discuss two variables in the data that are likely cases of bad conditioning variables. First, measures of the knowledge and skills of senior management, such as their level of education, may be mechanism variables: one of the ways owners can affect the quality of management is by hiring senior managers. Second, the share of exports in sales may also be a bad conditioning variable. Exporting is a decision made by the management of the firm so it may depend on who the owners are. At the same time, better managed firms tend to be more productive and are more likely to be exporters. So exporting may be a common consequence variable, something we shouldn't condition on.

## **21.3 Conditioning on Confounders by Regression**

After reviewing the principles of what variables we should consider for conditioning when estimating an effect using observational data, let's turn to how we can actually do it. We start with our old friend, the linear regression.

Recall that multiple linear regression analysis offers to condition on selected variables (Chapter 10). In a causal analysis, we would like to use the multiple regression to estimate the effect of *x* on *y*, conditioning on observable confounder variables (*z*1, *z*2, *. . .*):

$$v^E = \beta_0 + \beta_1x + \beta_2z_1 + \beta_3z_2 + \cdots \quad (21.1)$$

As we know, here *β*<sup>1</sup> approximates the average difference in *y* between observations that are different in *x* but have the same values for *z*1, *z*2, *. . .* This interpretation of *β*<sup>1</sup> is always true regardless of whether those *z* variables capture all endogenous variation in *x*.

If the *z*1, *z*2, *. . .* variables capture all **endogenous sources of variation**, we say that *x* is **exogenous in the regression**. That means that, conditional on the *z*1, *z*2, *. . .* variables in the regression, the variation in *x* is exogenous. In this case, the OLS estimate of *β*<sup>1</sup> in the regression is a good estimate of the average effect of *x* on *y*.

Unfortunately, as we know, that's very unlikely to happen in **observational data**. Instead, the *z*1, *z*2, *. . .* variables tend to capture only some, but not all, of the endogenous sources of variation in *x*. In this case we say that *x* is **endogenous in the regression**. When *x* is endogenous in the regression, the OLS estimate of *β*<sup>1</sup> is a not good estimate of the average effect of *x* on *y*. Instead, it's a biased estimate of that effect.

That bias is called the **omitted variables bias**. The omitted variables bias is the difference between the true average effect of *x* on *y* and what estimate we can get for the *β*<sup>1</sup> coefficient on *x* by OLS from the regression. When *x* is exogenous in the regression, the omitted variable bias is zero. When *x* is endogenous in the regression, the omitted variables bias is not zero, and the bias occurs because we omit some confounders (therefore its name). As we discussed in Chapter 10, Section 10.3, the bias depends on how the omitted variables are related to *x* and *y*. There we derived its formula for a simple case; here we review the intuition.

Omitted variables bias is positive (the estimate is greater than the true effect) when the omitted confounder variables tend to be associated in the same direction with *x* as with *y*. It is negative when the omitted confounders tend to be associated in the opposite direction with *x* and *y*. In these cases, we say that we can **sign the omitted variable bias**. In other cases we may not be so lucky: some omitted confounders likely affect *x* and *y* in the same direction, others affect them in opposite directions, and no group dominates the other. In such cases we can't sign the omitted variable bias.

Indeed, signing the omitted variable bias is often the most important conclusion of a causal analysis using observational data. We can rarely get an unbiased effect estimate from such data. However, it's sometimes possible to arrive at an estimate that is arguably biased in a specific direction. That way we can conclude that the true effect is likely larger, or smaller, than our estimate.

For an example, recall our **Food and health** case study in Chapter 19, in which we wanted to uncover the effect of eating a lot of fruit and vegetables on maintaining normal blood pressure. Among the potential confounders we identified health consciousness, which likely affects how much fruit and vegetables people eat, together with other healthy behaviors that may in themselves affect blood pressure.

Assume for now that health consciousness is the only endogenous source of variation in eating fruit and vegetables that we need to worry about. But our data doesn't contain health consciousness at all, and it contains only a few, roughly measured variables on healthy behaviors, such as people's reports on whether they smoke or how many days a week they exercise. A lot of other behaviors remain unmeasured, such as healthy sleeping habits or the ability to manage emotional stress. Those are omitted variables that may negatively affect blood pressure but may, at the same time, be positively related to fruit and vegetable consumption because of the level of health consciousness. This would result in a negative omitted variable bias. In other words, this would make the estimated effect show a stronger negative effect than the true effect.

Continuing with the same example, recall that the doctor's advice may be another confounder, a mechanism of reverse causality. After diagnosing high blood pressure, doctors may advise people to eat more fruit and vegetables, introducing a positive correlation between blood pressure and the amount of fruit and vegetables consumed. This would introduce a positive omitted variable bias in the effect estimate: it would make the estimate less negative (or maybe even zero or positive) than it truly is. If both this and the previous bias are present, we can't sign it: it may be positive, zero, or negative. If, however, we convince ourselves that the first, negative bias is stronger, we can sign the overall bias to be negative.

Before moving on to discuss other questions, let's note that most data analysts use a slightly different notation for regression analysis when their goal is estimating the effect of *x* on *y*. Our standard notation for a regression is a shorthand for the conditional expected value: *y <sup>E</sup>* <sup>=</sup> *<sup>E</sup>*[*<sup>y</sup>| . . .*]. However, as we mentioned in Chapter 7, Section 7.2, an alternative notation includes an error term: *y* = *f*(*x*) + *e*.

With causal analysis, a variant of that notation can be helpful. In this notation the error term is called unobserved heterogeneity and is denoted by *u* not *e*. We discuss this notation and how it can be derived from potential outcomes in Under the Hood section 21.U1. Nevertheless, we won't use that notation in this textbook because it can be confusing, and we can explain all advantages and disadvantages of regression analysis without this notation. Instead, we'll continue using our notation of the regression as the conditional expectation.

### **Review Box 21.2 Conditioning on confounders in a regression**

- *•* When estimating a regression

$$y^E = a + \beta_1 x + \beta_2 z_1 + \beta_3 z_2 + \cdots \quad (21.2)$$

with the goal of uncovering the effect of *x* on *y* :

- *◦ <sup>x</sup>* is exogenous in the regression if it has only exogenous sources of variation once *<sup>z</sup>*1, *<sup>z</sup>*2, *. . .* are included;
- *◦ <sup>x</sup>* is endogenous in the regression if it has any endogenous sources of variation even when *<sup>z</sup>*1, *z*2, *. . .* are included.
- *•* When *<sup>x</sup>* is endogenous, the regression produces a biased estimate of the average effect of *<sup>x</sup>* on *y*: this is omitted variables bias.
- *•* Even a biased effect may be informative if we can sign the omitted variables bias.
  - *◦* The omitted variables bias is positive if the omitted confounders tend to be correlated with *<sup>x</sup>* and *y* in the same direction.
  - *◦* The omitted variables bias is negative if the omitted confounders tend to be correlated with *x* and *y* in opposite directions.
  - *◦* We can't sign the omitted variables bias if some omitted confounders likely affect *<sup>x</sup>* and *<sup>y</sup>* in the same direction, others affect them in the opposite direction, and no group dominates the other.

## **21.4 Selection of Variables and Functional Form in a Regression for Causal Analysis**

Perhaps the most important practical question when estimating an effect by regression is **variable selection**: what other variables to include together with the causal variables. This question, in turn, has two parts. The first question is whether we should include all of the observed confounders in the data or only some of them, and which ones. The second part of the question is how to enter those variables, in what functional form, including potential interactions. Recall from Chapter 8 that we can take logs, create piecewise linear splines, or create polynomials from the original variables to better approximate nonlinear patterns of association. Moreover, we can include interactions (Chapter 10, Section 10.10) that allow for different slopes among observations with different values of another variable.

The general principle is that variable selection matters to the extent that our choices affect the effect estimate: the coefficient estimate on the causal variable *x*. Regressions are equally good for us if they give very similar estimates of the coefficient on *x*, even if they are different in terms of what else they include. From among them we should prefer the simplest model, with the fewest variables, the simplest functional forms, and the fewest interactions.

Things are different if the regressions with different sets of other variables give substantially different coefficient estimates on *x*. Among them we should usually choose the one that includes more variables. This means the regression that includes more of the observed confounders, or uses more flexible functional forms, or more interactions. Of course, this advice does not extend to bad conditioning variables, such as mechanisms, exogenous sources of variation, or common consequences (see Section 21.2). We should not include bad conditioning variables regardless of what their inclusion does to the estimated effect of *x*. Another important caveat is that sometimes having many variables in the regression that don't matter can make the effect estimates imprecise, with a large standard error and a wide confidence interval (recall the degrees of freedom argument in Chapter 10, Section 10.5).

Thus, in principle, we should start by including all potential confounder variables in the data and then look at simpler versions with fewer confounders. If the simpler and more complex versions give us similar effect estimates, we should opt for the simpler one. However, following this turns out to be difficult in practice for choosing functional forms and interactions. The general principle is still true: more flexible forms and more interactions are better if they make a difference to the effect estimate, and we should opt for the simplest version if they don't make a difference. But there is no obvious starting point here, as including all possible interactions, or high-order polynomials, would be impossible. Arriving at such a specification is part of feature engineering (Chapter 14). Feature engineering is a time-consuming exercise and requires many decisions. Is it worth the effort?

Most often, the answer is no: when all we care about is the coefficient on the causal variable, the functional form of the included confounders doesn't matter in most cases. But it may matter sometimes. The trouble is that we don't know if our case is one where it matters or one where it doesn't matter.

Thus, we advise considering flexible functional forms and interactions with respect to the most important confounders but not the rest, and starting with a regression that includes them. Then, we should compare the effect estimates from this more complex model to the effect estimates from a simpler model with simple functional forms and without interactions, and choose the more complex model only if it gives a different effect estimate.

## **21.A3 CASE STUDY – Founder/Family Ownership and Quality of Management**

### *Multiple regression analysis*

The *y* variable is the management score: it measures the quality of management on a 1–5 scale, with 1 being the worst possible quality and 5 the best possible quality. This score is the average of the 18 scores of management practices (see Chapter 1, Section 1.C1, for more details). The range of *y* in the data is 1 to 4.9, its average is 2.88, standard deviation 0.64.

The causal variable, *x*, is binary, denoting whether the firm is owned by its founder or their family. Some 45% of the firms are founder/family-owned in the data.

When comparing founder/family-owned firms with the other firms in the data, we find that the average management score is 2.68 among founder/family-owned firms and 3.05 among the other firms. This is a difference of *−*0.37. It is a relatively large difference, more than half of the standard deviation of the outcome variable.

Of course, we know that this difference is the result of many things, of which the effect of ownership is only one. Recall from our thought experiment that the effect we are after is the management score difference due to the fact that the firm remained founder/family-owned instead of changing to have another ownership structure. In this cross-sectional observational data, there are many sources of endogenous variation in ownership. To address some of that endogeneity, based on our previous arguments, we want to condition on the following variables in our data:

- *•* industry of the firm (SIC: standard industrial classification, 20 categories);
- *•* country the firm operates in (24 countries);
- *•* proportion of non-management employees with college education;
- *•* strength of competition in the market for its main product;
- *•* age of firm;
- *•* number of employees.

We entered the proportion of college-educated workforce in a quadratic form. Of the four categories of degree of competition, we created three by merging the "0 competitors" category (54 firms, less than 1% of all firms) with the "1–4 competitors" category (1954 firms, 23%). We created four categories regarding age of firm: below 30 years, 30 to 80, 81 or older, plus unknown). We measure employment in logs.

We dropped observations for which any of these variables had missing values (except for the age of the firm, which was missing in 14% of the cases; we created a separate variable for this). In addition, we dropped the few firms with less than 50 employees or with more than 5000 employees (227 firms). The final data table, our workfile, has 8439 observations.

We estimated two versions of the regression with confounders. In the first version there are no interactions between them. This has 50 right-hand-side variables on top of the causal variable: 19 binary indicators for industry, 23 for country, 2 for competition, 2 for quadratic variables for the share of college-educated workers, 3 for the categories of firm age, and log employment. The second version includes many interactions: country interacted with industry, country interacted with all other confounders, and industry interacted with all other confounders. The rationale behind these interactions is that the association between the confounders and the causal variable and/or the outcome variable may differ by country (e.g., higher education may mean different things in different countries) or by industry (e.g., the number of competitors may mean different levels of competition in different industries). On top of the causal variable, there are 745 right-hand-side variables in the regression with interactions (the number of potential combinations is higher but many don't exist in the data).

Table 21.1 shows the results. Column (1) shows the regression results without conditioning on any of the confounders. Column (2) includes all confounders without interactions, and column (3) has all the interactions with country and industry. The table shows the estimate of the coefficient of interest together with other useful information. It does not show the coefficients on all other variables.

Without conditioning on other variables (column 1), the effect estimate is *−*0.37, reproducing the average management score difference between founder/family-owned firms and other firms (95% confidence interval is [*−*0.39,*−*0.35]). This difference is large: it's more than half of the standard deviation of the management score (0.64). This difference may be due to many reasons, ownership being only one of them.

**Table 21.1** Estimates of the effect of founder/family ownership on the quality of management. Multiple regression results

| <b>Variables</b>     | <b>(1)<br/>No confounders</b> | <b>(2)<br/>With confounders</b> | <b>(3)<br/>With confounders interacted</b> |
|----------------------|-------------------------------|---------------------------------|--------------------------------------------|
| Founder/family owned | -0.37**<br>(0.01)             | -0.19**<br>(0.01)               | -0.19**<br>(0.01)                          |
| Constant             | 3.05**<br>(0.01)              | 1.75**<br>(0.05)                | 1.46**<br>(0.22)                           |
| Observations         | 8440                          | 8439                            | 8439                                       |
| R-squared            | 0.08                          | 0.29                            | 0.37                                       |

**Note:** Outcome variable: management quality score. Robust standard error estimates in parentheses.

\*\* p*<*0.01, \* p*<*0.05.

**Source:** wms-management-survey dataset.

The magnitude of the ownership difference decreases to *−*0.19 in column (2) if we condition on the confounder variables measured in the data. The estimate remains the same *−*0.19 if we include all the interactions as well (column 3). This is about 30% of the standard deviation of the management quality variable. The 95% CI is [*−*0.21,*−*0.17]. Including the many interactions improved the fit of the regression (the R-squared increased from 0.29 to 0.37), but it made no difference to the effect estimate. According to these estimates, the quality of management is lower, on average, by about 30% of a standard deviation, in founder/family-owned firms than other firms of the same country, industry, size, age, with the same proportion of college-educated workers, and with a similar number of competitors.

Thus, the regression that allows for many interactions produced a very similar effect estimate. So ours appears to be one of those frequent cases when the regression with many interactions produces a result that is very similar to what we get from the regression without any of those interactions. But we didn't know that before estimating the regressions with the interactions.

Instead, far more important was to condition on the confounders: the effect estimate without conditioning them is *−*0.37; the effect estimate conditional on them is *−*0.19. But what do all these numbers mean?

If all potential confounders were captured by the included right-hand-side variables, we could put the expected effect of changing ownership between our estimates of *−*0.21 and *−*0.17 in the population, or general pattern, represented by our data (this is our 95% CI). But our data is very far from the ideal situation of including good measures of all potential confounders. Then, you may ask, can this estimate say anything about what causal effect of ownership to expect in this situation?

Not really if we were completely agnostic about what confounders we may have left out. If we cannot make any additional assumptions, the bias can go either way, and we should remain rather skeptical about our estimate of about *−*0.2 measuring causal effect.

However, the estimates are informative if we are willing to make some assumptions. In particular, we may be able sign the bias if we assume how the omitted confounders are related to our *x* and *y*. In our case, we could argue that most of the omitted confounders are correlated with founder/family ownership and the quality of management in opposite directions. For example,

factors like being in a large city may make outside investors more interested in buying a firm (and leading to fewer founder/family-owned firms in a cross-section) but also making the quality of its management better.

If we are right about these assumptions, the estimated effect of founder/family ownership is biased in the negative direction. Thus the true effect is probably weaker (less negative). In other words, we should expect less improvement in management quality after transferring ownership of currently founder/family-owned firms than what's suggested by our estimates. Remember that having added confounders such as industry and country has already led to a decrease in the estimated effect magnitudes (they became weaker, from *−*0.37 to about *−*0.2). If other omitted confounders behaved the way that confounders we had in the data do, we would see a similar pattern: an even smaller coefficient estimate (in absolute value).

Thus, we have some domain knowledge and some data evidence to suggest that there could indeed be additional confounders omitted from our model, and that including these variables would further reduce the estimated effect. By how much, we can't know.

## **21.5 Matching**

As we have emphasized many times, linear regression is an approximation. It approximates the difference in average *y* between observations with different *x* but the same values for the other righthand-side variables *z*1, *z*2, *. . .* (Linear regressions that are saturated models are not approximations; see Chapter 11, Under the Hood section 11.U1.) But most often the linear regressions we estimate are not saturated models.) But why do we need an approximation when we want to compare observations with the same *z*1, *z*2, *. . .* values? Why can't we just take those variables and find observations with the exact same values?

That's the idea behind the method we introduce in this section: **matching**. Matching aims to compare the outcomes between observations that have the same values of all of the other variables and different values of the *x* variable. While matching can be applied with multi-valued treatments as well, we discuss matching with a binary causal variable: *x* = 0 *or* 1. As we'll see, matching is an intuitively attractive method, but many issues arise when we implement it. Therefore, we introduce several versions of matching.

The ideal way of matching, called **exact matching**, is not an approximation. It matches observations that have the exact same values for all of the other variables. Perhaps the best way to understand, and implement, exact matching is considering it as a data aggregation procedure.

For exact matching, we create an aggregate data table from the original data. The observations of this aggregate data table are different value-combinations of the observed confounder variables.

Consider the following example. Our goal is to estimate the effect of foreign ownership of football (soccer) clubs in Europe on their performance. We use cross-sectional data on all clubs in all European countries that play in the first or second division of their country. As confounder variables, we want to condition on country, division, and the size of the home city of the club. To estimate the effect by matching, we would like to match football teams with foreign versus domestic ownership in the same country, division, and in a city of the same size.

Suppose that we have 20 countries, two divisions, and five city size categories in the data. Then the aggregate data table for exact matching would have <sup>20</sup> *×* <sup>2</sup> *×* <sup>5</sup> <sup>=</sup> <sup>200</sup> observations. Let's call the observations in this aggregate data table *cells*.

With *z*1*, z*2*, . . .* variables, each cell would have a particular value-combination *z*<sup>1</sup> = *z ∗* 1 *, z*<sup>2</sup> = *z ∗* 2 *, . . .* Within each cell, we compute the average *y* for all treated observations and the average *y* for all untreated observations, and we take their difference:

$$E[y|x = 1, z_1 = z_1^*, z_2 = z_2^*, \dots] - E[y|x = 0, z_1 = z_1^*, z_2 = z_2^*, \dots] \quad (21.3)$$

In our example of 20 countries, 2 divisions, and 5 city size categories, this would mean taking the difference between the average performance of football teams with foreign owners (the treated ones) versus domestic owners (the untreated ones) within each of the 200 cells. We also count the number of treated and untreated observations in each cell, as well as their sum (all observations in the cell).

The exact matching estimate of ATE, the average treatment effect, is the average of these differences weighted by the number of observations in the cells. If, instead, we were to use the the number of treated observations in the cells as weights, we would get an estimate of the **average treatment effect on the treated**, ATET (Chapter 19, Section 19.6).

For ATE, the average is weighted by the number of observations, because we want to calculate the average in the original data, and the population it represents. For ATET, the average is weighted by the number of treated observations, because we want to calculate the average among the treated observations in the original data, and the population they represent.

As we noted earlier, this is not an approximation, unlike a linear regression. Unfortunately, however, exact matching is rarely feasible. The rare cases when it is feasible are datasets with a massive number of observations and relatively few confounder variables to condition on. More frequently, we have many variables to condition on relative to the number of observations. In these more frequent cases, we are unlikely to find exact matches for all *z* values. In practice, that means that, in some of the cells defined by value-combinations of the observed confounder variables, we may have *x* = 1 observations only, and in others, *x* = 0 observations only. Both may be a problem for estimating ATE. For estimating ATET, we need *x* = 0 observations in all cells in which we have *x* = 1 observations; having *x* = 0 alone in cells is not a problem.

Sometimes that's a substantive issue: the *x* = 1 and *x* = 0 observations may differ so much that some values of some confounder variables exist only in one of the two groups in the population, or general pattern, represented by the data. Consider our example, of examining the effect of foreign ownership of football clubs on the performance of the teams in cross-country data. It is possible that some countries in the data do not have foreign-owned football clubs – indeed, foreign ownership of football clubs is prohibited in some European countries, including Germany. That would make exact matching impossible in those countries. Exact matching is not feasible here because of how the general pattern is. Thus it is not something that data analysis should or could solve. We'll explore the consequences of such impossible matches in Section 21.6.

Other times, though, it's an issue with the data, or more precisely, the sample. Such matches may very well exist in the population, or general pattern; however, we don't have them in the particular data we analyze. It would be conceivable to have both foreign-owned and domestically owned clubs of a certain city size in the first division of a country, but our data may have only a handful clubs in that particular city size in that particular country, all owned domestically. Exact matching is not feasible here, but that's not because of the population or the general pattern. Instead, it's a data problem.

The failure to find exact matches due to data problems turns out to be a common issue. Consider the case with just five confounder variables, each with five possible values. This is few variables: in most cases we would want to condition on far more variables. But these five would result in 5 <sup>5</sup> = 3125 value-combinations and thus 3125 cells. Even in large datasets, there is a high likelihood that we can't find exact matches for many observations.

**Coarsened exact matching** is one solution to this problem based on grouping (coarsening) variables. Coarsening qualitative variables means combining categories into fewer, broader ones (e.g., groups of countries, less refined industry categories). Coarsening quantitative variables means creating bins (e.g., bins for age or size). Fewer binary variables and fewer bins of quantitative variables make exact matches more likely by reducing the number of variables. Coarsening may be done by the data analyst using domain knowledge (i.e., combining leather and textile industries) or by an algorithm.

Coarsening creates a trade-off: it makes exact matches more likely, but it makes the observed confounder variables even less perfect measures of the latent concepts, thus making the effect estimates more biased. If we match by groups of countries instead of countries, there will remain more withingroup variation of the causal variable that is endogenous. Coarsening amounts to not conditioning on some variation in the confounders.

In Section 21.7, we shall introduce another, more widely used approach to address the technical problems with exact matching. But, before doing so, we discuss a few additional questions: what it means if we don't have matches for substantive reasons (and what to do with them), and how that affects the kind of average effect we can uncover.

### **Review Box 21.3 Exact matching**

- *•* Exact matching compares units that are the same in terms of relevant *<sup>z</sup>* variables, but differ in the causal variable *x*.
- *•* Exact matching is often only possible for a subset of units.
- *•* Coarsened exact matching creates fewer values for the *<sup>z</sup>* variables, thus allowing for a greater share of units to be matched.

## **21.6 Common Support**

Exact matching may fail because of lack of data – many confounders with few observations. Exact matching may also fail for a substantive reason related to the range of values variables cover. It turns out that this is the more serious issue for the estimation strategy.

When exact matching failsfor a substantive reason, that meansthere is a lack of **common support**. Support is the word used in mathematics for the set of values a variable, or several variables, can take. Common support means that the confounder variables can take the same values among treated and untreated observations. With common support, we have both treated and untreated observations for all values of the confounder variables in the population.

Importantly, common support refers to the population, or general pattern, our data represents. It's about what values the variables can take, not about what values they end up taking in a particular dataset. Even with common support, we may end up having only treated or only untreated observations for some confounder values in the particular data.

When we don't have common support, we can't estimate the effect for all subjects in the data. And we shouldn't. Instead, we can, and should, estimate the effect of *x* on the part of the dataset with common support.

Consider our example when we could not find foreign-owned football clubs in some countries, due to legal restrictions. That's a lack of common support: some countries appear only among domestically owned clubs and not among foreign-owned clubs. Lack of common support means that this is true not only in our data; it's a characteristic of the general pattern. If this is indeed the case, we can't hope to estimate the effect of foreign club ownership in those countries. Instead, to estimate a causal effect that is true in the population or the general pattern, we need to exclude these countries from our analysis.

These examples suggest that what we mean by "average" in the average effect may be far from being obvious. Thus, we should be explicit about the population of subjects when we try to estimate an average effect. To manage this problem, we will offer two options, an advanced method for matching, and proposing an extra step to add for regression analysis.

### **Review Box 21.4 Common support**

- *•* Common support means that the set of the values of the confounder variables is the same for treated and untreated observations in the population.
- *•* Lack of common support makes comparisons impossible for some values of the confounder variables.
- *•* Average effects can be measured for the population with common support.

## **21.7 Matching on the Propensity Score**

The most popular approach when exact matching is not feasible for data reasons is called **matching on the propensity score** (also called propensity score matching).

The idea is to create a single quantitative variable from the many observed confounder variables. Matching is then done by finding similar observations in terms of this single quantitative variable. This single quantitative variable is the **propensity score**. It is a conditional probability: the probability of an observation having *x* = 1 as opposed to *x* = 0, conditional on all the measured confounder variables *z*1, *z*2, *. . .* As a result, the propensity score is a single quantitative variable that combines all confounder variables. (On conditional probabilities, see Chapter 4, Section 4.3, and on models for conditional probabilities, see Chapter 11.)

The propensity score is not something we know. It is something we need to estimate. That means estimating, or, more precisely, predicting, the probability of *x* = 1 for each and every observation in the data, based on what values they have for the *z* variables. The usual procedure is to estimate a probability model, most often a logit, for the probability of *x* = 1, as a function of the confounder variables. Using the notation we introduced in Chapter 11, Section 11.3, with a **logit** model used, and denoting the propensity score as *pscore*,

$$pscore = P[x = 1|z_1, z_2, \dots] = x^p = \Lambda(r_0 + \gamma_1 z_1 + \gamma_2 z_2 + \dots) \quad (21.4)$$

With an estimated value of *pscore* for the observations in the data, we can match *x* = 1 and *x* = 0 observations that are close to each other in terms of their *pscore*. The most widely used matching procedure is called the **nearest neighbor matching on the propensity score**. This procedure takes each *x* = 1 observation and matches it to the *x* = 0 observation with the nearest value of the propensity score. Once a match is found, we take the difference of *y* between the *x* = 1 and the *x* = 0 observation. If more *x* = 0 observations are matched to this *x* = 1 observation, we subtract the average of *y* for the *x* = 0 observations from the *y* value for the *x* = 1 observation. This matching and then difference taking is repeated for all *x* = 1 observations. The estimated effect of *x* on *y* is then the average of those differences. When unweighted, this is an estimate of the **average treatment** **effect on the treated** (ATET), because each difference within the average is computed for each and every observation with *x* = 1. If the weights include the number of *x* = 0 observations, too, it's an estimate of the **average treatment effect** (ATE).

Why matching on the propensity score works is not straightforward. By "working" we mean that if exact matching would give a good estimate of the effect, had it been feasible, then matching on the propensity score would give an equally good estimate of the same effect, too. The essence of the idea is that, if all confounders are included, the propensity score incorporates all endogenous sources of variation in the causal variable. Moreover, it incorporates them in the way that truly matters for **endogeneity**: how they are related to *x*.

In practice, though, what model to specify for the propensity score is the data analysts' choice. That is a complex choice, including choosing the type of model (logit, probit, or something else?), the confounder variables to enter, and their functional form. Once the propensity score is estimated for all observations, there are additional decisions to be made for how matching should be performed. These are many decisions to make, indeed, without obvious best choices.

While it involves many steps, estimating effects by matching on the propensity score is quite straightforward in practice. Software packages will perform all the steps of matching on the propensity score, including estimating a probability model, predicting the propensity scores, performing the matching, and estimating the average effect by averaging the differences across matches. They also estimate appropriate standard errors. Importantly, these commands tend to have sensible default options so novice data analysts can carry out meaningful matching. Nevertheless, understanding the details of matching on the propensity score requires more knowledge than our textbook can provide. Thus, we advise to use this method mostly to complement regression analysis.

### **Review Box 21.5 Matching on the propensity score**

- *•* The propensity score is the probability of being treated conditional on the confounder variables in the data: *<sup>P</sup>*[*<sup>x</sup>* <sup>=</sup> <sup>1</sup>*|<sup>z</sup>*1*, <sup>z</sup>*2*, . . .*].
- *•* In practice we predict the propensity score for each observation in the data from a probability model, such as logit.
- *•* To each treated observation, nearest neighbor matching, on the propensity score procedure, assigns the untreated observation that has the nearest value of the propensity score.
- *•* Estimated ATE or ATET is the average of the outcome differences in all matched pairs (different weights for ATE vs. ATET).

## **21.A4 CASE STUDY – Founder/Family Ownership and Quality of Management**

### *Matching*

Let's continue our case study by estimating the effect of founder/family ownership on the quality of management by matching. We'll define ATE in this context and compare it, conceptually, to ATET. Then we'll attempt (and fail) to estimate both by exact matching. Finally, we'll estimate them by matching on the propensity score.

Recall that the outcome variable is the management score; its range in the data is 1 to 5, its average is 2.88, standard deviation 0.64. The causal variable is whether the firm is owned by its founder or their family. Some 45% of the firms are founder/family-owned in the data. The raw difference in the average management score was *−*0.37, which is more than one half of the standard deviation. In a linear regression that conditioned on the observable confounder variables in the data, we estimated an average difference of *−*0.19. Whether we included a large set of interactions in this estimate did not matter.

Let's estimate the same difference by matching, first by exact matching. Matching starts with the same observable confounder variables as the regression. For exact matching we created bins from the quantitative variables. The variables are the proportion of non-management employees who have a college degree (we created four bins), age of the firm (4 bins), level of competition (3 categories), employment (we created 10 bins), standard industrial classification (20 industries), and country (24 of them). In principle, this results in over 100 000 possible value-combinations, which would result in an aggregate data file with 100 000 cells. In the data, we have only about 7000 of them, because many of the possible value-combinations don't appear. Still, this is a lot of cells for the 8439 firms we have in the data.

Indeed, we don't have exact matches for most firms in the data. From the 8439 firms, only 1207 are in cells, in which we have both founder/family-owned and other ownership firms. The remaining 7232 firms are in cells with only one of the two ownership types. And that's an obvious problem for estimating ATE, or ATET, by exact matching.

The lack of exact matches is most likely due to problems with the data as opposed to problems with common support. For example, there is one firm in the data from Australia, in the food industry, without college-degree employees, with 0–4 competitors, medium age, in the third employment bin, and it's a founder/family-owned firm. There is nothing in the general pattern that would prevent firms with other ownership modes having the exact same features. Indeed, the data includes a very similar firm that differs from the previous one only in that it's a little larger, in the fourth employment bin, and its ownership is different. Indeed, as we'll see later in Section 21.A4, the support of all observed confounder variables is common across treated and untreated observations in this data; lack of exact matches in these detailed cells is very likely a data problem.

So we have a small minority of firms that we can match exactly, due to data problems. That makes any ATE or ATET estimate uninformative: they would be average differences estimated for a subsample of the observations only, and not a random subsample. For the sake of interest, we estimated them for the 1207 observations with exact matches (out of the total of 8439 observations). The ATE estimate for those we could match is *−*<sup>0</sup>*.*16; the ATET estimate is *−*<sup>0</sup>*.*15. These estimates happen to be close to each other and to the regression estimate. But they refer to a non-random subsample of the data and hence exact matching is not a solution in this case. This means, in a presentation or paper, we would not even report these numbers.

Coarsening the variables may help. For example, we may create coarser industry categories (e.g., by joining food and tobacco, or lumber and furniture). You are invited, as a data exercise, to see whether exact matching with coarser categories leads to matches for all, or almost all, founder/family-owned firms in the data.

We estimated the effect of founder/family ownership by matching on the propensity score using the same potential confounder variables as with exact matching and regression. Here we used them in the same form as for the linear regression above. Using these variables we estimated (predicted) the propensity score by logit and then matched each "treated" (founder/family-owned) firm with its nearest neighbor "non-treated" (other-owned) firm in terms of the estimated propensity score. The average effect estimate is the average of the differences of the matches.

In fact we didn't carry out these steps one by one. Instead, we used the statistical software to perform the entire procedure, estimating the average effect by nearest neighbor matching on the propensity score, together with appropriate standard errors.

**Table 21.2** Estimates of the effect of founder/family ownership on the quality of management. Results from nearest neighbor matching on the propensity score

|              |                         |                 |        |                 | (2)         |
|--------------|-------------------------|-----------------|--------|-----------------|-------------|
|              |                         |                 | (1)    | All confounders | interacted  |
|              |                         | All confounders |        | with industry   | and country |
| ATE          | estimate                | −               | 0.18** | −               | 0.18**      |
|              |                         |                 | (0.02) |                 | (0.03)      |
| ATET         | estimate                | −               | 0.20** | −               | 0.21**      |
|              |                         |                 | (0.02) |                 | (0.03)      |
| Observations | used by logit           |                 | 8439   |                 | 8223        |
| Number       | of matched observations |                 | 5751   |                 | 5528        |
| Propensity   | score model             |                 | Logit  |                 | Logit       |

**Note:** Outcome variable: management quality score. Robust standard error estimates in parentheses.

\*\* *p <*0.01, \* *p <*0.05.

**Source:** wms-management-survey dataset.

Using matching on the propensity score with all observable confounder variables (Table 21.2 column 1) gives a very similar estimate to the regression estimate: *−*0.18. With matching we can estimate ATET, too, and it's similar, too: *−*0.20. The estimates have slightly larger standard errors, due to the fact that matching on the propensity score is a more flexible model. Note that logit uses fewer observations in column (2). That's because of a technical feature of the logit: it drops observations if their *x* variables perfectly predict the outcome, which is more likely to happen with many interactions. The number of matched observations is a lot smaller in both models, because most untreated observations end up being not matched. The effect estimates are very similar in absolute terms (column 2), but they have larger standard error, so the estimates from column (1) are within their 95% confidence intervals.

## **21.8 Comparing Linear Regression and Matching**

In this section we compare regression analysis and matching. Both aim at the same thing: comparing average *y* for *x* = 1 versus *x* = 0 observations conditional on variables *z*1*, z*2*, . . .* But they do that in different ways. Do those differences matter for their effect estimates? When, how, and why?

One difference between regression and matching is the way they uncover and deal with the lack of common support. Exact matching automatically drops observations without common support: they would not be matched. Unfortunately, as we have seen, exact matching drops observations with common support, too, if they have no match due to data problems. We want to avoid this second problem, hence the alternative matching procedure on the propensity score.

**Matching on the propensity score**, too, detects the lack of common support. It does so by producing propensity scores that are very close to zero or very close to one and thus would not be matched by nearest neighbor matching. Thus, the various kinds of matching methods detect and deal with the lack of common support: they estimate effects on the part of the data with common support only.

In contrast, a linear regression doesn't detect the lack of common support. It uses all data to produce its coefficients. This would include observations without common support. And that turns out to be a problem because lack of common support may cause a linear regression to estimate a biased average effect of *x* on *y*. To be more precise, ATE and ATET should be defined as average effects among the subjects for whom the data has common support. However, when all the data is used to estimate them, including the part without common support, the estimated regression line is affected by observations that should not be included.

Thus, when estimating average effects by regression, we need to make sure that the support is common before the estimation. That requires an extra step of data analysis: checking the balance, and potentially dropping observations to get closer to common support. In our example of foreign ownership of football clubs in Europe, we should drop countries from the data that don't allow for foreign club ownership. Exact matching would drop those clubs automatically; matching on the propensity score would also drop them as they would have lower propensity scores than the treated observations; for regression analysis, we would need to drop them before starting the analysis. As a result, one way to think about matching is to check common support before running regressions. Matching can be a solution in its own right, it can be used as a robustness check complementing regression estimates, or it can be used as a step before estimation to restrict the sample.

When the lack of common support is not a problem, nearest neighbor matching on the propensity score and regression tend to give similar results. In the rare cases when the results are different, it signals some problem. Often, a few observations or specific groups are responsible for such differences. That requires further analysis – e.g., by specifying models that include more interactions.

The reason why matching and regression tend to give very similar results is that they are all based on the same idea: conditioning on the observable confounder variables in the data. Whatever method we use, in the end we can only condition on what we observe in the data. The confounders that we don't have in the data will remain omitted, causing an omitted variable bias, whatever method we use. That highlights an important lesson: the data we can use to estimate an effect tends to be more important than the particular method we use.

### **Review Box 21.6 Regression and matching**

- *•* Without common support, a linear regression can give a biased estimate of the average effect, but matching automatically guarantees common support.
- *•* With common support, matching and regression tend to give very similar estimates of the average effect.

## **21.A5 CASE STUDY – Founder/Family Ownership and Quality of Management**

### *Regression versus matching, common support, conclusion*

We found that the quality of management is lower, on average, in founder/family-owned firms in our data, by more than half of a standard deviation. Using linear regression to condition on observable confounders, we estimated that founder/family-owned firms have lower management quality by 30 percent of a standard deviation compared to other firms in the same industry, country, of similar size, age, facing similar numbers of competitors and having a similarly educated workforce. We couldn't use exact matching because we found no match for the majority of the sample. When we used nearest neighbor matching on the propensity score, we estimated an average difference conditional on those features that was very similar to the regression estimates. The matching estimate of ATET was also very similar to the estimated ATE.

Regression estimates don't automatically check for common support, so we need to do that separately. We checked the most important statistics of the distributions of each included confounder variable among founder/family-owned firms and firms with other ownership. For binary variables, the statistic to examine is the proportion of observations with value 1 among founder/family-owned firms and among other-owned firms (e.g., the proportion of the two kinds of firms in Argentina). Common support requires that these proportions are never zero: we have them both among founder/family-owned firms and other-owned firms. That turns out to be true for all binary confounder variables in our case. For the two quantitative variables, such as the share of college educated in the workforce and employment, we examined the minimum, the 5th percentile, the 95th percentile, and the maximum values to see if their range is the same among the *x* = 1 and the *x* = 0 observations. That also turns out to be true in this data.

Thus we can conclude that the common support assumption is fine in our data with respect to the confounder variables we conditioned on (both in the regression and the propensity score). This fact is an important reason for why we obtained such similar results from regression and from matching on the propensity score. Note that exact matching was unable to match the majority of the observations, highlighting the shortcomings of exact matching.

This concludes our case study, What did we learn about the effect of founder/family ownership on management quality from it?

We wanted to uncover the effect of founder/family ownership on the quality of management. By that effect we meant how management quality would change if a founder/family-owned firm stayed founder/family-owned instead of becoming owned by other private owners. In our data, the quality of management in founder/family-owned firms is substantially lower, by more than one half of a standard deviation, than in other firms, on average. When comparing firms from the same countries, industries, of similar age and size, with similarly educated workers, facing similar levels of competition, the difference is smaller, the quality of management is lower in founder/family-owned firms, on average, by 30% of a standard deviation. The 95% confidence interval around this estimate is tight, implying that the average difference, conditional on these other variables, is likely similar in the population, or general pattern, represented by our data.

Conditioning on the observed confounders in the data made a big difference in the effect estimate. The conditional difference is about half as large as the unconditional difference. However, there is obviously a lot more that we should have conditioned on. Most of the confounders we included on our causal map (Figure 21.1) are not measured in our data or are measured very imperfectly. Thus, our effect estimate is still likely different from the true average effect of founder/family ownership.

What does all that mean for our question? Did we uncover anything informative about the effect of founder/family ownership on the quality of management? If we are very strict, no: the effect estimate is biased even after conditioning on the observed confounders. At the same time, we argued that we can use the results as a bound: the true effect is likely smaller than its estimate. Moreover, even if we remain skeptical about the way our estimate is biased, we learned a lot about what kind of data we would need to uncover the effect. And we shall bear in mind that it would be rather difficult to have experimental evidence for our research question.

What do we learn from this case study about the methods covered in this chapter? Perhaps most importantly, we found that linear regression and matching on the propensity score gave very similar results when we conditioned on the same set of variables. The similarity of these results is, in part, due to the common support in terms of the conditioning variables. We also found that allowing for many interactions didn't lead to any difference in the regression estimate of the effect. Including many interactions made some difference to the propensity score estimates of the effects, but those differences were small and statistically not significant due to large standard errors. In this respect, the linear regression estimates appear more stable. We also found that exact matching was infeasible for the majority of our observations, most likely due to data issues.

The main conclusion from this case study is that, if we want to uncover the effect of ownership, different methods won't help much. Instead, we need even better data, with more and better-measured confounder variables. Or, we need to identify and isolate exogenous variation in ownership in some other way.

## **21.9 Instrumental Variables**

In the last two sections of this chapter we briefly introduce two ways to isolate exogenous variation in *x* to uncover its effect on *y*: instrumental variables and regression-discontinuity. Instead of trying to condition on all confounders, these methods offer direct ways to make sure that we use only the exogenous part of variation in *x* for estimating its effect. These methods can be used under specific circumstances. An important aspect of learning these methods is identifying situations, in which we can use them.

In this section we introduce **instrumental variables**, often abbreviated as **IV**, a powerful method that can uncover the effect of *x* on *y* even if *x* has endogenous sources of variation besides exogenous sources. The power of the method lies in the fact that we don't have to observe all, or any, variables that are endogenous sources. But we have to observe at least one variable that is an exogenous source of variation in *x*. Figure 21.2 is the causal graph that describes this situation.

![](_page_23_Diagram_2.jpeg)

**Figure 21.2** Instrumental variable that helps uncover the effect of *x* on *y*

**Note:** The question is the effect of *x* on *y*; there is an exogenous instrumental variable and another variable that is an endogenous source of variation in *x*.

Let's start with the main idea. Suppose that we observe a variable that is an exogenous source of variation in *x*. This is going to be our instrumental variable, or IV, or simply **instrument**. This IV affects *x*, but it is not related to *y* in any other way. In other words, this IV is not related to potential outcomes. But it may be related to observed *y* through *x* because it affects *x*, and *x* may affect *y*. Then, if we see that *y* is different across observations that are different in the IV, we know that it's because *x* affects *y*.

The essence of the trick is comparing observations that are different in the instrumental variable. It wouldn't be a good idea to compare observations that are different in *x* because some of its sources of variation are endogenous. But the same is not true for the instrumental variable: that is an exogenous source. Therefore, we can get a good estimate of its average effect by comparing observations that are different in its value. Moreover, this instrumental variable affects *y* only through *x*. Therefore, if it affects *y*, we know that it's because *x* affects *y*. The name instrumental variable comes from the fact that we use that variable not to learn about its effect but the effect of another variable, *x*.

One example is using the gender mix of the first two children in a family as an instrumental variable to uncover the effect of having a third child (*x*) on the likelihood of whether the mother will work for pay or not (*y*). This example uses the influential paper of Angrist and Evans, see reference at the end of the chapter. Here the instrument is whether the first two children are of the same gender. The gender of children is random. By that we mean that it's independent of whether women would work under any circumstance (potential outcomes). At the same time, it turns out that in many societies parents tend to prefer having both boys and girls so having two boys or two girls makes it more likely to have a third child than having one boy and one girl. Therefore, the instrumental variable affects *x* on average.

Whether women with two children give birth to a third child depends on many things, many of which are likely endogenous. For example, whether they live in a stable relationship may affect both whether they would want to have a third child and whether they would want to work for pay in the future. So comparing the employment rate of women with three children versus two children would not give a good estimate of the effect we are after. But the gender mix of the two children is exogenous so that it gives an opportunity to measure the effect.

But how actually does IV estimation work? Intuitively, it's best understood in three steps. In the first step we estimate the effect of the IV on the causal variable (*x*). This is done by regressing *x* on the IV, a regression also called the **first stage of IV**. This regression gives a good estimate of the effect of the IV on *x* because it is exogenous in this regression. The second step is to estimate the effect of the IV on *y*. That's also done with a regression, with dependent variable *y* here. The instrument is exogenous in this regression, too, yielding a good effect estimate again. This is called the **reduced form of IV**. The third, and final, step combines the results of the first two steps to convert the effect of the IV on *y* into the effect of *x* on *y* that we are interested in. In a sense that amounts to re-scaling the estimated effect of the IV on *y*, with the effect of the IV on *x* as a scaling factor.

Let's denote the IV estimator for effect of *x* on *y* as *βIV*. It is calculated as follows (we use hats in the notation to emphasize that the coefficients are estimated from the data):

$$\hat{x}^E = \hat{\pi}_0 + \hat{\pi}_1 IV \quad (21.5)$$

$$\hat{\mathbf{y}}^E = \hat{\mathbf{\varphi}}_0 + \hat{\mathbf{\varphi}}_1 \mathbf{I} \mathbf{V} \quad (21.6)$$

$$\hat{\beta}_{IV} = \hat{\varphi}_1 / \hat{\pi}_1 \quad (21.7)$$

Consider our example of the effect of a third child on mothers' employment in the future. Using actual numbers from the USA from 1990, *π*ˆ<sup>1</sup> = 0*.*06 (the proportion of women who give birth to a third child is 6 percentage points higher if the first two children have the same gender); *<sup>φ</sup>*ˆ<sup>1</sup> <sup>=</sup> *−*<sup>0</sup>*.*<sup>008</sup> (the proportion of women who work for pay is 0.8 percentage point lower if the first two children have the same gender). Then the IV estimate is <sup>ˆ</sup>*βIV* <sup>=</sup> *−*<sup>0</sup>*.*<sup>13</sup> (*−*<sup>0</sup>*.*008*/*0*.*06): having a third child makes women less likely to work by 13 percentage points.

Another way of calculating the same IV estimator is called **two-stage least squares**, sometimes abbreviated as **2SLS**. This starts with the same first stage (*x* regressed on the instrument), but it keeps not the slope coefficient of that regression but the predicted value ˆ*x*. Then the second stage is the regression of *y* on this <sup>ˆ</sup>*x*. When estimated by OLS, the slope coefficient estimate on <sup>ˆ</sup>*x* is <sup>ˆ</sup>*βIV*: the IV estimate of the effect of *x* on *y*. This is the same <sup>ˆ</sup>*βIV* as before. The intuition here is that regressing *y* on ˆ*x* instead of *x* solves the problem of endogeneity in *x* because the variation in ˆ*x* is only due to variation in the IV, which is exogenous.

The **exogeneity of the instrument** is the crucial assumption. It means that the instrument is independent of the potential outcomes, where the potential outcomes are defined as potential values of *y* for different *x* values for the same subject. In our example, the instrument is exogenous if the gender of the first two children is unrelated to how much mothers would work for any other reason other than the effect of a third child. Or, formulated in terms of potential outcomes, the gender of the first two children is independent of how much mothers would work if they had a third child or if they didn't. If this assumption holds, and we still see a difference in how much mothers work by the gender of their first two children (the reduced form regression), it must be because of the effect of the gender of the first two children on whether they have a third child, and the effect of having that third child on how much they work.

Whether the instrument is exogenous or not is an assumption – something we can't directly test using our data. All we can do is think and use some indirect evidence. In our example the gender of children is known to depend on biological mechanisms that people can't predict or affect (as of now). So its variation is very likely random. Moreover, it can be shown that whether the first two children are of the same gender or of different gender is independent of many observed variables that may affect women's employment such as their age, education, or other demographic features.

It turns out that the **LATE** that we introduced in Chapter 20, Section 20.14 is an example of an instrumental variable method. Using the terminology here, let's think about random assignment in the experiment as a binary instrumental variable. *IV* = 1 if the subject is assigned to the treatment group and *IV* = 0 if assigned to the non-treatment group. *x* is actual treatment: *x* = 1 if treated and *x* = 0 if untreated. *IV* and *x* are different if compliance is imperfect. The reduced form is the regression that estimates the average intent-to-treat effect, and LATE is the IV regression. Under the Hood section 21.U2 contains more detail.

The method of instrumental variables is often used in academic research in economics and policy. It is less often used in more applied business and policy research, because it requires observing a variable that is an exogenous source of variation in the causal variable, which is a rare situation. When it occurs, though, it offers an opportunity to estimate an effect even in observational data.

## **21.10 Regression-Discontinuity**

The other method that offers to isolate exogenous variation in the causal variable is called **regressiondiscontinuity design**, or shortly regression-discontinuity, abbreviated as **RD**. RD is applicable under even more specific circumstances than IV.

Consider a binary causal variable: *x* = 1 if the subject is treated, *x* = 0 if the subject is untreated. RD is applicable if whether a subject is treated or untreated is determined by a clear rule based on a quantitative variable, called the **running variable**. More specifically, RD requires that treatment is determined by a threshold of the running variable: all subjects are treated on one side of the threshold, and no subject is treated on the other side.

One example is a compulsory job search program for young unemployed people if they are below, say, 25 years of age, which is not available to anybody of age 25 or older. Another example is a tax break given to small enterprises to recover their innovation expenditures if they have, say, 200 or fewer employees, with no enterprise eligible for the tax break if they have more than 200 employees.

RD then compares the average outcome of the subjects right around the threshold of the running variable: subjects who are just below the threshold versus subjects who are just above the threshold. In our examples, this could be comparing the job finding rate of 24-year-old unemployed people versus 25-year-old unemployed people; or the average innovation activities of firms with 196–200 employees versus firms with 201–205 employees.

The basic idea behind RD is that subjects right on the two sides of the threshold are very similar in everything measured or unmeasured, except for the fact that they are treated or not treated. If that is true, comparing their outcomes is just like comparing outcomes of randomly assigned treated and untreated subjects.

The basic RD method requires that all subjects are treated on one side of the threshold, and no subject is treated on the other side. A variant on the RD method allows for a more fuzzy setup, with having both treated and untreated subjects on both sides, as long as their rate is different. One example would be our job search program that was available but not compulsory under age 25 but not available over age 25 – here there would be treated and untreated below age 25, but only untreated above age 25, a clear difference in the rate of treatment.

The RD method has three important caveats besides the fact that it's applicable only if there is a threshold that determines treatment. The first one is that only the intervention in question should depend on the threshold value of the running variable. In other words, nothing else should be determined by this threshold that may, in any ways, be related to the outcome. In our compulsory job search example, that means that nothing else should change with reaching age 25 that should affect the unemployed people. Often, this is ensured by having a fairly arbitrary threshold. An example that would violate this condition would be a rule that would make some kinds of social assistance available to people only below, or, for that matter, only above, 25 years of age.

The second additional caveat is that the subjects should not be able to manipulate the running variable. Otherwise those who would expect more benefit from the treatment may change their running variable to be on the "right" side of the threshold, making subjects on the two sides different. That may happen, for example, in our tax break example: firms that want to make use of the tax break may stay smaller than 200 employees in order to qualify. Similar manipulation is less likely to happen in the job search help example, because people can't manipulate their age.

The third caveat with the RD method is that, even under ideal circumstances, what it can help estimate is the average effect of the treatment for subjects who are around the threshold value of the running variable: the effect of the job search program on unemployed people around age 25; the effect of tax incentives on innovation for firms of around 200 employees. However, treatment effects are likely heterogeneous (Chapter 19, Section 19.4), so the average effect among subjects around the threshold may be different from the overall average treatment effect for all subjects.

Thus, the RD method is applicable under very specific situations, and its results need to be interpreted carefully. That's why it is used relatively rarely outside academic research. Nevertheless, when applicable, the RD method offers an excellent opportunity to get a good estimate of the effect for a clearly identified subset of the subjects.

## **21.11 Main Takeaways**

We need exogenous variation in *x* to uncover its effect on *y*, but that's hard to achieve with crosssectional observational data.

- *•* We can rarely condition on all confounders, so our effect estimates are almost always biased. But we may decrease this bias and we may be able to sign it.
- *•* Linear regression, exact or coarsened exact matching, and matching on the propensity score, are alternative ways to condition on observable confounders. With common support, regression and matching tend to give similar results.
- *•* With a little experience and a lot of luck, we may find another, more direct way to isolate exogenous variation in *x* in the data.

## **PRACTICE QUESTIONS**

- **1.** What's a thought experiment? Give an example and explain why that is useful before analyzing the effect of an intervention using observational data.
- **2.** When do we say that a causal variable is endogenous in a regression? Give an example.
- **3.** What's matching on the propensity score, and when can it identify the effect of *x* on *y* with high internal validity?
- **4.** You try to estimate the effect of an intervention by exact matching, but you find that many treated observations have no matching untreated observations. Give an example when that's evidence for the lack of common support. Give another example when it isn't.
- **5.** True or false? Matching on the propensity score is a better method than regression because it gives an estimate that is closer to the true effect.

- **6.** Draw a causal map for the sources of variation in foreign ownership in observational data on manufacturing firms from a single country. The question is the effect on the quality of management.
- **7.** You want to estimate the effect of graduating from your program on salaries five years later using observational data on students from many similar programs. Would you condition on GPA (grade point average) at the end of the program? Why or why not?
- **8.** You want to estimate the effect of foreign aid on corruption using cross-sectional cross-country data. List one endogenous and one exogenous source of variation.
- **9.** You want to estimate the effect of gasoline tax on CO<sup>2</sup> emission using cross-sectional cross-country data. List one endogenous and one exogenous source of variation.
- **10.** Consider the **Food and health** case study in Chapter 19 and the effect of fruit and vegetable consumption on blood pressure. Write down a regression, interpret its slope coefficient, and sign its bias due to the omission of income.
- **11.** Consider the **Does smoking pose a health risk?** case study in Chapter 11. Explain how you would estimate this effect using propensity score matching (use a linear probability model for staying healthy).
- **12.** Consider the **Electricity consumption and temperature** case study in Chapter 12, and the effect of cooling degrees. Are the coefficient estimates in Table 12.6 column (1) good estimates of the contemporaneous and lagged effects? Why or why not?
- **13.** Using observational data on high-school students, you want to estimate the effect of smartphone usage on their grades. List two variables that you would want to condition on and a variable that you wouldn't, and explain why.
- **14.** Whether the founder of a company has children can affect whether the company will remain in founder/family ownership. Could this be a good instrumental variable when estimating the effect of founder/family ownership on the quality of management?
- **15.** You want to estimate whether increasing the pension people receive affects the age at which they retire. By a law passed in the past, people born before 1950 are eligible for higher pensions than people born later. How should you carry out a regression-discontinuity estimation?

## **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** What's the effect of founder/family management (i.e., whether the top management of the firm is founder or family, regardless of its ownership) on the quality of management among founder/family-owned firms? Describe a thought experiment, discuss endogenous and exogenous sources of variation using cross-sectional data on firms from various countries (you may draw a causal map), and try to estimate the effect by multiple regression and matching on the propensity score conditioning on observable confounders using the wms-management-survey dataset from earlier chapters. Discuss your decisions along the way and your results. [\*\*]
- **2.** What's the effect of immunization of children on their survival chances? Describe a thought experiment, and discuss endogenous and exogenous sources of variation using cross-sectional cross-country data (you may draw a causal map). Try to estimate the effect by multiple regression and matching on the propensity score conditioning on observable confounders using countries

from one year in the world-bank-immunization dataset from Chapter 2. Discuss your decisions along the way and your results. [\*\*]

- **3.** What's the effect of smoking on staying healthy among middle-aged people? Describe a thought experiment, discuss endogenous and exogenous sources of variation using individual data from many countries (you may draw a causal map), and try to estimate the effect by multiple regression and matching on the propensity score conditioning on observable confounders using the share-health dataset from Chapter 11. Discuss your decisions along the way and your results. [\*\*]
- **4.** What's the effect of exercising on staying healthy among middle-aged people? Describe a thought experiment, discuss endogenous and exogenous sources of variation using individual data from many countries (you may draw a causal map), and try to estimate the effect by multiple regression and matching on the propensity score conditioning on observable confounders using the share-health dataset. Discuss your decisions along the way and your results. [\*\*]
- **5.** What's the effect of eating vegetables on blood pressure among middle-aged people? Describe a thought experiment, discuss endogenous and exogenous sources of variation using individual data from a single country (you may draw a causal map), and try to estimate the effect by multiple regression and matching on the propensity score conditioning on observable confounders using the food-health dataset from Chapter 19. Discuss your decisions along the way and your results. [\*\*]

## **REFERENCES AND FURTHER READING**

The example of instrumental variables is from the very nice and influential paper Angrist & Evans (1998). In Section 21.9 we referenced Tables 4 and 5.

A very useful summary on matching methods is Imbens (2015). On the method of coarsened exact matching, see Iacus et al. (2009). They provide a description of their automatic coarsening algorithm. On a variety of econometric tools for understanding causal effects, you may consult the excellent textbook Angrist & Pischke (2015).

Regarding our case study, there is interesting new literature on ownership and management practices including Bandiera et al. (2018) and Lemos & Scur (2019), who use an extended version of data we use. On the role of culture and institutions, see for instance Ostrom (2005). A great paper discussing an experiment on improving management quality is Bloom et al. (2012).

On the foreign ownership of football teams a useful review is Rohde & Breuer (2017).

## **21.U1 UNDER THE HOOD: UNOBSERVED HETEROGENEITY AND ENDOGENOUS** *X* **IN A REGRESSION**

In Section 21.3 we introduced an alternative notation for the regression equation. That notation differs from our usual notation in two ways. First, the slope coefficient in that notation denotes not the conditional mean but the effect we are after. Second, the equation contains an additional term, *u*, that we call unobserved heterogeneity.

Heterogeneity in *y* means that its values differ across observations. If *x* does indeed affect *y*, then one reason for a difference in *y* would be differences in *x*. Typically, though, *y* differs across observations for many other reasons, too. In a simple regression of *y* on *x*, all those other reasons are called

**unobserved heterogeneity.** Heterogeneity in  $y$  means that observations differ in the value of  $y_i$ ; it is unobserved because the reasons for such differences are not captured by the regression that includes only  $x$  as a right-hand-side variable.

A commonly used formula for the linear regression includes this unobserved heterogeneity. It's  $u$  in the formula below. To emphasize heterogeneity, we put an  $i$  subscript to the variables that vary across observations.

$$y_i = \alpha + \beta x_i + u_i \quad (21.8)$$

Unobserved heterogeneity in this regression is intimately related to potential outcomes. It can be thought of as a sum of two components: how subjects differ in  $y$  on top of the effect of  $x$ , and how subjects differ in  $y$  due to differences in the effect of  $x$  on them.

To see this, consider binary interventions, with  $x = 1$  or  $x = 0$ . The potential untreated outcome of subject  $i$  is  $y_i^0$ . The potential treated outcome for subject  $i$  is  $y_i^1$ . The observed outcome for individual  $i$  is their potential untreated outcomes if untreated ( $x_i = 0$ ) or their potential treated outcomes if treated ( $x_i = 1$ ). We can summarize this in a single formula, multiplying each potential outcome by zero or one, depending on whether the individual is treated. Then we can further manipulate this formula to get the individual treatment effect ( $te_i$ ) in there:

$$y_i = y_i^0(1 - x_i) + y_i^1x_i = y_i^0 + (y_i^1 - y_i^0)x_i = y_i^0 + te_i x_i \quad (21.9)$$

Now let's introduce some more notation:

$$y_i^0 = E[y_i^0] + (y_i^0 - E[y_i^0]) = \bar{\alpha} + \alpha_i \quad (21.10)$$

$$te_i = E[te_i] + (te_i - E[te_i]) = \bar{\beta} + \beta_i \quad (21.11)$$

Then

$$y_i = \bar{\alpha} + \alpha_i + (\bar{\beta} + \beta_i)x_i \quad (21.12)$$

$$= \bar{\alpha} + \bar{\beta}x_i + (\alpha_i + \beta_i x_i) \quad (21.13)$$

$$= \bar{\alpha} + \bar{\beta}x_i + u_i \quad (21.14)$$

where

$$u_i = \alpha_i + \beta_i x_i = (y_i^0 - E[y_i^0]) + (te_i - E[te_i])x_i \quad (21.15)$$

is the unobserved heterogeneity of observed outcome  $y_i$  in the regression.

What we did was re-write the observed individual outcome as the sum of the mean potential untreated outcome and the average treatment effect multiplied by the treatment variable, plus everything else that remained. That everything else is the unobserved heterogeneity in the regression. It's what makes the individual observed outcome different from the mean potential untreated outcome if untreated, or the mean potential treated outcome if treated (the mean treated potential outcome equals the mean potential untreated outcome plus the treatment effect).

Thus, unobserved heterogeneity in the outcome variable has two components: individual heterogeneity in the potential untreated outcome, and individual heterogeneity in the treatment effect. If  $i$  is untreated, it's how its potential untreated outcome differs from the average:  $u_i = y_i^0 - E[y_i^0]$ . If  $i$  is treated, it's how its potential treated outcome differs from the average:  $u_i = (y_i^0 - E[y_i^0]) + (te_i - E[te_i]) = (y_i^0 - E[y_i^0]) + ((y_i^1 - y_i^0) - E[y_i^1 - y_i^0]) = y_i^1 - E[y_i^1]$ .

Whether  $x$  is exogenous or endogenous in the regression can be understood by its relationship to unobserved heterogeneity.  $x$  is exogenous if it's independent of potential outcomes. That means that it's independent of unobserved heterogeneity in the regression: it's independent of what makes the

potential untreated outcome vary among subjects, and it's independent of what makes the potential treated outcome vary among subjects. In contrast, *x* is endogenous if it's related to unobserved heterogeneity.

When *x* is exogenous in the regression, estimating *β* by OLS leads to a good estimate of the average treatment effect. In contrast, when *x* is endogenous in the regression, estimating *β* by OLS leads to a biased estimate of the average treatment effect. That endogeneity can be expressed formally as the correlation between *x* and *u* in this regression. When *x* and *u* are correlated, *x* is endogenous in the regression. Its bias is the omitted variables bias. And, it turns out, that the direction of the bias is the same as the sign of the correlation between *x* and *u*. Our ability to relate the omitted variables bias to the correlation between *x* and *u* helps technical derivations of the bias, although it doesn't add to the intuition behind it. To sign the omitted variable bias, we still need to think through the omitted confounder variables, which do not appear explicitly in the formula, only as part of *u*.

It is straightforward to extend this setup to include covariates *z*1, *z*2, *. . .* , together with *x* in the regression:

$$y_i = \beta_0 + \beta_1 x_i + \beta_2 z_{1i} + \beta_3 z_{2i} + \cdots + u_i \quad (21.16)$$

If *x* is exogenous in this regression, it's not correlated with *u*, and the OLS estimate of *β*<sup>1</sup> is a good estimate of the average treatment effect. If *x* is endogenous in this regression, it's correlated with *u*, and the OLS estimate of *β*<sup>1</sup> is a biased estimate of the average treatment effect.

Finally, we have to note a confusing aspect of this notation that leads to frequent misunderstanding. Unobserved heterogeneity is conceptually different from the regression residual, and the two may or may not be equal in practice. The regression residual is the difference in *y* from its predicted value after the regression is estimated on data. With a simple linear regression, a residual is *<sup>y</sup> −* (*α*<sup>ˆ</sup> <sup>+</sup> <sup>ˆ</sup>*βx*). Unobserved heterogeneity captures differences in *y* on top of the average effect of *x* on *y*. The two are the same if the estimated slope coefficient of the regression equals the effect of *x*. But they are different otherwise. One consequence of this is that examining the correlation between the regression residual and *x* cannot tell anything about the correlation of unobserved heterogeneity and *x*, which would help determine the omitted variables bias. Indeed, the correlation between *x* and the residual of a regression estimated by OLS is always zero, which is a consequence of the OLS estimation procedure.

## **21.U2 UNDER THE HOOD: LATE IS IV**

As we discussed briefly in Section 21.9, the LATE that we introduced in Chapter 20, Under the Hood section 20.U1, turns out to be an example of the IV method. Here we show that in more detail.

LATE stands for local average treatment effect. We introduced it in the context of randomized assignment of a binary treatment variable with imperfect compliance. Let the treatment variable be *x*: *x* = 1 if treated and *x* = 0 if untreated. Using the notation we introduced in Under the Hood section 20.U1, *w* = 1 if the subject is assigned to the treatment group and *w* = 0 if assigned to the non-treatment group. Compliance is imperfect, which makes *z* and *x* different for some subjects. In particular, some subjects that are assigned to treatment (*w* = 1) may end up without treatment (*x* = 0), and/or some subjects that are assigned to the non-treatment group (*w* = 0) may end up being treated (*x* = 1).

Recall the definition of LATE from Chapter 20, formula (20.7):

$$LATE = \frac{E[y|w=1] - E[y|w=0]}{Pr[x=1|w=1] - Pr[x=0|w=0]} \quad (21.17)$$

This formula is an IV formula. To see that, let's recall the IV estimator formula from Section 21.9, but let's rename the IV variable as *w*:

$$\hat{\mathbf{x}}^E = \hat{\pi}_0 + \hat{\pi}_1 \mathbf{w} \quad (21.18)$$

$$\hat{\mathbf{y}}^E = \hat{\mathbf{\phi}}_0 + \hat{\mathbf{\phi}}_1 \mathbf{w} \quad (21.19)$$

$$\hat{B}_{IV} = \hat{\varphi}_1 / \hat{\pi}_1 \quad (21.20)$$

Since *x* is a binary variable, the slope coefficient on *w* estimates the difference in the probability of *x* = 1 for observations with *w* = 1 versus *w* = 0:

$$\pi_1 = Pr[x = 1|w = 1] - Pr[x = 0|w = 0] \quad (21.21)$$

In the second equation, with *y* as the left-hand-side variable, the slope coefficient on *w* estimates the difference in the expected value of *y* for observations with *w* = 1 versus *w* = 0:

$$\varphi_1 = E[y|w = 1] - E[y|w = 0] \quad (21.22)$$

As a result, the IV estimator, which is the ratio of the estimates of these two coefficients, is the estimator for the LATE.

Applying the IV terminology to LATE, random assignment (*w*) is the exogenous instrumental variable, actual treatment (*x*) is the endogenous causal variable, the equation of *x* on *w* is the first stage (it gives an estimate of *Pr*[*<sup>x</sup>* <sup>=</sup> <sup>1</sup>*|<sup>w</sup>* <sup>=</sup> <sup>1</sup>]*−Pr*[*<sup>x</sup>* <sup>=</sup> <sup>0</sup>*|<sup>w</sup>* <sup>=</sup> <sup>0</sup>]), and the equation of *<sup>y</sup>* on *<sup>w</sup>* is the reduced form (it gives an estimate of *<sup>E</sup>*[*<sup>y</sup>|<sup>w</sup>* <sup>=</sup> <sup>1</sup>] *− <sup>E</sup>*[*<sup>y</sup>|<sup>w</sup>* <sup>=</sup> <sup>0</sup>]).

The IV is exogenous here: it's random assignment. Thus, we can get a good estimate of its average effect. The reduced form – the regression of *y* on *w* – gives that effect: it's the effect of assignment on the outcome variable. Thus, it's the average intent-to-treat effect: *AITTE* <sup>=</sup> *<sup>E</sup>*[*<sup>y</sup>|<sup>w</sup>* <sup>=</sup> <sup>1</sup>] *− <sup>E</sup>*[*<sup>y</sup>|<sup>w</sup>* <sup>=</sup> <sup>0</sup>]. As non-compliance is almost surely non-random (likely related to potential outcomes), and thus *x* is endogenous, comparing the treated and the non-treated would give a biased estimate of the average treatment effect. At the same time, we can get a good estimate of LATE using the IV formula.

The analogy between LATE and IV helps in interpreting the IV estimates in other contexts, too. Recall that LATE gives a good estimate of the average treatment effect among subjects who comply with the assignment: they get treated if assigned to treatment and they don't get treated if assigned to nontreatment. The same is true for an IV estimator: it gives a good estimate of the effect of the endogenous causal variable (*x*) among observations whose *x* is affected by the exogenous instrument IV.