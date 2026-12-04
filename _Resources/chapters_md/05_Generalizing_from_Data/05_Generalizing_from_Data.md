# **5 Generalizing from Data**

**How to generalize the results of analysis of your data and how to assess the validity and the limits of such generalizations**

### **Motivation**

How likely is it that you will experience a large loss on your investment portfolio of company stocks? To answer this, you have collected data on past returns of your portfolio and calculated the frequency of large losses. Based on this frequency, how can you tell what likelihood to expect in the coming calendar year? And can you quantify the uncertainty about that expectation in a meaningful way?

How is the quality of management among manufacturing firms related to how much they export to foreign markets? You have data on a sample of manufacturing firms, and you can calculate various measures of association in your data. But you are interested in that association among all firms, not just this sample, and you are interested in how that may look like in the near future. Can you generalize the findings in the sample to all firms and to the future? And can you assess the quality, and uncertainty, of such generalization?

Most often, we analyze the data we have to help a decision in a situation that's not included in the data. To do so, we need to generalize the results of our analysis from the data we have to the situation we care about. The most important questions are whether we can generalize the results, and whether we can quantify the uncertainty brought about by such a generalization.

We start this chapter by discussing the two steps of the process of generalization: generalizing from the data to a general pattern it represents, such as a population, and assessing how the situation we care about relates to the general pattern our data represents. The first task is statistical inference. We introduce the conceptual framework of repeated samples. We introduce the standard error and the confidence interval that quantify the uncertainty of this step of generalization. We introduce two methods to estimate the standard error, the bootstrap and the standard error formula. We then discuss external validity of the results of an analysis, which is the second step of generalization: from the general pattern our data represents to the general pattern behind the situation we care about. While there are no readily available methods to quantify the uncertainty this step brings to the results, we discuss how we can think about it and how we can use the results of additional data analysis to assess it.

The case study **What likelihood of loss to expect on a stock portfolio?** examines the probability of large negative returns on financial assets and how to infer that probability in future investment situations using the data at hand. It uses the sp500 dataset. This case study illustrates not only how statistical inference works but also its limitations.

### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* think about generalization beyond the actual data;
- *•* understand the concept and logic of statistical inference and external validity;
- *•* understand the concepts of repeated samples and bootstrap;
- *•* compute and use standard errors to create confidence intervals and use those for statistical inference;
- *•* understand whether and how additional data analysis can help assess external validity.

# **5.1 When to Generalize and to What?**

Sometimes we analyze our data with the goal of learning about patterns in that data itself, among the observations it contains. When we search for a good deal among offers of hotels or used cars, all we care about are the hotels, or cars, in our data. In such cases there is no need to generalize our findings to any other situation. More often, though, we analyze a dataset in order to learn about patterns that are likely to be true in other situations.

Examples for the need to generalize are plentiful. We may analyze data on used cars to determine what price we may get for a similar car that we own. Or, we may use data on a sample of working people from a country in certain occupations to assess what wage current students studying for such occupations may expect. Or, we may analyze data on the history of returns on an investment portfolio to assess the probability of losses of a certain magnitude in the future.

In all of these latter cases we want to infer something from the data at hand for a situation we care about, but which is not contained in the data. The data on used cars does not include our car. The sample of working people includes only a subset of all working people in the country, and it is about the past not about the future we care about. The data on the history of portfolio returns covers the past, whereas we are interested in the likelihood of losses in the future.

This chapter focuses on how to generalize the results from a dataset to other situations. The act of generalization is called **inference**: we infer something from our data about a more general phenomenon because we want to use that knowledge in some other situation. Inference is best broken down into two steps: generalizing from the data to the general pattern it represents, and generalizing from that general pattern to the general pattern that is behind the situation we truly care about. These may sound a little cryptic at first, so let's discuss them in detail.

The first step is **statistical inference**, which aims at generalizing to the situation that our data represents, using statistical methods. Our data may represent a population if it's a representative sample (see Chapter 1, Section 1.8). More generally, it may represent a general pattern. To be able to generalize to it, that general pattern needs to exist, and it needs to be stable over time and space.

The simplest case here is a random sample that represents a well-defined **population**. As we defined it earlier (see Chapter 1, Section 1.8), a sample is representative of a population if the distribution of all variables is very similar in both. Having learned more about distributions of many variables in Chapter 4, we can be more specific now: the joint distribution of all variables needs to be similar. That includes conditional distributions and correlations, too. For example, a dataset on market analysts in your country from last year with variables age, gender, and salary represents the population of all market analysts in your country last year if the distribution of gender, age, and salary is very similar in the data and the population, including conditional statistics such as average salary by age and gender.

The **general pattern** is a more abstract concept, but, often it can also be something rather specific. Examples include the probability of a large loss on our portfolio, or how much more likely better managed firms in medium-sized medium-income countries are to export to foreign markets. For our data to represent this general pattern, it is not necessary that all variables have the same distribution. Instead, we require that the specific pattern (a likelihood, a conditional probability, a conditional mean) is the same. But we want that similarity not purely for a well-defined population but reflecting something more general that's behind our data. Examples include what determined the history of asset returns, or all the things that influenced the relationship between management quality and exporting in medium-sized medium-income economies during the time our data was collected.

Generalizing to a general pattern that our data represents can make sense even when our data covers an entire population. For example, our data may include all companies in India that were in business in 2016. Thus, the management quality–exporting association in the data is what it is in the population of firms in 2016. However, we rarely carry out data analysis to learn about a specific population at a specific time in the past. Instead, we want to learn about something more general: in India at other times, or in other countries like India.

When making statistical inference, we can use readily available tools to learn about the general pattern our data represents. Those tools can quantify the uncertainty about this step of generalization. We'll introduce the toolbox of statistical inference in the subsequent sections of this chapter.

The second step is assessing the **external validity** of the results. External validity is about whether the general pattern our data represents is the same as the general pattern that would be relevant for the situation we truly care about. Whatever lies behind gender differences in earnings in the population that our data represents may or may not be similar to whatever will determine gender differences five years from now in our country, or in a different country. Whatever made large losses likely during the time that our data is from may or may not be similar to what would make large losses possible in the future we care about.

If the general pattern behind the situation we care about and the data we have is the same, what we uncover from our data has high external validity for the situation we care about. If, on the other hand, the general pattern behind the situation we care about is different from the general pattern that our data represents, whatever we uncover from our data would have low external validity. External validity is best thought of as a continuum, from very high (our data represents the same general pattern we are interested in) through medium (the two general patterns are similar but not the same) to very low (the two general patterns are very different). Assessing external validity requires thinking and knowledge about the situations; statistical methods can help in indirect ways only. We shall return to external validity and challenges to it later in this chapter.

In contrast with statistical inference, we don't have statistical methods that give direct answers to the degree of external validity. And there are no methods that can quantify the extra degree of uncertainty (although one branch of advanced statistics, called **Bayesian statistics**, makes an attempt at this, but that's beyond the scope of our textbook). Instead, assessing external validity is a thinking exercise that requires knowledge about the patterns themselves, and it usually results in qualitative statements about how high or low external validity is in our case.

In practice, the goal of most analyses is a quantitative summary of patterns: in the simplest case, it is a **statistic**. A statistic, as we discussed, is a number that we can calculate from the data. Examples include uncovering a probability, a correlation coefficient, or a difference between two groups. Using a somewhat simplistic but useful terminology, we want to infer the **true value** of the statistic after having computed its **estimated value** from actual data. The true value is a shorthand for the value in a population or a general pattern. Using this terminology, external validity is about the extent to which the true value of the statistic is similar in the general pattern our data represents and the general pattern that's behind the situation we care about. The goal of statistical inference is to uncover the true value of the statistic in the general pattern, or population, that our data represents. The starting point of statistical inference is the estimated value of the statistic that we calculate from our data. It is called an estimated value because the reason for calculating it is to uncover (estimate) the true value.

### **Review Box 5.1 Generalization from a dataset**

- *•* Inference is the act of generalizing from the data to some more general pattern.
- *•* In practice it amounts to conjecturing the true value of a statistic given its estimated value.
- *•* The true value of the statistic is its value in a population, or general pattern.
- *•* It is good practice to split the inference process into two parts:
  - *◦* Use statistical inference to uncover what the true value may be in the population, or general pattern, the data represents.
  - *◦* Assess external validity: define the population, or general pattern, you are interested in; define the population, or general pattern, the data represents; compare the two.

# **5.A1 CASE STUDY – What Likelihood of Loss to Expect on a Stock Portfolio?**

### *Question and data*

The case study in this chapter aims to assess the likelihood of experiencing a loss of a certain magnitude on an investment portfolio from one day to the next day. The goal is to guess the frequency of such a loss for the coming calendar year. This is an inference problem: we use data from the past to learn something about a different situation, the future. First, let's think about external validity. The general pattern we care about is the pattern that determines the probability of large losses in the coming year. That may or may not be the same general pattern that determined the frequency of large losses in our data, covering past years. For now, let's proceed assuming that the general pattern remains the same, and let's return to this question at the end of our case study. The main part of the analysis will be statistical inference: assessing the likelihood of a large loss in the general pattern represented by our data.

The investment portfolio in this case study is the S&P500, a stock market index based on company shares listed on the New York Stock Exchange and Nasdaq. It is the weighted average of the price of 500 company shares and thus it is an investment portfolio with 500 company shares, each with its appropriate proportion.

The data includes day-to-day returns on the S&P500, defined as percentage changes in the closing price of the index between two consecutive days. It covers 11 years starting with August 25, 2006 and ending with August 26, 2016. It includes 2519 days. This is time series data at daily frequency. The original data has gaps as there are no observations for the days the markets are closed, such as weekends and holidays. The data used in this case study ignores those gaps and simply takes returns between two consecutive days the markets were open. Figure 5.1 shows the histogram of daily returns.

![](_page_4_Figure_3.jpeg)

**Figure 5.1** Histogram of daily returns in the entire data

**Note:** Day-to-day (gaps ignored) changes, as percentages. From August 25, 2006 to August 26, 2016. **Source:** sp500 dataset. S&P500 market index. N=2519.

To define large loss, we take a day-to-day loss exceeding 5%. That is a rare event, but it's not extremely rare. The histogram shows that *−*5% cutoff with a vertical line. We define large loss as a binary variable, taking the value one when the day-to-day loss exceeds 5% and zero otherwise. The statistic in the data is the proportion of days with such losses. It is 0.5% in this data: the S&P500 portfolio lost more than 5% of its value on 13 out of the 2519 market days between August 25, 2006 and August 26, 2016. What can we infer from this 0.5% chance for the next calendar year?

Note a limitation to our question: it is about the likelihood of a 5% or larger loss. It is not about the probability of a very large loss of, say, 20%. Nor is it about the expected value of losses. That's not because these other questions are less interesting. It's because our data does not allow for answering them. The largest loss on the S&P500 is 9% in our data, so the likelihood of larger losses is impossible to infer from our data, even though they are not impossible of course.

# **5.2 Repeated Samples, Sampling Distribution, Standard Error**

The conceptual background to statistical inference is **repeated samples**. The basic idea is that the data we observe is one example of many datasets that could have been observed. Each of those potentially observed datasets can be viewed as a sample drawn from the population, or the more abstract general pattern. When our data is in fact a sample from a well-defined population, it is easy to see that many other samples could have turned out instead of what we have.

That would be the case with data on the earnings of market analysts. We have data from a sample taken from the population of all market analysts from the USA last year; another random draw would have resulted in a different sample of individuals.

When the data is representative of a more abstract general pattern, the concept of repeated samples is more abstract, too. The data of returns on an investment portfolio is an example: our data is best thought of as a particular realization of the history of returns that could have turned out differently. Another example is when our data consists of a population, such as all firms in India that were in business in 2016. Here the management practices and performance of those firms are just one realization of what could have happened in a country like India in a year like 2016.

The goal of statistical inference is learning the value of a statistic in the population, or general pattern, represented by our data. With repeated samples, the statistic has a distribution: its value may differ from sample to sample. Within each sample the calculated value of the statistic is called an **estimate** of the statistic. The distribution of the statistic is called its **sampling distribution**. The difference between female and male market analysts could have turned out differently in a different sample. The distribution of the quality of management may have been different if we chose a different sample of firms. The proportion of days with a 5% or larger loss on an investment portfolio may have turned out different if we could re-run history.

The sampling distribution of a statistic shows the values that the estimated statistic takes across repeated samples. The most important aspect of this sampling distribution is its standard deviation: how much spread there is across repeated samples. The standard deviation of the sampling distribution has a specific name: it is the **standard error**, abbreviated as **SE**, of the statistic. The name originates from the fact that any particular estimate is likely to be an erroneous estimate of the true value. The magnitude of that typical error is one SE.

### **Review Box 5.2 Sampling distribution**

- *•* The sampling distribution is the distribution of the estimates of the statistic across many repeated samples of the same size.
- *•* The standard deviation of the sampling distribution is called the standard error (SE) of the estimated statistic.

# **5.A2 CASE STUDY – What Likelihood of Loss to Expect on a Stock Portfolio?**

### *Repeated samples, standard error*

The situation we care about in our case study is returns on the S&P500 portfolio next year. The data we have is returns on the S&P500 portfolio for a period of 11 years. The statistic of interest to us is the proportion of days with 5% or larger losses. This is a single number in our data: 0*.*5%. Statistical inference answers the question of what the proportion of such days could be in the general pattern that governed the observed history of returns.

The fraction of 5%+ losses could have turned out different in those 11 years if history played out differently. That history could have turned out differently is an assumption, but one that sounds reasonable, and we'll maintain that assumption throughout this case study. This is the main idea behind the concept of repeated samples.

Ideally, we would like to analyze many repeated samples of that 11-year history: alternative series of daily returns that could have happened instead of the one that did happen. We cannot re-run history, of course. In the following sections we'll learn methods that help make an educated guess of what could have happened had we been able to re-run history. For now, let's consider an artificial but educational example.

In this artificial example we carry out a **simulation exercise** to illustrate the concept of the sampling distribution. Simulation exercises are used often in statistics. The main idea behind simulation exercises is to create an artificial world where we know the true value of the statistic and see whether and how a particular method can uncover it. In our case that means knowing the true fraction of 5%+ losses in the general pattern that is behind what we observe in the data we have, and see what its estimated value looks like across repeated samples from that general pattern.

Of course we don't know the true value of the general pattern behind the 11-year history we observe. Instead, in this exercise we replace the question with one to which we know the answer. Suppose, for the sake of this artificial example, that the 11-year data is all there is. It is the population, with the general pattern: the fraction of days with 5%+ losses is 0.5% in the entire 11 years' data. That's the true value. The question is how we could uncover this true value if we had data not on all 11 years but only a part of it.

So, in the next step of the simulation exercise let's forget that we know this true value. Assume, instead, that we have only four years' worth of daily returns in our data. Our task is then to estimate the true value (in the entire 11-year period) from the data we have (4 years). In the course of this exercise we can directly look at repeated samples because we can draw many random samples of 4-year time series from the 11-year time series we have. Those 4-year time series may be different from each other, thus the fraction of days with 5%+ losses may vary across them.

There are many ways to draw a sample of four years. For simplicity let's define four years of stock market data as 1000 days of data (there are approximately 250 workdays in a year). We could start with the first 1000 days, then the next 1000 days and so on – but that would yield only two whole samples. Alternatively, we could start with the first 1000 days, then the 1000 days starting with the second day, and so on. Instead, we opt for a third approach: simple random sampling. We start with the 11-year data, consider each day in it, one after the other, and we select or don't select each day in an independent random fashion.

(Note that this kind of sampling destroys the time series nature of our original data as the observations in the samples are not necessarily days next to each other. That is fine if the variable of interest, daily returns, is independent across days in the original data: whatever the return is on one day has nothing to do with whatever it is on any other day, including the previous day or the subsequent day. It turns out that there is some dependence across daily returns, but it's very weak and we'll ignore it in this exercise.)

So that's what we did. We took many random samples of 1000 days and computed the percentage share of days with 5%+ loss in each sample. The power of this exercise lies in the fact that we can do this many times, creating many repeated samples from the same population.

Figure 5.2 shows the histogram created from the 10 000 random samples, each with 1000 observations, drawn from the entire data. For each of these 10 000 samples, we have calculated the percentage of days with losses of 5% or more; those are the estimates of the statistics. The histogram shows the absolute frequency (out of 10 000) of the various values of the estimates across the repeated samples.

The histogram shows a distribution that has quite some spread: in some of the samples none of the days experienced such losses (0%); in other samples as many as 2% of the days did. Most values are closer to 0.5%. In fact, the average of these values across the repeated samples is 0.5%, very close to the true value in the entire 11-year dataset that we aim to estimate (the difference is in the second decimal point).

The standard deviation of this sampling distribution is 0.2. That means that in a particular sample, we can expect to be 0.2% off from the mean across samples, which, as we have seen, is also equal to the true value. This is the standard error of the statistic of interest (the fraction of 5%+ losses).

The third thing to note about this sampling distribution is its shape. The histogram shows a bell-shaped, or approximately normal, distribution (see Chapter 3, Under the Hood section 3.U1.)

![](_page_7_Figure_6.jpeg)

**Figure 5.2** Histogram of simulated number of days with big losses

**Note:** Histogram of the proportion of days with losses of 5% or more, across repeated samples of size N=1000. 10 000 random samples.

**Source:** sp500 dataset. Daily closing values of the S&P500 stock market index.

# **5.3 Properties of the Sampling Distribution**

As we introduced in the previous section, the sampling distribution of a statistic is the distribution of this statistic across repeated samples. The sampling distribution has three important properties that are true in general. (To be more precise, they are true whenever the statistic is an average.) These properties are:

- 1. The average of the values in repeated samples is approximately equal to its true value (the value in the entire population, or general pattern, represented by our data).
- 2. The sampling distribution is approximately normal.
- 3. The standard error (the standard deviation of the sampling distribution) is smaller the larger the sample, with a proportionality factor of the square root of the sample size.

The first property is called **unbiasedness**: the average computed from a representative sample is an unbiased estimate of the average in the entire population.

The second property is called **asymptotic normality**, or **approximate normality**. The "approximate" adjective means that the distribution is close to normal. The "asymptotic" adjective means that the larger the sample, the closer the distribution is to normal. Looking at larger and larger samples, the closer and closer the sampling distribution is to normal.

The third property is called **root-n convergence**: the standard error (the standard deviation of the sampling distribution) is inversely proportional to the square root of the sample size. As we look at larger and larger samples, the standard deviation is smaller and smaller by the square root of the sample size.

One consequence of root-n convergence is that the standard deviation is very small in very large samples. Taking this to its mathematical extreme, as we look at samples that are infinitely large, the standard deviation shrinks to zero. In that hypothetical extreme case, the sampling distribution is not really a distribution but yields the same value in virtually all of the repeated samples.

Because the sampling distribution is approximately normal, we know that the measured values fall within plus or minus two standard errors (SE) of the truth approximately 95% of the time. Similarly, we know that they fall within plus or minus 1.6 SE of the truth with a 90% chance, and within 2.6 SE with a 99% chance.

In reality, we don't get to observe the sampling distribution. If we did, we would know what the true value was: it would be just its center, the mean of the sampling distribution. Instead, we observe data that is one of the many potential samples that could have been drawn from the population, or general pattern. However, it turns out that we can get a very good idea of what the sampling distribution would look like even from a single sample. We won't be able to locate its center. But, with appropriate tools, we'll get a pretty good estimate of the standard error. And with that, we'll be able to come up with a range of where the true value may be, using our knowledge that the sampling distribution is approximately normal.

### **Review Box 5.3 Properties of the sampling distribution**

- *•* The sampling distribution of a statistic that can be expressed as an average has three properties:
  - 1. Its mean approximately equals the true value.
  - 2. It is approximately normal.
  - 3. Its standard deviation is inversely proportional to the square root of the size of the sample.
- *•* These properties are approximate; the approximation is better, the larger the sample.

# **5.A3 CASE STUDY – What Likelihood of Loss to Expect on a Stock Portfolio?**

### *Sampling distribution with different sample sizes*

We can carry out similar simulation exercises with different sample sizes. For example, let's look at samples of 500 days, half as many as we had earlier. The distribution of the fraction of days with 5% or larger losses are summarized by the two histograms shown together in Figure 5.3. The histograms have the same bins; within each bin, they show the number of draws (out of 10 000) for which the estimate (the proportion of days with large losses) falls within the bin. For example, in the bin (0.8, 1), we have 512 cases for the *N* = 1000 exercise and 1250 cases for the *N* = 500 exercise with values of 0.8 or 1.

![](_page_9_Figure_5.jpeg)

**Figure 5.3** Histograms of big loss simulations with *N* = 500 and *N* = 1000

**Note:** Histogram of the proportion of days with losses of 5% or more, across 10,000 repeated samples in two simulation exercises, with *N* = 500 and *N* = 1000.

**Source:** sp500 dataset. Daily closing values of the S&P500 stock market index.

The figures show that, with 500 observations, more of the estimates are in the smallest and the largest bins, and fewer of the estimates are in the middle bins, than with 1000 observations. The mean of the two sampling distributions is very similar, around 0.5%, but the distribution that corresponds to the smaller sample is more spread out. The standard deviation of the fraction estimates across the repeated samples is 0.3 for 500 observations, and it is 0.2 for 1000 observations. Both distributions are approximately bell shaped, with some skewness with a longer right tail. The distribution of the smaller sample (500 observations) is more skewed.

Recall that the main properties of the sampling distribution are unbiasedness, approximate (asymptotic) normality, and root-n convergence. The results in this simulation exercise are in line with those properties. Recall also that the properties hold if the statistic is an average. Our statistic turns out to fit that criterion. The proportion of days with a 5%+ loss is the average of a binary indicator variable with a value of one on all days with a 5%+ loss and a value of zero on all other days (the average is 0.5% or 0.005 in our data).

A side note: how can then the fraction of 5%+ losses be normally distributed across repeated samples when it can never be negative? The answer is that the normal distribution is never literally true. Instead, it is always an approximation. Taken literally, the normal distribution would allow not only for negative values but also irrational values such as pi or the square root of two. Returns on portfolios don't take these values either, at least not the way that we define them. The question is how close the distribution is to this ideal normal distribution. Going back to the histogram of the sampling distribution with *N* = 1000, we can see that it's fairly close. So saying that the distribution is approximately normal may make sense even if it can't be literally normal.

# **5.4 The Confidence Interval**

The **confidence interval (CI)** is the most important measure of statistical inference. Recall that we use statistical inference when we analyze a dataset to infer the true value of a statistic: its value in the population, or general pattern, represented by our data. The idea of a CI is to tell us a range where we can expect the true value in the population, or the general pattern, to lie. More than that: the idea of the CI is to give us a range, in which we can expect the true value to lie with a certain probability. That probability is something data analysts need to pick. Typical probability picks are 95% or 90%. The "95% CI" gives the range of values where we think that the true value falls with a 95% likelihood. It also says that we think that with 5% likelihood, the true value will fall outside the confidence interval. Well this is at least what we would like the CI to tell us. Things are a little more complicated, but we'll discuss those complications in Section 5.5.

The confidence interval is constructed as a symmetric range around the estimated value of the statistic in our data. We first calculate the estimated value of the statistic in our data. Then we specify the length of the CI on the two sides of the estimated value. But how do we know the length of the appropriate CI? It turns out that the key is the standard error (SE): the SE is the general unit of measurement when constructing confidence intervals. The appropriate 95% CI is the *±*<sup>2</sup> SE or, more precisely, 1.96 SE interval around the estimate from the data. The appropriate 90% CI is the *±*1.6 SE interval around the estimate from the data; and the appropriate 99% CI is the *±*2.6 SE interval around it.

In practice we don't know the sampling distribution so we don't know the appropriate standard error. So we need to estimate it somehow: come up with a good guess using the data we have. The next two sections describe two approaches that give good estimates of the SE. Before discussing them, let's spend some time understanding why the CI constructed this way may tell us where to expect the true value.

Here is an intuitive argument. Assume that you know the sampling distribution. The histogram of the sampling distribution shows the frequency of particular values of the estimates across repeated samples from the same population (or general pattern). Ninety-five percent of all estimates are within two standard errors of its center (*±*<sup>2</sup> SE). Now take any value within that range. Measure the 95% confidence interval around this value: it is *±*<sup>2</sup> SE. The center of the sampling distribution will be within this interval. Recall that the center of the sampling distribution is the true value. Thus, the true value will be within the interval as long as we measure it around <sup>a</sup> point within *±*<sup>2</sup> SE of the center. If we were to measure the same interval around points outside that range, the true value would not be contained in it. The fraction of the samples for which this interval contains the true value is 95%; the fraction of the samples for which this interval does not contain the true value is 5%. That's why this is the 95% CI we are looking for: this interval contains the truth in 95% of the times among repeated samples. Viewed from the perspective of a single sample, the chance that the truth is within the CI measured around the value estimated from that single sample is 95%.

# **5.A4 CASE STUDY – What Likelihood of Loss to Expect on a Stock Portfolio?**

### *Repeated samples and confidence interval*

Let's return to our simulation example of repeated samples of 1000 days where the statistic is the proportion of days with losses of 5% or more. If we know the sampling distribution of this proportion, we know its standard deviation. That's the standard error (SE), and its value is 0.2 here. The mean of the sampling distribution is 0.5. Thus, the fraction of days with losses of 5% or more is within 0.1 and 0.9% in 95% of the samples (0.5 *±* <sup>2</sup> *×* 0.2).

Recall that this sampling distribution is from 1000-day samples. If, instead of 1000 days, we measured the fraction of 5%+ loss days in samples of 500 days, the SE would be 0.3; the fraction of days with losses of 5% or more would be within 0 and 1.1% in 95% of the samples (0.5 *±* <sup>2</sup> *×*0.3 and recognizing that the fraction can't be negative so the lower bound is zero).

# **5.5 Discussion of the CI: Confidence or Probability?**

Having introduced the confidence interval and how we can compute it if we know the SE, let us discuss a bit more what we exactly mean by a CI. It turns out that there are two major leaps in the intuitive reasoning we presented in the previous section.

The first one is conceptual. The 95% probability that a statistic is within a range in a particular sample is the 95% frequency that it would occur in repeated samples. This probability is thus a relative frequency. In contrast, our "95% confidence" that the true value is within a range has no corresponding frequency to consider. The population, or general pattern, is not repeated. Rather, this 95% confidence characterizes our personal feeling of uncertainty. That's why we call it "confidence" and not probability. But for the argument to work, that confidence needs to be a probability, even if it cannot be defined through frequencies. It is a "subjective probability," a concept that we mentioned when we first discussed probabilities in Chapter 3, Section 3.2.

The second leap builds on the first one and takes the 95% confidence as a probability. If so, it is a conditional probability: the probability that the true value is within an interval conditional on the estimated value. This conditional probability is the inverse of the probability that the estimated value falls in an interval conditional on the true value. It is this latter probability that we can derive from the approximately normal sampling distribution. And, as we discussed in the Under the Hood section 4.U1 of Chapter 4, inverse conditional probabilities are not equal in general. Here, for the two to be equal, we need to assume that, without the data, we would have no idea what the true value could be. In particular, we have no prior knowledge, or even a guess, of the true value. Note that, more often than not, we do have some idea about the true value: the average price of cars like ours cannot be anything, the fraction of days with large losses is unlikely to be very high, and so on. Nevertheless, we usually go ahead and interpret the confidence interval as if we had no prior idea.

Bayesian statistics, a branch of statistics that we mentioned earlier in Section 5.1, takes these issues seriously. It works with the assumption that analysts can quantify their prior ideas and takes those into account for inference. We don't cover Bayesian statistics in this book. Instead, we construct and interpret confidence intervals the way most data analysts do, maintaining the assumption of classical statistical inference: as analysts we approach every inference problem with a completely open mind about what the true value may be.

So far all this is just theory. We can't come up with a CI in practice unless we know the standard error, but we can't know it by looking at the distribution of repeated samples as we only observe a single one of those repeated samples. However, statistics offers not one but two solutions to make a good guess of the SE from that single sample. Both solutions are quite ingenious, but neither is simple to understand. Some of us would argue that these solutions are among the things that make statistics exciting – you could say, beautiful.

# **5.6 Estimating the Standard Error with the Bootstrap Method**

Recall our simulation study: we took many samples of the same size from the original data to construct the sampling distribution of the statistic we were after. We introduced three important properties of the sampling distribution: unbiasedness, root-n convergence, and approximate (asymptotic) normality. We illustrated how to get a sampling distribution with the help of an artificial example: the true value of a statistic to figure out was actually its value in the entire dataset. We wanted to see the sampling distribution of this true value's estimates from data with fewer observations.

But that was an artificial situation. In practice we examine all the data we have, and we would like to uncover the sampling distribution of a statistic in samples similar to that data. In particular, we want the sampling distribution of samples of the same size as the original data, all of which represent the same population or, more generally, the same general pattern.

The **bootstrap** is a method to achieve just that: it creates the sampling distribution across repeated samples that are representative of the same population, or general pattern, as the original data and also have the same size. The bootstrap method stretches the logic of the simulation exercise to draw samples using the data we have, and those samples have the same size as the original data yet are different from it. We might think that this should be impossible just like it is impossible to pull yourself out of the swamp by your bootstraps. Hence the name of the method. It turns out, however, that the trick is possible here.

The bootstrap method takes the original data and draws many repeated samples of the size of that data. The trick is that the samples are drawn with replacement. The observations are drawn randomly one by one from the original data; once an observation is drawn it is "replaced" into the pool so that it can be drawn again, with the same probability as any other observation. The drawing stops when the sample reaches the size of the original data. The result is a sample of the same size as the original data, yielding a single **bootstrap sample**. This bootstrap sample includes some of the original observations multiple times, and it does not include some of the other original observations. Perhaps surprisingly, in data that are moderately large, more than one third of the original observations in the data don't end up in a typical bootstrap sample.

Repeating this sampling many times, the bootstrap method creates many repeated samples that are different from each other, but each has the same size as the original data. The miracle of the bootstrap is that the distribution of a statistic across these repeated bootstrap samples is a good approximation to the sampling distribution we are after: what the distribution would look like across samples similar to the original data.

![](_page_13_Diagram_2.jpeg)

**Figure 5.4** Bootstrap samples

**Note:** Illustration of the bootstrap method of uncovering the sampling distribution of the estimates of a statistic. Three bootstrap samples drawn from the original sample; in each bootstrap sample some observations from the original sample are included more than once and some observations are not included.

The bootstrap method works if the variable we consider is independent across observations: its value is not related to its previous values or subsequent values. By sampling observations one by one and then replacing them into the pool to be possibly drawn again, we destroy the before–after relationships in the original data. That is not a problem if there is no relationship across observations, which is true in most cross-sectional data. If there is an important relationship, as in many kinds of time series data, this bootstrap method does not work. (Some time series variables may be independent across observations, as we had in our case study.) Note that there are more sophisticated bootstrap methods that work with time series data by preserving relationships across observations, but we don't consider those in this textbook.

Since the distribution of a statistic across bootstrap samples is a good approximation of the sampling distribution, it gives a good approximation of the standard error, too. The **bootstrap estimate of the standard error** is the standard deviation of the estimated values of the statistic across the bootstrap samples.

Once we have the standard error, we have everything we need for constructing the confidence interval of our choice. First, we take the value of the statistic estimated from the original data. Second, we take the standard error computed with the bootstrap. Using these two numbers, we calculate the confidence interval, for instance taking the *±*<sup>2</sup> SE for the 95% CI.

The bootstrap is based on a clever yet conceptually simple idea. It is computationally intensive: the computer has to take many random draws, calculate the estimated value of the statistic across many samples, store those results, and then calculate the standard deviation. All this is done by the machine, so it may take some time, but it is not the data analyst's time.

If the bootstrap sounds like a miracle, something too good to be true, it is because there is something to that. The bootstrap does indeed have its limitations, on top of the independence we discussed above. For example, it tends to provide very poor standard error estimates in the presence of extreme values. In fact, if the data has very extreme values, such as in the power-law distribution, the standard error estimates are way too small and very misleading. Moreover, the bootstrap may produce poor standard error estimates in small samples if the statistic is not the mean but the median or some other quantile. At the same time, there are many extensions of the bootstrap that can deal with some of its problems. In this textbook we focus on the average and related statistics of variables that are independent across observations: situations that are well suited for bootstrap standard error estimation.

It turns out that the largest advantage to SE estimation by the bootstrap method is that, in large datasets, it allows us to estimate confidence intervals for statistics other than averages. This includes quantiles or nonlinear functions of averages. This is a big advantage as the other method, which we'll discuss in the next section, is not available for many of those statistics.

### **Review Box 5.4 The bootstrap method**

- *•* The bootstrap is a method to generate samples that represent the same population, or general pattern, as our original data and also have the same size.
- *•* Each bootstrap sample is a random sample from the original data with replacement. The bootstrap procedure generates many such samples, approximating the sampling distribution of a statistic.
- *•* We use the bootstrap method to get the standard error (SE) of the estimate of a statistic: it is the standard deviation of the estimated value of the statistic across the bootstrap samples.

# **5.A5 CASE STUDY – What Likelihood of Loss to Expect on a Stock Portfolio?**

### *Bootstrap standard error estimation*

Going back to our example, the task is to estimate the confidence interval for the proportion of days with large negative returns. First, we estimate that proportion from the data: we have already done that, it is 0.5%. The second step is estimating its standard error. The third step is measuring plus and minus two standard errors around that 0.5% value. The result will be the 95% CI that tells us where to expect the majority of days with large negative returns in the general pattern represented by our data.

We estimate the standard error by bootstrap. We apply the bootstrap procedure we studied that is applicable for variables that are independent across observations. As we noted earlier, there appears to be some dependence in this data but it's weak and we ignore it.

Then the procedure is as follows. Take the original data and draw a bootstrap sample. Calculate the proportions of days with 5%+ loss in that sample. Save that value. Then go back to the original data and take another bootstrap sample. Calculate the proportion of days with 5%+ loss and save that value, too. And so on, repeated many times. In the end, we end up with a new data table, in which one observation stands for one bootstrap sample, and the only variable contained in it is the estimated proportion for each bootstrap sample. The standard error we are after is simply the standard deviation of those estimated values in this new data.

We created 10 000 bootstrap samples from the original data. Each bootstrap sample had 2519 observations just like the original data. We calculated the estimate of the statistic in each: the proportion of days with 5%+ loss. Its value varied across the bootstrap samples, from as low as 0.1% to as high as 1.2%. On average, the value of the statistic was 0.5, equal to its value in the original data. The median is equal to the mean, indicating a symmetric distribution.

Figure 5.5 shows the bootstrap distribution: the sampling distribution of the fraction of days with 5%+ losses across the 10 000 bootstrap samples. The histogram shows a bell-shaped distribution, as it should.

![](_page_15_Figure_4.jpeg)

**Figure 5.5** Bootstrap distribution of the proportion of days with losses of 5% or more

**Note:** 10 000 bootstrap samples from the original data; each had 2519 observations just like the original data. **Source:** sp500 dataset. Daily closing values of the S&P500 stock market index.

The goal of this exercise was to get the standard error of the statistic, which is the standard deviation across the bootstrap samples. Here that value is 0.14: this is the bootstrap SE estimate. With the standard error estimate at hand, we are ready to construct the confidence interval. The 95% CI is 0.5% *±* <sup>2</sup> *×* 0.14%, which is [0.22%, 0.78%] using values rounded to the second decimal. Its interpretation: in the general pattern represented by the 11-year history of returns in our data, we can be 95% confident that the chance of daily losses of more than 5% is somewhere between 0.22% and 0.78%.

# **5.7 The Standard Error Formula**

The bootstrap method reconstructs the entire sampling distribution and calculates the standard error directly from that distribution. In this section we show an alternative approach: using a formula for the standard error, without the need to simulate the entire sampling distribution by bootstrap or any other method.

The case we consider is a variable whose value is independent across observations in the data, just like for the bootstrap. The statistic we consider is the average. In this case we know that the sampling distribution is approximately normal, with the true value as its mean. We have seen that the standard error, which is the standard deviation of the sampling distribution, depends on the size of the sample. We called that dependence root-n convergence, as the standard error decreases by the square root of the sample size.

There is a relatively simple formula for the standard error (SE) of the average (¯*x*). The formula includes the root-n factor and just one other element. ¯*x* is the mean value of *x* in the sample; it is the estimate of the true mean value of *x* in the general pattern (or the population).

The **standard error formula** for ¯*x* is

$$SE(\bar{x}) = \frac{1}{\sqrt{n}} Std[x] \quad (5.1)$$

where *Std*[*x*] is the standard deviation of the variable in the data (the square root of its variance), and *n* is the number of observations in the data. We emphasize again that this formula is valid if the values of *x* are independent across observations in the data. There are corresponding SE formulae for variables with dependence across observations. We'll consider some of them in Chapters 9, 12, and 23 in this textbook.

The standard error is larger, the smaller the sample and the larger the standard deviation of the variable. The first of these we know already, it's root-n convergence. The second one is new. The relation of *SE*(¯*x*) to *Std*[*x*] is not an obvious one, but it makes intuitive sense. Recall that the standard error of ¯*x* is the standard deviation of the various ¯*x* estimates across repeated samples. The larger the standard deviation of *x* itself, the more variation we can expect in ¯*x* across repeated samples. At the extreme, if *x* is always the same so that *Std*[*x*] = 0, its average value estimated in various repeated samples should be the same, too, so that *SE*(¯*x*) = 0.

The standard error formula is built into all statistical packages. Therefore, we rarely compute it using the formula ourselves. Nevertheless, we think it is instructive to memorize this simple formula for the intuition it contains.

### **Review Box 5.5 The standard error formula**

- *•* The standard error formula of the estimate of an average is

$$SE(\bar{x}) = \frac{1}{\sqrt{n}} Std[x] \quad (5.2)$$

- *•* This formula gives a good estimate of the standard error if the values of *<sup>x</sup>* are independent across observations in the data.
- *• SE*(¯*x*) is larger if:
  - *◦* the number of observations, *<sup>n</sup>*, is smaller;
  - *◦* the standard deviation of the variable, *Std*[*x*], is larger.

# **5.A6 CASE STUDY – What Likelihood of Loss to Expect on a Stock Portfolio?**

### *The standard error formula*

Let's consider our example of 11 years' data on daily returns of the S&P500 portfolio. The size of the sample is n <sup>=</sup> 2519 so that √ (1*/n*) = 0.02. The standard deviation of the fraction of 5%+ losses is 0.07. Multiplying 0.07 by 0.02 results in 0.0014, or 0.14%. This is the same number that we got from the bootstrap exercise.

With the same SE as in the bootstrap, the CI and its interpretation are the same, too: the 95% CI is [0.22, 0.78]. This means that in the general pattern represented by the 11-year history of returns in our data, we can be 95% confident that daily losses of more than 5% occur with a 0.2% to 0.8% chance.

# **5.8 External Validity**

The confidence interval summarizes uncertainty about the true value of the statistic in the population, or the general pattern, that our data represents. An important part in inference is defining the population, or general pattern, we care about, and assessing how close it is to the population, or general pattern, our data represents. As we introduced earlier in Section 5.1, **external validity** is the concept that captures the similarity of those two general patterns. We say that the external validity is high when the two are the same. When the two general patterns are very different, we say that the external validity is low.

With high external validity, the confidence interval captures all uncertainty about our estimate. With low external validity, it does not. With low external validity, our estimate of the statistic is likely to be off with a larger likelihood than is suggested by the confidence interval. How much larger is very difficult to quantify. Therefore, we usually describe that extra uncertainty in qualitative terms only. For example, we may say that the CI captures all or most of the uncertainty when we believe that external validity is high. In contrast, when we believe that external validity is low, we say that the estimated value may be off with a higher likelihood than the CI suggests.

External validity is as important as statistical inference. However, it is not a statistical question. By that we mean that the methods of data analysis and statistics cannot be used to assess it in a direct fashion. Instead, we need substantive knowledge of the situations. Some data analysis may help in that assessment, such as benchmarking variables for which we have some information in the population we care about (benchmarking was introduced in Chapter 1, Section 1.7). But those methods can never fully assess external validity.

The most important challenges to external validity may be collected in three groups: time, space, and sub-groups. Viewed from a more abstract perspective, all three concern the stability of the general pattern, between the one our data represents and the one we care about.

First, stability in time. The data we analyze is always from the past, whereas the situation we care about is almost always in the future. Thus, in order to generalize from the data, we need to assume that the general pattern that was relevant in the past will remain relevant for the future.

In many applications, there is a great deal of stability. The impact of rain and temperature on crops is pretty stable from one year to another (even if the patterns of weather may change). At the same time, whatever predicts the success of businesses in an industry in the past may be different from what will predict their success in the future (regulations, trade relations, technology, and the entire business climate may change.

A specific issue with time is the occurrence of extreme values. Our data may be free of extreme values because some very rare extreme events may not have happened in the historic period that our data represents. However, this does not imply that such a rare extreme event could not happen in the future we care about.

Second, stability through space. The data we analyze may come from a different country, region, or city than the situation we care about. Taste and behavior of people may vary and so does historic background or the transport infrastructure. Whether that means that the general pattern of interest varies through space is an important question. For example, gender differences in earnings may differ from country to country; the extent to which better management is associated with exporting to foreign markets may be more stable across countries.

Third, stability across subgroups. A pattern may be strong among one group of people, but it may not be there for people in different professional, age, gender, cultural, or income groups. For example, an experiment may show that working from home makes employees more productive and less likely to quit a company in the service industry in China (this will be our case study in Chapter 20). Would working from home have similar effects on accountants or programmers at a Chinese IT company?

### **Review Box 5.6 External validity of the results of data analysis**

- *•* External validity of the results of data analysis is about how those results generalize to the population, or general pattern, we care about, from the population, or general pattern, our data represents.
- *•* When the results are close in the general pattern our data represents and in the general pattern we care about, we say the external validity of the analysis is high. When the two are far, we say its external validity is low.

# **5.A7 CASE STUDY – What Likelihood of Loss to Expect on a Stock Portfolio?**

### *External validity*

The 95% confidence interval of the probability of a daily loss greater than 5% was [0.2, 0.8] percent in our example. This is where the probability of such losses is likely to be found in the general pattern that our data represents.

The general pattern represented by our data is how things worked in the 11 years covered by our data; the general pattern we care about represents how things will work in the coming year. External validity of the 95% confidence interval is high if the future year will be like the past 11 years in terms of the general pattern that determines returns on our investment portfolio. With high external validity, this confidence interval would tell us where to expect the probability of 5%+ loss in the coming year.

However, external validity may not be that high in our case. Whether the next year will be like the past 11 years is difficult to tell. Even if we have no particular reason to expect the future to be systematically different, we can't rule that out. For instance, our 2006–2016 data includes the financial crisis and great recession of 2008–2009. It does not include the dotcom boom and bust of 2000–2001. We have no way to know which boom and which crisis is representative of future booms and crises to come.

Therefore, it makes sense to consider a wider interval for 5%+ loss in the general pattern in the future. How much wider is impossible to determine by data analysis. This is quite common, as we can't, in general, put numbers on uncertainty coming from low external validity. At the very least it is good practice to consider the 95% CI of [0.2, 0.8] to be too narrow. Sound investment decisions based on our analysis should acknowledge that daily losses of more than 5% may have a higher probability than 0.8%, the upper end of this interval.

This concludes our case study. Our question was the frequency of a large loss we can expect for the coming calender year on a portfolio of company stocks that is represented by the S&P500 index. This case study illustrated how to make statistical inference in two ways, using the bootstrap and using a formula for the standard error. The two methods gave the same result, which is how it should be, and is almost always the case when the distribution of the variable is not very skewed and has no extreme values, the statistic is an average and the sample is large enough. Then we used this SE to construct a 95% confidence interval to quantify the degree of uncertainty about the true value of the statistic: where we can expect the probability of a 5% or larger loss may be in the general pattern that determined the 11-year history of our data. Before carrying out that statistical inference, we used the data of this case study for a simulation exercise to illustrate the concept of repeated samples. Finally, we illustrated the way to think about inference in general: start thinking external validity, go ahead with statistical inference if there is a chance that external validity is high, and then return to the question when the analysis is done, to qualify its results in case external validity is not that high.

# **5.9 Big Data, Statistical Inference, External Validity**

Big Data and the advance of computing have changed the way we conduct statistical inference in several important ways. Recall that Big Data means a great many observations, or, less often, a great many variables. The case of many variables can pose a unique challenge for inference, and we'll discuss that in Chapter 6, Sections 6.8 and 6.10. Here we focus on Big Data with very many observations.

With very many observations, confidence intervals are typically very narrow. That should be obvious by now, from the more abstract concept of root-n convergence and the more tangible role of the number of observations in the SE formula. Whatever statistic we estimate from our Big Data, it will be very close to its true value in the population, or general pattern, our data represents. Thus, statistical inference is just not very important with such Big Data.

In case we still wanted to carry out statistical inference, the advances in computing makes it a lot easier to use computationally intensive methods, such as the bootstrap, instead of formulae. This is actually more important with not-so-big data. With very big data, the bootstrap process may take a lot of time.

Importantly, however, Big Data in itself does not change the need to assess external validity or the way to do that. In particular, our analysis does not have higher external validity just because we have many observations. External validity is not affected by the size of the dataset or the ability to carry out better statistical inference by computationally intensive methods. From the viewpoint of external validity, having very many observations that poorly represent the general pattern that we are after is just as problematic as having few such observations. Indeed, a smaller representative dataset may be highly superior to a huge non-representative dataset.

This concludes our chapter that introduces the conceptual questions of generalizing from data, and the methods to carry out statistical inference. The next chapter introduces testing hypotheses, a way to look at the same question from a more specific angle.

# **5.10 Main Takeaways**

Generalizing results of an analysis from our data usually means guessing the value of a statistic in the population, or general pattern, that we care about.

- *•* First step is computing the confidence interval that can tell what the value of the statistic may be in the population, or general pattern, our data represents.
- *•* Second step is assessing external validity: how close the population, or general pattern, we care about is to the population, or general pattern our data represents.
- *•* With Big Data (large *<sup>N</sup>*), statistical inference is often not interesting but external validity remains important.

# **PRACTICE QUESTIONS**

- **1.** When do we call a sample representative and is it connected to random sampling?
- **2.** What are the two parts of the inference process? List them, explain them, and give an example with the two parts.
- **3.** When do we say that results from analyzing our data have high external validity? Low external validity? Give an example for each.
- **4.** What's the population, or general pattern, represented by the monthly time series of unemployment rates in Chile between 2000 and 2018?
- **5.** What's the population, or general pattern, that represents the time series of GDP in Vietnam between 1990 and 2020?
- **6.** Does it make sense to create a confidence interval for a statistic that you calculated using cross-country data with all countries in the world? If not, why not? If yes, what's the interpretation of that CI?
- **7.** What does the confidence interval show? What are the typical likelihoods used for them?
- **8.** The proportion of daily losses of more than 2% on an investment portfolio is 5% in the data. Its confidence interval is [4,6] percent. Interpret these numbers.
- **9.** In the data that is a random sample of the population of your country from last year, 30-year-old market analysts earn 30% more than 25-year-old market analysts, on average. The 95% CI of this difference is [25,35] percent. Interpret these numbers.
- **10.** In the example above, what can you conclude about the expected wage difference between 30 and 25 year-old market analysts in your country five years from now? In a different country five years from now?
- **11.** How would you estimate the bootstrap standard error of the average of a variable from cross-sectional data?
- **12.** What's the standard error formula for an average, and what does it imply about what makes the SE larger or smaller? Under what assumption does this formula work?
- **13.** How do you create the 95% CI of a statistic if you know its SE? How do you create the 90% CI?
- **14.** Name two kinds of stability that are important challenges to external validity. Give an example for each when they are likely to result in low external validity.
- **15.** You downloaded data from the World Development Indicators database on GDP per capita and CO<sup>2</sup> emission per capita, and find that their correlation coefficient is 0.7, with SE = 0.05. Create a 95% CI and interpret it.

### **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Download ten years of daily data on the price of a financial asset, such as an individual stock, or another stock market index. Document the main features of the data, create daily percentage returns, and create a binary variable indicating large losses by choosing your own cutoff. Estimate the standard error of the estimated likelihood of large daily losses by bootstrap and using the SE formula; compare the two, and create 95% confidence intervals. Conclude by giving advice on how to use these results in future investment decisions. [\*]
- **2.** Download ten years of daily data on the price of a financial asset, such as an individual stock, or another stock market index. Create daily percentage returns, and create a binary variable indicating large losses by choosing your own cutoff. Carry out a simulation exercise pretending that the truth is contained in your entire data and you want to infer that from a sample of 300 days. Take repeated samples, visualize the distribution of large daily losses, and describe that distribution. Repeat the simulation with samples of 900 days instead of 300 days, and compare the results. [\*\*]
- **3.** Use the hotels-europe dataset and pick two cities and the same date. In each city, take hotels with three stars and calculate the average price. Estimate the standard error of the estimated average price by bootstrap and using the SE formula, and create 95% confidence intervals. Compare the average price and the confidence intervals across the two cities, and explain why you have a narrower CI for one city than the other. [\*]
- **4.** Use the wms-management-survey dataset and pick two countries. Estimate the average management quality score in each. Estimate their standard errors by bootstrap and using the SE formula, and create 95% confidence intervals. Compare the average prices and the confidence intervals across the two countries, and explain why you may have a narrower CI for one country than the other. Discuss the external validity of your results for the quality of management in your country of origin in the current year. [\*]
- **5.** Download the most recent data from the World Development Indicators website on GDP per capita and CO<sup>2</sup> emission per capita. Divide countries into two groups by their GDP per capita and calculate the average difference in CO<sup>2</sup> emission per capita between the two groups. Use bootstrap to estimate its standard error, create the appropriate 95% CI, and interpret it. [\*\*]

# **REFERENCES AND FURTHER READING**

A classic but still relevant introduction to the logic of statistical inference is the introductory chapter of Ronald A. Fisher's 1925 book (Fisher, 1925). On the central role that the confidence interval should play in statistical inference in economic applications see Romer (2020). The way statistics represents uncertainty and potential issues with this approach is discussed in a historical context by Salsburg (2001). A related, but broader question is examined in great detail by Manski (2020): why should results of data analysis try to quantify the degree of uncertainty when data analysts want to influence decisions?

On Bayesian analysis, a comprehensive text is Gelman et al. (2018). Andrew Gelman also has a great blog on statistics and causal analysis in social sciences at http://statmodeling.stat.columbia .edu/.

# **5.U1 UNDER THE HOOD: THE LAW OF LARGE NUMBERS AND THE CENTRAL LIMIT THEOREM**

The **Law of Large Numbers** (LLN) and the **Central Limit Theorem** (CLT) are the two most important tools to assess how an estimate in a dataset compares to its true value: its value in the population, or general pattern, represented by the data. The LLN and the CLT are true when our estimates are averages.

In a nutshell,

- *•* the LLN tells us that the estimated average (¯*x*) is likely to be very close to the true mean if our sample is large enough, while
- *•* the CLT tells us in what range ¯*<sup>x</sup>* is around the true mean and helps to estimate that range from the sample we have.

The results of the LLN and the CLT are mathematically correct when the samples are infinitely large. Of course, in practice they never are. We use these results to describe how things look like in samples that are "large enough." What "large enough" means is not defined by the theorems.

There are, however, many simulation studies that give us some guidance. If the variable is close to normally distributed, it seems that these theorems give surprisingly good approximation for samples as small as 40 or even smaller. The further away the variable is from normality, the larger the sample needs to be. A few hundred observations almost always justify the use of the LLN and CLT results. There are special cases, though, with large extreme values, when even hundreds of observations may not be enough, so some alertness is helpful.

The LLN and CLT we present below are derived for **i.i.d. variables**: identical and independently distributed variables. For such variables, the value of this variable in one observation conveys no information about its value in another observation, and knowing nothing more than the position of an observation in the data, we should expect that it is just like any other observation. The LLN is true for many other kinds of variables, too. There are versions of the CLT that are true for other kinds of variables; they differ from the version we present by the standard deviation of the normal distribution. We do not consider those other LLN and CLT results here.

The LLN tells us that in large enough samples, our estimates of the average will be very close to their population value. The larger the sample, the closer to that value our estimate will be.

The theorem itself tells us that the sample average of a variable gets very close to the population mean of that variable if the sample is large.

The most straightforward version is derived for i.i.d. variables. As a formula, LLN says that

$$\bar{x} = \frac{1}{n} \sum_{i=1}^n x_i \rightarrow E[x] \text{ in probability} \quad (5.3)$$

where *<sup>E</sup>*[*x*] means the true expected value of *<sup>x</sup>*, and *→* in probability means that the left-hand side of the formula approaches the right-hand side, with probability 1 if *n* goes to infinity. Somewhat more precisely this means the following: tell me how close you want to be to the population value and I can give you a large enough sample size that will get you that close with as high a probability as you want: 90%, 99%, or 99.99%. Another notation of the same thing is that the probability limit, abbreviation plim, of the sample average is the expected value:

$$\lim \bar{x} = E[x] \quad (5.4)$$

The LLN assures us that the estimated value is likely close to the true value, but it does not tell us how close it is. This is where the CLT can help.

The CLT states that, in large enough data, the estimated average will be distributed normally around the true expected value, and the variance of this normal distribution is related to the variance of the original variable that makes up the average.

The CLT we discuss here is derived for i.i.d. variables. The CLT states the following:

$$\sqrt{n}(\bar{x} - E[x]) \stackrel{A}{\sim} N(0, Var[x]) \quad (5.5)$$

In English, the sample average minus the expected value, multiplied by the square root of the sample size, is distributed approximately normally (the wiggle with letter A on top means approximate distribution) with mean zero and variance that equals the variance of the variable itself.

Of course we rarely are interested in the distribution of things like *√ <sup>n</sup>*(¯*<sup>x</sup> − <sup>E</sup>*[*x*]). Instead, we are usually interested in the distribution of ¯*x* itself. The question is how we can get that from the CLT. The formula is relatively straightforward:

$$\bar{x} \stackrel{\mathcal{A}}{\sim} N \left( E[x], \frac{1}{n} Var[x] \right) \quad (5.6)$$

In large samples, the sample average is distributed approximately normally around the population mean, and the variance of that distribution equals the variance of the variable itself divided by the sample size.

One may wonder why we state the CLT in the first form at all instead of proceeding right away with this second form. The reason is that the theorem is literally true as *n* goes to infinity; but then the variance in the second formula would go to zero (as it should, otherwise it would not be consistent with the LLN, which says that sample mean should go to the population mean with probability one). In practice, there is of course no such thing as an infinitely large sample. Instead, we want to interpret these theoretical results as approximations in large samples. So we can use the second formula in practice.

In order to understand the main messages of the CLT, let's go back to the theoretically derived first formulation. It is instructive to break down the message of the CLT into three pieces:

- 1. In large enough samples, the estimated average minus the true expected value, multiplied by the square root of the sample size, falls within a range around zero. Technically, it is a variable, which means that we can't tell its value for sure but we can tell its distribution. This means that for any probability, we can find a range within which the variable falls with that particular probability. If you think about it, this is already a remarkable result. As the sample size goes to infinity, *√ n* goes to infinity. At the same time, ¯*x*, the sample average, goes to the expected value *E*[*x*] with probability one (by the LLN), so that their difference ¯*<sup>x</sup> − <sup>E</sup>*[*x*] goes to zero with probability one. And here is the interesting thing: the product of the two goes neither to infinity nor to zero. Actually, we know more: it will fall within certain ranges around zero with certain probabilities.
- 2. The distribution of this thing, the sample average minus the expected value multiplied by the square root of the sample size, is normal. This is true regardless of the distribution of the variable

itself. This is a remarkable result, too. Whatever the distribution of *x*, the distribution of *√ <sup>n</sup>*(¯*<sup>x</sup> − <sup>E</sup>*[*x*]) will be normal. That's right: whatever the distribution of *<sup>x</sup>* is! In fact, you can think of the normal distribution as defined by the CLT, so that we can expect something to be distributed normally if it is the average of many independent things.

- 3. The mean and the variance of that distribution equal the mean and the variance of the original variable itself. Thus, if we know the sample size *n*, the mean of *x*, and the variance of *x*, we know everything about the distribution. That is, of course, if the sample is large enough. The great thing is that we have pretty good estimates for these: the LLN guarantees that we can substitute the sample average and the within-sample variance for the population mean and variance, respectively. Why? The LLN tells us that the sample mean *x* is close to the population mean *E*[*x*]. But the LLN also tells us that the within-sample variance is close to the population variance because the latter is a kind of a mean, too: *Var*[*x*] = *<sup>E</sup>*[(*x<sup>i</sup> − <sup>E</sup>*[*x*])<sup>2</sup> ]. So the variance within the sample, <sup>1</sup> *n* ∑*n i*=1 (*x<sup>i</sup> −* ¯*x*) 2 , is close to the population variance in large samples.