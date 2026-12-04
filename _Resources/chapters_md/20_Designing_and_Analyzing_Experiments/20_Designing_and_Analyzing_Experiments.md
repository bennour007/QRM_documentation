# **20 Designing and Analyzing Experiments**

**How to design and implement an experiment, how to estimate an effect from experimental data, and how to evaluate the validity of the estimated effect**

### **Motivation**

Your task is to help the admissions staff at a university design the online advertising for a graduate program. They have several competing ideas about how the online ad should look. How would you design an experiment that could tell which idea would work best? In particular, how many subjects would you need, and how would you assign them into groups, reach the subjects, and measure the outcome? Once you have the data, how would you examine data quality, estimate the effect of showing one version versus another version, and how would you use these results to answer the original question?

You work for a large company that is considering saving costs on office rentals by letting some of its employees work from home. The management is worried about potential negative effects on employee performance and attrition. How would you design an experiment that could inform the management about these effects? What important issues may come up with implementing the experiment, and how would you address those issues? Once the data is collected from the experiment, how would you assess its quality, estimate the effects, and evaluate the internal and external validity of the results?

The ideal condition of random assignment means that treatment assignment is independent of potential outcomes. In principle, random assignment helps data analysts uncover the average effect of an intervention. Controlled experiments have the potential to ensure random assignment. To achieve this, they need to be designed and implemented in appropriate ways. Then, when working with experimental data, data analysts need to look for potential problems with random assignment, address those problems when possible, estimate the effect they are after, and generalize it to the decision situation they care about.

This chapter discusses the most important questions about designing and implementing experiments and analyzing data from experiments to estimate an average effect. The first part of the chapter focuses on design; the second part focuses on analysis. We start by discussing different kinds of controlled experiments, such as field experiments, A/B testing, and survey experiments. We discuss how to carry out random assignment in practice, why and how to check covariate balance, and how to actually estimate the effect and carry out statistical inference using the estimate. We introduce imperfect compliance and its consequences, as well as spillovers and other potential threats to internal validity. Among the more advanced topics, we introduce the local average treatment effect and how to calculate the number of subjects that we would need for our experiment. We conclude the chapter by discussing how we can think about external validity in the context of controlled experiments, and whether and how we can use data to help assess external validity.

The main case study in this chapter is the **Working from home and employee performance** case study, using the working-from-home dataset. This case study illustrates the design, implementation, and analysis of a controlled field experiment, and it also illustrates how to use the results of a controlled experiment in an actual business decision. We also discuss a smaller case study of an A/B test that we ourselves implemented: **Fine tuning social media advertising**.

### **Learning outcomes**

After working through this chapter: you should be able to:

- *•* design the most important features of experiments to analyze the effects of an intervention;
- *•* understand the main issues that may arise with experimental data, such as problems with assignment, imperfect compliance, spillovers, missing data, and so on;
- *•* analyze experimental data to estimate effects;
- *•* assess the internal validity of effect estimates from experimental data by evaluating covariate balance and missing data, and by thinking about other potential problems;
- *•* think about the external validity of effect estimates, including potential problems with the composition of subjects or the circumstances in the controlled experiment.

## **20.1 Randomized Experiments and Potential Outcomes**

As we discussed in Chapter 19, the goal of causal analysis is to uncover the average effect of an intervention. We have seen that, with **random assignment** of the causal variable *x*, the difference in average outcomes *y* between observations with different values of *x* gives a good estimate of the average effect of *x* on *y* (Chapter 19, Section 19.11).

Random assignment means that the causal variable *x* is independent of potential outcomes. In other words, random assignment means that the distribution of potential outcomes are very similar across groups with different *x* values. Viewed from the perspective of the sources of variation in *x*, random assignment means that *x* has exogenous sources of variation only.

The best way to make sure that assignment is random is by carrying out a controlled experiment. In a controlled experiment, the experimenter assigns subjects into two groups, treated and untreated – or, in the case of quantitative and other kinds of multi-valued causal variables, to each value of the causal variable. As assignment is under their control, experimenters can choose a rule that makes sure that assignment is independent of everything that may matter for the outcome. We'll return to how to ensure that in practice in Section 20.4.

The role of experiments has grown in business, economics, and policy analysis recently, from very limited to quite important. Experiments are frequently used to help decisions such as designing websites and online advertisements, choosing a product display or product features, designing incentive systems for employees, or carrying out public health interventions.

At the same time, implementing controlled experiments can be difficult. In this chapter we review some of the most important issues that may arise, together with how to handle those issues. Understanding these issues is important not only for carrying out experiments by ourselves, but also to appreciate the validity of results from experiments carried out by other people. As with all kinds of data, analysts can assess the quality of experimental data only if they have a good understanding of how it was born.

## **20.2 Field Experiments, A/B Testing, Survey Experiments**

Before discussing how to design experiments, we first introduce the kinds of controlled experiments carried out in business, economics, and public policy. Experiments aim to uncover the expected effects of an intervention to inform future interventions. Thus, the closer the situation of the experiment is to the future intervention situation, the better. This is of course the issue of external validity of the experiment, a concept that we have discussed many times in the previous chapters – e.g., in Chapter 19, Section 19.17.

An experiment should be similar to the truly relevant decision situation in many aspects. The intervention itself should be the same, and the examined outcomes should be as close as possible. The subjects of the experiment should be representative of the subjects of the decision situation. And there are usually many other circumstances that should be similar. Sometimes this is expressed as the need to carry out experiments in the "natural environment" of future interventions.

Experiments that aim to be as similar as possible to real-world decision situations are called **field experiments**. Some of the first field experiments in business examined questions related to agriculture and forestry, which may explain the name. In economics and other social sciences, field experiments are often contrasted with **lab experiments** that are carried out in an artificial environment, usually a computer lab. They are different because their goals are different. Typical lab experiments aim to answer general questions such as how people think about risk and uncertainty, or what makes them care about other people. In contrast, typical field experiments aim to answer narrower questions of the expected effects of specific interventions.

**A/B tests**, also known as split tests, are a frequent form of experiment. Most often they are carried out to evaluate different versions of the same product, such as an online presentation of an advertisement or a website. In an A/B test, two or more versions are presented to different groups of potential customers to see which version results in better outcomes (more purchases, more donations, more clicks). The name comes from comparing a "version A" with a "version B." Typical A/B tests are carried out online.

A/B tests are specific kinds of field experiments: they aim to uncover the effects of design choices in their relevant situations. We discuss A/B tests explicitly because they emerged largely independently of other field experiments. A typical A/B test is easier to carry out than most field experiments, and it tends to be inexpensive to scale up, which means that it can yield a large number of observations. Perhaps most importantly, an A/B test tends to be more straightforward to design than other field experiments. For example, many thousands of potential customers can be shown the same product with different features, or many thousands of potential donors can be presented with different versions of the same website that asks for donations for a political campaign. Which subject sees which version can be controlled by allocating versions by the IP address of origin.

Another type of experiment that may yield interesting insight is the **survey experiment**. These are embedded in surveys (a data collection method that asks standardized questions, see Chapter 1, Section 1.6). In a survey experiment, different groups of respondents are presented with different content, and their reactions are recorded. Design differences in products or policies may be examined in surveys, similarly to A/B testing, but here outcomes are what people say they would do.

Survey experiments are carried out within a survey, which is different from the real-world situation of interventions. Thus, they typically lead to results with lower external validity than that of welldesigned field experiments. (This does not count survey experiments whose goal is improving surveys themselves, but those are quite specific examples.) Most importantly, the outcome variables in a typical survey experiment are different from real-world outcomes: they are about what people say they would do, which may be different from what they would actually do in the corresponding real-world situation. In some cases that may be a big issue; for example stated intentions to purchase a product may be very different from actual purchases, or stated intentions to donate to a charity may be very different from actual donations. In other cases it may be a lesser issue: voting intentions stated on a survey may be similar to actual voting.

Typical survey experiments are a lot cheaper to carry out than field experiments, and they tend to yield larger numbers of observations. They are sometimes used as a first check on whether an intervention might have any effect. If there is little difference in the stated intentions of people when presented with the alternatives, their actual decisions are unlikely to be very different, either.

Field experiments, A/B testing, and survey experiments differ in the details of design and implementation. But they share the basic logic of experimental design and many of its potential issues. Moreover, if well implemented, data from them may be analyzed in very similar ways. In the remainder of this chapter we shall discuss the most important aspects of designing experiments, together with how to analyze experimental data to uncover average effects.

### **Review Box 20.1 Types of experiments in business, economics, and public policy**

- *•* Field experiments make the experimental situation as close to the "natural environment" of the interventions as possible.
- *•* A/B tests are specific field experiments. They evaluate design choices of products or online ads or websites, by presenting alternatives online.
- *•* Survey experiments present different content to different respondents and record their answers to survey questions.

## **20.A1 CASE STUDY – Working from Home and Employee Performance**

#### *Question and field experiment*

Employee retention and employee performance are highly important concerns for firms. But firms also care about the costs of employment, such as renting sufficient office space. At the same time, employees more and more often look for flexibility in working hours. One way to keep office costs down is to let some employees work fully or partially from home. That may benefit employees by making work hours flexible and decreasing commuting time. However, letting employees work from home also means less control over their work. That, in turn, may decrease the performance of employees.

This case study aims to uncover the effect of working from home on employee retention and employee performance and uses the working-from-home dataset.

The study analyzes the employees of one company, a large travel agency in China. The experiment took place in its call center in Shanghai that dealt with booking hotels and airfare. The average commuting time for employees was 80 minutes per day. When in the office, the employees tended to work in office cubicles. About half of the subjects were order takers whose job was to answer calls from customers and administer those calls. This group is of particular interest because their performance is relatively easy to measure by counting the number of phone calls they processed.

This is a field experiment. The intervention is making employees work from home four days a week. The subjects are employees of the firm. We consider two outcome variables: whether an employee quit the company within eight months, and how many phone calls they take, which is a measure of performance.

The company wanted to learn about the effect of this intervention because it considered letting some of its employees work from home in the future. If the uncovered effects were negative, showing that working from home led to more attrition and lower performance, the company would weigh these negative consequences against the cost savings it could achieve by renting less office space. In contrast, if the uncovered effects were positive, meaning less attrition and better performance, the company would not have to worry about these consequences when letting people work from home.

## **20.B1 CASE STUDY – Fine Tuning Social Media Advertising**

#### *Question and A/B testing*

Universities use promotion on social media more and more to recruit students, especially in feepaying programs. To grab attention, program managers often place a short advertisement that features the rank of the program. But there are various ways to present the rank of a program, including its ranking worldwide or regionally. The question of this case study is which kind of ranking gets people interested more when included in a social media advertisement.

At the Central European University, we decided to run an A/B test to see whether the worldwide ranking or the regional ranking generates more interest in the social media ad. We summarize the steps of designing and analyzing that experiment and highlight some of the problems that arise when doing so.

First, let's define the setup and the effect. Subjects are users of social media living in one of the countries of the region and satisfying some other criteria (age, undergraduate degree). The intervention is showing version A of the ad (worldwide ranking) versus showing version B (regional ranking); all subjects are presented one of the two versions. In the social media ad lingo, one occasion when a user is shown the ad is called an impression. There are two outcome variables: click and action. Click is whether the subject clicks on the ad and arrives at the landing page of the program. Action is whether the subject left their name and email address at the landing page for follow-up. For each outcome, there are two potential outcomes, one if the subject were to see version A ( *y A i* ), and one if the subject were to see version B ( *y B i* ). The individual treatment effect is the difference *te<sup>i</sup>* = *y A <sup>i</sup> − <sup>y</sup> B i* . As discussed in Chapter 19, Section 19.5, with a binary outcome variable, the individual treatment effect can be *−*1, 0, or 1. Here we have two treatment effects, one for click and one for action, and both of these effects are likely heterogeneous.

While simple in principle, designing and implementing an A/B test can be complicated in practice, requiring many steps and attention to each step. In our case, these included, among other things, designing version A and version B of the ad, designing a landing page, and deciding on the size of the experiment. We'll return to how we selected the size of the experiment, and we'll present its results in the second part of this case study.

## **20.3 The Experimental Setup: Definitions**

Before moving to other issues, let's define the setup of experiments, introducing the necessary terminology. The result of assignment is two or more groups of subjects. With a binary intervention, subjects are assigned either to be treated or not to be treated. The first group is called the **treatment group** or the **treated group**. The second group is called the **non-treatment group**, the **untreated group**, the **control group**, or the **comparison group**. The names control group and comparison group are used often because their average outcomes are to be compared to the average outcomes of the treatment group. Of course, the rationale behind this comparison is that their average outcome is meant to show the average counterfactual outcome of the treatment group: what the average outcome for the treatment group would be if its members weren't in the treatment group.

Some experiments include assignments to more than one intervention. For example, before changing the design of a product, the company may want to see how its customers react to various alternative designs. The different interventions are also called the **arms** of the experiment. Experiments with more than one intervention are called **multi-arm experiments**. A typical multi-arm experiment includes several treated groups and one untreated group, and outcomes in each treated group are compared to outcomes in the untreated group.

Experiments that aim to uncover the effect of a quantitative causal variable are multi-arm experiments: typically, they select a few groups and assign different values of the causal variable to each group. For example, a retailer may experiment with different percentages of discount to estimate their effect on sales. In the end, the data from the experiment should be analyzed in a way that makes sense for a quantitative causal variable. However, from the point of view of experimental design and implementation, these are just like any other multi-arm experiment.

## **20.4 Random Assignment in Practice**

Whatever type of experiment we carry out, its subjects need to be randomly assigned to the treatment group. As we defined it in Chapter 19, Section 19.11, random assignment means independence of potential outcomes, which also means independence of all variables that may be related to the outcome variable apart from the intervention itself. But how can we achieve that in practice?

The solution is to implement an **assignment rule**. This has two stages: designing the rule and implementing it. A well-designed rule that is badly implemented is as bad as a badly designed rule. In fact the best designs make sure that there is little room for implementation to go wrong.

The textbook rules for random assignment are flipping a coin or rolling dice. The most common rules in practice use random numbers generated by computers. For example, such random numbers may determine the order of subjects on a list, from which the first half could be assigned to one group, and the second half to the other group.

**Random numbers generated by computers** are a sequence of numbers that is the same if starting from the same value. Their most important feature is a lack of any recognizable pattern. Sometimes they are called "pseudo-random" sequences. Setting the "seed" (a starting number) makes sure that any such series can be fully reproduced. That's an advantage because it lets us, or others, replicate the assignment. The most important feature of these pseudo-random numbers is their lack of any pattern. That ensures that they are independent of any variable we may care about, including potential outcomes.

In fact, there are assignment rules that ensure independence of potential outcomes even though they are even further away from "true randomness." A good example is based on even versus odd numbers, for people's birth dates, firms' registration numbers, or zip codes. Other examples are alternating assignments: after ordering subjects in any way, the first one is assigned to one group, the second one to the other group, and so on.

Attentive readers may recognize the analogy of random assignment rules to random sampling that we discussed in Chapter 1 Section 1.8. There the requirement was that selection into the sample should be independent of all variables. Here it is the assignment to groups that needs to be independent of all variables. The actual methods used to achieve independence are very similar.

Implementation of random assignment may be an issue when other people, not the experimenter, carry out the actual assignment. A typical worry is that they may assign subjects to the treated group if they think they would benefit more from the intervention. For example, in a training intervention for young unemployed subjects, trainers may feel tempted to include subjects whom they think would benefit from the training even if they were originally assigned to the untreated group. Good experimental design makes sure that such things don't happen, by supervising assignment or using assignment rules that can be checked later. For example, assignment by birthdays can be checked later, while the results of coin flips may be difficult to check later.

Besides how to carry out random assignment in practice, experimenters need to decide on many other elements of the design. Many of those elements are specific to the particular experiment, and some of them address challenges that we'll discuss later, in Section 20.11.

Finally, note the the ambiguous use of the word randomization. In the framework of potential outcomes, random assignment means independence; it does not mean what leads to that independence (see Chapter 19, Section 19.11). One way to achieve that, at least with many subjects, is using an appropriate assignment rule, as we described it in this section. That's the way experiments in business, economics, policy, and other social sciences proceed. However, in other disciplines, experimenters often control variation in other ways, for example, by making the subjects of their experiments identical in all relevant ways.

### **Review Box 20.2 Random assignment in practice**

- *•* Random assignment means that treatment is independent of potential outcomes.
- *•* In experiments in business, economics, policy, and other social sciences, random assignment is achieved by an assignment rule.
- *•* A good assignment rule makes sure assignment is independent of everything that may affect the outcome.
- *•* The most frequently used assignment rules are based on computer-generated random numbers, but other rules may also be appropriate.

## **20.5 Number of Subjects and Proportion Treated**

In this section, we discuss two decisions that are relevant for all experiments: the number of subjects and the proportion of subjects assigned to treatment.

These decisions matter because they affect the precision of the effect estimate. More precision means a smaller standard error and a narrower confidence interval. It also means that we are more likely to detect a nonzero average effect by hypothesis testing. Recall from Chapter 6, testing amounts to see if there is enough evidence in the data to reject a null hypothesis. A null hypothesisis a statement about the true value of a statistic: its value in the population, or general pattern, represented by the data. In this case the null hypothesis would be a zero effect. In practice, testing whether there is a nonzero effect means comparing the mean outcome in the treated group and the untreated group, with the help of a t-test (Chapter 6, Section 6.3).

When making a decision of whether to reject the null or not, we want to avoid both a false positive and a false negative: we don't want to reject the null of no effect when there is no effect in the general pattern represented by our data, but we do want to reject the null of no effect when there is an effect in the general pattern. The likelihood of a false positive is captured by the level of significance; the likelihood of avoiding the false negative is captured by the **level of power**. A more precise effect estimate helps avoid both the false positive and the false negative (see Chapter 6, Section 6.4).

To determine the precision we need, we fix a level of significance, usually at 5%, and we want as high a power as possible. We can put a number of how high a power we want, too; usual choices are 80% or 90%. The number we put on power is not straightforward to interpret so we recommend to go with these customary levels. In any case, a low level of significance and a high power both require as precise an effect estimate as possible, and that's the goal we want to achieve.

Let's start with the question of what proportion of the subjects should be assigned to the treatment group. The answer to this question turns out to be quite simple. Given the number of subjects in the experiment, the proportion of treated subjects that makes estimates the most precise is 50 percent. Intuitively, that's because this is the way to get the most information from the data. If we increased the proportion of one group at the expense of the other group, the precision gain from more observations in the first group would not outweigh the the loss from fewer observations in the other group.

Answering the second question, how many subjects to include in the experiment, needs more work. Here we need to balance precision of the effect estimate with the costs of carrying out an experiment. On the one hand, the more subjects, the more precise the effect estimate. On the other hand, having more subjects tends to require higher costs and more time. Thus, the question is how many subjects are many enough to detect an effect, so we can keep costs at minimum.

The exercise to determine the minimum number of subjects to detect an effect is called **power calculation** or **sample size calculation**. The minimum number of subjects depends on the magnitude of the effect to detect. The larger the effect, the fewer subjects are enough to detect it (to reject the null hypothesis of zero effect).

In the typical case, we would want to know the minimum number of observations for a 5% level of significance and a power of 80%. To calculate this number, we need some more input. When the outcome is binary, we are after a difference in two proportions, and we need to assume the proportions in the two groups, not just their difference. When the outcome is a quantitative variable, we need to assume the difference in the means in the two groups and the standard deviation among all subjects.

Standard statistical software has built-in power calculators (sample size calculators): we simply type in the required inputs and get a minimum number of subjects as a response. There are online resources that do the same. Typically, these calculators have meaningful default settings for the level of significance (e.g., 5%) and the power (e.g., 80%), and they give back the number of subjects we need. We show the underlying formula behind those calculations in Under the Hood section 20.U2.

### **Review Box 20.3 Choosing the number of subjects and the proportion of the treatment group**

- *•* Deciding on the number of subjects to include and the proportion of the treatment group both affect the precision of the effect estimate.
- *•* Assigning 50 percent of subjects to treatment leads to the highest precision.
- *•* Choosing the number of subjects balances the need for precision with the costs of the experiment.
- *•* Sample size calculation (also known as power calculation) helps deciding on the minimum number of subjects for a precise enough estimate that can detect a true effect of a given magnitude.

## **20.6 Random Assignment and Covariate Balance**

So far we have discussed how to design and implement a controlled experiment. In the remaining sections of this chapter, we discuss how to analyze data that comes from a controlled experiment. We start with random assignment, where the question is the following. A data analyst wants to uncover the effect of *x* on *y* using data that comes from an experiment. In this experimental data, values of *x* were supposed to have been assigned randomly. Is there a way to check whether assignment was indeed random?

There are two reasons for such a check. First, the process of random assignment may have been imperfect. Something might always go wrong, and it isn't always easy for a process to catch that. Second, even with a perfect process, a random rule leads to independence of potential outcomes in expectation. However, with some tiny probability, the actual assignment may lead to groups that differ in potential outcomes. With many subjects that happens with practically zero likelihood, but, it may happen with a small but non-negligible likelihood when there are only a few subjects. As usual, there is no strict rule for what's many and what's few: hundreds of subjects is usually many enough, and a dozen or two are usually too few.

Random assignment should make the distribution of potential outcomes the same in the treatment group and in the non-treatment group. For multi-arm experiments, the distribution of potential outcomes should be the same across all arms, too. Of course, potential outcomes are unobserved, so we can't examine their distributions across the experimental groups. Instead, we can check the distribution of variables that are measured in our data.

In particular, we should check the distributions of variables that affect the outcome independent of treatment. If they are related to *x*, these variables would be sources of endogenous variation in *x*. If they are not related to *x*, they are not sources of variation in *x*, so they can't make trouble. Variables of this kind are called **covariates**: they may "co-vary," or vary together with the outcome, independent of treatment. In fact, we used the name covariate for other variables to include in a multiple regression, in Chapter 10, Section 10.4. The use of the term is very similar here. Indeed, as we'll see in Section 20.9, we typically estimate the average treatment effect by a regression, in which we may include these variables as covariates together with the treatment variable. **Covariate balance** is the term used for having the same distribution of those covariates in the treatment group and in the non-treatment group.

But what are these covariates in our data that need to be balanced? We should not expect balance for variables that measure the mechanisms by which the intervention affects the outcome. In contrast, we need balance in terms of all variables that are not affected by the intervention but may be related to the outcome, such as some stable features of the subjects (examples include gender, age, education of people, sector, ownership of firms, and so on), or the outcome variable measured before the intervention. In short, potential confounders are covariates to check; bad conditioning variables shouldn't be checked (see Chapter 19).

While balance means similar distributions in principle, in practice data analysts usually compare averages of the variables. With a binary treatment, the average of all variables should be the same in the two groups. With multiple arms, we need them to be the same across all arms. When the averages are very similar, we say the variables are balanced. There are two ways to compare the average values of the covariates.

The first approach is carrying out hypothesis tests. The statistic to test is the difference between the average of a variable in the treatment group and its average in the non-treatment group. As a base rule, we should publish the p-value of the tests. We may keep the usual 5% level of significance, but that turns out to be very conservative in most cases. That is because, in most cases, there are many null hypotheses to test: all the between-group difference in the averages of each variable should be zero. And this is a typical case of testing multiple hypotheses.

As we briefly discussed in Chapter 6, Section 6.8, testing multiple hypotheses is a perilous task. In particular, looking at the results of individual tests would be very misleading here. Yet that's what we do when we look at the p-value for each variable separately. In brief, the issue is that the usual critical value of a test allows for a specific likelihood of a false positive when that test is carried out in isolation. With the typical 5% level of significance that means that, with a 5% chance, the test will lead to rejecting the null that the two means are equal, even if they are equal in the population represented by the data. However, with many such tests carried out, one or more of those 5%-chance events will occur with high likelihood. Thus, in a series of such tests, the results of some of them would suggest that the two groups are different even if they are not different in fact.

The takeaway message is that when testing balance for many variables, it's fine to have one or two "significant" differences among the many covariates whose averages are compared between the two groups. It's having many such differences that is a problem.

The second approach is to look at the magnitude of the differences – this is especially important for Big Data, when millions of observations may make all differences yield a very small p-value. Often the magnitude is judged to be large or small by eyeballing. A more systematic approach is to compare the treatment–control difference in each variable to its standard deviation. We suggest that a difference that is one tenth of the standard deviation (10%) can be considered small. A difference that is larger than one fifth (20%) of a standard deviation is often considered large enough to warrant attention.

What conclusions should data analysts draw after checking balance? We distinguish three possibilities. First, all may be fine – that is, all differences are judged small or insignificant. Then data analysts can conclude that there is no evidence against random assignment and proceed with the analysis.

Second, there may be larger and/or statistically significant differences in terms of a few variables. Here data analysts may go ahead with the analysis as if everything was fine, but they should keep those differences in mind. As we'll discuss later, in Section 20.8, we can condition on those troublesomelooking variables and see if that makes any difference in estimating the effect we are after.

Third, large differences in many variables indicate a problem. In this case we should stop and step back to try to understand what went wrong. Maybe random assignment was not designed well. Maybe it wasn't implemented well. Maybe random assignment was fine, but there was some error in data collection. Or, maybe, we, data analysts, made some mistakes when preparing or analyzing the data. If we are lucky, we can undo the errors and arrive at balanced data. If we aren't lucky, we can't do much. In that case we should treat our data as observational as opposed to experimental data and approach it as we'll discuss in Chapter 21.

### **Review Box 20.4 Covariate balance**

- *•* Covariate balance means that the covariates (variables that may affect *<sup>y</sup>*) have the same distribution in the treatment group and in the non-treatment group.
- *•* In practice, we check whether the average of covariates is similar in the two groups.
- *•* The results of checking covariate balance can be:
  - 1. all covariates are balanced, no evidence against random assignment: we can go ahead with the analysis;
  - 2. some covariates are unbalanced, weak evidence against random assignment: we should keep this in mind during the analysis;
  - 3. many covariates are unbalanced, strong evidence against random assignment: we should go back and check what went wrong, and if we can't undo it, we need to treat the data as observational as opposed to experimental.

## **20.A2 CASE STUDY – Working from Home and Employee Performance**

#### *Random assignment and covariate balance*

The selection of subjects started with identifying eligible employees. In 2010, 994 employees worked in the airfare and hotels booking department of the Shanghai office. About half of them (503) volunteered for the experiment. Of those, 249 qualified for the experiment (they had worked for more than six months at the company and had broadband internet access and an independent workspace at home).

These 249 employees were the subjects of the experiment. Of them, 131 were assigned to work from home four days a week, and the remaining 118 employees were assigned to continue to work in the office. This is close to a 50–50% split.

The assignment rule was based on birthdays: those with an even birth date were assigned to work from home, while those with an odd birth date were assigned to work from the office. A public lottery draw decided whether even or odd numbers would be assigned to work from home. The assignment was thus fully controlled, and the rule had nothing to do with what performance would be, besides the assignment to work from home. Thus we can safely consider the assignment rule random.

The experiment was accompanied by a detailed data collection on the employees that volunteered for the experiment. Variables measured included measures of performance before the experiment, salaries, and information on their personal characteristics and living conditions. Some of these variables were used to establish eligibility for the experiment, including tenure at the company, adequate work space at home, and internet availability at home.

These variables can be used to examine balance. The published study of the experiment includes a table with the averages of many such variables in the treatment and non-treatment groups. Table 20.1 reconstructs those averages, and it adds the standard deviations to appreciate the magnitudes of the differences, and p-values of hypothesis tests of whether each difference is zero.

The two groups are rather similar in terms of the average of most variables. Let's start with the first approach: testing the hypothesis that each difference is zero. There are two p-values below 0.05: number of children and access to the internet. There is another difference, being married, which is significant at the 10% level. To be more precise, these are significant at 5% and 10% if we considered each test in isolation. However, as we warned, that would be a misleading conclusion. There are 20 tests carried out here. With 20 tests, it is quite likely to have one or two p-values below 5% and 10% even if the balance is perfect. Thus, based on the hypothesis tests, there is no strong evidence against random assignment.

Looking at the magnitudes of the differences, we can conclude that most of them are small. Perhaps most importantly, the two groups are virtually identical in terms of their performance score measured before the experiment (the "prior performance z-score"). Another reassuring fact is that the statistically significant difference in internet access is really small: a 97% versus 99% difference.

But there are some larger differences: 22% in the treatment group are married compared to 32% in the non-treatment group, and 11% in the treatment group have children, compared to 24% in the non-treatment group. Not very surprisingly, these differences were found to be statistically significantly different from zero at the 10% and 5% level, respectively. Also not surprisingly these differences are also large once we compare them to the respective standard deviations. Both are over the one-fifth threshold used by data analysts. The remaining 18 differences are smaller than the one-fifth standard deviation threshold.

What can we conclude from all this? We are in what we described above as the second case: most variables appear well balanced across the two groups, but we found a few larger deviations. We will carry on with the analysis but we'll keep in mind that being married, having children and, perhaps, having access to the internet, differ across the two groups. We'll address these differences directly later.

| Table 20.1 Covariate balance Number of observations Prior performance z-score | Treatment mean 131 − 0.03 | Control mean 118 − 0.04 | Std.dev. 249 0.58 | p-value of test of equal means 0.87 |
|-------------------------------------------------------------------------------|---------------------------|-------------------------|-------------------|-------------------------------------|
| Age                                                                           | 24                        | 24                      | 4                 | 0.85                                |
| Male                                                                          | 0.47                      | 0.47                    | 0.50              | 0.99                                |
| Secondary technical school                                                    | 0.46                      | 0.47                    | 0.50              | 0.80                                |
| High school                                                                   | 0.18                      | 0.14                    | 0.36              | 0.38                                |
| Tertiary                                                                      | 0.35                      | 0.36                    | 0.48              | 0.94                                |
| University                                                                    | 0.02                      | 0.03                    | 0.15              | 0.91                                |
| Prior experience (months)                                                     | 19                        | 17                      | 26                | 0.48                                |
| Tenure (months)                                                               | 26                        | 28                      | 22                | 0.45                                |
| Married                                                                       | 0.22                      | 0.32                    | 0.44              | 0.07                                |
| Children                                                                      | 0.11                      | 0.24                    | 0.38              | 0.01                                |
| Age of youngest child                                                         | 4.60                      | 3.00                    | 3.35              | 0.14                                |
| Rent apartment                                                                | 0.24                      | 0.20                    | 0.42              | 0.44                                |
| Cost of commute (yuan)                                                        | 7.89                      | 8.34                    | 6.96              | 0.63                                |
| Own bedroom                                                                   | 0.99                      | 1.00                    | 0.06              | 0.13                                |
| Internet                                                                      | 0.97                      | 0.99                    | 0.14              | 0.00                                |
| Base wage (yuan monthly)                                                      | 1540                      | 1563                    | 161               | 0.23                                |
| Bonus (yuan monthly)                                                          | 1031                      | 1093                    | 625               | 0.43                                |
| Gross wage (yuan monthly)                                                     | 2950                      | 3003                    | 790               | 0.59                                |
| Proportion of order takers                                                    | 0.52                      | 0.56                    | 0.50              | 0.53                                |

**Note:** Differences in pre-treatment variables between the treatment group and the non-treatment group.

**Source:** working-from-home dataset.

## **20.7 Imperfect Compliance and Intent-to-Treat**

So far, we assumed that subjects assigned to treatment all end up being treated, and subjects assigned to the non-treatment group all end up being untreated. In other words, subjects' actual treatment is fully determined by their group assignment. But that is not always the case in real-life experiments.

The actual intervention may not reach all subjects that were assigned to it. Conversely, it may reach some subjects that were not assigned to it. For example, some of the unemployed subjects who were assigned to participate in a training program may decide not to participate or drop out early. At the same time, some of the subjects who were assigned not to participate may show up at training and may be allowed to participate.

These are issues with **compliance** in the experiment. The extent of compliance indicates the extent to which subjects that were assigned to be treated end up being treated, and the extent to which subjects that are assigned to be untreated end up being untreated.

**Compliance is perfect** if assignment and actual treatment are the same: all subjects assigned to treatment end up being treated and all subjects assigned to be untreated end up being untreated, as planned. Alternatively, **compliance is imperfect** if there is some **non-compliance**: some subjects assigned to treatment end up being untreated, and/or some subjects assigned to be untreated end up being treated.

The term compliance comes from pharmaceutical applications, in which some of the people assigned to take a medication may not comply and don't take the medication as prescribed, while some of the people assigned not to take the medication may not comply and end up taking the medication. The term is a little misleading as it suggests that all of that is determined by the decisions of the subjects. But we use non-compliance in a broader sense, including all cases when assignment and actual treatment differ, for whatever reason. For example, we have non-compliance if some subjects assigned to participate in a training program end up not participating because the training is not implemented on all sites where it was supposed to be implemented.

With imperfect compliance, we distinguish two kinds of average treatment effects. One is the average treatment effect (ATE), the effect of the treatment itself. The other one is the effect of being assigned to the treatment. The average effect of being assigned to treatment is called the **average intent-to-treat effect**, sometimes abbreviated as **AITTE**.

When assignment is random, we can get a good estimate of the AITTE by comparing the average observed outcomes among subjects assigned to treatment and subjects assigned to non-treatment even if compliance is imperfect. However, with imperfect compliance, we can't get a good estimate of the average treatment effect even if assignment to treatment is random. The reason is that compliance itself is rarely random. Compliance is often a decision made by the subjects or the administrators of the intervention, which leads to selection related to potential outcomes. As a result, subjects that comply are likely to be different from subjects that don't comply in terms of their potential outcomes.

While ATE would be interesting to uncover in all cases, AITTE turns out to be more important in some cases. We analyze the results of an experiment because we want to predict the effect of a future intervention. That future intervention may lead to imperfect compliance just as we had in the experiment. Then, the effect of that future intervention would be an average intent-to-treat effect, too. For example, when we want to predict the effect of a training program for unemployed people, some assigned to the treatment may not complete the training in the experiment (non-compliance). But we may expect the same for a future implementation of the training program. Thus, the effect of implementing such a program should include the fact that not everybody completes it. And that's an average intent-to-treat effect.

Moreover, with some more assumptions, we can actually get an average treatment effect even under imperfect compliance, if not for all subjects but only for a subset of them. The **local average treatment effect**, or **LATE**, is the average effect on the subjects who would comply with the assignment. Estimating the LATE turns out to be relatively straightforward once we have estimated the average intent-to-treat effect (AITTE).

We describe the idea in a nutshell here; Under the Hood section 20.U1, includes a more detailed and formal introduction. Suppose that assignment is random and compliance is imperfect, in a onesided way: one half of the subjects who were assigned to treatment don't get treated, but all subjects assigned to non-treatment remain untreated. Because assignment is random we can get a good estimate of the average intent-to-treat effect (AITTE).

The crucial assumption is that, without the treatment, the assignment itself had no effect. Then, if AITTE is not zero, it's because of the effect of the treatment on the subjects who were actually treated. Thus, AITTE is the average of the zero effect on those who remained untreated and the nonzero effect on those who ended up being treated. In our example, this second group is half of all of those assigned to treatment. Thus, the average effect of the treatment on them (which is the LATE) is twice the AITTE. All is analogous with different proportions of non-compliance; e.g., when 90% comply and 10% don't, we inflate AITTE by a smaller fraction, 1/0.9.

In short, LATE is scaled-up from AITTE, in which the scaling factor is the inverse of the proportion of those that comply. Things are a bit more complicated with non-compliance in the other group, too, but the idea is the same: we can get LATE by scaling up AITTE. Under the Hood section 20.U1 provides more detail.

### **Review Box 20.5 Imperfect compliance**

- *•* Compliance is perfect when all subjects in the treatment group end up being treated, and all subjects in the non-treatment group end up being untreated.
- *•* Compliance is imperfect if not all subjects in the treatment group end up being treated, and/or not all subjects in the non-treatment group end up being untreated.
- *•* With imperfect compliance and random assignment, the difference of average outcomes between the treatment group and the non-treatment group identifies the average intent-totreat effect (AITTE): the average effect of being assigned to the treatment group.
- *•* With imperfect compliance, we can't get a good estimate of the the average treatment effect (ATE), because non-compliance is rarely random.
- *•* Even when compliance is imperfect, we can get a good estimate of the the local average treatment effect (LATE), the average effect on the subjects who would comply with the assignment.

## **20.A3 CASE STUDY – Working from Home and Employee Performance**

#### *Compliance*

When volunteering for the experiment, employees agreed to work from home if assigned to the treatment group, and they agreed to work from the office if assigned to the non-treatment group. The company enforced these assignments through the duration of the experiment (eight months). However, a small fraction (less than 20%) of employees in the treatment group had to be re-assigned to work in the office because of changes in their circumstances (failure to establish internet connection, loss of private work space, and so on). At the same time, all employees assigned to the non-treatment group worked from the office through the duration of the experiment.

We can conclude that compliance in this experiment was imperfect. A little over 80 percent of the group assigned to treatment was in fact treated through the entire duration of the experiment. This non-compliance was one-sided: imperfect in the treatment group and perfect in the nontreatment group. Because of imperfect compliance, comparing average outcomes between the treatment group and the non-treatment group yielded good estimates of the average intent-totreat effect (AITTE).

At the same time, the degree of non-compliance was small. Thus the average intent-to-treat effect was likely not much smaller than the average treatment effect. And, in any case, the AITTE is closer to what to expect from a future intervention. Were the company to let some of its employees work from home as in the experiment, some employees would not be able to do so even if they wanted due to changes in their circumstances.

## **20.8 Estimation and Statistical Inference**

Random assignment ensures that the difference between the average outcome in the treatment group and the non-treatment group is a good estimate of the average treatment effect if compliance is perfect – or the average intent-to-treat effect if compliance is imperfect. But how should we carry out such comparisons in practice? And how should we estimate the confidence interval around the estimated average treatment effect?

The obvious approach is to calculate the average outcome in each group and take their difference. But creating a confidence interval around it, or testing the hypothesis that it is zero, would require further steps. To make things easier in practice, data analysts estimate this difference using a simple linear regression.

The regression approach uncovers the exact same difference as comparing means. The regression has outcome variable *y* on the left-hand side, and the binary assignment variable *x* on the righthand side. This *x* variable is one for subjects in the treatment group and zero for subjects in the non-treatment group.

$$y^E = a + \beta x \quad (20.1)$$

Here *α* is average *y* in the non-treatment group, and *β* is the difference in average *y* between the treatment group and the non-treatment group. Thus *β* estimates the treatment effect if compliance is perfect. If compliance is imperfect it estimates the average intent-to-treat effect. This is a regression, so standard statistical software estimates the standard error of *β*, which we can use to form a confidence interval, and we also get the p-value of the test that *H*0: *β* = 0.

We can interpret the confidence interval and the p-value in the usual way. A 95% CI around *β* tells us the interval in which we should expect, with 95% confidence, the average effect to be in the population represented by the subjects in the experiment. The p-value would tell us the highest level of significance at which we could reject the hypothesis that there is no effect in the population represented by the subjects in the experiment.

### **Review Box 20.6 Estimating the average treatment effect or the average intent-totreat effect**

- *•* The average effect of an experiment is best estimated by the regression

$$y^E = a + \beta x \quad (20.2)$$

- *•* The estimate of *<sup>β</sup>* is the difference in the average outcome (*y*) between the treatment group (*x* = 1) and the non-treatment group (*x* = 0).
- *• <sup>β</sup>* is a good approximation of ATE if assignment is random and compliance is perfect.
- *• <sup>β</sup>* is a good approximation of AITTE if assignment is random and compliance is imperfect.

## **20.B2 CASE STUDY – Fine Tuning Social Media Advertising**

### *Size of the experiment, results, and conclusion*

An important task in the social media experiment was to determine the size of the experiment: how many impressions to show. Recall that an impression is an occasion when a user is shown the ad. The social media company charges by impressions, so the task was to determine the number of impressions. We know that we need to divide the subjects equally between group A (who are shown the ad with the global ranking) and group B (who are shown the ad with the regional ranking). Then, the question is how many subjects we need for this experiment to detect a difference in outcomes brought about by design A versus design B.

To determine the minimum number of subjects, we need to make assumptions about the expected outcomes in the two groups. We have two outcomes: click and action. We assumed that, of the subjects (impressions), around 1% click on the ad – this is called the **click through rate**. Moreover, we assumed that of the subjects who click on the ad, about 5% take an action – this is called the **conversion rate** – the rate at which clicks are converted to actions. That means that we need 100 impressions for a click, and 2000 impressions for an action.

We then asked the following question: how many impressions do we need if we want to detect a 20% difference in actions between group A and group B? To be more precise, we want the number of subjects needed for a t-test to reject the null of equal means at a 5% significance level if the mean (the proportion of actions) in one group is 0.0005, and it's 20% higher in the other group, which is 0.0006. We also set power to the customary 80% level. The minimum number of subjects was determined to be 1.7 million.

In reality, the social media site doesn't ask for the number of impressions. Instead, it gives an approximate price per impression and shows them to people using an algorithm. We allocated a budget that would be approximately enough to target 2 million impressions, which is a slightly larger number than we calculated (1.7 million).

Table 20.2 shows the results of the experiment. The first two columns show the allocated amount of money and the targeted number of impressions for versions A and B. The following columns show the results: the number of clicks and the number of actions taken. The last column shows the implied cost of an action (the allocated amount of money divided by the number of actions). The table shows the percent differences of clicks and of actions, together with the p-values of these differences. Each p-value is simply the result of testing the null hypothesis that the corresponding difference is zero, given with the number of observations in the data (2 million).

In terms of clicks, there is a small difference of 6% in favor of version A. This difference is statistically significant at the 5% level, but not at the 1% level. The difference between the number of actions is large in relative terms – more than 50% in favor of version A. This means that the implied costs per action are lower for version A. However, the number of actions is very small. As a result, the difference is not statistically significant even at the 5% level. Thus, we cannot reject the hypothesis that the two numbers are equal.

We targeted a large enough number of impressions that would result in statistically significant test results for large enough differences. Yet the results are not statistically significant.

**Table 20.2** Social media campaign results

|                    | Cost (dollars) | Target no. of impressions | No. of clicks | No. of actions | Cost per action (dollars) |
|--------------------|----------------|---------------------------|---------------|----------------|---------------------------|
| A                  | 1000           | 1 million                 | 3323          | 32             | 31.25                     |
| B                  | 1000           | 1 million                 | 3128          | 21             | 47.62                     |
| Percent difference |                |                           | 6.23%         | 52.4%          |                           |
| p-value            |                |                           | 0.015         | 0.131          |                           |

**Source:** Summary data from the social media campaign.

Why? It turned out that the assumptions we used to determine the target number of impressions were very optimistic. In reality, the click through rate was closer to 0.3% instead of 1%, and the conversion rate was less than 1% instead of 5%. The probability of action (averaged over groups A and B) was less than 0.000 03, little more than one-twentieth of the assumed 0.0005. With these rates, detecting a 20% difference would have required more than 30 million impressions, not 1.7 million.

Are the results of this experiment then completely uninformative? No. The most important result is that the click through rate, and especially the conversion rate, are low, regardless of the design choice. The experiment provided quite good estimates for them: 0.3% and 1%. These results should inform the decision as to whether the organization wanted to do the campaign with such low rates at all, spending on average 40 dollars per action. If the answer is yes, we would have to decide on version A versus version B. How should the results of the experiment contribute to that decision? Version A looks better in the data, but we can't be certain enough that it is better indeed and that what we see is not just random variation. If we had an ongoing ad with version B, this evidence would not be enough to replace it with version A. If, on the other hand, we wanted to start an ad and had to make a choice, we would go with version A.

On the method side, there are three main takeaways. First, it is actually easy to run an A/B test, and the analysis is relatively simple. However, deciding on the size of an A/B test can be hard, requiring several assumptions that may not turn out to be true: the click through and conversion rates were much lower than expected in this case study. Indeed, very large sample sizes will often be needed, as online actions are rare. Finally, the design part could actually be hard, as there are many decisions to make, and many of them are technical decisions regarding the implementation, which we haven't discussed here. It is advised to run a pilot study (as introduced in Chapter 1, Section 1.10), which we did, and it was indeed very useful to catch errors in implementation.

## **20.9 Including Covariates in a Regression**

Another advantage of estimating average effects via regressions is that we can include other variables in its right-hand side. Recall from Chapter 10 that the coefficient of a right-hand-side variable in a multiple regression with other right-hand-side variables is an approximate way of conditioning on those other variables: comparing observations that are different in *x* but similar in the variables in the regression. The variables we would want to include in the regression are the covariates that we discussed earlier in Section 20.6: variables that are related to *y* and would be confounders if they were related to *x* too. The covariates should not include bad conditioning variables, such as variables of mechanisms.

A regression with outcome *y*, treatment variable *x*, and covariates *z*1*, z*2*, ...* can be formulated in the following way:

$$v^F = \beta_0 + \beta_1x + \beta_2z_1 + \beta_3z_2 + \cdots \quad (20.3)$$

The coefficient of interest is *β*<sup>1</sup> . With a binary treatment variable (*x* = 1 if in the treatment group, *x* = 0 if in the non-treatment group) *β*<sup>1</sup> shows the average difference in outcome *y* between the treatment group and non-treatment group observations that are similar in the *z* covariates.

With random assignment there is no need to condition on those covariates. Thus, there is no need to include those covariate variables in a regression for getting an unbiased estimate of the average effect (or average intent-to-treat effect with non-compliance). Nevertheless, data analysts often estimate the effects with multiple regressions that include covariates. They do that for two reasons.

First, including covariates can make sure that minor problems with covariate balance don't affect the effect estimate. As we discussed earlier in this chapter, checking balance is a tool to see if assignment was in fact random.

Including the covariates in the regression is an indirect way to check balance. With balanced groups, the estimated effects should be the same whether we include those covariates or not. That should be true even if the covariates have nonzero slope coefficients. If they are not related to the treatment variable *x*, the coefficient estimate of *x* should remain the same (see, for example, Chapter 10, Section 10.2). If that is what we find, all is fine. If, however, we find a substantial difference in the coefficient estimates of *x* with and without the covariates, we should not assume random assignment of *x*.

The second reason why data analysts often include covariates in the regression is to get a more precise estimate of the average treatment effect. A more precise estimate means a smaller standard error of the slope coefficient *β*<sup>1</sup> and thus a narrower confidence interval. This standard error is smaller if the covariates explain a lot of the variation of the outcome *y* but are not related to the treatment variable *x*. We have seen this in Chapter 10, Section 10.5.

#### **Review Box 20.7 Including covariates in the regression**

- *•* When assignment is random, there is no need to include covariates in the regression to estimate ATE (or AITTE if compliance is imperfect).
- *•* When assignment is random, including covariates in the regression may lead to smaller SE and thus narrower CI.
- *•* When we aren't sure if assignment is random, because covariate balance is not perfect, we can check if those imbalances make a difference by comparing the estimated effect with or without including the covariates.

## **20.A4 CASE STUDY – Working from Home and Employee Performance**

### *Estimating effects and including covariates*

We consider two outcomes: employee retention and employee performance. As we discussed earlier, employee retention is measured by whether an employee quit the firm within eight months of the experiment. This measure is available for all 249 subjects in the experiment. If working from home increases employee retention, it should decrease the probability of quitting.

Performance is best measured for a group of the subjects who worked as order takers. Recall that about half of the 249 subjects were order takers whose job was to answer calls from customers and administer those calls. Performance of other subjects is a little less straightforward to measure so we don't examine that here. We measure the performance of these 134 order takers by the number of telephone calls they take. Workers who quit the company or were on leave have zero calls for those days in the data.

The outcome variable for quits is binary: *y* = 1 for subjects who quit the firm within eight months after the start of the experiment, and *y* = 0 for those who didn't. In the treatment group, 16% quit, compared to 35% in the non-treatment group. The difference is 19 percentage points. These 16% and 35% quit rates are conditional probabilities (see Chapter 4, Section 4.3). The 19 percentage-point difference is large. It implies that working from home reduced the proportion of job-quitters by more than a half. Viewed from another angle, it implies that working from home increases worker retention by around 30% (from 65% to 84%). The next figure (Figure 20.1) shows stacked bars that help appreciate the magnitude of the difference viewed from both angles.

![](_page_19_Figure_5.jpeg)

**Figure 20.1** Employee retention, working from home vs working from office

**Note:** Treatment group: working from home; non-treatment group: working from the office. Stayed: remained employed for eight months; quit: quit the company within eight months.

**Source:** working-from-home dataset. N=249.

The outcome variable for performance among order takers is the number of phone calls taken, measured in thousands. The mean in the treatment group is 14 thousand; the mean in the nontreatment group is 10 thousand. The difference is 4 thousand calls.

Table 20.3 shows the corresponding two regression outputs: the left-hand-side variable is the outcome variable, and the right-hand-side variable is the treatment group variable. The regression table shows the same effect estimates as the ones we calculated. The probability of quitting is lower by 19 percentage points in the treatment group. This is a large effect, as it's more than half of the 35% probability in the non-treatment group. Order takers in the treatment group worked 4 thousand more phone calls on average, which is more than a third more than the 10 thousand calls in the non-treatment group.

**Table 20.3** Effect estimates: probability of quitting and number of calls

| <b>Variables</b> | <b>(1)<br/>Quit job</b> | <b>(2)<br/>Phone calls (thousand)</b> |
|------------------|-------------------------|---------------------------------------|
| Treatment group  | −0.19**<br>(0.055)      | 4.04**<br>(0.99)                      |
| Constant         | 0.35**<br>(0.044)       | 10.06**<br>(0.75)                     |
| Observations     | 249                     | 134                                   |
| R-squared        | 0.047                   | 0.113                                 |

**Note:** Linear regression estimates. Robust standard error estimates in parentheses.

\*\**p*<0.01, \* *p*<0.05.

**Source:** working-from-home dataset.

Part of the effect on the number of calls comes from the first effect, the lower quit rate: employees in the treatment group stayed with the firm longer, on average, and thus could work more phone calls. Further analysis shows that that's not the whole story: even if we compare employees who stayed with the firm, those who were assigned to stay at home placed more calls per day. You are invited to verify this as a data exercise.

Recall that we have one-sided non-compliance here that isn't too strong. Thus, our estimates are average intent-to-treat effect estimates. They show that being assigned to working from home leads to a decrease of the likelihood of quitting by more than a half, and, among order takers, an increase in the number of calls by one third. About 20% of the subjects assigned to work from home ended up working in the office, while everyone assigned to working in the office did so. Thus, the average treatment effects are likely larger than the average intent-to-treat effects we estimated, but the differences should be small. Thus, with some sloppiness, we can call these estimates the effects of working from home.

We can use the standard error estimates to construct confidence intervals. The 95% CI for the effect on the quit rate is [*−*0.30,*−*0.08]: we can be 95% confident that working from home makes employees similar to those in the experiment between 8 and 30 percentage points less likely to quit the company (or any company represented by it). The 95% CI for the performance effect is [2.08, 6.0]: we can be 95% confident that working from home makes employees similar to those in the experiment make 2 to 6 thousand more phone calls in 8 months.

Both of these confidence intervals exclude zero. Formal tests also show that the estimates are statistically significantly different from zero, with p-values less than 0.01. Thus we can safely conclude that working from home has a positive effect on the retention and performance of employees similar to those in the experiment.

Recall that when we checked for balance, we found three variables that were problematic: being married and having children were both substantially different and statistically significantly different between treated and non-treated, and the difference in having internet access, while small, was also statistically significant.

Let's see what happens to the effect estimates, and their standard errors, when we include these three variables in the regression. Table 20.4 shows the results of the two regression outputs corresponding to the two outcome variables, quitting and the number of phone calls (the second one for order taker employees only).

| Table 20.4 Effect Variables Treatment group Married | estimates conditioning on the (1) Quit job − 0.19** (0.056) − 0.13 (0.074) | three unbalanced covariates (2) Phone calls (thousand) 4.06** (0.96) − 5.44* (2.17) |
|-----------------------------------------------------|----------------------------------------------------------------------------|-------------------------------------------------------------------------------------|
| Children                                            | 0.11                                                                       | 3.87                                                                                |
|                                                     | (0.097)                                                                    | (2.41)                                                                              |
| Internet at home                                    | 0.18** (0.036)                                                             |                                                                                     |
| Constant                                            | 0.19**                                                                     | 10.65**                                                                             |
|                                                     | (0.056)                                                                    | (0.76)                                                                              |
| Observations                                        | 249                                                                        | 134                                                                                 |
| R-squared                                           | 0.055                                                                      | 0.168                                                                               |

**Note:** Linear regression estimates. There is no coefficient estimated for internet at home in column (2) because all order takers had internet access. Robust standard error estimates in parentheses.

\*\* *p*<0.01, \* *p*<0.05.

**Source:** working-from-home dataset.

The effect estimates are essentially the same as when we didn't condition on these three variables (see Table 20.3): a 19 percentage points lower quit rate and 4 thousand more phone calls. The standard errors, too, are very similar. Including these covariates made little difference in the estimated effect. As a data exercise, you are invited to include more variables to see if their inclusion makes a difference to the standard error estimates.

From these results, we can conclude that the fact that a few covariates weren't perfectly balanced makes no difference for the effect estimates. The conclusions we drew earlier hold: working from home increased employee retention significantly, and, among order takers, it increased employee performance, too.

## **20.10 Spillovers**

Everything that we have discussed so far in this chapter hinges on the hidden assumption that there are no spillovers. **Spillovers**, also called **extraneous effects**, refer to effects of the intervention on other subjects. When there are spillovers, the fact that a particular subject is in the treatment group has an effect on the outcomes of some of the other subjects. In some situations we may safely assume that there are no spillovers. But, in other situations, we can't dismiss the possibility of spillovers.

There are many examples where spillovers may occur. Public health interventions to treat infectious diseases may affect other people who are in contact with, and can be infected by, the subjects of the experiment. Information interventions that make subjects aware of some things may affect other people they talk to, and make them aware of those things, too. These are examples of **positive spillovers**. But **negative spillovers** are also a possibility. For example, interventions that help some people find jobs may hinder other people's chances as the intervention may increase competition for jobs.

Spillovers, when they occur, have severe consequences. Average, and total, effects may be larger or smaller than what we would get without the spillovers, depending on whether the spillovers are positive or negative. For example, vaccination has positive spillover, and its total effect is stronger than the sum of the individual effects on the treated subjects. In contrast, with a negative spillover, the total effect is weaker than the sum of the effects on the treatment group.

Another potential consequence of spillovers is that they may also lead to biased estimates of the average effect on the subjects in the treatment group. That happens when the spillover affects members of the non-treatment group. In such a case, the average outcome of the untreated subjects is not a good approximation to the potential untreated outcome of the treated subjects. With positive spillovers affecting the non-treatment group, their average outcome is better than it would be if the intervention didn't take place. With negative spillovers affecting the non-treatment group, their observed outcomes are worse than it would be if the intervention didn't take place.

When spillovers are likely, good experimental design takes them into account. To avoid the effect of spillovers on effect estimates, it is good practice to create treatment groups and non-treatment groups in a way that minimizes contact between them. For example, in an experiment of a vaccination intervention in a rural area, experimenters may randomly assign entire villages to treatment or nontreatment groups instead of assigning individuals or households. Spillovers are much more likely within a village then across villages, thus this design decreases the chances of spillovers to members of the non-treatment group. It can also help estimate the spillover effects themselves if not everybody in the village is treated.

Whether spillovers are likely in a particular experiment is difficult to tell in advance. However, we often know something about their likelihood from domain knowledge, and, perhaps, the evidence from past experiments. For example, and not surprisingly, vaccinations against highly infectious diseases tend to have strong positive spillovers. Perhaps more surprisingly, increasing the job finding prospects of some people doesn't tend to decrease the chances of other people.

#### **Review Box 20.8 Spillovers**

- *•* Spillovers, or extraneous effects, affect other subjects when a particular subject is treated.
- *•* With spillovers, the total effect of an intervention includes the effects on all subjects.
- *•* When spillovers affect members of the comparison group, estimates of the average effect for the treated subjects are biased.
- *•* When spillovers are a possibility, good experimental design takes them into account for example, by randomized assignment across groups as opposed to individuals.

## **20.11 Additional Threats to Internal Validity**

In this section, we discuss threats to internal validity: things that can make the estimated effect in an intervention a bad estimate of the true effect. In Chapter 19, Section 19.17, we defined internal validity in the context of causal analysis in general. In the context of experiments, **internal validity** means the extent to which the estimated effect shows the true average effect among the subjects of the experiment.

So far we have argued that the difference in average outcomes between the treatment and the non-treatment groups provides a good estimate of the average treatment effect if assignment is random, compliance is perfect, and there are no spillovers. When compliance is imperfect but assignment is random and there are no spillovers, the same comparison gives a good estimate of the average intent-to-treat effect. In short, random assignment leads to high internal validity of an effect estimate. All of this is true unless other things go wrong. Unfortunately, there are some additional things that may go wrong.

A frequent issue is **missing outcome values**. Outcomes are often missing due to **attrition**: as time passes, some of the subjects become unavailable for measurement. Subjects with missing outcome values cannot be included in the averages we compute or the regressions we run. Outcome values may be missing for two main reasons: due to problems with the data collection, or due to fundamental reasons.

Issues with data collection arise often when the outcome is measured in surveys, due to nonresponse (see Chapter 1, Section 1.8). For example, in an experiment to help unemployed people find long-term jobs, an outcome may be how satisfied people are with the service they received, measured in a survey. Nonresponse to this survey may be a problem. The second reason, missing outcome variable for fundamental reasons, occurs when the outcome is observed only under some conditions, and some subjects don't meet that condition. In the same example of the experiment to help unemployed people find long-term jobs, an outcome is how long people stay in their job, but this is not observed for subjects who don't find a job.

Missing data is a problem for internal validity if observations with missing data are different in terms of potential outcomes. In other words, it's a problem when the outcome variable is not missing at random. **Missing at random** would mean that whether the value of the outcome variable is missing is independent of potential outcomes. Analogously to random assignment, this definition of randomness is also about independence. If the outcome variable is missing at random, it does not affect internal validity.

It is difficult to uncover whether outcome values are missing at random or not. As usual, two approaches may help. The first is checking whether observations with missing outcome values are similar to observations with observed outcome values. That's analogous to checking covariate balance. A related check is whether outcome values are missing at the same rate in the treatment group and the non-treatment group. Different rates do not necessarily imply that missing is related to potential outcomes. Nevertheless, such a difference would imply that there is something systematic about missing values, which should be investigated.

The second approach is to understand the reasons for missing data. For example, subjects in the non-treatment groups may be harder to follow if their outcomes are worse. That would lead to missing outcome values in a systematic, non-random, way. Other examples include when the reasons are fundamental as opposed to data problems; in such cases missing outcome values are almost always not missing at random.

What can data analysts do when they can't conclude that outcomes are missing at random? The first thing to consider is the scale of the problem. It's probably fine to ignore the problem and use observations with non-missing values only when less than 10 percent of observations have missing outcomes. If we can't ignore it, the next thing to consider is the likely cause for missing outcomes, and how that may be related to potential outcomes. Doing so can help assess in which direction the effect estimates are biased and, perhaps, undo some of that bias by including covariates in the regression. The third option is to create upper and lower bounds to the effect estimates by making assumptions about the outcome values for the missing observations. How to create such bounds is beyond the scope of this textbook.

Besides missing data, some experiments may be subject to other kinds of issues that threaten internal validity. An experiment may affect the outcomes of its subjects for reasons other than the intervention we want to examine. We distinguish three kinds of issues here, by whether they affect treated subjects, whether they affect untreated subjects, or whether they affect both.

Being part of the treatment group may affect some outcomes through mechanisms that we don't want to consider. Perhaps the best known of these is the **placebo effect**. A placebo effect occurs if the knowledge of being treated affects behavior itself. This is a frequent concern in medical experiments, when the act of taking a pill, interacting with a doctor, or undergoing a procedure may affect the health, or reported health, of people, regardless of the physiological effects of those interventions. But it may arise in a business context as well, for example when treated subjects within a company feel they receive more attention from their supervisors. A placebo effect affects the behavior of the treated group.

In contrast, some interventions may affect the behavior of subjects in the non-treatment group. People may volunteer for an experiment in the hope of being selected into the treatment group. If, instead, they are selected into the non-treatment group, they may do things differently and have different outcomes than if the experiment didn't take place at all (their potential untreated outcome).

Lastly, both treated and non-treated subjects may change their behavior just because of being part of an experiment. Or subjects may change their behavior because of more data being collected on them – for example, by a more intrusive measurement of what they do on the job. Careful experimental design should mitigate the effects of such issues.

Designing experiments with high internal validity is hard. There are many potential issues that need to be avoided or minimized. For that reason experiments are best carried out by teams of people with varying expertise, including expertise on designing experiments and domain knowledge.

### **Review Box 20.9 Threats to internal validity**

Internal validity of experimental estimates of an average effect (ATE or AITTE) may be low due to:

- *•* non-random assignment;
- *•* spillovers;
- *•* effects on treatment group subjects due to their knowledge of being in the treatment group (placebo effects);
- *•* effects on non-treatment group subjects due to their knowledge of being assigned to the nontreatment group;
- *•* effects on all subjects due to their knowledge of being part of an experiment.

## **20.A5 CASE STUDY – Working from Home and Employee Performance**

### *Internal validity*

In this experiment, assignment was random. Compliance was imperfect, but only in the treatment group, and even here more than 80% of the subjects complied with the treatment. Spillovers are unlikely to be important in this experiment: whether some of the subjects work from home or in the office is unlikely to affect the retention and performance of other subjects.

There are no missing values of the outcome variable in this data. All subjects of the experiment were followed as long as they remained employed with the company. As a result, which employees quit and which stayed on the job is observed for all employees. At the same time, employee performance, including the number of phone calls for order takers, can be measured only for the subjects who stayed in the job. That is a case of missing data because of a fundamental reason as opposed to data problems. We don't know how many phone calls employees would have placed, had they stayed employed with the company. In practice, we imputed zero phone calls for the weeks an employee was not working – e.g., because they quit the company. But it would be good to know how many phone calls quitters would have made. The estimated effect of working from home is 4000 more phone calls among order takers. But the treatment also decreased quits. Thus, with zero calls imputed for quitters, it is possible that the effect on the number of phone calls is positive simply because the treatment group has fewer zeros.

Is this an issue for measuring the effect of the intervention? From the point of view of the company, not necessarily. Either way the company benefits. This viewpoint is reflected in the way we handled missing values, imputing zeros for them. Yet it would be good to know if working from home improved performance on top of improving worker retention. You are invited to examine this, as a data exercise, by comparing the number of phone calls among employees who worked with the firm throughout. Note that this comparison includes workers who remained with the company, thus treating quitters as missing observations. Due to the fundamentally non-random reasons for missing values, the estimated effect on performance among workers who stayed with the company is likely different from the true effect.

Other threats to internal validity may be relevant, too, here. In principle, it is possible that the retention rate and average performance in the treatment group were better not because working from home made them better but because of other aspects of the experiment. Some employees in the treatment group may have been grateful to the company for the opportunity and worked better as a result. Some employees in the control group may have quit or worked less because they were disappointed by not being selected to work from home.

To assess the role of attitudes among treated subjects, the experimenters asked members of the treatment group how working from home improved their performance. Among the possible answers presented to the respondents was feeling positive toward the company for letting the employee work from home: 12% chose this answer. The more popular answers were related to the work environment itself (convenience, quiet environment). Thus, while a positive attitude may have played some role, it was not the most important reason for better performance.

To examine the role of potential disappointment in the control group, the analysts of the experiment compared the outcomes in the treatment group to other groups of employees. The most important such group was employees at another call center, in a different city, doing the same tasks as the Shanghai office, and who had characteristics that would have made them eligible for the experiment. The analysts found that performance changed more positively in the treatment group than in this other comparison group in the same way as compared to the control group. Thus, lower performance in the control group was unlikely to be caused by negative attitudes towards the company.

These are good examples of how data analysts can assess potential issues with internal validity. Doing so strengthens the credibility of the conclusions of the main analysis. Here, that conclusion is that those potential threats to internal validity are not important. Thus, it was working from home that made employees less likely to quit and increase their work output, on average.

## **20.12 External Validity, and How to Use the Results in Decision Making**

After discussing issues with internal validity, the last question to discuss is external validity: the extent to which the conclusions from an experiment can be applied to the situation we really care about. Usually, that situation is an intervention to be implemented in the future, under real-life circumstances.

To make sure that the results of the experiment help actual decision making, data analysts need to address two challenges to external validity. The first challenge is the usual one: whether the general pattern is the same across space, time, and subject pool. For example, an experiment with employees at a Chinese travel agency in 2010 may or may not be informative about how employees in another country or industry, in another year, would react to the same intervention. Or the estimated effect of price discounts on sales of a retailer may be different at other locations and other times.

The second challenge is specific to experiments. Good field experiments attempt to create experimental situations that are as close as possible to the situation relevant for decision making. The more they succeed, the better for external validity. However, in order to ensure high internal validity, experiments are often carried out in controlled circumstances. And those circumstances may differ from the circumstances of future interventions in important ways.

One such difference is random assignment itself. As we have seen, random assignment is essential for high internal validity. With random assignment, the estimated average effect shows what to expect when the intervention is implemented for all subjects. That is fine for external validity if, eventually, the subjects represent the target population that will become treated. An example is evaluating the effect of discounts on sales with an experiment that offered discounts to a randomly chosen subset of shoppers, informing the decision of whether to offer discounts to all shoppers eventually.

However, average effects estimated from an experiment with random assignment may be different from what to expect from a future intervention if that lets subjects choose to opt out or opt in. The experimental effect estimates may actually underestimate those effects. That happens when subjects who would benefit more are more likely to opt in when the intervention is implemented in real life. For example, when participating in training is optional, subjects with the highest motivation may be more likely to participate, and, at the same time, they would make the best use of what they learn there. The effect on them is larger than a random subset of the population. In other cases, the experimental effect estimates may overestimate the expected effect of a future intervention. That happens if subjects who would be the worst off without an intervention opt in, and they tend to benefit less from it. That may be a concern, for example, when program administrators encourage the most disadvantaged subjects to participate in a program that trains unemployed people.

Other features of a controlled experiment may also make the effect estimates different from the expected effects of a future intervention. In order to focus on the effect of the intervention, experiments often create situations that exclude the effect of other things on the outcome. However, when implemented in real life, those other things would matter, too, potentially modifying the effect of the intervention. This is a frequent worry with pharmaceutical experiments, in which the effects of drugs are examined in isolation whereas in real life most patients take multiple drugs at the same time. A similar example may be estimating the effect of various advertising tools in isolation (say, on social media, with online search, with online retailers, and so on) whereas in real life a mix of them would be implemented.

Data analysts need to think about such potential issues with external validity, both when designing an experiment and when concluding from the results of an experiment. For example, they may build in interactions of various interventions into the experimental treatment. Or they may allow subjects to choose within an experiment, randomizing not participation but the opportunity to participate. Moreover, data analysts may draw conclusions from an experiment making use of the results of other analyses, too. For example, they may have access to the results of many experiments carried out under different circumstances. Or they may collect data not only from the experiment with random assignment but also in a similar situation without random assignment and allowing selection. An example of the last of these is the **Working from home and employee performance** case study, that examined how outcomes change after employees are offered the choice to work from home, allowing for self-selection.

We can conclude that designing and analyzing experiments is not easy. External validity of any analysis is bound to be imperfect. Careful design and the analysis of data from multiple sources may help mitigate some of the issues. And, even with such imperfections, well-designed and well-implemented experiments can be very informative about what to expect from a future intervention.

## **20.A6 CASE STUDY – Working from Home and Employee Performance**

### *External validity and business decision*

The management of the company wanted to learn whether and how much the company can benefit from letting employees work from home four days a week. Before the experiment it expected substantial savings on office space, but it was worried that employee performance may decline because of the lack of control. The results of the experiment convinced the management that, instead, working from home substantially increased the retention of employees and increased their performance, on average. These results were unexpected for the management and convinced them that letting employees work from home was a good business decision.

However, the positive average effects may have hidden very heterogeneous individual effects. Recall that it is impossible to know individual treatment effects because we don't know the counterfactual outcomes. Instead, the analysts examined variation in individual performance during the experiment compared to their performance before the experiment. Doing so, they uncovered substantial variation in the treatment group. Some employees increased their performance a lot when working from home, others increased their performance only a little, and yet others decreased their performance. This large variation suggests that maybe not everybody worked better from home. So making everyone work from home was perhaps not a good idea.

Instead, the management decided to allow employees to choose whether they wanted to work four days a week from home and one day in the office (as in the experiment), or work in the office all five days. The employees who were allowed to choose included the subjects of the experiment, too. About half of the treatment group chose to go back to the office. These switchers tended to have lower performance from home when compared to their performance before the experiment. Similarly, about half of the non-treatment group chose to work from home. Of the employees who did not volunteer for the experiment, 10 percent chose to work from home. These patterns of switching suggest that employees learned about whether working from home is good for them, either from their own experience (the treatment group) or the experience of their peers (the other employees).

Analyzing the performance of all employees revealed that those who chose to work from home increased their performance by more than the estimated average effect in the experiment. This suggests that self-selection into working from home resulted in even larger gains for the company than what was expected after the experiment. The experiment carried out random assignment to overcome self-selection that may bias the effect estimates. However, the same self-selection turned out to be important when the policy was implemented.

What have we learned from this experiment? Most importantly, a company saved costs and improved worker retention and performance because of the results of a well-designed and wellimplemented experiment. The results of the experiment were surprising to the management, showing that experiments can lead to new insights. On the substance, we learned that many, but not all, employees work better from home, at least in the jobs covered in the experiment.

On the methods side, we have seen that many details need to be addressed in a field experiment. Besides making sure that assignment was random, the experimenters had to keep track of all subjects using admin data of the firm and additional surveys. Using this data, we could estimate the effect of the intervention on outcomes and check covariate balance. The careful data collection helped minimize the prevalence of missing values and provided ways to address several potential issues with internal validity. Moreover, the analysts didn't stop at establishing internally valid effect estimates. Instead, they went on to describe how the management could use the results in their business decisions and what the effects of those decisions were.

### **Review Box 20.10 External validity of experiments**

- *•* External validity of an experiment is high if its conclusions hold for the decision situation we are interested in.
- *•* The usual threats to external validity are relevant here, too: the conclusions may differ for different time periods, locations, and kinds of subjects.
- *•* In addition, the experimental situation may include features that ensure higher control and thus higher internal validity but make it different from the situation we are interested in.

### **20.13 Main Takeaways**

Designing and implementing good experiments is hard: it needs thinking, experience, and a lot of work.

- *•* If implemented well, controlled experiments with random assignment allow to estimate the average treatment effect.
- *•* Experiments need to have both high internal validity and high external validity to help decisions.

## **PRACTICE QUESTIONS**

- **1.** What's A/B testing? What's a field experiment? What's a survey experiment? Give an example for each.
- **2.** With a binary treatment variable in mind, list two examples for rules that lead to random assignment in practice and two examples for rules that don't. What's wrong with the latter two rules?
- **3.** When do we say that the covariates in experimental data are balanced? How can we check that?
- **4.** When do we say that compliance in an experiment is perfect? What's a one-sided non-compliance?
- **5.** What's the average intent-to-treat effect? When is it the same as the average treatment effect and when is it different?
- **6.** When do we say that the estimated effect of an intervention has high internal validity? Give an example for high internal validity and one for low internal validity.
- **7.** What do you expect to happen to the slope coefficient estimate on the treatment variable in a regression if you include covariates and assignment is random (and compliance perfect)? Why?
- **8.** What do you expect to happen to the slope coefficient estimate of the treatment variable in a regression if you include covariates and assignment is *not* random? Why?
- **9.** When do we say that an intervention has spillovers? Give two examples.
- **10.** When do we say that the estimated effect of an intervention has high external validity? Give an example for high external validity and one for low external validity.
- **11.** Design an experiment that could tell the expected effect of substituting lectures in Data Analysis with online lectures. Be specific about the subject pool, the outcome, the intervention, assignment, how you would measure the outcome, and so on. Would your design be robust to potential spillovers?
- **12.** Design an experiment that could show the expected effect of extra tutoring in Data Analysis. Be specific about the subject pool, the outcome, the intervention, assignment, how you would measure the outcome, and so on. Should you be concerned about non-compliance?
- **13.** You are asked by the admissions officer of your university to help design a webpage for the admissions website. Experts in the area came up with various competing ideas of what the website should look like. Your task is to evaluate those ideas. How would you design an experiment that could do that?
- **14.** The management of the company you work for is thinking about introducing free coffee and free lunch sandwiches for all employees. (The company has many offices.) Design an experiment that could assess the effect of this on the morale and retention of employees. Should you worry about spillovers in your experiment? If yes, in what way would it affect your estimates and could you do anything about it? If not, why not?
- **15.** Design an experiment to evaluate the effect of nicotine patches on quitting cigarette smoking. Be explicit about who the subjects of the experiment would be and how you would recruit them. Define the outcome variable and discuss how you would measure it. Would you have to

worry about non-compliance? If yes, how would you address this? What if you can't address it? Would you have to worry about placebo effects, when the treatment group may change their behavior simply because of being part of the intervention? If yes, how would you address this? Finally, would you have to worry about missing outcome data at the end of the experiment? If yes, how would you address it?

## **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the data of the **Working from home and employee performance** case study. Estimate the effect on phone calls among employees who didn't quit. Compare these to the estimates in Table 20.3. Interpret both coefficients, and explain what their difference means. [\*]
- **2.** Use the data of the **Working from home and employee performance** case study. First, estimate the effect on phone calls (among order takers) but include the number of phone calls in the pre-treatment period. Second, in addition, include all of the variables in Table 20.1 except the age of the youngest child (that is defined only for those with children). Compare the effect estimates and their standard errors, and explain what you find. [\*]
- **3.** Consider the formula for sample size calculation in Under the Hood section 20.U2, and calculate the expected number of ads in our **Fine tuning social media advertising** case study. Calculate the expected number by altering assumptions. [\*]
- **4.** Think about a simple problem with two alternative solutions, A and B. Design and carry out an online A/B testing experiment (or at least a pilot version). Describe the process, the choices you had to make, and the result. [\*\*]
- **5.** The study "Put Your Money Where Your Butt Is: A Commitment Contract for Smoking Cessation" evaluates a field experiment carried out in the Philippines to see what helps people quit smoking. The experiment had a randomized control group and two treatment arms: nasty pictures ("cue cards") and, more importantly, a "commitment device": treated people were encouraged to set aside money that they would get back at the end of the experiment, but only if they passed a urine test showing that they quit smoking. Find the study (the World Bank discussion paper is ungated), and summarize the experiment in less than one page. Find the data (Stata file cares1yr\_preanalysis. data available at ICPSR). Estimate the intent-to-treat effect at the 1-year horizon without covariates and assuming missing outcomes at random; then with covariates (latter is in col (4) in table 4; variables for the two treatment arms are "cues" and "treament"; outcome is passedtest\_1yr). Discuss what you find. [\*\*]

## **REFERENCES AND FURTHER READING**

The case study on the effects of working from home is based on Bloom et al. (2015).

On experiments, useful readings include Jadad & Enkin (2009), Gerber & Green (2013) and the practical tool collection in Duflo et al. (2008). Cai & Szeidl (2017) assess the role of relationships between small businesses in China and illustrate many issues in designing experiments. Bandiera et al. (2011) is a nice review article that discusses field experiments within firms. Banerjee & Duflo (2011) is an excellent popular book that discusses field experiments in economic and social policy in developing countries. On an experiment regarding smoking, see Giné et al. (2010). Luca & Bazerman (2020) discuss how internet companies use experiments.

We already mentioned Salsburg (2001), it is a wonderful book on the history of statistics, including a great discussion on how the idea of random assignment in experiments emerged.

## **20.U1 UNDER THE HOOD: LATE: THE LOCAL AVERAGE TREATMENT EFFECT**

With random assignment but imperfect compliance, we can uncover the average intent-to-treat effect (AITTE) for all subjects but not the average treatment effect (ATE) for all subjects. However, as we discussed in Section 20.7, we can uncover the average treatment effect on those who would comply with the assignment. That effect is called the local average treatment effect, or LATE.

Some notation. Let the outcome be *y*, assignment to treatment *w* (*w* = 1 if assigned to the treatment group, *w* = 0 if assigned to the non-treatment group), and let actual treatment be *x* (*x* = 1 if ends up being treated, *x* = 0 if not). Let's allow for both kinds of non-compliance: some subjects assigned to treatment (*w* = 1) comply and end up being treated (*x* = 1) but some don't (*x* = 0); some subjects assigned to non-treatment (*w* = 0) comply and end up being untreated (*x* = 0) but others don't (*x* = 1). And let *p* be the proportion treated among subjects assigned to treatment (those that comply), and let *q* be the proportion of those that are treated among subjects assigned to non-treatment (here these don't comply). As formulae:

$$p = Pr[x = 1 | w = 1] \quad (20.4)$$

$$q = Pr[x = 1 | w = 0] \quad (20.5)$$

The average intent-to-treat effect (AITTE) is the average effect of being assigned to treatment, with this average defined across all subjects. Because assignment is random, we can get a good estimate of the AITTE by comparing the average observed outcomes among subjects assigned to treatment (*w* = 1) and subjects assigned to non-treatment (*w* = 0):

$$AITTE \approx E[y|w = 1] - E[y|w = 0] \quad (20.6)$$

From this AITTE estimate we can get a LATE estimate by scaling it up with the difference in compliance rate between the two groups:

$$LATE = \frac{AITTE}{p - q} \approx \frac{E[y|w = 1] - E[y|w = 0]}{Pr[x = 1|w = 1] - Pr[x = 1|w = 0]} \quad (20.7)$$

This general formula gives back the simpler case we discussed in Section 20.7 with one-sided non-compliance. Using our notation there we had *p* = 0*.*5 and *q* = 0 so *LATE* = *AITTE* <sup>0</sup>*.*<sup>5</sup> <sup>=</sup> <sup>2</sup>*×AITTE*.

### **20.U2 UNDER THE HOOD: THE FORMULA FOR SAMPLE SIZE CALCULATION**

In this section we show the most widely used formula for the minimum number of observations to achieve a pre-determined level of significance and a pre-determined level of power. In particular, we show the formula that we need to discover an average outcome difference of a particular magnitude between the treatment group and the control group.

Let's use the following notation. Let the mean outcome in the treated group be *m*1, and let the mean outcome in the untreated group be *m*0. The standard deviation of the outcome variable is *σ*. We want to test the following null hypothesis against the following alternative hypothesis:

$$H_0: m_1 - m_0 = 0 \quad (20.8)$$

$$H_A: m_1 - m_0 \neq 0 \quad (20.9)$$

Let's pick a 5% level of significance: we tolerate a 5% chance of a false positive. Let's pick the usual level of power, 80%: we want to avoid a false negative with at least an 80% chance – in other words, we allow for 20% or less chance for a false negative. To be more precise, we can make sure the power is 80% against a specific alternative instead of the general one we specified above in *HA*. The specific alternative is that, instead of zero, the difference is exactly what we assume for it, *<sup>m</sup>*<sup>1</sup> *− <sup>m</sup>*0.

We set the number of treated and untreated observations to be the same (*n*<sup>0</sup> = *n*1) and the total number of observations is *n* = *n*<sup>0</sup> + *n*1.

Then the number of observations (*n*) we need can be computed using the two means (*m*<sup>1</sup> and *m*0) and the standard deviation (*σ*) by the following formula:

$$n = 4\sigma^2 \times \left( \frac{1.96 + 0.84}{m_1 - m_0} \right)^2 \quad (20.10)$$

In this formula, 1.96 corresponds to the 5% level of significance we set (the inverse normal distribution of 0.025 is 1.96, and 0.025 is half of the 5% on each side of the two-sided alternative), and 0.84 corresponds to the 80% level of power we set (the inverse normal distribution of 0.2 is 0.84).

More generally, we can have any level of significance *α* and any level of power *β*; the corresponding values of the inverse normal distribution are denoted by *<sup>t</sup><sup>α</sup>/*<sup>2</sup> and *<sup>t</sup>*<sup>1</sup>*−<sup>β</sup>* . The formula for *<sup>n</sup>* is then

$$n = 4\sigma^2 \times \left( \frac{t_a/2 + t_{1-\beta}}{m_1 - m_0} \right)^2 \quad (20.11)$$

Finally, let's look at the case when the outcome variable is binary so that its average is a proportion. Let's call the proportion of 1s among treated observations *r*1, and let's call the proportion of 1s among untreated observations *r*0. Then we look at the hypotheses

$$H_0: r_1 - r_0 = 0 \quad (20.12)$$

$$H_A: r_1 - r_0 \neq 0 \quad (20.13)$$

Here, the problem becomes simpler, because we can easily derive the standard deviation (*σ* in the formula). The overall proportion of 1s is *r* = *r*1*/*2 + *r*0*/*2, and *σ* = √ *<sup>r</sup>*(<sup>1</sup> *− <sup>r</sup>*). For a 5% level of significance and an 80% power, the formula is

$$n = 4r(1 - r) \left( \frac{1.96 + 0.84}{r_1 - r_0} \right)^2 \quad (20.14)$$

You are invited to verify that this formula gives approximately 1.7 million for the required number of observations with the initial assumptions in our **Fine tuning social media advertising** case study (*r*<sup>1</sup> = 0*.*0006, *r*<sup>0</sup> = 0*.*0005).