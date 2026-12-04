# **19 A Framework for Causal Analysis**

**How to think about the effect of an intervention and when we can uncover an effect using actual data**

### **Motivation**

You work for a company that wants to quantify the benefits of its online advertising: how many people buy its product because they see an ad posted online. How can you translate this question into something you can uncover using actual data? What kind of data do you need to get a good answer to this question? What would be the most important issues to consider with that data? You believe that eating a lot of fruit and vegetables helps you remain healthy. But your friend is skeptical. What kind of evidence could tell who is right: whether there are positive effects and how strong those effects are? More specifically, can you use available data on people's eating habits and health to uncover those effects? What are the most important problems with using such data to answer your question, and can you do anything about them?

In Part IV of our textbook we focus on whether and how patterns of associations between *x* and *y* uncover the effect of *x* on *y*. As we'll see, defining what we mean by an effect requires some thinking, and the definition of the effect guides our analysis. And, as we'll also see, uncovering such effects can be difficult. Moreover, what kind of data we have determines whether, and how, we can uncover the effect.

A change in focus brings about changes in language. When our goal was to uncover patterns of association, we talked about comparisons and differences and avoided words such as "effect" or "leads to." In this part of the textbook, we will be more ambitious: the goal will be to uncover effects. The same cautious language will continue to be useful. But, when we can, we will also use the more ambitious language of effects when it's appropriate.

We start by introducing the conceptual framework for causal analysis. For most cases, we focus on the effects of interventions: business or policy decisions that may affect people, firms, etc. The conceptual framework addresses two broad questions: how we define the effect of an intervention, and what are the most important features of the data that are needed to uncover that effect.

The chapter starts by introducing the potential outcomes framework to define subjects, interventions, outcomes, and effect. We define the individual treatment effect, the average treatment effect, and the average treatment effect on the treated. We then show how these effects can be understood using the closely related definition of ceteris paribus comparisons. We close the conceptual part by introducing causal maps, which visualize data analysts' assumptions about the relationships between several variables. We start our discussion of how to uncover an average treatment effect using actual data by focusing on the sources of variation in the causal variable, and we distinguish exogenous and endogenous sources. We define random assignment and show how it helps uncover the average effect. We then turn to issues with identifying effects in observational data. We define confounders, and we discuss that, in principle, we could identify average effects by conditioning on them. We then briefly discuss additional issues about variables we should not condition on, and the consequences of the typical mismatch between latent variables we think about and variables we can measure in real data. Finally, we discuss internal validity and external validity in causal analysis.

The case study we discuss in this chapter is **Food and health**. It asks whether, and to what extent, eating more fruit and vegetables leads to lower blood pressure and, thus, lower risk of heart disease. It uses the food-health dataset. This case study illustrates how we should approach estimating an effect from observational data, including how to think about sources of variation in the causal variable, what variables to condition on, and what variables not to condition on.

### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* define subjects, interventions, and potential outcomes for a causal question;
- *•* define individual treatment effects and the average treatment effect in the framework of potential outcomes;
- *•* understand effects as ceteris paribus comparisons;
- *•* assess potential sources of variation in a causal variable and whether they are exogenous or endogenous;
- *•* understand why and how random assignment helps identify the average treatment effect;
- *•* understand what kinds of variables we need to condition on and what kinds of variables we should not condition on, when our aim is to uncover an average effect using observational data;
- *•* create and understand causal maps that visualize the analyst's assumptions about the causal relationships between variables;
- *•* assess the internal and external validity of the results of a causal analysis.

### **19.1 Intervention, Treatment, Subjects, Outcomes**

When analyzing cause and effect, or just thinking about them, we should start with a precise understanding of three things: what the **causal variable** is, what the **outcome variable** is, and who or what the **subjects** are. In this section we clarify these concepts and show how to use them to define, and understand an effect we want to uncover.

In most cases of business, economics, and policy the causal variable represents an **intervention**. Data analysts use the term intervention to describe decisions and actions that aim to change the behavior or situation of people, firms, and other subjects. Interventions in business environments include advertising, changing prices, changing product display, or implementing business practices or processes. Policy interventions include implementing laws and regulations, changing taxes or benefits, or introducing specific programs aiming at improving the situation of some people. Borrowing language from the medical literature, interventions are also called **treatment** in data analysis.

The subjects of an intervention are those that may be affected, or, if not affected by the particular intervention, could have been affected, at least in principle. People, firms, or other subjects that are targeted directly by an intervention are called **treated subjects**, or **treated units**. In contrast, **untreated subjects**, or **untreated units**, are not the direct targets of the intervention. As we shall see, uncovering the effect of an intervention requires comparing the outcomes of treated subjects and untreated subjects. Thus, for causal analysis, untreated subjects are just as important as treated subjects.

For an example, consider a company that wants to place online advertising to induce its viewers to buy a product. Potential buyers either see the ad or don't see the ad. If potential buyers see the ad, they may click on a link to visit a website, and may or may not make a purchase. Of course people may purchase the product without seeing the ad, too. The intervention, or treatment, is presenting the advertisement to some people. The subjects are people who are potential buyers of the product. Treated subjects are people who are presented with the online advertising. Untreated people are not presented with the ad.

**Outcome variables**, or simply outcomes, are variables that may be affected by the intervention. Some outcome variables may be explicitly targeted by the intervention: the goal of the intervention is to induce a change in them. Other outcome variables may be unintentionally affected by the intervention. In line with the notation we have used throughout this textbook, we'll denote the outcome variable by the letter *y*.

**Causal variables** or **treatment variables** are the variables that indicate the intervention. In the simplest case the causal variable is binary indicating whether a subject is treated or not. Other times the causal variable has more values, indicating not only whether a subject is treated or not but different kinds of treatment or different levels of the treatment. We shall denote the treatment variable by the letter *x*.

In our online advertising example, the outcome is a **binary variable** of whether a person purchases the product. The causal variable is binary, too, indicating whether a person is presented with the ad or not.

Or consider a different example: the effect of the price a company charges for its product on how much it sells of this product. The intervention is the price charged. The causal variable is quantitative (price); the outcome is sales, another **quantitative variable**. Intuitively, the subjects are customers, here, too. However, both the treatment and the outcome may be defined not at the level of individual customers but at the level of markets. Different markets may be different geographic areas or different time periods, such as weeks or months.

Having a clear definition for the intervention, subjects, and outcome is essential to understanding a situation. Technically it's not required, but it's very useful to have an idea why the intervention may affect an outcome for the subjects. This is called the **mechanism** or **pathway** by which an intervention exerts an effect on a particular outcome variable. We can often think of variables that can describe mechanisms; these are called **mechanism variables** or **mediator variables**.

The mechanism is relatively simple in our advertising example: through seeing an ad, people may be induced to think that they need to buy that particular product. Notice, however, that the mechanism may take time. Seeing the ad may have an effect right away: people see the ad and make a purchase. But it may have a delayed effect, too: people see the ad and make a purchase later, after some more thinking, talking, and searching. A mechanism variable (mediator) that measures the immediate mechanism would be the binary variable of whether the subject clicks on the link. But it's not the only mechanism variable, as it wouldn't measure other potential ways people may make a purchase after they see the ad.

Thinking through the potential mechanisms is useful because it may have consequences for our analysis. Sometimes, there are mechanisms that we want to focus on while excluding other mechanisms. And, sometimes, the mechanism highlights the possibility of delayed effects, so we should measure the outcome variable with a delay. In our example, thinking about the mechanisms helps in the data collection: if we can, we should include purchases not only right after presenting the ad but also some time later.

### **Review Box 19.1 The most important elements of a precise causal question**

- *•* What is the intervention?
- *•* Who/what are the subjects?
- *•* What's the outcome (*y*) variable?
- *•* What's the causal (*x*) variable that represents the intervention? Is it binary or quantitative?
- *•* What is/are the potential mechanisms?

### **19.2 Potential Outcomes**

After defining the intervention, subjects, outcomes, and mechanisms, we turn to what we mean by an effect. In this section we introduce the **potential outcomes framework**, which will help understand that. We focus on interventions that can be represented by a **binary causal variable:** subjects may be either treated or untreated. We will discuss how we should think about **non-binary causal variables** later, in a separate section. The outcome may be anything, including binary or quantitative variables.

The basic idea of the potential outcomes framework is that we can always think about two **potential outcomes** for each subject: what their outcomes would be if they were treated (their **potential treated outcome**), and what their outcomes would be if they were untreated (their **potential untreated outcome**).

Some notation will help in the future, so let's denote these potential outcomes with superscript 1 (treated) and 0 (untreated). Then, for each subject *i*:

$$y_i^1$$
 = potential treated outcome  
 $y_i^0$  = potential untreated outcome

Of these two potential outcomes, each subject will experience only one: that one is their **observable outcome**. The observable outcome of a subject that ends up being treated is their treated outcome. The observable outcome of a subject that ends up not being treated is their untreated outcome.

*y<sup>i</sup>* = observable outcome

*y<sup>i</sup>* = *y* 1 *i*

for subjects that end up being treated

*y<sup>i</sup>* = *y i* for subjects that end up being not treated

The other potential outcome of a subject, the one that remains unobserved, is called their **counterfactual outcome**. Counterfactual outcomes are what could have been observed had the subject experienced what did not happen. This situation didn't happen, it is against the facts, or, to use a fancier word, it is counterfactual. The counterfactual outcome of a subject that ends up being treated is their untreated outcome. The counterfactual outcome of a subject that ends up not being treated is their treated outcome.

In our online advertising example, the potential treated outcome of a subject is whether they would make a purchase if they saw the ad. Their potential untreated outcome is whether they would make a purchase if they didn't see the ad. Their actual purchase decision is their observable outcome. For individuals who see the ad, the observable outcome is their potential treated outcome; for individuals who don't see the ad, the observable outcome is their potential untreated outcome. The outcome variable is binary: each potential, observable, or counterfactual outcome is either zero (no purchase) or one (purchase).

One way to think about potential outcomes and observable outcomes is that each subject has two potential outcomes before the intervention, both unobserved. Then each subject gets **assigned** to be treated or untreated. The intervention reveals one of their potential outcomes, the one that conforms to their assignment. Their other potential outcome remains unobserved – this is their counterfactual outcome.

As we'll see, the potential outcomes framework is very useful not only for defining the effect we want to uncover, but also for thinking about what kind of data we need to uncover it.

### **Review Box 19.2 Potential outcomes, individual treatment effects**

- *•* Each subject is characterized by two potential outcomes:
  - *◦* a potential treated outcome (*<sup>y</sup> i* ), and
  - *◦* a potential untreated outcome (*<sup>y</sup> i* ).
- *•* Each subject is either assigned to be treated or assigned to be untreated.
- *•* For each subject, only one of the potential outcomes is observed, the other potential outcome is counterfactual.
- *•* If a subject is assigned to be treated, their observable outcome is their potential treated outcome, and their counterfactual outcome is their potential untreated outcome.
- *•* If a subject is assigned to be untreated, their observable outcome is their potential untreated outcome, and their counterfactual outcome is their potential treated outcome.

# **19.3 The Individual Treatment Effect**

Defining what we mean by the **effect of an intervention** is straightforward in the framework of potential outcomes. To be more precise, it is straightforward to define what we mean by the effect for a single subject.

The **individual treatment effect** of the intervention for a particular subject is the difference between their two potential outcomes: the value of the potential treated outcome for the subject minus the value of the potential untreated outcome. As a formula, the effect for subject *i* is

$$te_i = y_i^1 - y_i^0 \quad (19.1)$$

The individual treatment effect may be zero: whether the subject is treated or not, their outcome would be the same. The individual treatment effect may be positive: if the subject were treated their outcome would be larger than if they were untreated. Or, the individual treatment effect may be negative: if the subject were treated their outcome would be smaller than if they were untreated.

With a binary outcome, which takes the value zero or one, the individual treatment effect may have one of three values: positive one, zero, or negative one. The individual treatment effect is one if the potential treated outcome is one and the potential untreated outcome is zero. The individual treatment effect is negative one if the potential treated outcome is zero and the potential untreated outcome is one. The individual treatment effect may be zero in two cases: if both the potential treated outcome and the potential untreated outcome is one, or if both are zero.

In our online advertising example, the outcome is binary: making a purchase (*y* = 1) or not making a purchase (*y* = 0). The individual treatment effect is the difference between whether a subject would make a purchase if they saw the ad minus whether they would make a purchase if they didn't. Thus the individual treatment effect is either one, zero, or negative one. The treatment effect is a positive one if seeing the ad makes the individual purchase the product that they would not have purchased otherwise. The treatment effect is zero if seeing the ad makes no difference for the purchase decision of the individual: they would either purchase the product anyway or would not purchase it anyway. The treatment effect is negative one if seeing the ad makes the individual not purchase the product that they would have purchased otherwise. While a negative effect seems unreasonable, we cannot rule it out in principle.

For a non-binary outcome, consider a slightly different example, with the same online advertising intervention, but with a new outcome of how much a subject spends on the products of the company. The potential outcomes here are how much the individual spends if they are presented with the ad (potential treated outcome), and how much they spend if they aren't presented with the ad (potential untreated outcome). The effect is the difference between the two. As the outcome is quantitative here (spending), the effect may take many values, positive, negative, zero, large, or small.

As with potential outcomes in general, individual treatment effects help us think about cause and effect. Unfortunately, however, the individual treatment effect is never observable, so we can't measure it. It's unobservable for the fundamental reason that only one of the two potential outcomes is observable, while the other one is counterfactual. For treated subjects, there is no way to know what their potential untreated outcomes would have been. For untreated subjects, there is no way to know what the potential treated outcomes would have been.

Thus, for example, we cannot hope to learn whether presenting an online ad to a specific person would make that person buy the product. If the person is presented with the ad, all we can learn is whether they make a purchase if presented with the ad: their potential treated outcome. We don't know what the person would have done if they weren't presented with the ad. Similarly, if the person is not presented with the ad, we can learn what they do then, but we don't know what they would have done if they saw the ad.

# **19.4 Heterogeneous Treatment Effects**

The fact that we can't observe individual treatment effects has important consequences. Quite naturally, individual treatment effects may differ across subjects. With a binary outcome variable, the treatment effect may be positive one for some subjects, negative one for others, and zero for yet others. With a quantitative outcome variable, individual treatment effects may vary even more. The possibility that the individual treatment effects are different across subjects is called the possibility of **heterogeneous treatment effects**. As a formula, heterogeneous treatment effects mean that the individual treatment effect may differ across subjects, so that there are subjects *i* and *j* for whom *te<sup>i</sup> ̸*<sup>=</sup> *tej*.

Ideally, when trying to uncover the effects of an intervention, we would like to learn the distribution of individual treatment effects across the subjects. Knowing that distribution would allow us to answer questions such as the proportion of individuals with negative, zero, or positive treatment effects; the maximum and minimum effect in the group; the median effect (half of the subjects would experience a larger effect, half a smaller effect); or the mode of the effect (the effect the largest proportion of subjects would experience).

Unfortunately, the fact that individual treatment effects are impossible to observe means that the distribution of treatment effects is impossible to uncover. Thus, we won't be able to uncover the proportion of subjects positively affected by the intervention, the proportion negatively affected, the proportion not affected, and so on. And we won't be able to uncover statistics such as the median or mode of the distribution.

But all is not lost. It turns out that we may be able to uncover the average of the distribution of the individual treatment effects, even if we can't uncover the entire distribution or other statistics describing the distribution. And that's great news, because the average effect is an important quantity to learn. The next sections define average effects and how we may uncover them.

### **Review Box 19.3 The individual treatment effect**

- *•* The individual treatment effect (*te<sup>i</sup>* for subject *<sup>i</sup>* ) is the difference between the potential treated outcome and the potential untreated outcome. As a formula: *te<sup>i</sup>* = *y <sup>i</sup> − <sup>y</sup> i* .
- *•* Individual treatment effects are likely heterogeneous: the same intervention likely has a different treatment effect for different subjects.

### **19.5 ATE: The Average Treatment Effect**

The **average treatment effect**, abbreviated as **ATE**, is the average of the individual treatment effects across all subjects. Recall that the individual treatment effect is the difference between the potential treated outcome and the potential untreated outcome. So the average of individual treatment effects is the average of those differences across all subjects.

As a formula, and using expectation (*E*[]) to denote the average, the average treatment effect is

$$ATE = E[te_i] = E[y_i^1 - y_i^0] \quad (19.2)$$

For future reference, let's record the following fact: the average of the differences is equal to the difference of the averages. Thus the average treatment effect is also the difference between the average of potential treated outcomes and the average of potential untreated outcomes:

$$ATE = E[y_i^1] - E[y_i^0] \quad (19.3)$$

As with all averages, ATE makes sense for a well-defined group or population. In other words, when we want to measure ATE, or even just think about it, we need to be explicit about the subjects whose individual treatment effects are counted within the average. For example, in order to be able to think about the average effect of presenting an online ad to potential customers, we need to define who those potential customers are. If the online ad appears for those who search for certain words online, we may define the population as people who search for those words, or the larger population they represent. If the online ad appears in an online magazine, we may define the population as the readers of that magazine, or the larger population they represent.

The average effect turns out to be a natural choice if we want to condense heterogeneous treatment effects in one number. It can be viewed as the expected effect of the intervention for a subject randomly chosen from the population – when the outcome is quantitative. Moreover, the average treatment effect gives the **total effect of the intervention:** we just have to multiply it by the size of the population (total increase in purchases, total loss in house values, and so on). Totals are very informative for decision makers if they want to compare the benefits of an intervention to its costs.

When a company wants to uncover how many more purchases its advertising generates in total, knowing ATE is very helpful: all that is required is to multiply it by the size of the entire population. For example, a 0.1 percentage point increase in the purchase probability would translate to 1000 more buyers in a population of one million potential buyers.

However informative, the same average treatment effect may hide very different distributions of individual treatment effects. For example, the average treatment effect may be zero because all individual treatment effects are zero. Alternatively, the average treatment effect may be zero if the intervention has positive effects on some subjects and negative effects on other subjects, but they cancel out each other. Similarly, a positive average effect may mean that the effect is positive for all subjects. It may also mean that it is positive for some subjects and zero or even negative for other subjects, but the positive effects dominate the negative effects.

A special case when we may be able to uncover the distribution of the individual treatment effects is when they can be one of two possible values (0 or 1, 0 or *−*1), and the distribution is simply the share of 1 values (or *−*1). Such situations don't occur naturally, but only if we make additional assumptions when our outcome variable is binary: we assume that the third possible value cannot occur. In the example of the effect of online advertising on whether subjects make a purchase, the outcome is binary, so individual treatment effects can be *−*1, 0, or 1. If we convince ourselves that effects of *−*1 don't occur (nobody is induced not to purchase the product because of seeing the ad), it's just 1s and 0s. Then ATE is the proportion of 1s: the proportion of subjects who are induced to purchase the product by the ad. Here, with a binary outcome and the assumption of no negative effects, ATE actually tells us everything about the distribution of the individual treatment effects. But this is a special case.

While not conveying all the information about the distribution of the individual effects, ATE is a very useful quantity to know. Because of its usefulness and, perhaps just as importantly, because they may actually be able to measure it, data analysts tend to think of the average treatment effect when they talk about "the **effect" of an intervention**. In the remainder of the textbook, we will follow this tradition.

### **Review Box 19.4 The average treatment effect (ATE)**

- *•* The average treatment effect (ATE) is the average of individual treatment effects across all subjects. As a formula: *ATE* = *E*[*tei*] = *E*[*y <sup>i</sup> − <sup>y</sup> i* ].
- *•* As with all averages, data analysts need to be clear about the population of subjects to which ATE refers.
- *•* Data analysts often mean ATE when they refer to "the effect" of an intervention.
- *•* The same ATE may hide different distributions of individual treatment effects.

# **19.6 Average Effects in Subgroups and ATET**

The average treatment effect, ATE, is the average of the individual treatment effects across all subjects in the population that we defined. But sometimes we are interested in not only the overall average, but the average in specific subsets of the population. For example, we may be interested in the effect of an online ad campaign on potential customers living in various geographic areas. Or we may want to know the effect on young versus old people.

It turns out that defining average treatment effects for various groups is straightforward. All we need is to identify the group: to know whether each subject in the population belongs in the group or not. Then the average treatment effect in the group is the average of individual treatment effects to be calculated only across members of this group. Everything is the same as with the overall ATE, including the challenges of actually uncovering this average effect that we'll discuss in detail later.

Of these various averages, one will turn out to be especially important: the **average treatment effect on the treated**, abbreviated as **ATET**. ATET is the average treatment effect across all subjects that end up being treated. As we shall see, ATET sometimes equals ATE, but other times it does not. The importance of ATET versus ATE will be clear after we discuss how we may uncover such effects using observational data, in Chapter 21.

### **Review Box 19.5 Average treatment effect in subgroups; average treatment effect on the treated (ATET)**

- *•* The average of individual treatment effects can be defined for any subgroup of subjects.
- *•* The most important of such averages is ATET: the average treatment effect on the treated subjects.

# **19.7 Quantitative Causal Variables**

The framework of potential outcomes and the definition of effects were both introduced for binary causal variables: whether a subject is treated or not treated. In this section we briefly discuss what potential outcomes, individual treatment effects, and average effects look like when the causal variable is not binary. Non-binary causal variables may denote several different treatments. And, often, they are **quantitative causal variables**, representing treatments that vary in their quantity, value, or intensity. Because of their ubiquity, we focus on quantitative causal variables here.

Examples of interventions that lead to quantitative causal variables include setting prices of products or services; giving various amounts of tax refunds to taxpayers; deciding on the interest rate or other monetary policy instrument; allocating varying hours of training to employees; and deciding on the budget to be spent on advertising through a social media platform.

The potential outcomes framework was developed for binary interventions. Its concepts and logic apply to quantitative causal variables, too. But things become a little more complicated.

With a quantitative causal variable, we have more than two potential outcomes, each corresponding to a specific value of the causal variable. With many potential outcomes for each subject, we can think of many individual treatment effects. In principle, we could take any two values of the causal variable and compare the corresponding potential outcomes. A more practical approach is to compare values to a benchmark value or values with a unit difference.

Consider our example of a company deciding on the price of its product and the effect of that price on sales. Suppose that the product is a beverage, the causal variable is monthly price, and the outcome is monthly quantity sold. While the subjects are the customers eventually, it's better to think of the different months as the subjects here. Potential outcomes in a specific month are the amounts of beverage that the company could sell if it charged various prices. An individual treatment effect here is how much more beverage the company would sell in a particular month if it charged a particular price, compared to how much it would sell if it charged another price. One natural comparison here is between price values that are one percent different from each other: the difference in quantity sold (in percentage terms) if the price were different by one percent, which is a price elasticity.

To get a tractable measure of those many treatment effects for each subject, data analysts often collapse them into an average. This average says how much the potential outcome is expected to increase if the causal variable is increased by one unit. An example would be the expected change in the amount of beverage the company would sell next January if it were to increase price by one percent. Let us consider three different price increases in January. Suppose that sales would decrease by 1.5% if the company increased its price by 1% from its current level; it may decrease a further 2% for an additional 1% price increase; and it may decrease yet more by 2.5% for one more 1% increase in price. These three changes average to a 2% decrease, corresponding to a 1% price increase next January. This is an average, but it's still an individual treatment effect: it corresponds to a single month (next January). For an ATE, we would have to know these average individual effects for each month and take their average.

Thus, quantitative causal variables lead to not one individual treatment effect but a series of them, which introduces one more step: calculating some sort of an average individual treatment effect before taking the average across subjects for ATE. Due to this extra step, it can be a little difficult to think about average effects of quantitative causal variables. But the idea is fundamentally the same.

In the remainder of this chapter we'll keep focusing on binary interventions. Even in the case of quantitative causal variables, we can often get an intuitive understanding of all the issues by thinking of the variable in binary terms (high versus low values).

### **Review Box 19.6 Quantitative causal variables**

- *•* With a quantitative causal variable, there are multiple potential outcomes, corresponding to the many values of the causal variable.
- *•* Correspondingly, there is a series of individual treatment effects e.g., by considering unit differences in the causal variable.
- *•* Average individual effects are the expected increase in the potential outcome for a unit increase in the causal variable, for each subject.
- *•* With a quantitative treatment variable, ATE is the average, across subjects, of those average individual effects.

## **19.A1 CASE STUDY – Food and Health**

### *Question and data*

You are what you eat, some people would say. Behind this saying is a causal statement: some kinds of food make you healthier than other kinds of food. In this case study we ask a related, but narrower question: does eating more fruit and vegetables help us avoid high blood pressure?

High blood pressure, if not controlled, can lead to severe diseases. It can damage the arteries for many years before other symptoms develop. Among the many causes of high blood pressure, diet may be an important one, especially among middle-aged people.

To focus our attention on middle-aged people, we define subjects as people between age 30 and 59. Of course, this is a somewhat arbitrary choice; you will be invited to re-do the analysis for other age groups as a data exercise.

The effect we want to uncover in this case study is whether middle-aged people have lower blood pressure because of eating more fruit and vegetables. We define *x* as the amount of fruit and vegetables an individual consumes in a day, in grams, on average. This is a quantitative causal variable. Blood pressure is a quantitative outcome variable. We'll describe how we measure our *x* and *y* variables in more detail when we introduce our data.

The causal variable is quantitative so we have several potential outcomes. In the data we will have *x* measured in grams consumed in the past two days – e.g., no fruit and vegetables at all (0 grams), one gram, and so on, all the way to extreme values (the two largest values are over 5000 grams). While these are measures corresponding to just two days in the data (see later), we take them as indicators of how much fruit and vegetables people consume in general, on average. One way to think about potential outcomes for each individual is their blood pressure if they consume zero grams, one gram, two grams, and so on.

Corresponding to the several potential outcomes, we can define several treatment effects for each individual. One treatment effect is the difference in blood pressure if consuming one gram of vegetables or fruit instead of zero, another one is the difference in blood pressure if consuming two grams instead of one gram, and so on. Instead of computing all of these, we can do two things. First, we can think in terms of an average individual effect as the average blood-pressure differences corresponding to these one-gram differences. Second, we could do this in ranges of grams to allow for nonlinearities – e.g., average blood pressure difference corresponding to one more gram of fruit and vegetables between 0 and 500 grams, between 500 and 1000 grams, and so on. The average treatment effect is then the average of these individual effects across all subjects.

The food-health dataset we use comes from the National Health and Nutrition Examination Survey (NHANES) in the United States. The NHANES is one of the main health studies in the USA that measure the health status of the population in great detail. It is a survey that is based on interviews and physical measurements, most of which are conducted inside sophisticated mobile examination centers and administered by trained personnel.

Blood pressure is one of the many physical health measures that are taken by qualified personnel in the mobile health units. More than one measurement is taken; we use the first reading – taken after a 60 second rest. We define *y* as a summary measure of blood pressure: the sum of systolic and diastolic measurement. These measures are considered normal if below 120 and 80, respectively, adding up to less than 200.

The amount of fruit and vegetables consumed is measured by an interview that asks respondents to recall everything they ate in two days. These interviews are conducted by trained dietary interviewers who translate what respondents say into food type codes and amounts in grams. While probably imperfect, this method is considered a very good way to learn about what people actually eat. It's almost certainly better than, for example, asking people about what they usually eat, or make them check items from a list of food items. By focusing on single days, this measurement creates a measurement error in eating habits, because what people eat on one or two days is an imperfect measure of what they eat in general. But this strategy makes people's reports as valid as perhaps possible without intruding into their lives.

The NHANES data is collected continuously, and it's organized into datasets, each of which covers two years. We downloaded the publicly available data for 2009 through 2013. The structure of the dataset is a little complicated. Altogether, there are 7930 30–59-year-old respondents in the data. Two of them reported an extremely high, and most likely erroneous, value for fruit and vegetables (over 5000 grams whereas the next largest values are around 3000 grams). We discarded these observations. Similarly, we discarded the observations for which blood pressure is missing. The workfile for our analysis has 7358 observations.

Let's look at the most important descriptive statistics of the outcome and causal variables in Table 19.1.

**Table 19.1** Food and health – descriptive statistics

|                                     | Mean | Median | Std.Dev. | Minimum | Maximum | Observations |
|-------------------------------------|------|--------|----------|---------|---------|--------------|
| Blood pressure (systolic+diastolic) | 194  | 192    | 24       | 129     | 300     | 7358         |
| Fruit and vegetables per day, grams | 260  | 188    | 274      | 0       | 2740    | 7358         |

**Source:** food-health dataset, USA, ages 30 to 59, 2009–2013.

The descriptive statistics give context to the subsequent analysis. Among other things, the statistics show that the distribution of blood pressure is fairly symmetric, and it is moderately spread (similar mean and median, standard deviation of one eighth of the mean), whereas the distribution of the amount of fruit and vegetables is skewed with a long right tail, and its spread is substantial (higher mean than median, standard deviation and mean are approximately equal).

In sum, we can conclude that the NHANES dataset has good measures of the causal and outcome variables. We have seen that those variables have considerable spread in the data, some of which may be measurement error. The dataset includes many more variables, some of which we'll describe later. It is observational data, recording what people usually do.

### **19.8 Ceteris Paribus: Other Things Being the Same**

So far we discussed effects, individual or average, in the framework of potential outcomes. In this section we introduce the ceteris paribus definition that offers an alternative way to think about such effects. The ceteris paribus definition of an effect and the definition using potential outcomes have a lot in common, but they emphasize different things. They have their own advantages, which we'll discuss at the end of this section.

**Ceteris paribus** means other things being equal when making a comparison. The idea is that, when we make a comparison, something is different across the compared units, but everything else is the same. The ceteris paribus definition of the individual treatment effect is about comparing the outcomes of a treated subject and an untreated subject. It's the difference in the outcomes of the two subjects if there are no other differences between them. Or, more generally that allows for a quantitative causal variable, it's the difference in outcome if the causal variable is different but everything else is the same. This would be an individual effect in the sense that it's defined for subjects who are the same in terms of that everything else.

Admittedly, so far this is quite vague. What exactly needs to be the same and what should, or can, be different, depends on the causal question and the details of the situation. But this vagueness can be turned into an advantage for thinking in terms of ceteris paribus. It focuses our attention on what should be the same, and what could, or should, be different.

For example, when interested in the effect of online advertising on whether potential customers purchase a product of the company, we want to compare the purchase decision of a subject who sees the ad to the purchase decision of another subject who does not see it, but who is otherwise the same in all other things that matter. Such other things would include the subjects' income, preferences, or whether they saw something else on the Internet before seeing the ad that could influence their purchase decision.

Or take another example: the effect on house prices of extracting oil by fracking (hydraulic fracturing) close to residential areas. The subjects here are potentially affected neighborhoods. In the **potential outcomes framework**, the **individual treatment** effect is defined as average house prices in a neighborhood if fracking has taken place, minus average house prices if fracking didn't take place in the neighborhood. The ceteris paribus individual effect is defined as comparing two neighborhoods, one with fracking and one without fracking, and they would differ in all the differences that fracking may bring about, such as potential effects on the water base for drinking water. But, to be a ceteris paribus comparison, we want the two neighborhoods to be similar in all other factors that affect house prices independently of fracking, such as housing regulations, available land for development, or the income of the residents.

It should be quite apparent by now that the ceteris paribus approach has a lot in common with the now familiar approach of potential outcomes. The potential treated outcome minus the potential untreated outcome should show a difference only when the treatment status is different. Implicitly, that suggests that nothing else is different, which is a ceteris paribus comparison.

An advantage of the potential outcomes framework is that it forces us to think in terms of "what ifs." It emphasizes the inconvenient truth that we would like to compare potential outcomes for the same subject, but we can't do that. Since all we can do is to compare different observations, the potential outcomes framework tells us that such a comparison can uncover an effect (an ATE) if, somehow, it reproduces the infeasible comparison of potential outcomes.

An advantage of the ceteris paribus approach is that it forces us to think about other things that may be different across observations. That can be helpful when we want to make comparisons across different observations in actual data: it makes us think about variables whose values should be the same versus variables whose values could, or should, be different.

### **19.9 Causal Maps**

After defining the intervention, outcome, subjects, and effect, we introduce causal maps, a tool that can be helpful in guiding our subsequent analysis. Defining the effect, either within the potential outcomes framework or using the ceteris paribus definition, is essential for a meaningful causal analysis. Causal maps are not essential in that sense. But they can be very helpful to clarify and summarize our assumptions about the relationship between variables to guide our subsequent analysis.

A **causal map** is a graph that connects variables (nodes) with arrows (directed edges). The arrows represent effects. Many data analysts use these, or similar, graphs, for various purposes. We focus on their most frequent use: summarizing our assumptions about how variables affect each other. Doing so helps us understand whether and how we can uncover the effect we are after.

We are interested in the effect of *x* on *y* (ATE). This is our question; thus the causal map connects *x* and *y* with an arrow, next to which we put a question mark.

The rest of the causal map has all other variables that we think affect *y*, *x*, or both, and are potentially important for how we can uncover the effect we are after. Arrows connecting variables on the map show directions of causality. Sometimes, causality can run both ways; then we have two arrows, pointing in opposite directions. Causal maps are most helpful when they show not only what (we think) affects what, but also in what direction. Thus, we put positive or negative signs next to the arrows, signifying a positive, or negative effect. When we think there is no effect, we don't draw an arrow. When we think there is an effect but we are not sure of its direction, we put a *±* sign next to it.

Figure 19.1 shows a simple example. It shows our question: the effect of *x* on *y*. It also shows that we think that, besides *<sup>x</sup>*, variable *<sup>z</sup>* affects *<sup>y</sup>*, too. This is a general illustration so we put "+*/−*" next to the *<sup>z</sup>* to *<sup>y</sup>* arrow; in a particular application it would be <sup>+</sup>, *−*, or *±*, depending on what we assume about the sign of the effect. On this map there is no connection between *x* and *z*: we assume that they do not affect each other. There are no other variables on this map. That may reflect our assumption that no other variables affect *x* or *y*. That's unlikely to be true in real life. More plausibly, it may reflect our assumption that all those other variables don't matter for our analysis, whose goal is to uncover the effect of *x* on *y*. Whether that's a good assumption depends on the situation and the kind of data we have. This is going to be a lot clearer later when we apply this map to various examples.

![](_page_13_Diagram_5.jpeg)

**Figure 19.1** A simple causal map

**Note:** Question: effect of *<sup>x</sup>* on *<sup>y</sup>*. Assumption: *<sup>z</sup>* affects *<sup>y</sup>* but unrelated to *<sup>x</sup>*. Sign of the *<sup>z</sup>−<sup>y</sup>* effect is either positive or negative.

Consider our example of online advertising and whether it makes viewers of an ad more likely to purchase the product of the company. Subjects are potential viewers of the online ad. Here *x* is whether subjects see the ad, and *y* is whether they make a purchase. The effect of *x* on *y* is the average treatment effect on the purchase probability across the subjects: whether, and by how much, seeing the ad makes people more likely to purchase the product. *z* is some other factor that makes subjects more or less likely to purchase the product, independently of whether they see the ad. Examples include taste differences, income, peer pressure. There is no connection between *x* and *z* on this graph, reflecting our assumption that who sees the ad is not related to that other factor. This may or may not be true. In fact, as we'll see soon, that latter assumption is crucial for whether and how we can uncover the effect we are after.

**Mechanism variables**, also called **mediator variables**, can also be included in causal maps. Figure 19.2 expands the previous simple causal map (Figure 19.1). It includes one mechanism variable for each of the effects: *mxy* through which *x* affects *y*, and *mzy* through which *z* affects *y*. For simplicity, we haven't added signs to the assumed causal relationships on the graph between *z* and *mzy* or between *mzy* and *y*.

![](_page_14_Diagram_2.jpeg)

**Figure 19.2** A simple causal map with mechanism variables

**Note:** Question: effect of *x* on *y*. Assumption: *z* affects *y* but is unrelated to *x*. Assumed mechanisms: *x* affects *y* through *mxy*; *z* affects *y* through *mzy*.

Continuing with our example of online advertising, an example for *mxy* is whether people click on the link in the online ad that leads them to the website where they can make the purchase. We put question marks both next to the effect of seeing the ad on clicking on the sales website as well as next to the effect of clicking on the sales website on making the actual purchase. These question marks say that we want to uncover the effects through this mechanism. *mzy* is the mechanism by which the other factor affects the purchase decision: e.g., having friends who already purchased the product (*z*) can influence people's decisions if they discuss the product (*mzy*).

What we call causal maps, are related to various kinds of graphs used in data analysis. A causal map is a **directed acyclic graph**, abbreviated as **DAG**. Besides representing data analysts' assumptions about the causal relationships between the variables they care about, DAGs are also used to illustrate other steps of causal analysis. Another, somewhat older, related graph is the **path diagram**. Besides summarizing data analysts' assumptions before the analysis, path diagrams are used to present the results of the analysis. In this textbook we use these graphs for a single purpose: visualizing our assumptions about the causal relations between the variables that we think are important for our analysis.

# **19.10 Comparing Different Observations to Uncover Average Effects**

The previous sections of this chapter discussed how we can define cause and effect and how we can visualize causal relations. These frameworks and tools are helpful to think more precisely about the effect we want to measure. In the remainder of this chapter we turn to the next question: now that we understand what we want to uncover, how can we uncover it? More specifically, how can we use the information in actual data to uncover the average treatment effect? In the remainder of this chapter we discuss concepts and tools that help guide our thinking about what we want to do. We'll turn to actual methods of data analysis in the subsequent chapters.

While effects are defined as differences between potential outcomes for the same subjects, that's impossible to measure because only one of the potential outcomes is observable for each subject. In reality, the only way we can uncover the effect of an intervention is by comparing observations in the data: the outcomes of all or some treated observations versus the outcomes of all or some untreated observations. More generally, to allow for quantitative causal variables, we compare observations that are different in the causal variable.

The effect that we can hope to uncover is the average effect of an intervention (ATE) because, as we have shown in Section 19.5, the average of the individual effects is equal to the difference of two average potential outcomes: *ATE* = *E*[*tei*] = *E*[*y* 1 *<sup>i</sup> − <sup>y</sup> i* ] = *E*[*y i* ] *− <sup>E</sup>*[*<sup>y</sup>* 0 *i* ]. This fact does not help in itself as we still have averages of potential outcomes, not observable outcomes. But it points to the next step.

The potential treated outcome (*y i* ) is observable for subjects that end up being treated. The potential untreated outcome (*y i* ) is observable for subjects that end up not being treated. Thus, the question is whether we can uncover those average potential outcomes from the average observable outcome among treated subjects and the average observable outcome among non-treated subjects.

This question is actually two questions. The first one is whether the average of the observed outcomes for treated subjects is a good approximation to the average of the potential treated outcomes across all subjects. The second question is whether the average of the observed outcomes for untreated subjects is a good approximation to the average of the potential untreated outcomes across all subjects. Let's denote the average observable outcome among the treated subjects as *<sup>E</sup>*[*yi| i is treated* ] and the average observable outcome among the non-treated subjects as *<sup>E</sup>*[*yi| i is not treated* ]. As formulae the two questions are

$$E[y_i | i \text{ is treated}] \stackrel{?}{\approx} E[y_i^1] \quad (19.4)$$

$$E[y_i | i \text{ is treated}] \stackrel{?}{\approx} E[y_i^1] \quad (19.4)$$

$$E[y_i | i \text{ is not treated}] \stackrel{?}{\approx} E[y_i^0] \quad (19.5)$$

$$E[y_i | i \text{ is not treated}] \stackrel{?}{\approx} E[y_i^0] \quad (19.5)$$

If the approximations are good, the difference of average observed outcomes among treated versus untreated subjects is a good approximation to the average treatment effect (ATE).

Of course, as neither the potential treated outcomes nor the potential untreated outcomes are observable for all subjects, we can't directly assess whether these conditions are satisfied. Instead, we'll have to rely on indirect evidence. If both equalities hold, with a good enough approximation, we're there. If not, the next question is whether all is lost or if we can do something else. The following sections in this chapter will discuss these questions.

Before turning to those questions, one more remark. So far we have assumed, implicitly, that each subject is observed only once. That's true in the simplest data structure, **cross-sectional (xsec) data**, in which each observation is a different subject. Here all we can do is compare treated subjects to untreated subjects. That approach is called **between-subject comparison**. An example is data on many people, some of whom were shown an online ad the others weren't, and we have information on whether each person purchased the product.

But sometimes we have data with multiple observations on each subject (**longitudinal data**, or cross-section time series **panel data**, or simply xt data; see Chapter 1, Section 1.2). Often, in such data, many subjects are observed both when they are treated and when they are not treated. Such data may allow for a **within-subject comparison**: outcomes may be compared for the same subjects when they are treated versus untreated. In the online ad example, subjects may be observed before anyone was presented with the ad (time zero), and also after the treated subjects were presented with the ad (time one). Here we could compare purchases of treated and untreated subjects at time one: that would be a between-subject comparison. But we could also compare purchases of subjects that ended up being treated at time one to their own untreated purchases at time zero: that would be a withinsubject comparison. (In fact, we can combine these two comparisons, as we'll discuss in Chapter 22.)

While a within-person comparison is closer to comparing potential outcomes for the same person, it's not the same, because we don't actually observe **counterfactual** outcomes. Take, for example, subjects who ended up being treated at some point in time. Their observable outcomes before they were treated is their untreated outcome, but it is their untreated outcome before they were treated which may be different from their (counterfactual) potential untreated outcome after they had been treated. Many things may change that make before-treatment outcomes different from after-treatment potential untreated outcomes. Trends, seasonality, or unexpected events affecting the entire market may make purchase probabilities change between the two time periods in our example, which we may then confuse with the effect of the online ad.

It turns out that panel data that allows for within-subject comparisons is often better suited to causal analysis, and we'll discuss how to use it in Chapters 22 through 24. But the fundamental problem of uncovering average effects remains the same in such data: for each subject, we can observe only one of the potential outcomes. Thus, in the remainder of this chapter, we'll keep focusing on between-subject comparisons, for simplicity.

# **19.11 Random Assignment**

In the previous section we have seen that we can uncover the average treatment effect by comparing treated and untreated subjects if two conditions are satisfied: the average outcome among treated subjects is close enough to what the average potential treated outcome would be among all subjects, and the average outcome among untreated subjects is close enough to what the average potential untreated outcome would be among all subjects.

The condition that ensures that those two conditions are satisfied is called **random assignment**. The random assignment condition means that assignment is independent of **potential outcomes:** whichever subject ends up being treated or untreated is independent of their potential outcomes. In other words, random assignment makes the causal variable *x* differ across subjects for a reason that has nothing to do with what their potential outcomes would be.

The name for this condition is a little unfortunate. Random assignment here means independence of potential outcomes. It's not about how assignment was actually carried out. In particular, it doesn't necessarily mean that assignment was determined by some randomization device, such as flipping a coin, rolling a dice, or choosing a random number generated by a computer. Following practice in business, economics, and social sciences, we'll use the term random assignment in the sense of independence throughout the textbook.

Consider our example of online advertising. Assignment is random if whether a person is presented with the ad is independent of what they would do if they were presented with the ad (their potential treated outcome) and what they would do if they weren't (their potential untreated outcome). If that is true, those who saw the ad would have had a very similar likelihood to buy the product had they not seen the ad to those who didn't see the ad. And, similarly, those who didn't see the ad would have had a very similar likelihood to buy the product had they seen the ad to those who saw the ad.

If assignment is random, the difference between average observed outcomes of treated versus untreated subjects is a good estimate not only of ATE but also of ATET. That's because, in this case, ATE and ATET are equal. Random assignment makes sure that those who end up being treated are no different in terms of their potential outcomes than the entire population. Thus, the average of the individual treatment effects among subjects that ended up being treated (ATET) is equal to the average of individual treatment effects among all subjects (ATE).

So random assignment ensures that we can uncover ATE and ATET. But random assignment is a theoretical condition. It's about the independence of two things, one of which is unobserved: being treated versus untreated is observed, but potential outcomes are unobserved. There is no direct way to assess whether random assignment holds in any particular situation. How can we tell in real data whether it holds? And is there anything we can do when assignment isn't random? The next sections will address these questions.

### **Review Box 19.7 The random assignment condition**

- *•* Random assignment of the causal variable means that the causal variable is independent of potential outcomes.
- *•* With random assignment,
  - *◦* treated and untreated subjects are similar in their average potential outcomes;
  - *◦* ATE and ATET are the same;
  - *◦* the difference in average *<sup>y</sup>* between treated and untreated subjects is a good estimate of ATE (and ATET).

# **19.12 Sources of Variation in the Causal Variable**

A good starting point for actual analysis is to understand what may be behind the variation in the causal variable, *x*, in the data. As we discussed in Chapter 4, Section 4.8, the **sources of variation** in a variable are the reasons why different observations have different values. As we shall see, the sources of variation in the causal variable determine whether we can assume random assignment and what we can do when we can't assume random assignment.

Assessing the sources of variation in *x* is a thinking process. But it's not purely abstract thinking: it's about what could make the value of *x* different for the different observations in the data. Understanding the sources of variation in the causal variable requires knowing our data: how the data was born, what the observations are, what the causal variable measures. It also requires **domain knowledge**: an understanding of the situation, including the potential mechanisms that can affect the causal variable and the outcome variable.

The most important question about the sources of variation in *x* is whether and how they are related to *y*. A particular source of variation that is also related to *y* is an **endogenous source of variation** in the causal variable. A source of variation that affects *x* but is independent of *y* is an **exogenous source of variation** in the causal variable.

Visualizing all potential sources of variation in *x* on a **causal map** helps understand these concepts. Figure 19.3 shows a simple example. The question is the causal effect of *x* on *y*. *x* has two sources of variation, *z*<sup>1</sup> and *z*2. The fact that *z*<sup>1</sup> and *z*<sup>2</sup> are sources of variation in *x* is visualized as arrows from them towards *x*. *z*<sup>1</sup> is an exogenous source: it affects *x*, but it's unrelated to *y*. *z*<sup>2</sup> is an endogenous source: it affects both *x* and *y*.

In our example of the effect of prices on sales, an exogenous source of variation in price is an autonomous decision by the company's managers (*z*1). An endogenous source of variation may be the strength of competition on the market (*z*2). Stronger competition would reduce sales (effect on *y*), and it would push the company to charge a lower price (effect on *x*).

**Random assignment** and exogeneity in the source of variation are close concepts. When assignment is random, there are only exogenous sources of variation in *x*. When assignment of *x* is not random, there are endogenous sources of variation, but there may be exogenous sources of variation, too.

Focusing on sources of variation in *x*, and whether each source is exogenous versus endogenous, is a useful starting point in causal analysis. Here we start thinking about what can make *x* vary in the data we have, and then we assess whether each source is related to *y*. However, we could also do this the

![](_page_18_Diagram_2.jpeg)

**Figure 19.3** An exogenous and an endogenous source of variation in *x*

**Note:** Question: effect of *x* on *y*. Assumptions: *z*<sup>1</sup> is an exogenous source of variation in *x*; *z*<sup>2</sup> is an endogenous source of variation in *x*.

other way around: start thinking about what can make *y* vary in the data, and then assess whether each source is related to *x*. In principle, the two approaches are equally fine to find endogenous sources of variation in *x*. Indeed, the second approach seems more intuitive from the point of view of ceteris paribus comparisons (Section 19.8).

Nevertheless, we advise following the first approach and focusing on sources of variation in *x* for two reasons. First, it tends to be easier in practice: in most cases, *y* is related to a myriad of things, and listing all of those can be a hopeless enterprise. But we don't need all of those items: only the ones that are also related to *x*. And, usually, there are fewer things that affect *x* than *y*. Second, this approach makes us think about exogenous as well as endogenous sources of variation in *x*. And exogenous sources are important, too. In fact, as we'll see, exogenous variation in *x* is necessary to uncover the effect even in the presence of endogenous sources.

We can summarize this approach the following way. For the question of the effect of *x* on *y*, we need to assess all things that may make *x* vary across observations, and then divide them into good ones (exogenous) and bad ones (endogenous). To uncover the effect we'll need to keep the good ones and get rid of the bad ones. The next section gives a bird's eye view of the possible options to do that.

### **Review Box 19.8 Exogenous and endogenous sources of variation in the causal variable**

- *•* Exogenous sources of variation in *<sup>x</sup>* affect *<sup>x</sup>* but are not related to *<sup>y</sup>*.
- *•* Endogenous sources of variation in *<sup>x</sup>* affect *<sup>x</sup>* and are also related to *<sup>y</sup>*.
- *•* To estimate the effect of *<sup>x</sup>* on *<sup>y</sup>*, we need exogenous variation in *<sup>x</sup>* only.

### **19.A2 CASE STUDY – Food and Health**

### *Sources of variation in food and causal map*

We use observational data to uncover the effect of the amount of fruit and vegetables people consume on their blood pressure. Our *x* variable is how much fruit and vegetables people consume on average, in grams. Our *y* variable is their blood pressure. Our question is the average effect of consuming more fruit and vegetables on blood pressure. Due to the observational nature of the data, we have several sources of variation in *x* that we need to consider.

To summarize our assumptions about the most important causal relations in the situation, we prepared a causal map, shown here as Figure 19.4.

![](_page_19_Diagram_3.jpeg)

**Figure 19.4** Causal map for the effect of consuming fruit and vegetables on blood pressure **Note:** Question: effect of consuming fruit and vegetables on blood pressure.

The map shows the effect of interest: how consumption of fruit and vegetables affects blood pressure. We have drawn a **direct effect**, and also an effect through the mechanism of unhealthy food. The first effect represents the potential of nutritional benefits, including micro-nutrients, fiber, and so on, contained in fruit and vegetables, all of which may prevent high blood pressure. The second effect describes the possibility that, by eating more fruit and vegetables, people may eat less unhealthy food. Unhealthy food may lead to higher blood pressure. Thus, even if eating more fruit and vegetables didn't improve blood pressure directly, it may benefit blood pressure indirectly, by making people eat less unhealthy food. Either way, the effect is good. That's why we put question marks next to both the direct and **indirect effects:** we want to include both.

We put four sources of variation in eating more fruit and vegetables. Of the four, we assume that one is exogenous: taste. Here we assume that some people like fruit and vegetables more than others, and that has nothing to do with whatever else may affect their blood pressure. The other three are endogenous sources of variation. Socio-economic status describes people's income, wealth, education, and other things that matter for succeeding in society. We assume that it affects eating fruit and vegetables directly, in a positive sense, because they tend to be more expensive than most other food, hence people with higher income can afford to eat more of them. Socio-economic status is an endogenous source of variation because it is related to blood pressure through other channels such as engaging in more healthy behaviors.

The second source of endogenous variation on this map is health consciousness. We assume that people who are more health conscious tend to eat more fruit and vegetables. But they tend to lead a healthy lifestyle besides what they eat, too. For example, they are more likely to exercise regularly, less likely to smoke, and so on. And, through those other elements of healthy lifestyle, health consciousness affects blood pressure besides its effect through eating more fruit and vegetables. On our map, socio-economic status affects health consciousness, as more educated and more affluent people tend to lead healthier lives. It is through this effect that socio-economic status affects blood pressure besides its effect through fruit and vegetables.

The third endogenous source is the doctor's advice. It is actually a mechanism of **reverse causality**, by which blood pressure affects eating fruit and vegetables. The assumption here is that people with high blood pressure tend to get advice from their doctors to eat more fruit and vegetables, and some of them take that advice and do so.

Note one more of our assumptions on this map: health consciousness makes people eat less unhealthy food, which may affect blood pressure. Thus, eating less unhealthy food is a mechanism through which eating more fruit and vegetables may affect blood pressure, but it's also affected by health consciousness, which is an endogenous source of variation in eating fruit and vegetables.

# **19.13 Experimenting versus Conditioning**

The two main approaches that data analysts may follow to uncover the average effect of an intervention are experiments and conditioning. The first approach uses **experimental data**, which has controlled variation in the causal variable *x*. Ideally, that makes all variation in *x* exogenous. The second approach uses **observational data**. In typical observational data, *x* has multiple sources of variation, some of which are likely endogenous. With observational data, most often, data analysts try to condition on the endogenous sources of variation in *x*, so that they compare observations that are different in *x* only because of exogenous sources. In this section we give a short summary of these approaches. In the following sections we'll discuss more details of both approaches.

The first, and more promising, approach, at least in principle, is carrying out a **controlled experiment**. The controlled experiment is the classic scientific method to uncover an average effect because it can achieve random assignment of the causal variable *x*. Its basic idea is to make *x* differ across observations solely because an experimenter made them different. For binary *x*, that means that the experimenter assigns treatment: they decide on which subject gets into the treated group and which subject gets into the non-treated group. Figure 19.5 shows a simple causal map with experimentally controlled variation in *x*.

![](_page_20_Diagram_8.jpeg)

**Figure 19.5** Controlled experimental variation in *x*

**Note:** Question: effect of *x* on *y*. Experimental control is the only source of variation in *x*. Other variables, summarized by *z*, may affect *y* but are unrelated to *x*.

If assignment is done well and some other conditions are satisfied, controlled experiments achieve **random assignment**. The next chapter (Chapter 20) will discuss how to carry out controlled experiments in practice. Among other topics, it will discuss how to assign treatment, how to ensure other important conditions are met, and what we can do when they aren't.

Note that random assignment, as we defined in Section 19.11, is about independence of **potential outcomes**. It's not necessarily about assigning treatment by some randomization device, such us rolling dice or generating random numbers by a computer. Controlled variation can achieve such an independence in various ways. Using some randomization device may be one of those ways, although it is the most commonly used way in business and policy experiments.

Unfortunately, controlled experiments are often impossible to carry out, for practical or ethical reasons. Even when they are possible, their results may be difficult to generalize to situations we truly care about. Sometimes, in order to control for everything, analysts may have to create experimental situations that are far from the real-life situations that they care about. We'll return to this issue later in this chapter when we discuss internal validity and external validity.

When controlled experiments are impossible, impractical, or would produce uninformative results, data analysts have to resort to using observational data.

In fortunate circumstances, data analysts may assume that variation in *x* in observational data is exogenous, just as if it came from a controlled experiment. Such circumstances constitute a **natural experiment**. In contrast to controlled experiments, natural experiments do not have experimenters who assign treatment in a controlled way. Instead, data analysts assume that assignment in a natural experiment took place as if it were a well-designed controlled experiment.

As an example for a natural experiment, think of the effect of land transportation costs on sales in distant markets (*y*) by companies. Suppose that an earthquake just destroyed some railways and highways but not others. Some companies had their products shipped on affected railways or highways and, as a result, had to re-configure their shipping routes and experienced an increase in their costs. At the same time, other companies had their products shipped using unaffected routes and didn't have a cost change. We can think of this as if nature assigned treatment: some companies' shipment costs are affected by the earthquake (treated companies) while other companies' shipment costs are not (untreated companies). This is a natural experiment if it is the case that whichever company was hit (treated) is independent of what their sales would have been in distant markets without the earthquake (their *y* ), and symmetrically, if untreated companies would have had similar sales in distant markets to treated ones if they, too, were affected by the earthquake (their *y* 1 ). That amounts to assuming random assignment. If the assumption is true, we can uncover the effect of shipment costs on sales in distant markets using data on these companies. (That is, of course, if the earthquake affected shipping costs but nothing else. Otherwise, many other things would change, and we wouldn't be able to attribute any sales differences to changes in shipping costs only.)

Most often, though, we should not assume random assignment of the causal variable when our data is observational. That calls for the second approach: **conditioning on endogenous sources of variation** in the causal variable. Conditioning, as we discussed it in Chapter 4, Section 4.2" is the way data analysts compare values of one variable across observations, while considering values of another variable. Here conditioning means further conditioning on the values of variable *z* when comparing the values of *y* by values of *x*. In the context of causal analysis, we'll use the term conditioning as a shorthand for this kind of further conditioning.

The idea is letting exogenous sources vary while, at the same time, not letting endogenous sources vary. That means comparing observations that are different in terms of exogenous sources of variation in *x*, while having similar values for the variables that are endogenous sources of variation. In essence, such conditioning aims at isolating exogenous sources of variation in *x*: comparing observations that are different in *x* only for exogenous reasons. In the next few sections of this chapter we discuss the most important principles of conditioning on endogenous sources of variation in *x*; we will start discussing how to do that in practice in Chapter 21.

### **Review Box 19.9 Experimenting versus conditioning**

- *•* In controlled experiments, data analysts assign treatment and make sure it is random.
- *•* In natural experiments, data analysts don't control assignment; instead they use observational data but assume that assignment is as if it were random.
- *•* In observational data, data analysts aim to isolate exogenous variation in the causal variable. Most often, they try to do that by conditioning on endogenous sources of variation.

# **19.14 Confounders in Observational Data**

In the previous section we saw that, typically, data analysts need to condition on other variables if they want to uncover the average effect of an intervention using observational data. Those other variables are endogenous sources of variation in the causal variable (*x*): they affect *x* and are related to *y* at the same time. In this section we discuss such variables in more detail.

First, some more language. Variables that are endogenous sources of variation in a causal variable are also called **confounder variables**, or simply confounders. The name comes from the fact that their presence confounds the association between *x* and *y* on top of what's due to the effect of *x* on *y*. Thus, for example, *z*<sup>2</sup> in Figure 19.3 is a confounder. It makes *x* and *y* related on top of the direct effect of *x* on *y*. One way to see this is assuming that *x* has no effect on *y*. Thus, there is no effect from *x* to *y* that would make them correlated. But *z*<sup>2</sup> makes them correlated, because it affects both. Observations with different values of *z*<sup>2</sup> may have different values of both *x* and *y*, and, as a result, when *x* is different *y* tends to be different, too.

When analyzing interventions in business, economics, and policy, most confounder variables involve some kind of **selection**. Of the various kinds of selection, **self-selection** is the most common. Selfselection describes the situation when subjects themselves decide on whether they are treated or not (with binary *x*), or what level of the causal variable they get (with quantitative *x*), and that decision is related to the outcome *y* as well, perhaps through other mechanisms. Other kinds of selection are the results of decisions of other people that would affect both *x* and *y*.

For example, we may want to uncover the effect of online advertising of running shoes (*x*) on sales of running shoes (*y*). The ad was placed on websites that are related to running. We use observational data on people, some of whom saw the ad on running-related sites, while others didn't see the ad. We have self-selection here into seeing the ad (*x*), because people who are more into running are more likely to spend time on sites that advertise running shoes than other people. But people who are more into running would be more likely to buy running shoes, regardless of the ad. Thus, people self-select into seeing the ad, which means that their own decisions lead to whether they see the ad or not, and these decisions are related to their propensity to buy the product. This would be an endogenous source of variation in the treatment variable (*x*).

More generally, we can distinguish three types of confounder variables. We visualize each type on a causal map (Figure 19.6), and we use the same example to help understand them. The first, and most frequent type is the **common cause confounder**. Here a confounder variable affects both *x* and *y*. The second type is a **mechanism of reverse causality**. Reverse causality means *y* affecting *x* instead of *x* affecting *y*. Here the confounder is a mechanism of reverse causality if *y* affects the confounder variable that, in turn, affects *x*. The third type of confounder is an **unwanted mechanism**

**confounder**: a mechanism through which *x* affects *y*, but one that we want to exclude. This third type is not actually a source of variation in *x*, but we want to condition on it nevertheless. Figure 19.6 shows simple causal maps for each of the three types of confounders.

![](_page_23_Diagram_3.jpeg)

**Figure 19.6** Three types of confounders

**Note:** Question: effect of *x* on *y*. Simple examples of confounder variables.

Consider our example of the effect of fracking on house prices in the neighborhood. Confounders in this example are variables that affect which neighborhood is subject to fracking and are also related to house prices for other reasons. **Common cause confounders** may be income and wealth of the residents in the neighborhood: more affluent residents may have more political power to avoid fracking in their backyard (effect on *x*), and they would live in more expensive houses (effect on *y*). A **reverse causality mechanism** would be hard to find in this example: it would mean that house prices themselves, not the affluence of residents or the location of the neighborhood, would affect whether fracking takes place. For an **unwanted mechanism confounder**, consider a more specific example with data on house prices that come from actual house sales. That's not a random sample of all houses, and fracking in the neighborhood may affect what kinds of houses are sold and thus the composition of that sample. That may result in a difference in measured house prices through this mechanism. But that's not a mechanism that we want to include: we are interested in the effect on house prices in the entire neighborhood, not on house prices in a non-random sample whose composition may be affected by fracking. This last confounder is due to self-selection, illustrating the fact that confounder variables are often due to selection.

### **Review Box 19.10 Confounders: endogenous sources of variation to condition on**

When trying to uncover the effect of *x* on *y* using observational data:

- *•* confounders are variables that are endogenous sources of variation in *<sup>x</sup>*;
- *•* confounders make *<sup>x</sup>* and *<sup>y</sup>* related even if *<sup>x</sup>* has no effect on *<sup>y</sup>*.

We can distinguish three types of confounders:

- 1. Common cause. The confounder affects both *x* and *y*.
- 2. Mechanism of reverse causality. *y* affects the confounder, and the confounder affects *x*.
- 3. Unwanted mechanism. *x* affects the confounder, and the confounder affects *y*. It's a mechanism through which *x* affects *y*; however, it's something we don't want to include.

# **19.15 From Latent Variables to Measured Variables**

Without a controlled experiment, or a natural experiment, data analysts need to condition on all endogenous sources of variation in *x*. With between-person comparisons, that conditioning requires measuring all confounders: all variables that are endogenous sources of variation. Naturally, to do so, those confounders need to be measured in the data. So far, we didn't discuss this issue.

To start with, it is best to think about endogenous sources of variation as**latent variables**: variables that exist in our thinking but not necessarily in the data (see Chapter 4, Section 4.7). Doing so allows us to think about what may affect *x* and *y* in the situation that is represented by our data, without constraining our thinking to what's actually in our data. The result of that thinking may be a causal map that represents our assumptions about causal relationships between latent variables that are the endogenous, and exogenous, sources of variation in *x*. However, in order to move towards actual analysis, we need to relate those latent variables to observed variables in the actual data.

The most important feature of most real-life datasets is that they rarely contain the actual variables that correspond to all of those latent variables. As a result, we often have to omit some potentially important confounders from the ones we condition on when estimating the effect we are after. The result is an **omitted variable bias** in our estimated effect: there are some confounder variables that we don't condition on, and this makes the association of *x* and *y* in our data different from the actual effect of *x* on *y*. We'll discuss omitted variable bias in more detail in Chapter 21, Section 21.3.

If all that wasn't enough, we tend to have one more problem. Even when latent variables have corresponding observed variables in the data, those observed variables tend to be incomplete and imperfect measures. The number of firms present in a market is a good but imperfect measure of the strength of the competition; how frequently people report to have exercised last week is a good but imperfect measure of how much they exercise in general. Conditioning on an imperfect measure captures some, but not all, differences in the underlying latent variable. Observations with the same imperfect measure (same number of firms on a market, same reported frequency of exercising last week) may still be different in the latent variable (strength of competition on a market, how much they exercise in general). Thus, conditioning on imperfect measures of latent confounders likely leads to a biased estimate of the effect we are after.

If typical datasets don't have variables for all confounders, and if the variables they have are imperfect measures, does it make sense to condition on those measured variables at all?

The answer is yes, most of the time. Conditioning on a few imperfect observed confounders in observational data can be informative, even if it doesn't let us uncover the effect we are after. We'll discuss why and what we can learn from it in more detail in Chapter 21.

### **Review Box 19.11 From latent variables to measured variables**

- *•* Confounders that we want to condition on are most often latent variables.
- *•* Real data rarely includes variables that measure all of the confounders.
- *•* Moreover, the variables in real data are often imperfect measures of the latent variables that we want to consider.
- *•* Failing to condition on some of the confounders, or conditioning on imperfect measures of them, leads to a biased estimate of the effect.

# **19.16 Bad Conditioners: Variables Not to Condition On**

Without experimental control or a natural experiment, we should condition on all potential confounder variables to uncover the effect of *x* on *y*. But we can never be sure that we have considered all potential confounders. It is always possible that we missed some from our list or causal map. That may happen even if we would have corresponding variables in the data. So, when we have actual data at hand, does this mean that, to be on the safe side, we should condition on all available variables in our data?

The answer is no. There are variables that we should not condition on when trying to estimate the effect of *x* on *y*. We'll call these **bad conditioning variables**, or **bad conditioners** for short; another name used by data analysts is **bad control variables**. We distinguish three types of such variables.

First, we should not condition on a variable that is an **exogenous source of variation** in the causal variable *x*. Second, we should not condition on a variable that is part of the **mechanism** by which *x* affects *y* – that is of course if we want to include that mechanism in the effect we want to uncover (in contrast with an unwanted mechanism confounder, see Section 19.14). Third, we should not condition on a variable that is a **common effect**, or **common consequence**, of both *x* and *y*; such a variable is called a **collider variable**. Of the three, the first two are quite straightforward, at least in principle, while the third one is more difficult.

Figure 19.7 shows the causal graphs for each of the three types of bad conditioning variables.

![](_page_25_Diagram_8.jpeg)

**Figure 19.7** The three types of bad conditioning variables

Consider our online advertising example to illustrate bad conditioning variables. Suppose that the product in question is running shoes, and the ad is placed on a runners' magazine website. Suppose, moreover, that we have data on people who are regular visitors to that website (e.g., because they are subscribers), when they visited, and whether they purchased running shoes through the website that is used by the company for its sales. Here, whether a person actually sees and notices the advertising they are presented with is a mechanism variable. Thus, even if we had a variable in our data measuring who noticed the ad and who didn't, we should not condition on it when trying to uncover the effect of the ad on the purchase probability. In the same example, we may decide to show the ad on the running magazine website on some days but not on other days. If we can do this correctly, we can make sure that this variation is exogenous: people who tend to visit the website on days when the ad is shown wouldn't be more or less likely to purchase running shoes (they have the same potential outcomes, on average). Thus, the day when the ad was shown is a source of exogenous variation in *x*, and we shouldn't condition on it. It's hard to think of a common consequence in this example, but we'll discuss one with the fracking example in the next paragraph, and we'll see it come back in our case study.

Finally, let's note that, sometimes, the same variable may be both a confounder and a bad conditioning variable. Consider our fracking and house prices example, and suppose that we have data from a survey that measured how satisfied residents were with their municipal government. That variable may reflect how much the municipal government represents the preferences of this particular neighborhood. That may be be a **common cause confounder**, as it may affect whether the municipality allows for fracking in the neighborhood (effect on *x*) as well as other municipal decisions that may affect house prices in the neighborhood (effect on *y*). But it may also reflect people's subjective views on top of how the municipality represents them. And that may be a common effect and thus a **bad conditioning variable**, because residents of the neighborhood may have a less positive view of their municipality if it allows fracking (effect of *x*), and they may also have a less positive view of their municipal government if they see their house prices deteriorate for other reasons that they don't fully understand (effect of *y*).

Data analysts don't have a single best solution when a variable in the data is both a confounder and a bad conditioning variable. But that's the life of a data analyst: single best solutions don't always exist. Then the only available option is trying both solutions: trying to uncover the effect not conditioning on the variable, and then doing the same conditioning on the variable. With luck, the two will give similar results. If not, the truth may be in-between – provided, of course, that this is the only problem to take care of.

### **Review Box 19.12 Bad conditioning variables**

- *•* Bad conditioning variables (or bad conditioners) are variables that we should not condition on when analyzing the effect of *x* on *y*.
- *•* There are three types of bad conditioning variables:
  - *◦* Exogenous sources of variation in *<sup>x</sup>*.
  - *◦* Variables of a mechanism we are interested in.
  - *◦* Common consequences of *<sup>x</sup>* and *<sup>y</sup>* (collider variables).
- *•* Sometimes the same variable in the data is both a confounder and a bad conditioning variable. The only option then is to try to uncover the effect with and without conditioning on it and see how different the results are.

# **19.A3 CASE STUDY – Food and Health**

### *Variables to condition on*

We have described our assumptions about the sources of variation in eating more fruit and vegetables on the causal map in Figure 19.4. Using that map, we first discuss what it is that we should condition on in our observational data. Except for our causal variable (fruit and vegetables) and our outcome variable (blood pressure), those variables are latent variables that we need to relate to observable variables in our data. So, when considering actual variables in our data, we have to think about whether and how well they may measure the latent variables we have in mind.

The variables to condition on are the endogenous sources of variation in eating fruit and vegetables. In other words, these are confounder variables. In Section 19.A2 we identified three of them: doctor's advice, socio-economic status, and health consciousness. The latter two affect blood pressure through various mechanisms.

Doctor's advice on eating more fruit and vegetables, due to high blood pressure, is a mechanism of reverse causality, and thus a confounder. Unfortunately, our data doesn't have that specific variable. Thus, we'll have to keep in mind that it's something that we would like to condition on but we can't.

Taste is an exogenous source of variation, so we shouldn't condition on it (it would be a bad conditioner). We don't have direct measures of taste in the data, and it's actually pretty hard even to imagine how we would measure such a thing. But that's all right, because we wouldn't want to condition on it anyway.

Socio-economic status is a common cause confounder. But socio-economic status is a latent variable. We have several variables in the data that are measures of it: household income per capita and education of the respondent. These are good but incomplete measures of socio-economic status: people with the same reported household income per capita and same education may have different socio-economic status (e.g., more or less wealth, higher or lower education of their spouses who also affect what they eat and how healthy a lifestyle they lead, and so on).

Similarly, health consciousness is a common cause confounder and a latent variable. In fact, its effect on blood pressure is not direct but through healthy lifestyle, which is a summary term for what people do and don't do that affects their health, such as exercising and smoking. We can't condition on health consciousness because it's not in our data, or, in fact, in any data. In principle, that wouldn't be a problem if we could condition on all elements of healthy lifestyle. Our data does contain some of those elements, such as whether people exercise and whether and how much they smoke. These are important elements of healthy lifestyle, but there are many other behaviors, too. Thus, these two variables are incomplete measures of the latent variable of health consciousness that we wanted to condition on.

Finally, let's consider eating less food that is unhealthy. That's part of the mechanism of eating more fruit and vegetables, and it's something that we want to include in the effect we want to measure. Thus, we should not condition on it. At the same time, it's also a mechanism through which health consciousness may affect blood pressure, which is a confounder. This would make us want to condition on unhealthy food. This is one of those cases when a variable is both a confounder and a bad conditioning variable. There is no single best solution here. Instead, we would want to estimate the effect both with and without conditioning on unhealthy food. The additional complication is we don't have an "unhealthy food" variable in the data. Instead, we should seek corresponding measured variables in the data. Our data has a detailed list of what and how much people eat, which we could just group into an unhealthy food group, just like we grouped all fruit and vegetables together. Unfortunately, though, what food items are unhealthy is not straightforward to decide. The effects of food items on health are very difficult to establish (as we saw in this case study), and conventional wisdom keeps changing (is red meat unhealthy? how about chocolate?). For illustration purposes, we have included a single food item, potato chips. You are invited to investigate other items and create a summary measure of unhealthy food as a data exercise.

Let's now look at the association between the amount of fruit and vegetables and blood pressure. Figure 19.8a shows a scatterplot with a regression line; Figure 19.8b shows the same regression line without the scatterplot with a different scale of the *y* axis to zoom in on its slope.

![](_page_28_Figure_2.jpeg)

**Figure 19.8** The amount of fruit and vegetables consumed per day and blood pressure

**Note:** Blood pressure is sum of systolic and diastolic measures. Fruit and vegetables is the amount consumed per day (g) **Source:** food-health dataset, USA, ages 30–59, 2009–2013. N=7358.

> The association is negative: people aged 30–59 who eat more fruit and vegetables tend to have lower blood pressure. The slope of the line represents our estimate of the average effect. It's *−*0.0040 (95% CI is [ *−*0.0020, *−*0.0060]), which means that people who eat 100 more grams of fruit and vegetables have 0.4 lower blood pressure in the data, on average. To understand the magnitude, this means that one standard deviation difference in food and vegetables corresponds to 1 point or 0*.*5% difference in blood pressure. This is a small magnitude. If it were close to the true average treatment effect, it would suggest that people can't lower their blood pressure very much by simply eating more fruit and vegetables. The scatterplot also helps put the magnitude into perspective. This average association is an estimate of an average effect of a quantitative treatment. It's meant to be an average in two ways, both across subjects and across levels of the treatment variable (amount of fruit and vegetables). Among the data exercises you'll be asked to estimate regressions that may accommodate nonlinear associations to see if the second kind of averaging hides important differences by the level of fruit-and-vegetable consumption.

> We know that this is a biased estimate of the true average treatment effect. We know this because we want to uncover the association conditional on the confounders. And we know that we can't do that to the full extent using the data we have. But we can condition at least on the measured variables corresponding to them, however incomplete and imperfect those measures are.

> How to do that well, and how to interpret the results after conditioning on them, is the subject of Chapter 21. We shall return to this case study there, to carry out the analysis as a data exercise. Here we only show some regression results that tell us that some variables indeed seem important: household income and the frequency of exercising are related to how much fruit and vegetables people eat. Figure 19.9a shows the relationship regarding log income (with a slope coefficient of 41.2 (95% CI is 34.9, 47.8)), and Figure 19.9b compares consumption of fruit and vegetables by how many days per week the person exercises (the slope coefficient is 21.2 (95% CI is [ 16.8, 25.5 ])). These figures show that income and the frequency of exercising are important sources of variation in fruit and vegetables consumption; thus they are potential confounders to condition on.

In Figure 19.10a, we also show that the amount consumed of a less healthy food item, potato chips is negatively related to the amount of fruit and vegetables consumed (the slope coefficient is *−*<sup>0</sup>*.*<sup>61</sup> (95% CI is [ *−*<sup>0</sup>*.*878*, −*<sup>0</sup>*.*<sup>35</sup> ])). Recall that unhealthy food consumption may be a mechanism of the causal effect we are after: we want to condition on it only if we are interested in the effect through other mechanisms only.

![](_page_29_Figure_3.jpeg)

**Figure 19.9** Two sources of variation in eating fruit and vegatables

**Note:** Scatterplots and the estimated regression lines.

**Source:** food-health dataset. USA, ages 30–59, 2009–2013. N=7358.

![](_page_29_Figure_7.jpeg)

**Figure 19.10** Consumption of an unhealthy food item: a potential bad conditioning variable

**Note:** Scatterplots and the estimated regression lines.

**Source:** food-health dataset. USA, ages 30–59, 2009–2013. N=7358.

What is the takeaway from this exercise? Our question was the effect of eating more fruit and vegetables on blood pressure. We found a small (yet statistically significant) unconditional difference. However, with the observational data we couldn't answer our question, because we realized that there is a lot of endogenous variation in eating fruit and vegetables, and we can't condition on it all. In other words, we realized that comparing blood pressure across people who eat different amounts of fruit and vegetables can't tell us the effect, because people eating different amounts of fruit and vegetables tend to be different in a lot of other things that may matter for their blood pressure. Unfortunately our data doesn't have all those other things as variables, so what we can do is limited. That is despite this data being among the best and richest data we could have about the eating habits and health of people.

In a sense, the substantive conclusion of this case study is quite dispiriting. Not only couldn't we answer our question, but we also realized that it would be very difficult to answer it with any observational data.

On a more positive note, this case study shows why controlled experiments are important to carry out. Carrying out such experiments would be difficult and costly in this case, and they would have their own issues. Even with those inevitable imperfections, controlled experiments have the potential to provide effect estimates that could advance our knowledge of the effects of eating on health.

In terms of methods, this case study illustrated that thinking systematically about sources of variation in the causal variable is very important, and it's not that easy. The causal map we drew was helpful in guiding that thinking. We also saw that knowing our data is important to understand whether we can measure the variables we want to measure, and how we can measure them.

At a more abstract level, this case study illustrates that it can be difficult to measure certain things (what people usually eat), and it is very rare for real-life data to include measures of the many variables that are endogenous sources of variation in our causal variable (the many behaviors that constitute a healthy lifestyle, and the individual histories of such behaviors). As a result, it is very difficult to learn about cause and effect using observational data.

We haven't yet discussed any particular statistical methods that would allow us to condition on confounders. However, this case study illustrates a situation in which no matter what method we use, we would have no chance to get a good estimate of the effect. That's because the data doesn't have all the things we would like to condition on. And that's even though this data is among the richest kind of data available, with among the best measured variables available. Answering a causal question is difficult here both because doing so using observational data requires a lot of things to measure, and because measuring some things is inherently difficult.

# **19.17 External Validity, Internal Validity**

The last concepts we discuss in this introductory chapter are internal validity and external validity of causal analysis. Causal analysis aims to uncover the effect of an intervention that happened in the past. Usually, we are interested in that effect because it helps predict the effect of a future intervention. Thus, the question is how close that future effect is to the effect of that past intervention as we estimate it using the data that we have. Internal validity and external validity break this question into two parts.

**Internal validity** of the result of a causal analysis describes the extent to which the estimated effect shows the true average treatment effect among the subjects in the data. With appropriate **confidence intervals**, the effect in the data also shows the effect in the **population**, or **general** **pattern**, the data represents. We say that the internal validity of the causal analysis is high if the effect estimate is close to the true average treatment effect among the subjects. The estimated effect of online advertising on the likelihood of purchasing a product has high internal validity if it is close to how subjects in the data would change their purchase behavior due to the ad, on average. A well-designed **controlled experiment** would have high internal validity.

In contrast, internal validity is low if the estimate is far from the true average treatment effect among the subjects in the data. That occurs when we have endogenous variation in *x* that we didn't condition on. The estimated effect of online advertising on the likelihood of purchasing running shoes has low internal validity if the analyzed data is observational, and we simply compare people who visited a runners' magazine website where the ad was shown to people who didn't visit that website and thus couldn't see the ad. That's endogenous variation in *x* because visitors to the website would not only have a higher chance to see the ad, but they would also be more likely to buy running shoes independently of the ad. Low internal validity here means that the difference in the likelihood of purchase between the two groups is far from the average treatment effect of advertising among the people in the data.

We have discussed **external validity** multiple times in this textbook, first in Chapter 5, Section 5.8. External validity is the extent to which we can generalize the results of the analysis of the particular data we have, and the population and general patterns it represents, to the situation we are interested in. With good data and careful analysis, we may uncover the effect of an intervention with high internal validity. But that data includes a particular set of subjects under particular circumstances. Thus, it may be different from the kinds of subjects and the circumstances we are truly interested in. That could result in high external validity, or it could result in low external validity, depending on the details.

External validity of the estimated effect of a well-designed advertising experiment is high if the subjects of the experiment are similar to the people we want to target, and the circumstances of their decisions are similar to the circumstances of the future situation we care about. Its external validity is low otherwise. For example, external validity of the estimated effect of online advertising may be low if the experiment was run with subscribers to a particular website, and we want to know the effect for people who are not subscribers of that website. Or, external validity may be low because the experiment was run outside a holiday season, and we want to know what effect to expect during the holiday season.

Internal validity and external validity add up to answer the question of whether, and to what extent, we can take the results of our analysis to inform us about the effect of a decision to be made in the future. We need both to be high.

In principle, whether internal validity is high or low has nothing to do with whether external validity is high or low. Results of well-designed experiments have high internal validity; they may or may not have high external validity. Results from an observational study may have low internal validity due to confounders that are not accounted for. In principle, such an analysis may have high external validity nevertheless, in the sense that we could expect a similar treated–untreated difference among the subjects and under the circumstances we care about – even though those differences are bad estimates of the effect and thus won't tell us the effect of a future intervention.

In practice, however, there may be a trade-off between internal and external validity. Often, high internal validity can be achieved by designing an experiment that controls for many things, including random assignment. However, by doing so, such an experiment may include a subject pool or a situation that is different from the subjects or the situation we truly care about. In contrast, data that is collected to represent customers, workers, or firms, recording what they do under their usual circumstances, may show patterns of association with higher external validity, but, as it is observational data, causal conclusions drawn from it tend to have lower internal validity.

### **Review Box 19.13 Internal validity and external validity of effect estimates**

- *•* When estimating an effect using a dataset, we need to think about its internal validity and external validity.
- *•* Internal validity of an effect estimate is high if it is close to the true average treatment effect among the subjects in the data.
- *•* External validity of an effect estimate is high if conclusions from the data are close to what would be true in the future decision situation we care about.
- *•* To predict the effect of a future intervention, we need both internal validity and external validity to be high.

# **19.18 Constructive Skepticism**

We close this introductory chapter with some general advice for causal analysis. We think that the best attitude is **constructive skepticism** with respect to the results of causal analysis. Skepticism is in order for the results of controlled experiments: the experimental situation may be different from the situation we care about. Skepticism is in order for the results of natural experiments: the variation in the causal variable may not be exogenous as assumed. And, perhaps most importantly, skepticism is in order for results from observational data, because analyzing such data needs conditioning on all potential confounders, which is rarely feasible.

On the other hand, skepticism should not mean nihilism. Every analysis is imperfect, but each may be useful at the same time. Moreover, it is sometimes possible for an analysis to have both reasonably high internal validity and reasonably high external validity. Well-designed controlled experiments have high internal validity and may be informative about other situations even if their external validity is imperfect. Truly credible natural experiments are rare, but they can have both high internal and external validity. Finally, results from observational data with high external validity for patterns of association may have lower internal validity for causal interpretation, but they may be useful to put bounds on that true effect, such as its maximum magnitude.

An important skill of data analysts is to form a well-grounded assessment of the internal and external validity of an analysis. That requires a combination of statistical knowledge, experience, knowing one's data, and domain knowledge.

Moreover, we rarely try to uncover an effect that is completely unrelated to effects that people have examined before us. If we are lucky, we have access to the results of many studies trying to estimate the same effect, or an effect that is closely related. But reading the literature of past studies requires the same constructive skepticism. Every study is imperfect. Some are closer to ideal than others, but rarely does one single study settle a question for good. In addition, even those that are further away from the ideal may produce informative results. Moreover, different studies may be imperfect in different ways. In general, we should put more confidence in average effect estimates that are similar across many studies of reasonable credibility than in results that are different. Moreover, a single analysis rarely tells the absolute truth. Thus, we should take with a pinch of salt the results of a single analysis that are radically different from the rest.

Yes, uncovering an effect is difficult, and it sometimes seems impossible. So let's close this chapter on a more uplifting note. It's about a success story of learning something important from many imperfect studies. The harmful effects of tobacco smoking on health were established through a series of studies across time and countries. Studies on people were all from observational data, conditioning on many potential confounders. While the results of each study could be questioned on the grounds of selection and other omitted confounders, they were subject to different problems. Yet all produced very similar results in terms of estimated magnitudes of the association, including the fact that more intense and longer smoking was associated with more severe consequences. In addition, similar results were obtained on very different human populations. Moreover, controlled experiments showed harmful effects with cells or animals as subjects. Controlled experiments were never carried out with human subjects. Nevertheless, taken together, the evidence is overwhelming in showing a negative average effect, telling us that smoking is harmful.

# **19.19 Main Takeaways**

To think about, and then estimate, the effect of an intervention, we need to think in terms of potential outcomes.

- *•* Data analysis aims to uncover the average effect of an intervention.
- *•* An exogenous source of variation in *<sup>x</sup>* is good: it helps uncover the average effect; an endogenous source of variation in *x* is bad: it confounds the effect estimate with other effects.
- *•* Random assignment means that *<sup>x</sup>* is independent of potential outcomes; it makes sure that the source of variation in *x* is exogenous.
- *•* Without random assignment, we need to isolate the exogenous sources of variation in *<sup>x</sup>*, usually by conditioning on endogenous sources of variation.

# **PRACTICE QUESTIONS**

- **1.** With an intervention and an outcome variable in mind, define potential outcomes and observed outcome for a subject of the intervention. What's an observed outcome and what's a counterfactual outcome here? Give an example.
- **2.** What's the individual treatment effect? Are treatment effects likely to be heterogeneous in real life? Give an example.
- **3.** What's the average treatment effect and how is it related to the average potential outcomes?
- **4.** What is self-selection? Does it affect whether variation in a causal variable is exogenous or endogenous? Give an example.
- **5.** Why and how can controlled experiments uncover average treatment effects?
- **6.** What are natural experiments? Give an example.
- **7.** You may attempt to uncover the average treatment effect by conditioning on all confounders. Does such an approach tend to work in practice? Why or why not? Give an example.
- **8.** Draw a causal map for the sources of variation in attending a business analytics program. The question is the effect on earnings five years in the future. The data is observational with people from the program and other people.

- **9.** You want to estimate the effect of foreign ownership on the quality of management of manufacturing firms. Your colleague tells you to condition on the skills and experience of senior management. Is that a good idea? Why or why not?
- **10.** A government program aims at making firms innovate more by giving them financial support. Firms can apply to this program and receive support if they are selected by the program officers. You want to know whether, and to what extent, this program makes firms innovate more, on average. You use data on a random cross-sectional sample of firms, with a variable on whether they received support from the program and their innovation activities one year later. What's the intervention, what are the subjects, what could be a meaningful outcome variable, and how do you define individual treatment effects in this example? What's the average treatment effect? Give two examples with different distributions of individual treatment effects but the same average treatment effect.
- **11.** You are interested in whether regular consumption of high-dose vitamin C pills makes people less likely to catch the common cold. What's the intervention, what are the subjects? If the outcome is binary (e.g., whether they caught the common cold last year), what's the individual treatment effect and what values can it take? What values can the average treatment effect take? Give two examples with different distributions of the individual treatment effects but the same average treatment effect.
- **12.** You want to know whether and to what extent increasing the interest rate, the most widely used monetary policy tool of central banks, makes inflation lower in your country. What's the intervention, what are the subjects, what could be a meaningful outcome variable, and how do you define individual treatment effects in this example? What's the average treatment effect?
- **13.** You want to know whether and to what extent restricting traffic of trucks and cars in your neighborhood makes home prices increase or decrease. What's the intervention, what are the subjects, what could be a meaningful outcome variable, and how do you define individual treatment effects in this example? What's the average treatment effect? Give two examples with different distributions of individual treatment effects but the same average treatment effect.
- **14.** Consider the previous question about the effect of restricting traffic on home prices. You have data from a cross-sectional random sample of homes from your city. The data contains home prices as evaluated by their owners and the volume of truck and car traffic. No actual intervention took place (yet): the volume of traffic varies across space for other reasons. You run a regression of prices on traffic and find a statistically significant negative slope coefficient: homes in neighborhoods with more traffic are sold for lower prices. Can you conclude that a restriction of traffic would increase home prices in your neighborhood on average? Why or why not?
- **15.** According to a recent study widely reported in news media, people who go to museums, the theater and the opera live longer. Create a causal map, and discuss whether you think this means that going to museums, the theater, and the opera makes people live longer.

# **DATA EXERCISES**

- **1.** Use the food-health dataset, and estimate a regression of blood pressure on the amount of fruit and vegetables among smokers and non-smokers. Compare the results and explain why it may be different. [\*]
- **2.** Use the food-health dataset and the same sample we used in our case study. Estimate first a non-parametric regression then a piecewise linear spline regression to uncover potential nonlinearities in the association between blood pressure and the amount of fruit and vegetables consumed. Compare your results to those in the case study and interpret them. [\*]
- **3.** Use the food-health dataset and construct a measure of the amount of unhealthy food consumed, using some of the food items in the data. Explain your choices. Investigate the association of unhealthy food consumed with blood pressure and then with the amount of fruit and vegetables. Discuss whether and why you would, or wouldn't, want to condition on your measure of unhealthy food consumption when estimating the effect of fruit and vegetables consumption on blood pressure. [\*]
- **4.** Consider our case study on **Does smoking pose a health risk?**, in Chapter 11. Define the effect of current smoking on staying healthy as we measure it in the case study. Write down the sources of variation in smoking, draw a causal map, and explain what's what on the map. The data contains variables on income, exercising, and education. Can you use these variables to measure some of the confounders you want to condition on? Can you measure them perfectly? Discuss what your findings imply for whether and how much we can estimate the effect of smoking on staying healthy using this data. Are the results here in line with what's found in the literature on the potential effects of smoking? What is your conclusion about the effects? [\*\*].
- **5.** Consider our case study on **Electricity consumption and temperature**, in Chapter 12. Define the effect of temperature on electricity consumption with the data we use in mind. Write down the sources of variation in temperature, draw a causal map, and explain what's what on the map. Do the estimates with or without the month dummies measure the effect of temperature using this data? [\*]

# **REFERENCES AND FURTHER READING**

There are several textbooks on causal data analysis that are more detailed and/or more technical than ours. Of them, we especially recommend Angrist & Pischke (2015), Angrist & Pischke (2018), and

Imbens & Rubin (2015). This chapter used a great deal of background material. The story on fracking and house prices is built on Muehlenbachs et al. (2015). On the difficulty of measuring the causal effect of online ads, see Gordon et al. (2019). The example on transport routes and earthquakes comes from a study on Chile by Volpe Martincus & Blyde (2013). The case study on diet and blood pressure was inspired by Oster (2018), who discussed why news reports based on correlations in observational data may not serve well as health advice. Pollan (2009) offers a longer but very informative discussion about whether and how we can (or can't) uncover the effects of specific foods on health. On a related topic see Gladwell (2019) – a podcast with a story about efforts to understand the causal effect of diet in the 1970s.

On the effects of tobacco smoking, see the classic review paper Cornfield et al. (1959).