# **6 Testing Hypotheses**

**How to formulate a hypothesis, and how to use evidence in the data to help decide if we can maintain or reject it**

#### **Motivation**

You want to know whether online and offline prices differ in your country for products that are sold in both ways. You have access to data on a sample of products with their online and offline prices. How would you use this data to establish whether prices tend to be different or the same for all products?

You have conducted an experiment to see whether a new design for the online ad of your product would yield more customers purchasing your product. In your experiment, customers were randomly chosen to see one of the two versions of the ad. You have data on whether each customer followed up and made a purchase decision. You see more follow-ups for those who saw the new version in your data, but the follow-up rates are very small to begin with, and their difference is not very large. How can you tell from this evidence whether to expect the new version to result in more follow-ups in the future?

Generalizing the results of our analysis from the data we have to the situation we care about can be carried out in a more focused way than we discussed in the previous chapter. One such focused approach uses a statistic (e.g., a difference in two means) computed from our data to see whether its true value is equal to something we assume (e.g., the difference is zero). This is called hypothesis testing: using results in the data to see if we have enough evidence to tell whether a hypothesis (the two means are equal) is wrong (they are not equal) or whether we don't have enough evidence (they may be equal).

This chapter introduces the logic and practice of testing hypotheses. We describe the steps of hypothesis testing and discuss two alternative ways to carry it out: one with the help of a test statistic and a critical value, and another one with the help of a p-value. We discuss how decision rules are derived from our desire to control the likelihood of making erroneous decisions, and how significance levels, power, and p-values are related to the likelihood of those errors. We focus on testing hypotheses about averages, but, as we show in one of our case studies, this focus is less restrictive than it may appear. The chapter covers one-sided versus two-sided alternatives, issues with testing multiple hypotheses, the perils of p-hacking, and some issues with testing on Big Data.

The main case study in this chapter, **Comparing online and offline prices: testing the difference**, is based on the billion-prices dataset we described in Chapter 1, Section 1.B1. This data includes online and offline prices of selected products sold by selected retailers. The data we analyze in this case study is for retailers in the United States. The question we test is whether online and offline prices are the same, on average. In addition, we continue the case study called **Testing the likelihood of loss on a stock portfolio** we started in Chapter 5. In this case study we ask about the probability of a large loss on an investment portfolio, using the sp500 dataset. Here our question is whether such losses are likely to occur more frequently than a threshold frequency that we can tolerate.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* formulate a null and an alternative hypothesis that correspond to the question you want to answer;
- *•* think in terms of false positives and false negatives;
- *•* understand the logic of hypothesis testing with the help of a test statistic and a critical value;
- *•* carry out hypothesis testing with the help of a p-value;
- *•* interpret the result of a hypothesis test;
- *•* understand the additional issues that arise with testing multiple hypotheses from the same data.

# **6.1 The Logic of Testing Hypotheses**

A hypothesis is a statement about a population, or general pattern. Testing a hypothesis amounts to gathering information from a dataset and, based on that information, deciding whether that hypothesis is false or true in the population, or general pattern.

Thus, **hypothesis testing** means analyzing the data at hand to make a decision about the hypothesis. Two decisions are possible: rejecting the hypothesis or not rejecting it. We reject the hypothesis if there is enough evidence against it. We don't reject it if there isn't enough evidence against it. We may have insufficient evidence against a hypothesis either if the hypothesis is true or if it is not true but the evidence is weak. Rejecting a hypothesis is a more conclusive decision than not rejecting it; we'll discuss this asymmetry more in the next section.

Testing a hypothesis is a way of making an inference, with a focus on a specific statement. As with any kind of inference, we have to assess external validity, too: the extent to which the population, or general pattern, represented by our data is the same as the population, or general pattern, we are truly interested in.

Hypothesis testing is a formal procedure. It is educational to break that procedure into specific steps. In what follows, we'll describe the steps we suggest to follow.

The first step is defining the statistic that would answer our question. Recall that a statistic is anything whose value can be computed from data. Often the statistic that would answer our question is an average, or the difference between two average values. In fact, we'll focus on averages in this chapter.

For convenience, let's call this statistic *s*. We are interested in the true value of *s*, which is its value in the population, or general pattern, our data represents. Let's denote this true value by *strue*. The value of the statistic in our data is its estimated value, denoted by a hat on top, ˆ*s*.

For example, we may look at data from an **experiment** that presented some of the potential customers of a company the old version of an online ad and other potential customers a new version. Our question is whether the new version is different in terms of how many people follow up and visit the website of the company after being presented one of the two versions of the ad. Here the statistic is the difference in the follow-up frequency in the two groups of people. If we denote the follow-up rate among customers who saw the old version as *rold* and among customers who saw the new version as *<sup>r</sup>new*, the statistic we are interested in is *<sup>s</sup>* <sup>=</sup> *<sup>r</sup>new − <sup>r</sup>old*

Or, we may use company data on firm growth rates (e.g., in terms of sales), and the age of their managers, to learn if firms with a young manager tend to grow at a different rate than firms with an old manager. Here the statistic is the difference in average growth between firms with older managers and firms with younger managers: *<sup>s</sup>* <sup>=</sup> *growthyoungmanager − growtholdmanager*.

It is good practice to pause at this point and, as a second step, think about external validity. Having defined the statistic that translates our question into something we can compute from our data, we should get a sense of whether, and to what extent, that statistic in the data is generalizable to the situation we care about. This amounts to defining the population, or general pattern, our data represents, and making sure we understand how it compares to the population, or general pattern we are interested in. Fortunately, we don't need the two to be similar in every respect. The question is whether the value of the statistic is the same in the two. If there is very little chance that the two are similar it makes little sense to continue with the analysis.

If our data on firms with growth rates and the age of their managers was collected in a country that has very different cultural norms about age than our country, whatever age-related differences we may find in our data would have low external validity for our country. In that case we may decide not to use that data to learn about whether firms with younger versus older managers grow at the same rate in our country. Or, we may uncover that the firms in our data are all very small, whereas we are interested in the growth of medium-sized firms. Here, too, external validity of our findings may be low for the kinds of firms we care about, and we may decide not to go ahead with the analysis using this particular data. On the other hand, we may conclude that external validity may be high enough from the viewpoint of the patterns of association between manager age and firm growth rate, thus the general pattern represented by the firms in our data and what we care about may be similar. In this case we should go ahead with our analysis. As we'll see, it makes sense to return to external validity at the end of the process, to qualify the results if necessary.

In our example of testing the new versus old version of an online ad, we are interested in whether the new version would result in more follow-ups among customers in the future. Thus, we need to think about whether the customers in our experiment are a representative sample of our future customers, and whether the circumstances during the experiment are similar to what future customers would face. To be more precise, the sample and the circumstances need to be similar in the experiment and the future roll-out of the ad in terms of the new versus old follow-up rate difference.

We shall discuss the other steps in detail in the following sections of this chapter.

# **6.A1 CASE STUDY – Comparing Online and Offline Prices: Testing the Difference**

#### *Question, data, statistics, external validity*

The general question of this case study is whether online and offline prices of the same products tend to be different. We use the billion-prices dataset from the Billion Prices project. We introduced this data earlier, in Chapter 1. It contains the online and offline price of the same product measured, ideally, at the same time, in various countries over various years. In this case study we use data from the United States, and we include products with their regular prices recorded (as opposed to sales or discounted prices). This data was collected in 2015 and 2016; it includes the online and offline prices of 6439 products (after dropping three products with extreme values that are likely errors).

The general question of the case study is whether online and offline prices of the same products tend to be different. The "tend to be" part of the question is vague. We can turn this into various statistics. We choose the average, both because it's an intuitive statistic of central value (Chapter 3, Section 3.6), and because the tools of statistical inference are best used for the average. Alternatives to the mean of the price differences may be the median or the mode of the online and offline price distributions, but we don't consider those statistics in this chapter.

Thus, our statistic is the average of the difference of the online versus offline price. Each product *i* has both an online and an offline price in the data, *p<sup>i</sup>,online* and *p<sup>i</sup>,offline*. Let the variable *pdiff* denote their difference:

$$p_{diff}_i = p_{i,online} - p_{i,offline} \quad (6.1)$$

Then, the statistic with *n* observations (products) in the data, is

$$\hat{s} = \overline{pdiff} = \frac{1}{n} \sum_{i=1}^n (p_{i,online} - p_{i,offline}) \quad (6.2)$$

Note that the average of the price differences is equal to the difference of the average prices; thus this *s* statistic also measures the difference between the average of online prices and the average of offline prices among products with both kinds of price: <sup>1</sup> *n* ∑*n i*=1 (*p<sup>i</sup>,online − <sup>p</sup><sup>i</sup>,offline*) = *n i*=1 *<sup>p</sup><sup>i</sup>,online − n i*=1 *p<sup>i</sup>,offline*.

∑*n* ∑*n* The mean difference is *−*0.05 US dollars: online prices are, on average, 5 cents lower in this data.

$$\hat{s} = -0.05 \quad (6.3)$$

There is substantial spread around this average: the standard deviation of the price differences is 10 US dollars. But that larger spread is due to a few very large price differences, in both directions. The minimum price difference is *−*380 US dollars, the maximum is +415 US dollars. At the same time, 5593 (87%) of the 6439 products in this data have the difference within *±*<sup>1</sup> dollars. Furthermore, 4112 (64%) have the exact same online and offline price.

To get a sense of how the distribution looks, let's look at the histogram. Figures 6.1a and 6.1b show the histograms of the same distribution, except the first one has all observations and shows the distribution over its entire range, while the second one includes observations within a *±*<sup>5</sup> dollar price difference. Except for how large the range is, the first histogram shows little of the features of the distribution; the second one is more informative. It shows the large spike at zero, which corresponds to the fact that 64% of the products in this data have the exact same online and offline price. In addition, this histogram suggests that the distribution is not perfectly symmetrical. Indeed, 25% of the products have a lower online price and 11% have a higher online price. This asymmetry shows up in another way: the distribution is slightly skewed with a longer left tail (the median is zero, so the mean–median difference is negative).

![](_page_4_Figure_2.jpeg)

**Figure 6.1** The distribution of online–offline price differences

**Note:** The distribution of the difference of the online and offline prices of the same products. Mean = *−*0.05, Std.Dev. = 10.0, Median = 0.

**Source:** billion-prices dataset. US retailers in 2015–2016, sales and promotions excluded. N=6439.

After having defined the statistic of interest and calculated its value from the data, let's review what we know about the source of this data so we can get some sense of whether we can generalize the average price difference in this data to a situation we care about. As we discussed in Chapter 1 this data includes 10 to 50 products in each retail store included in the survey (which are the largest retailers in the USA that sell their products both online and offline). The products were selected by the data collectors in offline stores, and they were matched to the same products the same stores sold online. The products in the data may not represent all products sold at these stores. While there is no particular reason to suspect that online–offline price differences are different for other kinds of products, we can't rule out that possibility. Thus, strictly speaking, the general pattern of the statistic represented by this data is the average online–offline price differences in large retail store chains for the population of the kinds of products that data collectors would select with a high likelihood.

That's a rather narrow population. Instead, we would want to further generalize the findings to another general pattern of interest, such as the online–offline price differences among all products in the USA sold both online and offline by the same retailers. This extra step of generalization is best thought of as a question of external validity. External validity is high if the distribution of price differences among the products represented in our data is similar to that more general pattern among all products that are sold both online and offline in the USA.

Of course, we may care about the online–offline price difference in another country or a different year (the data was collected in the USA in 2015–2016). For that additional step of generalization, the question is whether the general patterns that determine the average price difference in the country and the year of interest are similar to the USA in 2015–2016. For now, we assume that that's the case and continue with our analysis. We shall return to the external validity of our findings at the end of the case study.

# **6.2 Null Hypothesis, Alternative Hypothesis**

After specifying the statistic that helps answer our question, and after convincing ourselves that the statistic computed from our data may help answer the question in the situation we truly care about, the next step is formally stating the question in hypotheses. More specifically, we need to state two competing hypotheses, of which only one can be true. The first one is the **null hypothesis**, denoted as *H*0, and also simply called the null. The second one is the **alternative hypothesis**, denoted as *HA*, and called the alternative for short. These hypotheses are formulated in terms of the unknown **true value** of the statistic. This is statistical inference (Chapter 5), so the true value means the value in the population, or general pattern represented by our data. The null specifies a specific value or a range of values, while the alternative specifies other possible values. Together, the null and the alternative should cover all possibilities we are interested in.

With our definition of statistic *s*, the most widely examined null and alternative hypotheses are the following:

$$H_0: s_{\text{true}} = 0 \quad (6.4)$$

$$H_0: s_{true} = 0 \quad (6.4)$$

$$H_A: s_{true} \neq 0 \quad (6.5)$$

The null says that the true value of the statistic is zero; the alternative says that it's not zero. Together, these cover all logical possibilities for the true value of the statistic.

It may seem odd to have *H*0:*strue* = 0 when, presumably, we analyze the data because we suspect that the true value of *s* is not zero (online and offline prices may differ on average; companies with younger managers may grow at a different rate, on average). This seemingly twisted logic comes from the fact that testing a hypothesis amounts to seeing if there is enough evidence in our data to reject the null. It is sometimes said that the null is protected: it should not be too easy to reject it otherwise the conclusions of hypothesis testing would not be strong.

As we introduce the concept of hypothesis testing, it is helpful to relate its logic to the logic of a criminal court procedure. At court the task is to decide whether an accused person is guilty or innocent of a certain crime. In most modern societies the starting point is the assumption of innocence: the accused person should be judged guilty only if there is enough evidence against their innocence. This is so even though the accused person was brought before court presumably because there was a suspicion of their guilt. To translate this procedure to the language of hypothesis testing, *H*<sup>0</sup> is that the person is innocent, and *H<sup>A</sup>* is that the person is guilty.

Medical tests are another instructive example. When testing whether a person has a certain medical condition, the null is that the person does not have the condition (healthy), and the alternative is that they have it (sick). The testing procedure amounts to gathering information to see if there is evidence to decide that the person has the condition.

The case when we test if *<sup>H</sup>A*:*strue ̸*<sup>=</sup> <sup>0</sup> is called a **two-sided alternative** as it allows for *<sup>s</sup>true* to be either greater than zero or less than zero. For instance, we focus on the difference in online and offline prices, with *H*<sup>0</sup> being the equality. In such a case we are not really interested if the difference is positive or not, or whether it is negative or not.

The other case is working with a **one-sided alternative**, when we are indeed interested if a statistic is positive. The null and the alternative should be set up so that the hypothesis we are truly interested in is in the alternative set. So when we want to know if *strue* is positive, we want to put *<sup>s</sup>true <sup>&</sup>gt;* <sup>0</sup> in the alternative thus, making the null *<sup>s</sup>true ≤* <sup>0</sup>:

$$H_0: s_{\text{true}} \leq 0 \quad (6.6)$$

$$H_A: s_{true} > 0 \quad (6.7)$$

For reasons that we'll see later, the null needs to contain the equality sign, and the alternative should contain the strict inequality.

An example where a one-sided alternative would make sense is the likelihood of large losses on a portfolio in the **Testing the likelihood of loss on a stock portfolio** case study. There we want to know if this likelihood is greater than a threshold value. In other words, we want to know if the difference of the likelihood and the threshold value is greater than zero.

### **Review Box 6.1 Null hypothesis, alternative hypothesis**

- *•* To carry out a test we need to have a clearly stated null hypothesis ("the null," *<sup>H</sup>*0) and a clearly stated alternative hypothesis ("the alternative," *HA*).
- *• <sup>H</sup>*<sup>0</sup> and *<sup>H</sup><sup>A</sup>* are statements about the true value of the statistic (the value in the population, or general pattern, represented by our data).
- *•* A typical null–alternative pair with a two-sided alternative is *<sup>H</sup>*0:*strue* <sup>=</sup> <sup>0</sup>*, <sup>H</sup>A*:*strue ̸*<sup>=</sup> <sup>0</sup>.
- *•* A typical null–alternative pair with a one-sided alternative is *<sup>H</sup>*0:*strue ≤* <sup>0</sup>*, <sup>H</sup>A*:*strue <sup>&</sup>gt;* <sup>0</sup>.
- *•* Together, the null and the alternative cover all possibilities (or all interesting possibilities).
- *•* Statistical testing amounts to producing evidence from the data and seeing if it's strong enough so we can reject the null.

### **6.3 The t-Test**

After introducing the logic of hypothesis testing, let's dive into the actual process. In this chapter we focus on one specific test, called the **t-test**. This testing procedure is based on the **t-statistic** that we'll introduce in this section.

Following the logic of hypothesis testing, we start from the assumption that the null is true and thus *strue* = 0. Then we look at the evidence to see if we want to reject this null or maintain our assumption that it's true. Intuitively, the evidence we look for is how far the estimated value of the statistic, ˆ*s*, is from zero, its hypothesized value. We reject the null if the distance is large – i.e., if the estimate is far from its hypothesized value. Conversely, we do not reject the null if the estimate is not very far – i.e., when there is not enough evidence against it. How far is far enough for rejecting requires a measure of the distance. That measure is the t-statistic that we'll introduce here.

More generally, the t-statistic is a **test statistic**. A test statistic is a measure of the distance of the estimated value of the statistic from what its true value would be if *H*<sup>0</sup> were true.

Consider *<sup>H</sup>*0:*strue* <sup>=</sup> <sup>0</sup>*, <sup>H</sup>A*:*strue ̸*<sup>=</sup> <sup>0</sup>, where *<sup>s</sup>* is an average, or the difference of that average from a number, or a difference of two averages. The null and alternative are about the true value of the statistic: *strue*. Our data contains information to compute the estimated value of the statistic: ˆ*s*. The t-statistic for this hypotheses uses the estimated value ˆ*s* and its standard error:

$$t = \frac{\hat{s}}{SE(\hat{s})} \quad (6.8)$$

$$t = \frac{\bar{x}}{SE(\bar{x})} \quad (6.9)$$

When ˆ*s* is the average of a variable *x* minus a number, the t-statistic is

$$t = \frac{\bar{x} - \text{number}}{SE(\bar{x})} \quad (6.10)$$

When ˆ*s* is the difference between two averages, say, ¯*x<sup>A</sup>* and ¯*xB*, the t-statistic is

$$t = \frac{\bar{x}_A - \bar{x}_B}{SE(\bar{x}_A - \bar{x}_B)} \quad (6.11)$$

In the first two formulae, the denominator is the SE of average *x*, something that we know how to estimate in two ways, by bootstrap or by formula (Chapter 5, Sections 5.6 and 5.7). In the last formula we have something different: the SE of the difference of two averages. We haven't discussed ways to estimate it, although the intuition behind the bootstrap suggests that that may be an appropriate method. Moreover, there is a formula for it as well that makes use of the potentially different standard deviations of *x* in the two groups. Fortunately, we don't need to learn that formula as all statistical software we use has it built in and uses it when carrying out such a test.

The sign of the t-statistic is the same as the sign of ˆ*s*. If ˆ*s* is positive, the t-statistic is positive; if ˆ*s* is negative, the t-statistic is negative. The magnitude of the t-statistic measures the distance of ˆ*s* from what *strue* would be if the null were true. The unit of distance is the standard error. For example, the t-statistic is one (or negative one) if ˆ*s* is exactly one standard error away from zero.

#### **Review Box 6.2 The t-test**

- *•* The t-test is a procedure to decide whether we can reject the null.
- *•* The t-test is designed to test hypotheses about the mean of a variable.
- *•* The t-statistic transforms the original statistic of interest into a standardized version.
- *•* When the question is whether the mean of a variable is equal to zero, the t-statistic is *t* = ¯*x SE*(¯*x*)
- *•* When the question is whether the mean of a variable is the same in group A and group B, the t-statistic is *t* = ¯*xA−*¯*x<sup>B</sup> SE*(¯*xA−*¯*xB*)

### **6.4 Making a Decision; False Negatives, False Positives**

The following step is making a decision: either rejecting the null or not rejecting it. In hypothesis testing this decision is based on a clear rule specified in advance. Having such a decision rule makes the decision straightforward.

A clear rule also makes the decision transparent, which helps avoid biases in the decision. That's important because biases may occur, sometimes unconsciously. Unfortunately, we humans are often tempted to use evidence to support our pre-existing views or prejudices. If, for example, we think that firms with younger managers tend to grow faster, we may pay more attention to the evidence that supports that belief than to the evidence against it. In particular, we may be tempted to say that the estimated growth rate difference ˆ*s* is large enough to reject the null, because we believe that the null isn't true. Clear decision rules are designed to minimize the room for such temptations.

To be specific, the decision rule in statistical testing is comparing the test statistic to a **critical value**. The critical value thus tells us whether the test statistic is large enough to reject the null. The null is to be rejected if the test statistic is larger than the critical value; the null is not to be rejected if the test statistic isn't larger than the critical value. To be transparent, we need to set the critical value before looking at the test statistic. As that is impossible to document, the practice is to use a commonly accepted critical value.

But how to select the critical value? Or, more to the point, why is a particular critical value commonly used for a test?

To answer that question, we first need to understand that the critical value reflects a preference for how conservative we want to be with the evidence. If we set the critical value high, we require that far means very, very far. That makes rejecting the null hard. We often say that a choice for such a critical value is a conservative choice. If we set the value low, we consider not-so-far as far, too. That makes rejecting the null easier. That would be a lenient choice. The process of setting the critical value involves a trade-off between being too conservative or too lenient. To explore that trade-off we need to dig a little deeper into the consequences of the decision.

We can make one of two decisions with hypothesis testing: we reject the null or we don't reject the null. That decision may be right or wrong. There is no way to know if we are right or wrong when we make the decision. Nevertheless, we can think about these possibilities. We can be right in our decision in two ways: we reject the null when it is not true, or we do not reject the null when it is true. We can be wrong in our decision in two ways, too: we reject the null even though it is true, or we do not reject the null even though it is not true. Let's focus on the two ways of being wrong.

We say that our decision is a **false positive** if we reject the null when it is true. The decision is "false" because it is erroneous. It is "positive" because we take the active decision to reject the protected null. The language may seem familiar from medical testing: a result is "positive" if it suggests that the person has the condition that they were tested against (rather negative news in most cases …).

We say that our decision is a **false negative** if we do not reject the null even though it's not true. This decision is "negative" because we do not take the active decision and, instead, leave the null not rejected. In medical testing a result is "negative" if it suggests that the person does not have the condition that they were tested against (which often is rather good news …).

In formal statistical language, a false positive decision is called a **Type-I error** and a false negative decision is called a **Type-II error**.

Table 6.1 summarizes these possibilities.

**Table 6.1** Two ways to be right, and two ways to be wrong when testing a null hypothesis

|                       | Null hypothesis is true | Null hypothesis is false |
|-----------------------|-------------------------|--------------------------|
| Don’t reject the null | True negative (TN)      | False negative (FN)      |
|                       | Correct                 | Type- II error           |
| Reject the null       | False positive (FP)     | True positive (TP)       |
|                       | Type- I error           | Correct                  |

False positives and false negatives are both wrong, but they are not equally wrong. The way we set up the null and the alternative, wrongly rejecting the null (a false positive) is a bigger mistake than wrongly accepting it (a false negative). Thus, the testing procedure needs to protect the null: we want to reject it only if the evidence is strong. Therefore, the critical value is to be chosen in a way that makes false positives rare. But that is a balancing act. It would be easy to completely avoid false positives just by never making a positive decision: if we never reject the null we could not possibly reject it wrongly. That is, of course, not a useful procedure. Otherwise, false positives are always a possibility. The usual solution is to go for a very small chance for false positives.

Let's focus on a t-test for a null with a two-sided alternative, *<sup>H</sup>*0:*strue* <sup>=</sup> <sup>0</sup>, *<sup>H</sup>A*:*strue ̸*<sup>=</sup> <sup>0</sup>. (We shall return to cases with a one-sided alternative later, in Section 6.7.) A commonly applied critical value for a t-statistic is *±*2: reject the null if the t-statistic is smaller than *−*2 or larger than <sup>+</sup>2; don't reject the null if the t-statistic is between *−*2 and <sup>+</sup>2 (The precise critical value is 1.96, but for all practical purpose we can use the rounded value 2. To calculate precise estimates, we'll use 1.96.) That way the probability of a false positive is 5%.

Why? Answering this question is not easy, but we know everything already to do so. We can calculate the likelihood of a false positive because we know what the sampling distribution of the test statistic would be if the null were true. Recall, from Chapter 5, Section 5.2, that the sampling distribution of a statistic is its distribution across repeated samples of the same size from the same population. The sampling distribution of an average is approximately normal, its mean is equal to the true mean, and its standard deviation is called the standard error. The t-statistic has the average in its numerator, so that its distribution is also approximately normal, but its standard deviation is one because the denominator is the SE of ˆ*s*. (It turns out that with fewer than 30 observations, the normal approximation to the distribution of the t-statistic is not very good. Instead, under some specific circumstances, the distribution is closer to something called a t-distribution – hence the name of the t-statistic.)

Here we ask how the sampling distribution would look if the null hypothesis were true. In that case the distribution of the t-statistic would be standard normal: a normal distribution with mean zero and standard deviation of one. The mean would be zero because *strue* = 0 if the null were true. The standard deviation would be one because the t-statistic is standardized (Chapter 3, Section 3.6): it has the SE in the denominator.

By the properties of the standard normal distribution, the probability that the t-statistic is less than *−*2 is approximately 2.5%, and the probability that it is greater than <sup>+</sup>2 is also about 2.5%. Therefore the probability that the t-statistic is either below *−*2 or above <sup>+</sup>2 is 5% if the null is true. And that 5% is the probability of false positives if we apply the critical values of *±*2 because that's the probability that we would reject the null if it was true. Figure 6.2 illustrates these probabilities.

![](_page_9_Figure_7.jpeg)

**Figure 6.2** The probability of a false positive

**Note:** The sampling distribution of the test statistic when the null is true. The probability of a false positive is the sum of the areas marked blue. This false positive probability refers to the decision to reject the null if the t-statistic is larger than +2 or smaller than *−*2.

Based on the same argument, we can set other critical values that correspond to different probabilities of a false positive. If we make the critical values *−*2.6 and <sup>+</sup>2.6, the chance of a false positive is 1%. With critical values *−*1.6 and <sup>+</sup>1.6 it is 10%. While these other critical values are also used sometimes, the *±*2 critical value and the corresponding 5% chance is the conventional choice. That choice means that we tolerate a 5% chance for being wrong when rejecting the null.

So this is how data analysts avoid biases in their decision when testing hypotheses. They use the same *±*<sup>2</sup> critical value of the t-test regardless of the data and hypothesis they are testing. That gives a 5% chance of a false positive decision.

After the probability of a false positive, let's turn to false negatives. Fixing the chance of false positives affects the chance of false negatives at the same time. Recall that a false negative arises when we don't reject the null even though it's not true. We don't reject the null when the t-statistic is within the critical values. Can we tell how likely it is that we make a mistake by not rejecting it?

It shows what happens when, instead of what's stated in the null, the true value of the statistic is something else, contained in the alternative. In this case the distribution of the t-statistic is different from what it would be if the null were true. If the null were true, it would be centered around zero, shown by the bell curve on the left of Figure 6.3 for comparison. However, in reality, now the distribution is centered around a different value, which is 2.6 here. This is the bell curve on the right of Figure 6.3. The figure shows what happens when we apply the usual decision rule to reject the null if the test statistic falls outside the *±*<sup>2</sup> range but not otherwise. For comparison, the figure also shows what the distribution of the t-statistic would be if the null were true. The teal shaded area is the case when we reject the null, and we should (TP). The shaded purple area shows the probability that this decision would suggest not to reject the null, which would be a mistake here (FN).

![](_page_10_Figure_6.jpeg)

**Figure 6.3** The probabilities of a true positive and a false negative

**Note:** The left bell-shaped curve shows the sampling distribution of the t-statistic if the null were true. The right curve shows the sampling distribution when, instead, the true value of the test statistic is something else, here 2.6. TP, true positive; FN, false negative.

It turns out that the chance of a false negative depends on two things: how far the true value is from the value defined in the null hypothesis, and how large the sample is. We can see that if we think how Figure 6.3 would change under various scenarios. First, the further away the true value is from zero, the smaller the purple region. Thus the smaller the probability of a false negative. Second, the larger the sample, the smaller the purple region, again. So the probability of a false negative is smaller.

In the next section we'll build on all this and introduce an alternative way to make the decision – one that is easier in practice and involves fewer steps. Before that, let's introduce a few more concepts that are often used when testing hypotheses.

The probability of a false positive is called the **size of the test**. The maximum probability that we tolerate is the **level of significance**. When we fix the level of significance at 5% and end up rejecting the null, we say that the statistic we tested is significant at 5%. The probability of avoiding a false negative is the **power of the test**. Thus, we usually fix the level of significance at 5% and hope for a high power (i.e., a high probability of avoiding a false negative), which is more likely the larger the sample and the further away the true value is from what's in the null.

As we have seen, the power of the test is larger the further away the truth is from what we stated in the null and the more observations we have in our data. The power of the test means our ability to tell if the null is in fact not true. With high power (e.g., because of many observations) we have a good chance that we can reject the null if it's not true. In contrast, with low power (e.g., because of too few observations), we don't have a good chance to reject the null if it's not true.

Let's consider the example of the experiment that shows some potential customers the old version of an online ad and other potential customers the new version of the ad. Here the question is whether the new ad has a different effect. The statistic, as we discussed earlier, is the difference between the fraction of people who follow up to the product website after being presented the ad in the two groups. Translating the question into a null and a two-sided alternative, the null here is no difference, and the alternative is a difference. A false negative would be to decide that the follow-up rates are the same in the two versions when in fact they are different. If we have many subjects, a well-designed experiment has high power and would reject the null of no difference if there is indeed a difference. However, with too few subjects, even an otherwise well-designed experiment has low power. Thus, it would not reject the null even if the two versions are different in the follow-up rates. What's too few and what's many depend on a lot of things. We'll return to this question when we discuss the design of experiments in Chapter 20.

#### **Review Box 6.3 False positives, false negatives, size, significance, and power**

- *•* A false positive is a decision to reject the null hypothesis when it is in fact true.
- *•* A false negative is a decision not to reject the null hypothesis when it is in fact not true.
- *•* The level of significance is the maximum probability of a false positive that we tolerate.
- *•* The power of the test is the probability of avoiding a false negative.
- *•* In statistical testing we fix the level of significance of the test to be small (5%, 1%).
- *•* Tests with more observations have more power in general.

### **6.5 The p-Value**

The **p-value** makes testing substantially easier. In effect it saves us from the need to calculate test statistics and specify critical values. Instead, we can make an informed decision based on the p-value only.

The p-value informs us about the probability of a false positive. To be more precise, the p-value is the probability that the test statistic will be as large as, or larger than, what we calculate from the data, if the null hypothesis is true. Thus, the p-value is the smallest significance level at which we can reject *H*<sup>0</sup> given the value of the test statistic in the data. It is sometimes denoted by lowercase *p* or *<sup>P</sup> <sup>&</sup>gt;* test statistic, as in "*<sup>P</sup> <sup>&</sup>gt; |<sup>t</sup>|*" for a two-sided t-test. Because the p-value tells us the smallest level of significance at which we can reject the null, it summarizes all the information we need to make the decision. The p-value depends on the test statistic and the sampling distribution of the test statistic.

Let's say that we get a p-value of 0.04. That means that the smallest level of significance at which we can reject the null is 4%. In this case we should reject if our initially set target was 5% or higher. If, on the other hand, our initially set target was 1%, we shouldn't reject the null if we get a p-value of 0.04. If, instead, we get a tiny p-value of, say, 0.0001, we should reject the null if our initial target level is 10%, 5%, 1%, or even 0.1%.

To be transparent, we should set the level of significance before carrying out the test, as we explained earlier in Section 6.4. In practice, that means applying the convention of 5% or 1%.

The great thing about the p-value is that statistical software calculates it for us. Of course, to do so, we have to define the statistic and the null and alternative hypotheses. Then we just look at the p-value and reject the null if the p-value is below the pre-set level of significance (5% or 1%), and we don't reject it otherwise.

#### **Review Box 6.4 The p-value**

- *•* The p-value is the smallest significance level at which we can reject *<sup>H</sup>*<sup>0</sup> given the value of the test statistic in the sample.
- *•* More intuitively, it is the probability that the test statistic will be as large as, or larger than, what we calculate from the data, if the null hypothesis is true.
- *•* The p-value summarizes all the information in the data we need to make a decision when testing a hypothesis.
- *•* Reject the null if the p-value is less than the level of significance we set for ourselves (say, <sup>5</sup>%). Don't reject the null otherwise.

### **6.A2 CASE STUDY – Comparing Online and Offline Prices: Testing the Difference**

In our case study, the hypotheses are about whether the online versus offline price difference is zero on average in the population of products represented by the data:

$$H_0: s_{true} = \overline{pdf}_{true} = 0 \quad (6.12)$$

$$H_A: s_{true} = \overline{pdf}_{true} \neq 0 \quad (6.13)$$

Following usual practice, let's fix the level of significance at 5%. By doing so, we tolerate a 5% chance for a false positive. That is, we allow ourselves a 5% chance to be wrong if we reject the null hypothesis of zero average price difference. A 5% level of significance translates to *±*<sup>2</sup> bounds for the t-statistic.

The value of the statistic in the data is *−*0.054. Its standard error is 0.124. Thus the t-statistic is

$$t = \frac{-0.054}{0.124} = -0.44 \quad (6.14)$$

This is well within *±*<sup>2</sup>. Thus we don't reject the null hypothesis of zero difference. Doing so would be inconsistent with our goal to keep the probability of false positive below 5%. Thus we can't reject the hypothesis that the average price difference is zero in the population of products represented by the data.

So our decision is not to reject the null. That can be the result of two things. One: the null is true indeed, and online and offline prices are equal, on average, in the population of products represented by the data. Two: the null is not true, only we didn't have enough evidence against it in this data. While we can't tell which of these two is the case, we have evidence to help. Notably, note that our dataset is large, with over six thousand observations. Thus, the power of the test is likely high. A caveat is that the power may be low against very small alternatives: if the true average price difference was not zero but very close to zero. Taking these together, we got a small test statistic, and we couldn't reject the null hypothesis of no price difference. Thus either the null is true or, if it isn't true, the true price difference is tiny. That means that we can be quite certain that the average online–offline price difference is zero or very small in the population of products represented by our data.

We arrive at the same conclusion with the help of the p-value. The software calculated that the p-value of the test is 0.66. That means that there is a 66% chance that we could observe a price difference of this magnitude (or a larger one) if the null is true. It also means that the smallest level of significance at which we could reject the null is 66%. So we don't reject the null as this 66% is well over the 5% level of significance we have chosen. This is of course the same decision that we made with the t-statistic and the critical value.

Finally, note that we would arrive to a similar conclusion if, instead of carrying out a test, we just looked at the 95% confidence interval of the average price difference. We have all the ingredients to calculate that CI: average price difference in the data is *−*0.054, with SE = 0.124. Thus the 95% CI is

$$Cl_{95\%} = [-0.054 - 2SE, -0.054 + 2SE] = [-0.30, +0.19] \quad (6.15)$$

This CI contains zero. So the value of the true average price difference (the average price difference in the population of products represented by our data) may very well be zero.

In fact, the CI has more information than a p-value or a t-statistic. It also shows that it's very unlikely that the true average price difference is more than *−*30 cents or +20 cents.

This concludes our case study. From it, we learned that online and offline prices are, on average, very similar among the products represented by our data. Indeed, we can't reject our hypothesis that they are the same on average.

What does that imply for products we are interested in? For example, we can conclude that differences between online and offline prices of the same products are likely zero on average among all products in the USA that were sold by large retailers in the USA in 2015–2016. For this step of generalization, we need to assume that the products sampled in this dataset represent all products in those stores, at least in terms of the average online–offline price difference. Also, keeping in mind that we restricted our data to regular prices (without sales or promotions), we would need to assume that the average zero difference holds for sales and promotions if we wanted to generalize to them. Moreover, we need to assume that the retailers sampled in this data represent all larger retailers in the USA, at least in terms of the difference of their online versus offline prices. Finally, if we are interested in another year, say this year, then we would need to assume that the pattern is stable enough from 2015–2016 to this year. If we want to make further generalizations, we would need to assume more. For example, these results may have a lower external validity if we wanted to compare online and offline prices of the same products sold by different retailers. Similarly, they may have low external validity for other countries.

This case study illustrated how to carry out a hypothesis test. First, we translated a question (do online and offline prices tend to be the same?) into a statistic (the average of the difference of online and offline prices of the same products). Then we formed a null hypothesis and an alternative hypothesis; here that was a two-sided alternative. We calculated the statistic from the data, together with its standard error, and divided the two to calculate the t-statistic. We compared the value of this t-statistic to the critical values and decided that we couldn't reject the null. We repeated this decision with the help of the p-value that we calculated directly using the software. We also looked at the 95% CI and arrived at the same decision. We then thought about what that decision really meant, and then, the extent to which we could generalize that decision from the population of products represented by the data to the population of products we were interested in.

Perhaps the most important take-away from this case study is that carrying out hypothesis testing is actually not that hard. We had to follow some steps, but most of the work was done by the computer. A harder task is to define the statistic of interest, the null, and the alternative. And the even harder task is to understand what rejecting or not rejecting the null really means, and whether we could generalize that decision to the situation we really care about.

# **6.6 Steps of Hypothesis Testing**

The previous sections described all the ingredients to carry out a hypothesis test. We have illustrated how to do that in our case study. But there are specific cases that call for doing things a bit differently. Before moving to those, let us summarize the steps of hypothesis testing.

### **Review Box 6.5 Steps of hypothesis testing**

- 1. Define the statistic that corresponds to your question.
- 2. Initial assessment of external validity: general pattern of interest, general pattern represented by the data, does it make sense to continue?
- 3. State the null and alternative hypotheses.
- 4. Choose a critical value. In practice, that should correspond to 5%, but present an argument if you want to choose some other value.
- 5. Calculate the test statistic from the data.
- 6. Make a decision based on the calculated test statistic and the critical value.

- 7. Alternatively to the previous three steps, calculate the p-value and make a decision by comparing it to a pre-set level of significance that in practice will usually be 5%. Again, make an argument if you want to choose some other value.
- 8. Interpret the results.
- 9. Final assessment of external validity. Would the same decision be fine for the population, or general pattern, of interest?

# **6.7 One-Sided Alternatives**

When we discussed false positives and false negatives we focused on two-sided hypotheses, with *<sup>H</sup>*0:*strue* <sup>=</sup> <sup>0</sup> against *<sup>H</sup>A*:*strue ̸*<sup>=</sup> <sup>0</sup>. And that's what we had in our case study, too. However, as we mentioned earlier in Section 6.2, sometimes we want to do a one-sided test instead.

Testing a null hypothesis against a one-sided alternative means having an inequality in *HA*. Most often, it goes with having an inequality in the null hypothesis instead of an equality. The two most frequent examples are *<sup>H</sup>*0:*strue ≤* <sup>0</sup> against *<sup>H</sup>A*:*strue <sup>&</sup>gt;* <sup>0</sup> and *<sup>H</sup>*0:*strue ≥* <sup>0</sup> against *<sup>H</sup>A*:*strue <sup>&</sup>lt;* <sup>0</sup>.

In order to reject the null *<sup>s</sup>true ≤* <sup>0</sup>, we need to reject each and every possible value in the hypothesized interval in favor of *s >* 0. The hardest of those possible values to reject would be *s* = 0 . This is because if we can reject *s* = 0 against *s >* 0, we can reject all *s <* 0 values, too. For that reason we need the equality to be always part of the null. Therefore, in practice, testing *<sup>H</sup>*0:*strue ≤* <sup>0</sup> against *<sup>H</sup>A*:*strue <sup>&</sup>gt;* <sup>0</sup> is the same as testing *<sup>H</sup>*0:*strue* <sup>=</sup> <sup>0</sup> against *<sup>H</sup>A*:*strue <sup>&</sup>gt;* <sup>0</sup>. Similarly, testing *<sup>H</sup>*0:*strue ≥* <sup>0</sup> against *HA*:*strue <* 0 is the same as testing *H*0:*strue* = 0 against *HA*:*strue <* 0.

Having only one of the inequalities in the alternative leads to focusing on one side of the test statistic only. Here we don't care how far the estimate is from the hypothesized value in one direction; we only care about the deviation in the other direction. Focusing on deviations in one direction means that we care about one half of the sampling distribution of the test statistic. The question therefore is the probability that the test statistic would fall outside the critical value in the "wrong direction," given that it deviates from the hypothesized value in that "wrong direction." With *<sup>H</sup>*0:*strue ≤* <sup>0</sup> against *HA*:*strue >* 0, we care about whetherˆ*s*is large positive enough in order to reject the null; if it is negative, we don't reject the null whatever its size.

The probability of a false positive is smaller in this case. We don't reject the null if the test statistic falls in the region that is specified in the null hypothesis – we may reject it only if it falls in the other region. Thus, we make a false positive decision only half of the time. The probability of a false positive decision here is therefore half of the probability of a false positive in the corresponding two-sided test.

Therefore, the practical way to test a one-sided hypothesis is a two-step procedure.

- 1. If the test statistic is in the region of the null, don't reject the null. This happens if ˆ*s* is in the region of the null (e.g., <sup>ˆ</sup>*<sup>s</sup> <sup>&</sup>lt;* <sup>0</sup> for *<sup>H</sup>*0:*strue ≤* <sup>0</sup> against *<sup>H</sup>A*:*strue <sup>&</sup>gt;* <sup>0</sup>).
- 2. If the test statistic is in the region of the alternative, proceed with testing the usual way with some modification. Ask the software to calculate the p-value of the null hypothesis of the equality (for example, *<sup>H</sup>*0:*strue* <sup>=</sup> <sup>0</sup> if the true null is *<sup>H</sup>*0:*strue ≤* <sup>0</sup>) and divide the p-value by two.

In practice, we almost never go through these steps. Most software carries out a test against a one-sided alternative and calculates the appropriate p-value.

# **6.B1 CASE STUDY – Testing the Likelihood of Loss on a Stock Portfolio**

#### *One-sided test of a probability*

To illustrate how to carry out a one-sided hypothesis test, let's go back to our case study in Chapter 5, on stock market returns. The question there was the probability of a loss on our portfolio of at least 5% from one day to another. Our portfolio was the company stocks contained in the S&P500 index in the USA. We used the sp500 dataset on the daily value of the S&P500 stock market index in 11 years, from 2006 through 2016, with 2519 observations. Recall from Chapter 5, Section 5.A6, that the proportion of such losses was 0.5% of the days in the data.

For this illustrative example, let's say that we can tolerate such losses as long as they are not more frequent than 1% of the days. That 1% chance is larger than the 0.5% chance we see in our data. Thus, we would want to know if we can safely reject that larger chance. And we are interested in what would happen next year. Assume for the sake of this illustrative example that external validity is high, and let's focus on the general pattern represented by our 11 years of data.

The statistic is the proportion of days with a loss of 5% or more. This is a relative frequency or, in a more abstract sense, a probability. Up to this point we looked at averages: we introduced the t-test for averages, and we used our knowledge of the sampling distribution of averages. Can we use that knowledge to test a probability?

The answer is yes. In fact, we already answered this question earlier in Chapter 5, Section 5.A3. The proportion of days with a 5%+ loss is nothing else than the average of a binary indicator variable. This binary indicator variable, which we may call *lossof* 5, is one on days with a loss of 5% or more, and it is zero on other days. The average of this variable is the proportion of the times it has the value one. In our data, that average is 0.005, which corresponds to a frequency of 0.5% of the days.

We want to see its difference from the 1% frequency that we can tolerate. So our *s* here is the proportion of days with such a loss in our data minus 0.01: *<sup>s</sup>* <sup>=</sup> *lossof* <sup>5</sup>*−*<sup>0</sup>*.*<sup>01</sup> where *lossof* <sup>5</sup> is our binary variable.

Here the tricky part is translating our question into an appropriate null hypothesis and an appropriate alternative hypothesis. We want to make sure that the proportion of large losses is less than 1%. So this should go into the alternative: *HA*:*strue <* 0. The null should cover all other possibilities, including the equality sign: *<sup>H</sup>*0:*strue ≥* <sup>0</sup>. This is one-sided testing.

In our data, we found a proportion of days of such losses to be 0.005, so *lossof* 5 = 0*.*005. Then the statistic calculated from our data is <sup>ˆ</sup>*<sup>s</sup>* <sup>=</sup> <sup>0</sup>*.*<sup>005</sup> *−* <sup>0</sup>*.*<sup>01</sup> <sup>=</sup> *−*<sup>0</sup>*.*005. The proportion of days with large losses is half of a percent in our data. It's smaller than the threshold value of one percent, so the test statistic is less than zero.

Following the decision rules we outlined, first note that the test statistic is outside the region of the null. The region of the null is positive numbers and zero; the test statistic is negative. Then, the next step is to make the software calculate the p-value for the corresponding two-sided test (*H*0:*strue* <sup>=</sup> <sup>0</sup>; *<sup>H</sup>A*:*strue ̸*<sup>=</sup> <sup>0</sup>). That p-value is shown to be 0.0000, which means that it's less than 0.000 05. According to step 2 above, we can further divide this by two, and that would lead to an even smaller p-value.

In any case, the p-value is very small so we reject the null. The conclusion: we can safely say that large losses occur less frequently than one percent of the days. This is true for the general pattern behind the 11-year-old history of the S&P500 in our data. It is true for the general pattern behind next year, too, if external validity is high. But the p-value is very small, so we can draw the same conclusion even if we allow for some extra uncertainty due to potentially not-super-high external validity.

Note, finally, that the 95% CI would have given us a similar conclusion. The SE we calculated to be 0.0014 so the 95% CI of large losses is [0.22%, 0.78%]. This CI doesn't contain the threshold value of 1% we are concerned about. So, with high confidence we can say that we can expect daily losses of 5% or more to occur on less than 1% of the days. Of course, whether the same general pattern will prevail in the future is an open question, so we may qualify this decision.

# **6.8 Testing Multiple Hypotheses**

Our last technical topic in this already pretty technical chapter deals with how to interpret the results of tests when we carry out many of them using the same data. That situation is called **testing multiple hypotheses**.

The simplest decision rule to testing a hypothesis consists of calculating a p-value from the data and comparing it to a pre-set level of significance. So far we have considered cases with one pair of hypotheses: a null and an alternative. Often, though, data analysis involves testing multiple null hypotheses, each with its corresponding alternative. For example, we may be interested in the correlation of firm size and various dimensions of the quality of management, using the 18 different scores in the World Management Survey, or we may want to see if that correlation is positive in each industry separately (see our case study in Chapter 4, Section 4.A4). Or we may be interested in losses on a portfolio of multiple magnitudes: 2%, 3%, 4%, 5%, and so on. Or we may be interested in whether online and offline prices are the same, on average, in various groups of products. So, by asking slightly more detailed questions that correspond to our original question, we can easily end up with dozens of hypotheses to test.

Testing multiple hypotheses is an issue because the statistical theory of testing, and the corresponding tools, have been developed for testing a single null hypothesis. The way the p-value is calculated makes it capture the likelihood of the observed or larger value of a statistic for a single null hypothesis. When testing multiple hypotheses, we may be tempted to use these tools, such as the p-value, for each hypothesis. But that would lead to misleading results.

To understand why using a decision rule, which is designed for a single test, would lead to misleading conclusions when applied to multiple tests, consider a situation in which we are testing 20 hypotheses. An example is whether the online–offline price differential is zero in each of 20 groups of products. Assume that all of those 20 null hypotheses are true. If we set the level of significance for a single hypothesis, we allow for a 5% chance to be wrong when rejecting the null. That means that we are allowed to be wrong 5% of the time by rejecting the null. Thus, we can expect that, following that rule, we would reject the null about once when we test our 20 null hypotheses. In practice, that would mean that we can expect to see a p-value less than 0.05 in 1 out of the 20 tests. Naively we may pick that one null hypothesis and say that there is enough evidence to reject it, and say that we can't reject the other 19. But that would be a mistake: we started out assuming that all 20 nulls are true. Yes, rejecting the null when it's true is a risk we always have. But at the heart of the procedure is to make sure that happens rarely – here 5% of the time. And, yet, here we can expect that to happen with a much higher chance.

That is because the p-value for a single null hypothesis is designed to calculate the likelihood that we were wrong to reject that particular null hypothesis if tested by itself. In multiple hypothesis testing, the question is the likelihood that any one of the true nulls will be wrongfully rejected. These are just two different probabilities.

There are various ways to deal with probabilities of false positives when testing multiple hypotheses. Multiple testing is a rather complicated part of statistics, and its tools are beyond the scope of this textbook. In any case, it is good practice to be especially cautious and conservative when testing multiple hypotheses and to use conservative criteria. One option is to use a 1%, or even lower, level of significance instead of the customary 5% for rejecting null hypotheses.

# **6.A3 CASE STUDY – Comparing Online and Offline Prices: Testing the Difference**

#### *Testing multiple hypotheses*

To illustrate the issues with testing multiple hypotheses, let's go back to our case study of online and offline prices of the same products. Besides pooling all products as we did so far, we may be interested in whether online and offline prices are the same, on average, for each retailer in the data. This sample has 16 retailers. Thus testing whether the average price difference is zero in each is testing multiple hypotheses – 16 of them. One way to express these 16 hypotheses in a condensed format is denoting each store by index *j*:

$$H_0: s_{j,true} = \overline{pdiff}_{j,true} = 0 \quad (6.16)$$

$$H_A: s_{j,true} = \overline{pdiff}_{j,true} \neq 0 \quad (6.17)$$

Table 6.2 shows the 16 p-values that we get if we carry out each test one by one.

**Table 6.2** Multiple testing of price differences

| Retailer ID: | 44     | 45     | 46     | 47   | 48     | 49     | 50     | 51   |
|--------------|--------|--------|--------|------|--------|--------|--------|------|
| Diff         | 3.74   | − 1.2  | − 0.43 | 0.05 | 0.42   | 2.41   | 0.61   | 0.28 |
| p-value      | 0.04   | 0.22   | 0.00   | 0.10 | 0.04   | 0.20   | 0.10   | 0.06 |
| Retailer ID: | 53     | 54     | 56     | 57   | 58     | 59     | 60     | 62   |
| Diff         | − 0.97 | − 0.03 | − 0.49 | 0.93 | − 0.17 | − 0.53 | − 0.14 | 1.36 |
| p-value      | 0.01   | 0.80   | 0.04   | 0.00 | 0.00   | 0.00   | 0.70   | 0.12 |

**Note:** The table reports 16 tests – one for each retailer. The columns refer to each retailer, identified by an ID number. The first row is the average online–offline price difference for the particular retailer in the data; the p-value refers to the p-value of a single null hypothesis that the online–offline price difference at that particular retailer is zero. **Source:** billion-prices dataset. US retailers in 2015–2016, sales and promotions excluded. N=6439.

If the null hypothesis were true for each retailer, we would expect about one of the p-values to be below 0.05 (5% of 16 is slightly less than 1). However, the p-value is less than 0.05 in 8 of the 16 hypotheses. This is more than what we would expect if there was zero price difference in each store.

As an alternative way to assess multiple hypotheses, let's apply a more conservative criterion for rejection, say, a 1% level of significance. That would mean that we would reject four of the nulls here.

Thus, we may conclude that the average online–offline price difference is not zero in some of the retail chains in the data, even if we factor in the fact that we are testing multiple hypotheses.

How come, then, that we could not reject the assertion that it's zero when averaged over all retailers? Mechanically, this is because the average price difference is negative in some retailers and positive in others. Of the eight retailers with a p-value that is less than 0.05, five have a negative price difference and three a positive difference.

To make sense of what we see, let's ask why would some retailers charge higher prices online while other stores charge higher prices offline. A likely answer is that they don't in fact do that. More likely, what we see is that there are errors in the data, or differences for some products due to specific reasons. Those errors or deviations are sometimes positive, sometimes negative, and their magnitude is large for some retailers and small for others. And, crucially, they appear to average out when considering all 16 retailers, but not so much for some of the retailers when they are considered separately.

One such source of error could be a time lag in data collection from retailers. As we dig deeper in the data collection process, we learn that in our data, 25% of the products had their online price collected on the same day; the remaining 75% were collected within two to eight days. As prices may change over time, the larger the time lag between the registration of the two prices, the more likely their difference is due to an error.

It turns out that the proportion of products with online prices registered later is larger among the retailers with p-values below 0.05 in the previous table. Thus their measured price differences are more likely to be due to error. As a data exercise, you will be invited to re-do the analysis including products whose offline and online prices were evaluated on the same day.

Going back to the main story, what do these findings imply for our original question of whether online and offline prices are the same, on average? Our question is about the general pattern represented by the data that includes all 16 retailers. Averaging over the retailers may reduce potential errors in data collection. In principle, the hypothesis would also allow for some retailers charging higher prices online while others do the reverse. Thus the conclusions of the two kinds of tests (single test on the full set vs. multiple tests on individual retailers) are not in conflict. The multiple tests either reveal artificial features of the data (measurement error), or they may add new information on differences in pricing by retailer. In this case study the former is more likely.

### **6.9 p-Hacking**

Earlier, we discussed why it is good practice to use a conventional level of significance (5% or 1%) when making a decision. This rule eliminates a potentially arbitrary decision of how large a likelihood we would tolerate for the false positive decision. And, as we argued, that's good because allowing for an arbitrary decision may compel data analysts to make testing decisions that are biased towards their preconceptions. For example, if we think that firms with younger managers tend to grow at equal rates, and we test the null of no difference and arrive at a p-value of 0.04, we may decide that we can't tolerate a 4% chance for the false positive and decide not to reject the null. That decision would reinforce our belief of no difference. In contrast, if we believed that the firms with younger managers tend to grow at different rates than firms with older managers, and we see the same p-value of 0.04, we may decide that this 4% chance is something we can live with and reject the null, reinforcing our belief of differences in growth rates. All that controversy can be avoided if we adopt a conventional 5% threshold. That would make us reject the null and say the growth rates are different, regardless of what our prior belief was.

Unfortunately, however, data analysts can make other decisions during their analysis to arrive at test results that would reinforce their prior beliefs. For example, we may face some issues during data cleaning – e.g., what to do with extreme values (see Chapters 2 and 3). For example, when analyzing growth rates of firms by the age of their managers, some firms may have unusually large positive growth in the data. Suppose, moreover, that it's not obvious whether those observations with extreme values should be kept or discarded. Then, suppose that we end up rejecting the null of equal average growth rates if we decide to keep the observations with extreme values, but we end up not rejecting the same null if we discard those observations. Then, we, as humans, may prefer the version that reinforces our prior beliefs, and go ahead with the data cleaning decision that produces the test results that are in line with those beliefs. A specific, but apparently frequent, case is when a data analyst prefers to show "significant" results – i.e., results when the null is rejected. Recall that rejecting the null is the stronger, more informative decision. Thus, a data analyst may prefer to show the results of tests that lead to rejecting the null, because those are "more conclusive."

These are examples of **p-hacking**. In a narrower sense, p-hacking refers to showing only results of hypothesis tests that suggest one decision, when different choices in the process of data wrangling or data analysis would lead to a different decision for those hypotheses. Often, this means presenting positive decisions, where the null is rejected, and not presenting negative results, where the null isn't rejected. Hence the name p-hacking: carrying out tests with different versions of the data and the analysis, and presenting only the positive results. In a broader sense, p-hacking refers to presenting results of any analysis that reinforce prior beliefs even though other results may be similarly meaningful, but they are not presented.

p-hacking is bad because it deceives our audience, and it can deceive us, too. It's a particularly dangerous way to lie with statistics because the methods are fine, only not everything is presented. The seemingly obvious way to avoid it would be to present all results, including those that would lead to a conflicting, or less strong, conclusion. Unfortunately, that goes against our other general advice to stay focused and show few results that the audience can digest. Thus, a good practice is to produce many robustness checks, and report their results next to the main results, sometimes only as a qualifier. For example, we may say that including extreme values would lead to a less strong conclusion.

Another consequence of p-hacking is that we can't fully trust the results of previous research. As an extreme example, suppose that there is a medical intervention that turns out not to have any effect. (Think of your favorite hoax here.) But it was tested in 100 well-designed experiments. In five of the 100 experiments, the researchers found that they can reject the null that it has no effect. So these five are false positives. That's actually what we would expect if all experiments used a 5% level of significance for their test. This is all very well, but now suppose that only those five positive results are published, the other 95 are not. Looking through the published results, we would see only five experiments, all of which with a positive result, concluding that the intervention had an effect.

While p-hacking is in reality probably not as extreme as we have described it here, it surely exists. Because much published research shows something that may not always be true, the phenomenon is also called **publication bias**: answers to a question that end up being published may be a biased sample of all answers to the question that were produced during analyzing available data. There are some ingenious methods to detect p-hacking and publication bias and correct results for those biases. Discussing those is beyond the scope of our textbook. Instead, we advise treating published evidence with some healthy skepticism. Yes, there is usually a lot to learn about a question from reading previous research. But no, the answer that emerges from all that reading is not always the final and only true answer.

### **6.10 Testing Hypotheses with Big Data**

As we discussed in Chapter 5, Section 5.9, generalizing to the population, or general pattern, represented by the data is not really an issue with Big Data that has a lot of observations. The CI produced from such big data would be so narrow that it would be practically the same as our estimated value. However, generalizing from the population, or general pattern, represented by the data to the population, or general pattern, we care about, is a different question. Here it does not help if the data is big, with very many observations. By the same logic, the process of testing hypotheses with Big Data is not usually a big deal: if the statistic computed from the data is not literally equal to the value in the null, we would always reject the null. But whether that decision is readily generalizable to the situation we care about is a matter of external validity, where Big Data doesn't help.

One caveat here is that Big Data with very many observations may not be so big if we examine very rare phenomena. Consider our example of presenting two versions of the same online ad to two groups of people, and examining whether the follow-up rate in the two groups is the same. In many experiments of this kind, the actual follow-up rates are tiny. Suppose, for example, that of 1 million people that were shown the old version of the ad, 100 followed up to visit the company's website. Of the other 1 million people that were shown the new version, 130 followed up. There is a difference in the follow-up rates in this data, but that doesn't necessarily mean that the difference is there in the general pattern represented by this data. That's even though we have 2 million observations, which is a lot. However, the follow-up rates are tiny. Thus, the test statistic that tells us whether that difference of 30 people is large enough is not that tiny in the end. Thus, small differences need to be properly tested even with Big Data. You will be invited to carry out this test among the practice questions.

Some Big Data has a lot of variables instead of, or on top of, a lot of observations. Examples include data from DNA sequencing, or detailed data on credit card transactions. In some cases the number of variables exceeds the number of observations – sometimes by orders of magnitude. The issues with testing multiple hypotheses are especially relevant in such data. When, for example, we want to see which parts of the DNA are associated with a certain medical condition, the number of hypotheses to test may be in the millions. Applying conventional 5% or even 1% levels of significance would yield many false positives. Instead, it becomes critically important to apply appropriate methods to handle this issue in an explicit manner – e.g., by applying very conservative levels of significance such as one millionth of a percent. Testing multiple hypotheses with that many variables is at the frontier of statistical research on using Big Data. Thus we just describe the issue; solutions to it are beyond the scope of our textbook.

## **6.11 Main Takeaways**

Testing in statistics means making a decision about the value of a statistic in the general pattern represented by the data.

- *•* Hypothesis starts with explicitly stating *<sup>H</sup>*<sup>0</sup> and *<sup>H</sup>A*.
- *•* A statistical test rejects *<sup>H</sup>*<sup>0</sup> if there is enough evidence against it; otherwise it doesn't reject it.
- *•* Testing multiple hypotheses at the same time is a tricky business; it pays to be very conservative with rejecting the null.

# **PRACTICE QUESTIONS**

- **1.** Write down an example for a null and a two-sided alternative hypothesis.
- **2.** Write down an example for a null and a one-sided alternative hypothesis.
- **3.** What is false positive? What is false negative? Give an example of a test, and explain what a false positive and a false negative would look like.
- **4.** What is the level of significance or size of a test, and what is the power of a test? Give an example of a test, and explain the concept of size, significance, and power in the context of this example.
- **5.** Tests on larger datasets have more power in general. Why?
- **6.** What is the p-value? The p-value of a test is 0.01. What does that mean and what can you do with that information?
- **7.** Why is testing multiple hypotheses problematic?
- **8.** What is p-hacking, and how can you minimize its perils when presenting the results of your analysis? Give an example.
- **9.** What is the effect of p-hacking on published results that examine the same question? What does that imply for the usefulness of reading through the literature of published results? Give an example.
- **10.** You examine the wages of recent college graduates, and you want to test whether the starting wage of women is the same, on average, as the starting wage of men. Define the statistic you want to test. Define the population for which you can carry out the test if your data is a random sample of college graduates from your country surveyed in 2015. Write down the appropriate null and alternative hypotheses, and describe how you would carry out the test. What would be a false negative in this case? What would be a false positive?
- **11.** You are testing whether an online advertising campaign had an effect on sales by comparing the average spending by customers who were exposed to the campaign with the average spending of customers who were not exposed. Define the statistic you want to test. What is the null and the alternative if your question is whether the campaign had a positive effect? What would be a false negative in this case? What would be a false positive? Which of the two do you think would have more severe business consequences?
- **12.** Consider the null hypothesis that there is no difference between the likelihood of bankruptcy of firms that were established more than three years ago and firms that were established less than

three years ago. You carry out a test using data on all firms from a country in 2015, and the test produces a p-value of 0.001. What is your conclusion? What if the p-value was 0.20?

- **13.** A randomly selected half of the employees of a customer service firm participated in a training program, while the other half didn't. How would you test whether the training had an effect on the satisfaction of the customers they serve? Describe all steps of the test procedure.
- **14.** Consider our example of online ads in Section 6.10, in which two versions of the same ad were shown to 1 million people each, and 100 followed up from the group that was shown the old version, while 130 followed through from the other group. Write down the test statistic, the null, and the alternative (go for two-sided alternative). Carry out the test using the t-statistic with the help of the following statistics: the follow-up rate for the new version is 0.000 13; for the old version 0.000 10; their difference is 0.000 03; the SE of that difference is 0.000 021. Interpret your decision.
- **15.** Consider the same online ad example as in the previous question, but now go for a one-sided alternative. Write down the test statistic, the null, and the alternative, and argue why you did it that way. Carry out the test using the information that the p-value of the two-sided test would be 0.07.

# **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the same billion-prices dataset as in the case study. Pick another country, exclude sales and promotions, and test whether online and offline prices are the same, on average. Compare your results to the case study. [\*]
- **2.** Use the same billion-prices dataset as in the case study. Pick the same country, but now include sales and promotions, and test whether online and offline prices are the same, on average. Compare your results to the case study. [\*]
- **3.** Use the same billion-prices dataset as in the case study. Pick the same country, exclude sales and promotions, and keep only products whose offline and online prices were assessed on the same day. Test whether online and offline prices are the same, on average. Also test the multiple hypotheses of whether they are the same in each store. Compare your results to the case study. [\*]
- **4.** Use the same sp500 dataset as in the case study. Pick a different definition for a large loss, and/or a different threshold for its frequency. Test whether the frequency of large losses is larger or smaller than that threshold frequency. Carry out the test and interpret its results, including what to expect for a similar investment portfolio next year. [\*]
- **5.** Consider the hotels-europe dataset. Pick a city and two different dates. Test if prices are the same, on average, on those two days. Watch out for potential differences in the included hotels for those two dates. One way to see if the two groups are different is comparing their average customer ratings – so test if their average ratings are the same. Discuss your findings. [\*]

# **REFERENCES AND FURTHER READING**

On p-hacking and publication bias, an informative article is Franco et al. (2014).

An advanced treatment of testing multiple hypotheses is Anderson (2008), which considers some of the most influential experiments on the long-run effects of early childhood education.