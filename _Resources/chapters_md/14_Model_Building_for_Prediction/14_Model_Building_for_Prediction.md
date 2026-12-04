# **14 Model Building for Prediction**

**How to build a regression model for prediction; how to use LASSO to help with variable selection and functional forms; and how to evaluate a prediction on a holdout sample**

### **Motivation**

You want to predict rental prices of apartments in a big city using their location, size, amenities, and other features. You have access to data on many apartments with many variables. You know how to select the best regression model for prediction from several candidate models. But how should you specify those candidate models to begin with? In particular, which of the many variables should they include, in what functional forms, and in what interactions? More generally, how can you make sure that the candidates include the truly good predictive models? You want to predict hourly sales for a new shop that your company is about to open. You have data from an existing shop that sells similar products. How should you define your *y* variable, and how should you select your predictor variables for regression models that you can choose from to find the best model? And how can you evaluate the prediction in the end in a way that also informs decision makers about the uncertainty of your prediction?

We have learned to use BIC or cross-validation to select the best regression model for prediction, and we have learned how to think about its external validity. But how should we specify the regression models? In particular, when we have many candidate predictor variables, how should we select from them, and how should we decide on their functional forms?

This chapter discusses how to build regression models for prediction and how to evaluate the predictions they produce. With respect to model building, we discuss whether and when it's a good idea to take logs of the *y* variable and what to do with such a prediction, how to select variables out of a large pool of candidate *x* variables, and how to decide on their functional forms. We introduce LASSO, an algorithm that can help with variable selection. With respect to evaluating predictions, we discuss why we need a holdout sample for evaluation that is separate from all of the rest of the data we use for model building and selection. We close this chapter with a discussion on the additional opportunities and challenges Big Data brings for predictive analytics.

We have two case studies in this chapter. First, we continue looking at used cars with the **Predicting used car value: log prices** case study, using the used-cars dataset. We use this case study to discuss whether to take logs of *y* and, if yes, what to do with such a prediction. The main case study in this chapter is **Predicting Airbnb apartment prices: selecting a regression model**; it aims to predict the price of Airbnb apartments in London, UK, based on their many characteristics using the airbnb dataset. This case study illustrates the use of a holdout sample and the various methods of building regression models.

### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* understand the process of building regression models for prediction;
- *•* carry out predictions of *<sup>y</sup>* using models with ln *<sup>y</sup>*;
- *•* use LASSO to specify a regression model for prediction and understand how this leads to a selected set of the candidate *x* variables;
- *•* define and use a holdout sample to evaluate a prediction using various diagnostic tools.

## **14.1 Steps of Prediction**

In the previous chapter we overviewed the conceptual framework for prediction, focusing on the task of selecting the best prediction model. In this chapter we discuss more details of the process of prediction. Similarly to the previous chapter, we'll focus on quantitative predictions using linear regression. Some of what we discuss in this chapter is more general and is applicable to other prediction methods, which we'll cover in subsequent chapters. Other topics are specific to regressions. We'll be clear about this distinction along the way.

Before discussing specific topics, let's summarize the main steps of the prediction process. All data analysts go through all of these steps, even if sometimes resorting to default options, leaving things as they are. As always, we recommend making conscious decisions: thinking through each step in an explicit way even if, in the end, we may opt for a default option.

Figure 14.1 summarizes the most important steps.

![](_page_1_Diagram_11.jpeg)

The starting point is the business or policy question we seek to answer. What do we want to predict, and for what kinds of observations? What decisions would that prediction support? Answering this question is necessary to make good decisions in subsequent steps.

Based on the question, we need to define *y*, the target variable. In some cases, this requires no action – the business question defines it: the price of our used car is one such case. However, for other instances, it requires thinking and decision making. If interested in predicting the probability of survival of companies, we need to define what we mean by survival (filing tax forms? having employees? reporting nonzero sales? all three?), and what time horizon we have in mind (one year from now? two years?). Similarly, we need to define live data: what the target observations are for which we want to predict *y*.

The following steps are selecting the observations to use (sample design), deciding whether to transform *y* (label engineering), and how to select the predictor variables, their functional form and potential interactions (feature engineering). The subsequent sections of this chapter provide more details about these steps.

Using the data that results from the previous steps, we can start building our models; we will discuss several tools for building linear regressions in this chapter. The next step is model selection, which was the topic of Chapter 13, Section 13.7. The final steps are making the actual prediction by using the selected model, and then evaluating its performance by applying diagnostic tools.

## **14.2 Sample Design**

**Sample design** means selecting observations from the raw data (the dataset we got or collected) to create the data we'll use for predictive analysis. The data we use for analysis is what we called the original data. Well, that original data may actually be a selected part of all of the data we could use. The reason is simple: we want to have the data used for the analysis as close to the live data as possible. Sometimes selecting observations helps in that, and our original data will contain only a subset of observations from the raw data. In other cases, the original data will contain all observations from the raw data.

The main task of a prediction is to use patterns of association between *y* and *x* in the original data to predict *y* in the live data. To achieve high external validity, we need the original data and the live data to be as close as possible in terms of those patterns. Of course, we can't ensure that: we cannot observe *y* in the live data. But we may be able to compare the distribution of the *x* variables. Whether we want the range and distribution of *x* in the original data close to that in the live data is a decision we have to make. There is a trade-off here: we want the patterns of association between *y* and *x* to be the same, but we also want many observations in the original data. With Big Data with millions or billions of observations, that tends to be less of an issue. With smaller datasets we may decide either way.

For example, when we want to predict sales in a newly opened store using seasonality of sales in existing stores, the *x* variables are hours of the day, days of the week, months of the year. These *x* variables are always observable: we know their values for all observations both in the original data and the live data. Thus, if we want, we can make sure their distribution is the same in the two data. If we want to predict sales in March, our live data has the month of March and not from other months. We can also choose to make the original data for the analysis consist of observations from March only. We would do so if we thought that the patterns of seasonality by day of the week and hour of the day were very different in March than in other months. Alternatively, we can include all months in the original data if we think the patterns of daily and hourly seasonality are not that different across

months. This way we would gain 12 times as many observations, which would reduce estimation error by a factor of more than 3. Or we could include February, March, and April, if we think they are similar enough but the rest of the months are different.

Sometimes, as in the examples above, we have more *x* values in the original data than in the live data (more months, more industries, more countries, and so on). Other times the opposite problem is true: we have fewer *x* values in the original data than in the live data. For example, we may want to predict the survival chances of many kinds of companies, but we only have data on companies of a certain size. In such cases we can't give a prediction for all kinds of observations in the live data. Thus, the best we can do is be explicit about the parts of the live data for which we can carry out a prediction.

A second issue that sample design should deal with is observations with missing *y* values. Such observations should be dropped from the data: we can't use them for predicting *y*. If a large fraction of our observations have missing *y*, we had better understand why they are missing. If, moreover, we uncover systematic patterns in missing *y* values, we may have a problem. At a minimum we should acknowledge this problem and be transparent about it when presenting the results of our prediction. At best, we may want to carry out another prediction together with our main one, predicting the probability of missing *y*. The results of that prediction can help understand for which observations we have a better chance to predict *y* and for which observations we have a worse chance.

Yet one more question is what to do with extreme values. As always, this decision should be guided by whether the patterns we are interested in should be valid for extreme values. In particular, here we should keep extreme values of *y* or *x* if they may be part of the live data. In contrast, we should exclude them if we know they would not be part of the live data. As we tend to know more about the distribution of *x* in the live data than the distribution of *y*, we should be more conservative with extreme *y* values. In particular, we shouldn't discard observations with extreme *y* values except in the – extremely rare – case when we know for sure that those extreme *y* values won't occur in the live data.

For example, when predicting sales, we may have some days in the original data with unusually low *y* values. After some digging we may find out that those happened because of severe weather conditions that kept customers from coming into the stores. In this case it's probably not a good idea to discard those observations from the original data. Severe weather conditions may affect sales in the live data, too. In contrast, if we find out that some extreme sales values in the data are due to recording errors, we should probably discard those observations from the original data. True, if recording errors occurred in the past, they may occur in the live data, too. But our task is to predict sales, not how sales are recorded.

## **14.3 Label Engineering and Predicting Log** *y*

The next step in our list is label engineering: deciding on the functional form of *y*. Most of the time that means leaving *y* as it is in the original data. Sometimes, though, we may want to transform it. An example is when we have a quantitative *y*, but most of its values are concentrated at two values. In this case we may want to transform the original *y* into a binary one, transforming all values to one of the two frequent values and carrying out a probability prediction or classification instead of a quantitative prediction. For example, our data is about ads shown and number of clicks by people: 80% did not click, 18% clicked once, and 2% clicked more than once. Here, a binary click or no-click would be better to predict than the original count of clicks.

The most frequent example of transforming *y* is taking the log. As we discussed it in Chapter 8, Section 8.2, taking the natural log of the *y* variable can make modeling easier, at least for linear regressions. For example, when price is the target variable, its relation to predictor variables is often closer to linear when expressed as log price. This tends to have both substantive and technical reasons. Log differences approximate relative, or percentage differences, and relative price differences are often more stable. The related technical advantage is that the distribution of log prices is often close to normal, which makes linear regressions give a better approximation to average differences.

Whether we should transform *y* into a log value for prediction is an important modeling choice, but one that is not straightforward. Very often, we will try both options and then select the one that gives a better prediction, for example, by cross-validation.

Importantly, regardless of whether *y* is in logs or not, we want to predict the original *y* variable, not its log. Thus, when we have ln *y* in the prediction model, we want to transform its predicted value back to *<sup>y</sup>*. In other words, we want <sup>ˆ</sup>*<sup>y</sup>* not lnc*<sup>y</sup>*. As *<sup>y</sup>* <sup>=</sup> *<sup>e</sup>* ln *y* , it seems reasonable to think that all it takes is simply to raise *<sup>e</sup>* to the power of (lnc*<sup>y</sup>*) to get <sup>ˆ</sup>*y*. It turns out, however, that this is not the best solution. Instead, we have to adjust this power by a function of the standard deviation of the residual *σ*ˆ of the regression model with ln *y* on its left-hand side:

$$\hat{y}_j = e^{\widehat{\ln} y_j} e^{\hat{\sigma}^2/2} \quad (14.1)$$

The reason behind the **log correction** is a little complicated. It has to do with two things: first, the exponential function is not linear, and second, the regression and most other predictions are models of the expected value. The regression predicts the expected value (mean) of ln *y*, while we need the expected value (mean) of *y*. But the mean of *e* ln *y* is not the same as the mean of *y* since the log function is not linear. The correction term serves to remedy this. Actually, this correction is an approximation: it is correct only when *y* is lognormally distributed conditional on the *x* variables (see the expected value of the lognormal distribution in Chapter 3, Section 3.9). The closer the distribution of *y* (conditional on *x*) is to lognormal, the better the approximation.

### **Review Box 14.1 Predicting log versus level target variables**

- *•* When using linear regression for prediction, taking log of *<sup>y</sup>* may be a good option.
- *•* Even when our model is about ln *<sup>y</sup>*, we want to predict *<sup>y</sup>* not ln *<sup>y</sup>*. To do so we need to work more; the log correction formula is often a good approximation:

$$\hat{y}_j = e^{\widehat{\ln y}_j} e^{\hat{\sigma}^2/2}$$

where *σ*ˆ is the standard deviation of the regression residual.

## **14.A1 CASE STUDY – Predicting Used Car Value: Log Prices**

#### *Levels or logs*

In the case study **Predicting used car value with linear regressions** that we introduced in Chapter 13, the question was pricing a certain type of car. To that aim we used the used-cars dataset on used cars of the same type collected from classified ads. In this case study we work with the same dataset.

The question we investigate here is whether to transform *y* into ln *y*. *y* is price, and we argued earlier, e.g., in Chapter 8, Section 8.2, that we should always consider transforming prices to log prices in regression analysis.

To get a sense for why log transformation of the price variable may make sense, let's look at its relationship with the age of the car. The non-parametric lowess regression estimates provide the predicted values. Both figures show a strong negative association but also some variation around the regression line. The log model of Figure 14.2b shows a simple linear pattern, while the one of Figure 14.2a shows a nonlinear one.

![](_page_5_Figure_5.jpeg)

**Figure 14.2** Car price, or ln car price, and age. Lowess non-parametric regressions

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago area, N=281.

Hence, to model the price–age relationship we should either use log price as the target variable or have a polynomial function of age. The first one has fewer coefficients and allows for a simpler interpretation. Recall, however, that our goal is not to have a simpler functional form or a nicer picture or an easier interpretation of the patterns of association. Instead, we want to predict price. Thus, we want the model that is best at predicting price, and that model may have price itself or log price as the dependent variable.

Table 14.1 shows the predicted values from Model 3 (Chapter 13, Section 13.A2) that has age, odometer reading, whether the car is an LE, and in excellent or good condition. The table shows the predictions from both the level and log model (i.e., the models with both price and log price as the predicted variable). The predictions from the log model are transformed back to price using the log correction formula in Equation (14.1).

The point prediction from the log model is similar to the level model. The predicted price is 6000 dollars when price is in logs, very close to the predicted value from the level model.

**Table 14.1** Prediction with the model in log of *y*

|                     | Model in logs | Recalculated to level | Model in levels |
|---------------------|---------------|-----------------------|-----------------|
| Point prediction    | 8 63          | 5932                  | 6073            |
| 80% PI: upper bound | 8 18          | 3783                  | 4317            |
| 80% PI: lower bound | 9 08          | 9301                  | 7829            |

**Note:** Predictions based on Model 3 – for details see Chapter 13, Table 13.1. Point predictions and 80% prediction intervals (lower bound and upper bound). Second column is level predictions from the log model with correction. Third column repeats prediction results from level model; it has squared age and odometer.

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago area. N=281.

But the prediction intervals differ. To get the PI for the log model, we simply calculated the PI for log price and converted the endpoints to predicted price values using the appropriate correction term. The result is [3783*,* 9301]. While the 80% prediction interval is symmetric for level regression, it is asymmetric for the log based regression with an upper bound further out. That is because the PI in log prices is symmetric by design, but when we undo the log transformation, we expand deviations in the positive direction. This leads to a wider prediction interval, primarily because of a higher upper bound. This is a disadvantage of the log model: its prediction can become more uncertain.

## **14.4 Feature Engineering: Dealing with Missing Values**

**Feature engineering** is the part when we take the variables as recorded in the raw data and create the *x* variables that we'll include in a predictive model. Those *x* variables are called **features** in predictive analytics.

The first part of feature engineering is data cleaning, something we always do with the variables we want to use. As discussed in Chapter 2, Section 2.9, this includes discovering and handling missing values. In a prediction context, dealing with missing values is an especially relevant task: with any missing value, an observation may not be used for prediction. This is also called the need for complete input data: a set of observations with all predictors *x* and the target variable *y* need to be non-missing.

We should start by describing the missing value problem, variable by variable, listing the percent of missing values for each. Then, for each variable, we have to decide what to do.

Our first option is to keep observations with missing values and replace the missing values with something else. Recall, from Chapter 2, Section 2.9, that for qualitative variables we may simply create another category, missing value, and a corresponding binary variable. For quantitative variables, we may replace it with an imputed value, such as the overall average, but here, too, it is good practice to create a binary variable indicating that the original value was missing. Note that this binary (flag) variable's value will not matter for prediction if randomly missing, but it may matter if it's a result of some selection. Also, we need to check the source of why values are missing; in some cases missing means zero, and hence, imputation should also be zero.

The second option is to drop the *x* variable in question from the analysis. When a large fraction of the observations have missing values, that is often the best choice. This way we lose a predictor variable only. Dropping this variable makes sense especially if we expect it to have a lot of missing values in the live data, too.

Our third option is dropping the observations with missing values. We recommend using this option only if there are very few missing values for a few variables. Otherwise, we can end up with dropping many observations altogether.

## **14.5 Feature Engineering: What** *x* **Variables to Have and in What Functional Form**

The second part of feature engineering is **variable selection**: what variables to have in the model and in what functional forms, including potential interactions.

We should start with what variables we want to consider for the prediction. The aim is to build several prediction models, from which we'll select the best one, for example, by cross-validation. Thus, a good practice is to select a broader set of candidate *x* variables, clean them, and specify models of varying complexity using them. Less complex models would have fewer *x* variables and in simpler functional forms; more complex models would have more *x* variables and/or more complicated nonlinear functions and more interactions.

Specifying the functional form of the *x* variables is another difficult aspect of feature engineering. That includes capturing nonlinear relationships with quantitative *x* variables (quadratic, other polynomial, piecewise linear spline), deciding on the number of categories for qualitative variables (joining rare categories into fewer ones), and deciding on interactions. The emphasis is on getting the best fit without overfitting the data.

But how should we decide on these questions? How should we specify what *x* variables should go in the models that we'll evaluate, and in what functional forms?

Domain knowledge is important: knowledge from previous analyses, and/or theory, about what tends to make *y* different. Domain knowledge can help answer what *x* variables are likely to be more important versus less important, what interactions are likely important, and where should we be most worried about nonlinearity. For instance, professional weather forecasts use computational models that use the laws of physics to relate many variables and feed in measured values of those variables from data. Or, many central banks complement purely data-driven inflation forecasts with predictions from general equilibrium models that are simplified representations of how the economy works.

The other source of information is, of course, the data itself. Exploratory data analysis (EDA) is a key part of all predictive analytics. We do EDA to make sure we understand the content of each *x* variable, to make sure they are as clean as possible, and to understand their distribution. Besides exploring the variables themselves, we need to investigate the patterns of association with the *y* variable, making use of the tools we covered in Chapters 4 and 8. In addition, we may look at how the *x* variables are correlated with each other, to make sure that we don't include variables together that are extremely closely related to each other (e.g., that have a correlation coefficient of 0.95), unless we have a very good reason to do so.

This work is tedious and time consuming. Some of it is unavoidable. We need to know our data: we should never build models with *x* variables whose content we don't understand. That's because we cannot assess, or even think about, stability of the patterns of association between *y* and *x* if we don't know what those variables are, what their content is, and how they are measured. And assessing stability is necessary for assessing external validity, which is a key aspect of a good prediction. Thus, we can play around with data and train and test models without knowing

what's in them, but that won't necessarily help with the true goal of our analysis: predicting *y* in the live data.

However, some parts of this long and tedious work can be made more efficient. Later in this chapter we'll learn about algorithms that can select variables, functional forms, and interactions, to build one or more candidate models that we can then evaluate by cross-validation. Before doing so, let us introduce our second case study.

### **Review Box 14.2 Feature engineering**

Feature engineering typically includes:

- *•* deciding on what predictor variables to include;
- *•* exploring and addressing potential missing values and extreme values;
- *•* deciding about function forms of the predictor variables;
- *•* designing possible interactions of the predictor variables.

## **14.B1 CASE STUDY – Predicting Airbnb Apartment Prices: Selecting a Regression Model**

#### *Question and data*

Our second, and longer, case study in this chapter is **Predicting Airbnb apartment prices: selecting a regression model**. This case study is about predicting the rental price for an apartment offered by Airbnb in London.

The goal is to predict the price that may be appropriate for an apartment with certain features. This prediction can help answer various business questions. One such question is what revenue we could expect if we invested in an apartment in London and rented it via Airbnb. Another question is finding a good deal for one night in a specific neighborhood. We narrowed down the question to predict prices for apartments in Hackney, a London borough. To plan for that, we have to know what rental price we can expect to receive for various kinds of apartment at various locations of the city.

This is a quantitative prediction exercise and a cross-sectional prediction. We want to predict prices for many types of apartments in Hackney, London. For external validity we have to worry about the extent to which the patterns of association between price and apartment characteristics and location remain stable between the time our data is collected and the future date of our inquiry. We'll return to this question at the end of the case study.

The case study uses the airbnb dataset. The dataset has a single data table that includes 4499 observations. The data refer to rental prices for one night in March 2017. The target variable is price per night per person, expressed in US dollars, because it was US dollars in the raw data.

Similarly to the used cars case study earlier, we are predicting price. Thus, we should ask whether we should leave the price variable as it is or take its log. The two histograms in Figure 14.3 show the distribution of price and log price.

![](_page_9_Figure_2.jpeg)

**Figure 14.3** Airbnb apartment price and ln price distributions.

**Note:** Price for one night in US dollars. Histograms without extreme values (price < 400 US dollars).

**Source:** airbnb dataset, Hackney, borough of London, March 2017. Observations with 7 or fewer guests accommodated. N=4393.

> As usual with price data, the distribution of Airbnb apartment prices is strongly skewed with a long right tail. Log price is close to normally distributed. Here we don't take log of price but carry out the prediction with price as the *y* variable for all models. You will be invited to carry out the prediction with log price as a data exercise.

![](_page_9_Figure_7.jpeg)

**Figure 14.4** Airbnb apartment price distribution by important features

**Note:** Box plots for price; the graphs don't show the extreme values.

**Source:** airbnb dataset, Hackney, borough of London, March 2017. Observations with 7 or fewer guests accommodated. N=4393.

Of the other important predictor variables, some are related to size: the number of guests the apartment can accommodate, number of rooms, number of beds. There are some variables related to reviews: average review score, the number of reviews, the date of the first review (to indicate for how long this apartment was in business). The number of apartments or rooms is left as it is, and treated as continuous.

The number of guests to accommodate, the number of beds, the average review score, the number of reviews, and the days since the first review are quantitative variables. These quantitative variables may be better converted into categories (such as number of reviews: 0, 1 to 50, 50+) or have few values to begin with (guests to accommodate goes up to 16, but most apartments accommodate 1 through 7 guests). The two box plots in Figures 14.4a and 14.4b (both without values outside whiskers) show average price by room type and size of the apartment. Single or shared rooms are cheaper, typically below 70 dollars, while whole apartments are centered around 100 dollars. About one-third of observations had no review. For them, we replaced review-related variables with the sample mean and added a binary variable (flag) to capture being a missing value.

With regards to these quantitative *x* variables, we made one key decision on sample design: we dropped very large apartments.

Our final original data has 4393 observations.

![](_page_10_Figure_6.jpeg)

**Figure 14.5** Graphical way of finding interactions

**Note:** Conditional mean price by selected variables. 95% confidence intervals on top of bars.

**Source:** airbnb dataset, Hackney, borough of London, March 2017. N=4393.

Regarding other predictors, we have several binary variables, which we kept as they were: type of bed, type of property (apartment, house, room), cancellation policy. Furthermore, there is a variable, called amenities that includes various words such as air conditioning, cable tv, hairdryer, and wi-fi. These words were parsed out of text variables, and we created 60 binary indicator variables to correspond to each amenity. (For the process, see Under the Hood section 14.U1.)

As for interactions, one simple option is to graphically look at conditional means of *y* by different values of the categorical variables. We may use domain knowledge to pick some candidates. In Figure 14.5, we show six small graphs doing just that. This suggested *room*\_*type × property*\_*type* and *room*\_*type × familykidfriendly* as interactions. After exploring other potential interactions, we decided to include some of those in our more complex models.

## **14.6 We Can't Try Out All Possible Models**

As we have seen, feature engineering is a long and tedious task. Some of it is unavoidable in order to know our data. But other parts may be replaced by some algorithm, at least in principle. In particular, when we are interested in which variables to include, in what functional forms, and in which interactions, we may get help from algorithms.

In principle, one such algorithm could specify all possible models and make the computer choose from them. To do so, we would have to consider all potential *x* variables in the data and specify all possible models with various combinations of them. Unfortunately, however, that's impossible to carry out. Except for the simplest of cases, such as a handful of binary variables and many observations, we would have way too many models to consider. In real life we will never be able to try out all models. In computer science, problems of this sort that are too hard to solve in practice because of computational complexity are called **np-hard** problems.

As an example, consider the case with *p* =10 potential *x* variables to include in a regression model: *x*1, *. . .*, *x*10. First, let's just think about which of the ten variables to include in the model. If we wanted to try out all possible combinations, that in itself would be over 1000 models. Then, we should think about interactions. Just consider all pairwise interactions: there are <sup>10</sup> *×* 9/25 <sup>=</sup> <sup>45</sup> of them. Just like with the ten original variables, we want to try out models that include various combinations of interactions. But the number of models with all possible combinations of the two-way interactions is in the millions. And then there are potential three-way interactions, and, for quantitative *x* variables, various ways to approximate potential nonlinearities. This number of possible combinations is orders of magnitudes more models than what our computer could evaluate during the time we would have or, indeed, our lifetime.

Of course, using our domain knowledge, we may not want to try out all models but only a subset of them. But even then, thinking about the many possible models is impossible in practice.

Thus, we can't hope to specify all possible models ourselves and then pick the best one from them. Moreover, we can't design an algorithm that would do that. Instead, the best we can hope for is an algorithm that can help specify a model that is likely to be among the best possible models without actually considering all possible models.

This may sound a little mysterious for now, but is in fact where machine learning methods can be extremely helpful (see our introduction of what machine learning meansin Chapter 13, Section 13.12).

Later in this chapter, in Section 14.8, we'll consider one such algorithm that helps find the best candidate model from the regression models. In Chapters 15 and 16 we'll discuss other algorithms that may outperform the regression models we have considered so far.

## **14.7 Evaluating the Prediction Using a Holdout Set**

Before turning to how to specify a regression model that likely outperforms other ones, let's take a detour. In Chapter 13, we argued for selecting the best model using cross-validation, which is an improved version of the training–test method. The basic idea is to use one part of the data (the training set) for model building, and another part for looking at how good the resulting model is at predicting *y* (the test set). The best model should fit the test sets the best (k-fold cross-validation would have k test sets). The reason for this split is to avoid overfitting the data that we use for model building. Once we have picked the best model, we advised going back and using the entire original data for the final estimate and to make a prediction.

That's all fine, but what part of the data should we use to evaluate that final prediction? What data do we use to measure its error (say, RMSE), construct a prediction interval (PI), or look at the <sup>ˆ</sup>*<sup>y</sup>−<sup>y</sup>* graph? If we use all data to make the prediction, its coefficient estimates are going to be computed in a way to ensure the best fit: the smallest RMSE, the narrowest PI, the best-looking <sup>ˆ</sup>*<sup>y</sup>−<sup>y</sup>* graph. Yet what we are interested in is not how good a model is at predicting *y* when we can estimate its coefficients in a way that ensures the best fit. Instead, we are interested in how good that model would be at predicting *y* in the live data.

One issue, of course, is external validity. We discussed how to think about this and what we might do about it in Chapter 13, Section 13.11. Here we ask another, easier but still important, question: how can we evaluate the prediction ability of the model in the population, or general pattern, represented by the original data? To answer this, we need data to evaluate the prediction on that is just like our original data, but which we haven't used for estimation.

The solution is similar in spirit to the training–test split. We do all of the work using one part of the data: model building, selecting the best model by, say, cross-validation, and then making the prediction itself – e.g., by estimating the coefficients of the linear regression that we picked as the best. We call this part the **work set**. It includes the training sets and the test sets. But we use another part of the data for evaluating the prediction itself. That part is called the **holdout set**. The splitting of the original data into a work set and a holdout set needs to be random, because we need both sets to represent the same population, or general pattern.

We illustrate this data splitting in Figure 14.6. We start with the entire **original data**. First, we select the observations in the holdout set, by random sampling. That's usually a small part of the original data, such as 20%. The remaining part of our data is our work set. We further divide the work set *k*-times for training-test splits. We build the models on the training sets, and pick the best model by how they fit the test sets – e.g., by picking the one with the smallest average MSE. Then, we take that model and re-estimate it on the entire work set (the original data less the holdout set). Finally, we use that estimated model on the holdout set to see how it predicts *y* there.

### **Review Box 14.3 Cross-validation and holdout set procedure**

Use various subsamples of the original data for various steps of predictive analysis.

- 1. Starting with the original data, split it into a larger work set and a smaller holdout set.
- 2. Further split the work set into training sets and test sets for k-fold cross-validation.
- 3. Build models and select the best model using k-fold cross-validation.
- 4. Re-estimate the best model using all observations in the work set.

5. Take the estimated best model and apply it to the holdout set. 6. Evaluate the prediction using the holdout set.

![](_page_13_Diagram_3.jpeg)

**Figure 14.6** Illustration of the uses of the original data and the live data

## **14.B2 CASE STUDY – Predicting Airbnb Apartment Prices: Selecting a Regression Model**

### *Building regression models and finding the best of them*

We have specified eight linear regression models for predicting price. All have price as the target variable. They differ in the predictor variables included. The models are ordered by increasing complexity. The predictor variables included in the eight regression models are shown in Table 14.2.

Model complexity is related to the number of variables used. For regression models, model complexity is best measured by the number of regression coefficients to be estimated. This is not the same as the number of variables: we always have an intercept, and for the same variables we can have different functional forms (piecewise linear spline, polynomial) that involve several coefficients. Moreover, for qualitative variables with more than two values, we include a set of binary variables in regressions (for example, room type has three values, so it leads to two coefficient estimates). For this reason, when we define models, we list the number of variables they use as well as the number of coefficients they estimate.

**Table 14.2** Versions of the Airbnb apartment price prediction models

| Model M1 M2 | Predictor variables guests accommodated as a quantitative variable, entered linearly = M1 + number of beds (linear), number of days since first review | N var 1 | N coeff 2 |
|-------------|--------------------------------------------------------------------------------------------------------------------------------------------------------|---------|-----------|
|             | (linear), property type, room type, bed type                                                                                                           |         |           |
|             |                                                                                                                                                        | 6       | 8         |
| M3          | = M2 + bathroom, cancellation policy, average review score                                                                                             |         |           |
|             | (linear), number reviews (three categories), missing score flag                                                                                        |         |           |
|             |                                                                                                                                                        | 11      | 16        |
| M4          | = M3 + square term for guests, square and cubic terms for days                                                                                         |         |           |
|             | since first review                                                                                                                                     |         |           |
|             |                                                                                                                                                        | 11      | 17        |
| M5          | = M4 + room type and number of reviews interacted with                                                                                                 |         |           |
|             | property type                                                                                                                                          |         |           |
|             |                                                                                                                                                        | 11      | 25        |
| M6          | = M5 + air conditioning and whether pets are allowed interacted                                                                                        |         |           |
|             | with property type                                                                                                                                     |         |           |
|             |                                                                                                                                                        | 13      | 30        |
| M7          | = M6 + all other amenities                                                                                                                             | 70      | 87        |
| M8          | = M7 + all other amenities interacted with property type as well                                                                                       |         |           |
|             | as bed type                                                                                                                                            |         |           |
|             |                                                                                                                                                        | 70      | 315       |

As we review these models, we can observe that regression model M1 has one *x* variable and the OLS estimates two coefficients, while M8 has 315 coefficients for 70 variables.

We looked at patterns of association between price and each of the quantitative *x* variables: maximum number of guests and review score. We found that average price is approximately linearly related to the number of guests to accommodate, with some potential convexity for large numbers of guests: hence, the quadratic specification in M4. We also found that average price is very weakly related to the review score, but this association may be nonlinear with a flat section at the start, then increasing, and then decreasing: hence, we included a cubic specification in M4.

Recall, that after sample design, our data has 4393 observations. This is our original data. Of this, we selected a random 20% holdout set with 878 observations. The remaining random 80% is our work set (3515 observations). We will use this work set for cross-validation with several folds of training and test sets.

Table 14.3 shows the number of coefficients, R-squared, BIC, and cross-validated training set and test set RMSE for the eight regressions. First, we estimated all regressions using all observations in the work set. The table shows two statistics for the entire work set: R-squared and BIC. Then, we estimated the models again using 5-fold cross-validation: for each fold, we estimated the regression using the training set, and used it for prediction not only in the training set but also in the corresponding test set. The last two columns of the table show the training and test RMSE for each model, calculated as the square root of the average MSE on the five training sets and the five test sets.

**Table 14.3** Comparing model fit measures

| Model | Coefficients | R-squared |    | BIC | Training RMSE | Test RMSE |
|-------|--------------|-----------|----|-----|---------------|-----------|
| M1    | 2            | 0.38      | 36 | 356 | 42.46         | 42.23     |
| M2    | 8            | 0.46      | 35 | 941 | 39.74         | 39.61     |
| M3    | 16           | 0.48      | 35 | 827 | 38.78         | 38.68     |
| M4    | 17           | 0.49      | 35 | 824 | 38.63         | 38.53     |
| M5    | 25           | 0.49      | 35 | 846 | 38.52         | 38.47     |
| M6    | 30           | 0.49      | 35 | 877 | 38.41         | 38.42     |
| M7    | 87           | 0.53      | 36 | 025 | 37.12         | 37.78     |
| M8    | 315          | 0.56      | 37 | 679 | 35.24         | 42.19     |

**Note:** Model descriptions: Table 14.2. BIC and R-squared are calculated on the work set (training+test samples). Training RMSE and Test RMSE is based on 5-fold CV; the average RMSE (square root of the average MSE) is reported.

**Source:** airbnb dataset. Hackney, borough of London, March 2017, price per night. N=4393 (work set, N=3515).

R-squared in the work set keeps improving as more and more predictor variables are added, as it should. The most complex model explains 56% of the variation in prices.

In contrast, the BIC stops improving after a while (recall that smaller values of BIC indicate better performance). According to the BIC, the best model is regression M4: this model has relatively few variables. According to the BIC, the more complex models have a high risk of overfitting the data. The disagreement between R-squared and BIC is most noticeable for the most complex M8. Compared to M7, R-squared improves from 0.53 to 0.56 while BIC deteriorates from 37 679 to 36 025.

RMSE in the training sets keeps improving with model complexity, as it should. The test set RMSE improves too, until M7, but it is substantially worse for the more complex M8. Thus, M7 produces the lowest test RMSE, with a value of 37.78. This suggests that the best predictor model is the one that has all features included, as well as polynomials for number of guests and review score and interactions of a few features with property type. This model is much more complex than M4 that BIC picked as the best.

The RMSE suggests that the typical size of the prediction error in the test sets is 37.78 dollars for the model M7. It is 38.53 dollars for M4, which is not much higher. In fact models M3 through M6 produce almost identical RMSE, and all are pretty close to the best M7. In the event that building model M3 or M4 is much cheaper, we can use these as we'd only lose a tiny bit of predictive power. Figure 14.7 visualizes the training and test set RMSE for the various models. It shows the two are close for less complex models but diverge a lot for the most complex models.

What should we conclude from this exercise? When BIC and cross-validation produce conflicting results, we may want to choose the model picked by cross-validation. That's because cross-validation is not based on auxiliary assumptions. This picks model M7. At the same time, the improvement from M3 (the one picked by BIC measure) to M7 is rather small, so we probably wouldn't have made a huge mistake if we were to pick M3 instead.

![](_page_16_Figure_2.jpeg)

**Figure 14.7** Training and test set RMSE for the eight regression models

**Note:** Average training set RMSE and average test set RMSE from 5-fold cross-validation for the eight regression models.

**Source:** airbnb dataset, Hackney, borough of London, March 2017. N=4393 (work set, N=3515).

## **14.8 Selecting Variables in Regressions by LASSO**

This section introduces the most widely used algorithm that helps select variables in a linear regression to arrive at the model with the best prediction. One way to think about it is that it's an add-on to linear regression models. Another way to think about it is that it's an alternative way of estimating the coefficients of the same old linear regression.

So far we have used ordinary least squares (OLS) models to fit regressions on the data. As we have been arguing in previous chapters, OLS is an intuitive method that tends to give a good approximation to average differences in *y* related to differences in *x*. It turns out, however, that we can get better predictions from regression if we do things differently.

One approach that tends to give better prediction is called **shrinkage**. The approach starts with a regression with many right-hand-side variables: *p* of them, where *p* is a large number. These righthand-side variables can contain squares and higher-order polynomials of the original *x* variables, piecewise linear splines of them with many knots, and interactions between these. Thus, even if the number of original variables is not very large, we can have a regression with a large number of right-hand-side variables.

In this textbook, we focus on **LASSO**, the most widely used shrinkage method. LASSO (the acronym of Least Absolute Shrinkage and Selection Operator) is an algorithm that fits a model by shrinking coefficients and, importantly, shrinking some of them to zero. Hence, it does two things at the same time. It selects a subset of the right-hand-side variables fed into it to stay in the regression, while dropping the other variables. It also shrinks coefficients (compared to OLS) for some variables that it keeps in the regression. The output of LASSO are a list of variables and their estimated coefficients.

The way LASSO does this is by adding a **penalty term** to the usual OLS estimation algorithm. This term penalizes the sum of the absolute value of the coefficients. Thus the closer the coefficients are to zero, the smaller the penalty term. In particular, coefficients with a value of zero don't add to the penalty term and are thus the best from that point of view. On the other hand, LASSO still wants to fit the data similarly to OLS, so it won't simply set all coefficients to zero. Instead, it will set those coefficients to zero that make the smallest reduction in the fit. Similarly, it will decrease the value of those remaining coefficients the most that lead to the smallest reduction in the fit.

Consider a linear regression with *n* observations, each labeled with *i*, and *p* variables, each labeled with *j*:

$$y^E = \beta_0 + \beta_1 x_1 + \cdots + \beta_p x_p = \beta_0 + \sum_{j=1}^p \beta_j x_j \quad (14.2)$$

Recall that the usual way to estimate the coefficients of such a regression is by ordinary least squares (OLS). OLS minimizes the sum of squared residuals:

$$\text{minimize}_{\beta} \sum_{i=1}^n \left( y_i - \left( \beta_0 + \sum_{j=1}^p \beta_j x_{ij} \right) \right)^2 \quad (14.3)$$
ation by adding a penalty term:

LASSO modifies this minimization by adding a penalty term:

$$\text{minimize}_{\beta} \sum_{i=1}^n \left( y_i - \left( \beta_0 + \sum_{j=1}^p \beta_j x_{ij} \right) \right)^2 + \lambda \sum_{j=1}^p |\beta_j| \quad (14.4)$$
as LASSO want to reduce the QLS coefficients' absolute value. An effect of this

This penalty term makes LASSO want to reduce the OLS coefficients' absolute value. An effect of this particular functional form for the penalty term is that LASSO tends to reduce many coefficients to zero, effectively dropping those *x* variables from the regression.

Unlike OLS, the minimization problem of LASSO cannot be solved with the help of a formula. Instead, the computer finds the solution via an algorithm. The output of the LASSO algorithm is the values of the ˆ*β* coefficients. In particular, some coefficients will be shrunk to zero, so the corresponding predictor variable is dropped from the regression.

*λ* in the formula above is called the **tuning parameter**. It serves as a weight for the penalty term versus the OLS fit. Thus, it drives the strength of the variable selection. If *λ* is zero, we get back the OLS model. As *λ* increases, it leads to more aggressive selection and thus fewer variables left in the regression, with smaller coefficients. But what values should *λ* have?

The solution is to have our computer try out many values for *λ*, and to pick the one that gives the best prediction in the end using k-fold cross-validation. First, a LASSO algorithm is run on the training set with a specific value of *λ*. It finds its estimated coefficients (some of which will be zero), gives a prediction of the corresponding test set, calculates the MSE, and then repeats the whole thing for the other training–test splits. When all of this is done, it saves the average MSE across the test sets. Then it starts again, doing the same thing for another value of *λ*. And so on, for many possible lambda values. In fact, the LASSO algorithm is embedded in another algorithm that searches for the best *λ*; that other algorithm is called a **search algorithm**. Where to start the search (at what value of *λ*), when to stop, and the size of steps to consider when moving from one *λ* value to another *λ* value are details of the search algorithm that are beyond the scope of this textbook. Luckily, statistical packages have built-in search algorithms for cross-validated search for *λ* as part of their LASSO packages. These statistical packages tend to have sensible default options for the algorithm so we can run them without more detailed knowledge of how the algorithm works.

The only thing we need to decide for LASSO is the initial set of right-hand-side variables. Unfortunately, that turns out to be not such a simple choice after all. It is good practice to start with a wide set that may include many interactions and functions that can approximate nonlinearity if warranted (e.g., polynomials or piecewise linear splines with several knots). Disappointingly, it's usually impossible to feed in all possible interactions and extremely detailed functional forms, so LASSO drops the unnecessary variables and the unnecessary terms. But, using our domain knowledge and what we learned about the variables during the exploratory data analysis, we can usually come up with a meaningful but broad set of potential right-hand-side variables including interactions and nonlinear forms.

Finally, note that LASSO tinkers with the OLS estimates, and those OLS estimates were known to produce unbiased predictions. The result of the LASSO modification is that the predictions become biased. The larger *λ*, the larger the difference between LASSO and OLS and the larger the bias of LASSO. Recall, however, that a biased prediction is not necessarily a worse prediction (Chapter 13, Section 13.6). The total loss due to the prediction error (e.g., MSE) has two parts: bias and variance. We can get a smaller total loss with larger bias if the variance is smaller. And that's exactly what LASSO achieves. The search for the best *λ* finds the prediction with the smallest total loss, thus finding an optimal way to trade off bias and variance.

### **Review Box 14.4 LASSO**

- *•* LASSO is a method for estimating a linear regression with a large set of candidate *<sup>x</sup>* variables, typically including nonlinear functional forms and interactions to arrive at a good prediction.
- *•* LASSO selects some of the candidate *<sup>x</sup>* variables to remain in the regression and drops the rest.
- *•* We need to specify the set of candidate *<sup>x</sup>* variables; it's good practice to specify a large set including potentially meaningful interactions and nonlinear functional forms.
- *•* The LASSO algorithm finds the best predictor by shrinking coefficients, some to zero.

## **14.B3 CASE STUDY – Predicting Airbnb Apartment Prices: Selecting a Regression Model**

#### *LASSO*

The LASSO algorithm is completely automated in most satistical software, with sensible default options for the details of the algorithm. All we have to do is specify a regression with a large set of starting predictor variables, and let the algorithm run. At the end, LASSO returns with an estimated regression that has fewer coefficients: it chooses zero for some of the coefficients, which practically means dropping the corresponding variables from the regression. For the variables that it retains, it gives estimated coefficients.

Thus, the most important task is specifying the set of candidate *x* variables. Here we start with the variables in our Model 8. This set includes all of the variables we extracted from the ads, including the 60 amenities, each interacted with property type as well as bed type. The set also includes polynomials for the number of guests accommodated and the average review score. In total, these are more than 300 candidate variables in the regression.

We ran the LASSO algorithm with 5-fold cross-validation for selecting the optimal value for *λ*. In the end, the algorithm picked a regression with 81 variables. This number is very close to the number of variables in our model M7 that cross-validation picked as the best from the eight models we specified earlier. M7 had all the variables and polynomials, but it did not have most of the interactions included in M8. There is a large overlap in the predictor variables included in M7 and the model LASSO picked, and the estimated coefficients of these variables are similar, too. There are some differences, though, with some of the more detailed interactions included in the LASSO regression and some amenities dropped.

The overall RMSE across the five test sets for the LASSO regression is 37.60. It is 37.78 for M7, suggesting that our hand-picked M7 is almost as good as the LASSO regression. But again, the LASSO is automatic, a great advantage. Our decision is to have the model M7 as our preferred model, because it may be easier to explain which variables are included.

## **14.9 Diagnostics**

The last step of the prediction process is to evaluate the actual prediction. At this point we have a best model that we selected by cross-validation. To make the final prediction, we estimate it using all of the work data. And now we use the holdout set of the observations from the original data to evaluate that prediction. Recall that we haven't done anything to this holdout set, except for cleaning it. All exploratory data analysis, model building, and model selection was done using the work set. We retain the holdout set for evaluating the final prediction.

The process of evaluating the prediction is called **post-prediction diagnostics**. We may want to do three kinds of things here.

Firstly, and most obviously, we want to evaluate the fit of the prediction. We can use MSE or RMSE, or another loss function, to summarize the goodness of fit. And we can use <sup>a</sup> <sup>ˆ</sup>*<sup>y</sup>−<sup>y</sup>* graph to visualize it. Secondly, we use the holdout set to create the prediction interval around the prediction.

Third, and perhaps most importantly, we can zoom in to the kinds of observations we care about the most. Even if we are interested in predicting *y* for a specific value of *x* (our car or its older self; sales in a particular month; and so on), we tend to use a broader set of observations for the prediction. Here we can look at what the prediction looks like for the observations in the holdout set that are most similar to the specific *x* values we want to predict for.

Alternatively, when we want to predict for a wide range of *x* values, we can look at the fit in various subsamples of the data. For example, we may want to predict the survival of many kinds of firms in an economy. Here, we can use the holdout set to see whether and how the quality of our prediction varies across firms with different sizes, in different industries, or in different financial situations.

Finally, as we emphasized in Chapter 13, Section 13.11, data analysts should assess external validity and be explicit about that assessment when presenting the results of a prediction. Having a holdout set makes sure that the prediction model is selected and estimated using a different part of the original data than the part used for diagnostics. That way the diagnostics show the fit and the uncertainty of the prediction not in the data we have but more generally in the population, or general pattern, represented by the original data. But, eventually, we want to predict *y* in the live data. That additional step, external validity, is just as important a step as the previous one. Typically, we can say a lot less about this step than the previous one, and we certainly can't run any fancy, or less fancy, algorithm to assess it. But analyzing the prediction in various subsets of the holdout set can provide some guidance about the additional uncertainty it brings.

## **14.B4 CASE STUDY – Predicting Airbnb Apartment Prices: Selecting a Regression Model**

### *Diagnostics and summary*

Let us first summarize our modeling results. A 5-fold cross-validation of eight candidate linear regression models and LASSO (with tuning parameter selected by 5-fold cross-validation) both suggest a prediction model with as many as 70–80 predictor variables. The particular regression LASSO estimated is a little different from, but very close to model M7 that we specified using exploratory data analysis and domain knowledge. In particular, not only the set of *x* variables and their coefficients are similar, but also their test set RMSE. Thus, we may choose either of the two.

Note that we also estimated our model M7 with the target variable defined in logs. The crossvalidated RMSE is 37.9, basically the same, so we stuck to levels. You are invited to carry out the prediction with log price as a data exercise.

Thus, we chose the OLS estimated M7. What can we say about model performance? After estimating the model on all observations in the work sample, we calculated its RMSE in the holdout sample. The RMSE for M7 is 31.9. The holdout set RMSE is smaller than the cross-validated RMSE. That's a common finding, because the sample size that we use for the prediction is larger than for cross-validation.

We can show how predicted prices compare to actual prices in Figure 14.8a, on a <sup>ˆ</sup>*<sup>y</sup>−<sup>y</sup>* graph as introduced in Chapter 10, Section 10.12. We can see that the prediction does a somewhat better job for lower than for higher prices. Indeed, the range of actual prices is wider than the range of predicted prices as we never predict a price greater than 200 US dollars. This is not a rare phenomenon; regression models often have a hard time predicting extreme values, unless there are many of them in a very large dataset.

![](_page_20_Figure_8.jpeg)

**Figure 14.8** Airbnb prediction – model diagnostics

The model generates a very wide 80% prediction interval. For the average apartment we predict a 77 dollar price. We face a great deal of uncertainty despite having a good model; prices may vary between 28.5 and 126.5 dollars.

We also show the prediction interval (at the 80% level) by the number of guests the apartment can accommodate (Figure 14.8b).

The conclusion from these diagnostics is that our prediction has substantial uncertainty. That uncertainty is present in all subgroups; for a four-person apartment, the 80% PI is between 60 and 150 dollars. One way to reduce the prediction error is to have a larger sample size. Indeed, we can improve our model, by not limiting ourselves to Hackney and using the full London dataset (we will also do that in Chapter 16). As a data exercise, you are invited to reproduce the prediction and the diagnostics for the full London dataset.

This concludes our case study. Our goal was to produce the best prediction of Airbnb apartment prices for the Hackney borough of London, using linear regression that makes use of the many apartment features available in the data. We carried out extensive feature engineering. Of the original data, we selected a random 80% to be our work set and set aside the remaining 20% as the holdout set for diagnosis in the end. With a lot of work, we specified eight regression models, and used cross-validation to find our model M7 to be the best. Then we used LASSO, which selected a linear regression model that was very similar to our model M7. Finally, using the holdout sample, we evaluated the predictive performance of model M7. We found that its prediction error is similar across various variables, which suggests that its quality is similar across all kinds of observations, but we also found that the prediction interval is quite wide. Thus, we found that our best model could make large errors when predicting the price for any particular apartment.

## **14.10 Prediction with Big Data**

We close this chapter with a note on Big Data and the additional opportunities and challenges it brings to predictive analytics. As we noted earlier in Chapter 1, Section 1.9, Big Data can denote data with many observations, many variables, and data that is continuously updated. As in most of the textbook, we focus on the first kind of Big Data here: data with many observations.

Consider the problem of using sales and inventory system data to make predictions about sales in many stores of a large retailer. This could be Big Data indeed: point of sale and inventory management systems collect data on each sales transaction for each store. The data is continuously updated as sales take place. Suppose that our aim is to predict sales for each item at a weekly level, as inventories are refreshed once a week. To make a prediction for the first week of March, our data includes observations till the end of February for all the stores in the chain, for all products. An observation is a product code, sales price, date, and location (we will see a similar data in Chapter 18). The data could easily have millions of observations. Predictors could include prices, weather conditions, advertising, as well as features of inventory – i.e., what similar products (such as other brands) were available at the time of sale.

In principle, having a great many observations doesn't change the logic of predictive analytics. We need a work set for model building and selection, and a holdout set for diagnostics. To select models, we use k-fold cross-validation and an appropriate loss function. To build models, we may use LASSO. But all of this may take a lot of time with Big Data that has a massive number of observations, and little time is available for the analysis of Big Data that is updated regularly.

The most obvious advantage of having a great many observations is that estimation error plays little role in the prediction error. For this reason Big Data likely produces better predictions than smaller data with the same variables. More observations help in picking the best model, too, because they allow for smaller estimation error in the training sets and a more accurate way to evaluate predictions in the test sets. Thus, model error tends to be smaller with Big Data, too.

The magnitude of the third source of error, irreducible error, doesn't depend on the number of observations. Instead, it depends on how good our predictor variables are. In practice, most Big Data comes from administrative sources (Chapter 1, Section 1.4). That may result in fewer *x* variables and larger irreducible error. Sometimes, though, admin data contains variables that we would not have in purposely collected data because data collectors wouldn't be able to collect them, and such variables may turn out to help prediction. That is especially true if different data sources are combined to add more variables.

At the same time, the sheer number of observations poses a challenge for predictive analytics. With a great many observations, it would take way too much time to run all of the algorithms we want to use. Recall that k-fold cross-validation means estimating and evaluating various models many times, and LASSO itself is an algorithm that takes time, especially if it's embedded in a search for its optimal *λ* parameter using another layer of cross-validation.

Often, the best solution is to take a modest random sample from our Big Data on which our algorithms can run in a reasonable time. This is a balancing act: we should aim for the largest sample that we can feasibly analyze to preserve the advantages of size.

Finally, external validity of predictions is not affected by the number of observations. The size of the original data does not matter for whether, and to what extent, the prediction in the population, or general pattern, represented by the original data is similar to the prediction in the population, or general pattern, that is behind the live data. For that reason, we should do the same kinds of things to assess and, potentially, improve external validity of our prediction, regardless of the size of the data. In particular, Big Data does not substitute for domain knowledge and the need to know our data and, thus, carry out exploratory data analysis.

In sum, Big Data brings important advantages to predictive analytics while posing some challenges, and it leaves some issues the same. In particular, Big Data can be a great help for prediction by minimizing estimation error and decreasing model error. But Big Data may be too big for the necessary algorithms to run quickly enough, in which case we should take a random sample to arrive at a "big enough but not too big" dataset. Finally, some of the most important aspects of predictive analytics remain the same regardless of the number of observations, including uncertainty of predictions due to irreducible error and potential issues with external validity.

### **Review Box 14.5 Prediction with Big Data**

- *•* The principles of prediction are the same with Big Data as with moderate-sized data.
- *•* Big Data leads to smaller estimation error. This reduction makes the total prediction error smaller.
- *•* The magnitude of irreducible error, and problems with external validity, remain the same with Big Data.
- *•* When *<sup>N</sup>* is too large, we can take a random sample and select the best model with the help of usual cross-validation using that random sample.

## **14.11 Main Takeaways**

We can never evaluate all possible models to find the best one.

- *•* Model building is important to specify models that are likely among the best.
- *•* LASSO is an algorithm that can help in model building, by selecting the *<sup>x</sup>* variables and their functional forms.
- *•* Exploratory data analysis and domain knowledge remain important alongside powerful algorithms, for assessing and improving the external validity of predictions.

## **PRACTICE QUESTIONS**

- **1.** When might we want to select a specific subset of the observations from our original data for predictive analytics? Give an example.
- **2.** We don't want to use the same data to evaluate predictions and build, estimate, and select the prediction models. Why?
- **3.** What's a holdout sample, and what do we use it for?
- **4.** Give two reasons why exploratory data analysis is important for predictive analytics even when using an algorithm to build the best model.
- **5.** How would you predict *y* from a regression with ln *y* as its left-hand-side variable?
- **6.** What's sample design, what's label engineering, and what's feature engineering?
- **7.** What does LASSO do to the OLS estimates? Give an intuitive explanation.
- **8.** What's the role of *λ* in LASSO, and how do we find the appropriate value for it?
- **9.** Does LASSO give unbiased predictions? If yes, why? If not, why not, and why do we use it anyway?
- **10.** What steps of model building does LASSO substitute, and what steps remain the same with it?
- **11.** What's the advantage of Big Data in predictive analytics? What's its disadvantage, and what can we do about that?
- **12.** You want to predict the price of used cars of a certain make and type based on their age and other characteristics. You find that one of the regression models you built achieves practically the same cross-validated RMSE as a LASSO. Which model would you choose for prediction and why?
- **13.** You want to predict the price of used cars of a certain make and type based on their age and other characteristics. You find that even your best prediction model produces a very wide prediction interval on the holdout set. What would you need to make a prediction with a narrower prediction interval?
- **14.** You want to predict daily sales in your shop using monthly and daily seasonality. Give an example for how the two types of seasonality may interact with each other. How would you capture such interactions in a model with the help of LASSO?
- **15.** You want to predict the two-year growth rate of medium-sized firms in your country with the help of many variables. The data includes ten thousand firms for a ten-year period. Give an example of why external validity could be low with this prediction. How could you use diagnostic tools to asses this problem?

## **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Assume you have *p* predictors, *x*<sup>1</sup> *. . . xp*. Let us consider four scenarios:
  - (a) Only linear form of variables.
  - (b) Linear and quadratic form of each variable (if you have the *x<sup>i</sup>* squared, you will also have *x<sup>i</sup>* in the model, but of course, you can have *x<sup>i</sup>* alone).
  - (c) Linear form, but also have all the pairwise interactions possible.
  - (d) Linear and quadratic forms, and you also have all the pairwise interactions possible (i.e., for two variables, *xix<sup>j</sup>* and *x <sup>i</sup> x<sup>j</sup>* and *x <sup>i</sup> x<sup>j</sup>* and *x j x* ).

There are two questions for each case: (i) How many different models can we have? (ii) What is the maximum number of predictors? Please submit a formula and two graphs showing how increasing *p* from 2 to 10 raises the total number of features and the number of possible models. [\*\*]

- **2.** Consider the Airbnb case study. Repeat the model building and selection exercise with log target variable instead of levels. Compare the results to those in this chapter. [\*\*]
- **3.** Consider the Airbnb case study. Repeat the model building and selection exercise using a 5-fold CV rather than a 10-fold CV. Compare results. Calculate the PI and compare with the PI for the 10-fold case. [\*].
- **4.** Repeat the whole exercise on the full London dataset without LASSO, but add a set of binary variables for boroughs. Discuss the results and compare them to our case study. Include prediction interval graphs, by, e.g., the number of people accommodated, and compare them with our case study. [\*\*]
- **5.** Consider the cps-earnings dataset we used in Chapters 9 and 10 with a starting sample size of 149 316 individuals. Take 30% of observations for the holdout set. Build four predictive models using linear regression: a simple and a complicated model for earnings per hour; and a simple and a complicated model for log earnings per hour. Compare the model performance of these four models on the holdout set. Discuss your findings. [\*\*]

## **REFERENCES AND FURTHER READING**

On LASSO and other general sparsity models, see the book Hastie et al. (2015). A classic computer science paper on feature selection is Guyon & Elisseeff (2003). A comprehensive book on applied modeling decisions is Kuhn & Johnson (2019).

## **14.U1 UNDER THE HOOD: TEXT PARSING**

Texts, such as descriptions, quotes, and reviews, are often used to record information that could be useful for prediction. This work is part of natural language processing, the process of understanding and analyzing textual information.

The simplest example is a text variable that could be used as a categorical variable, such as the name of a brand or a country. A slightly more complex situation is when we have a sentence or a paragraph and want to extract information from it. The difficulty comes from the fact that any word may be in the text and that furthermore, it will include useless information. Getting out useful information (e.g. a set of variables) from text is called **text parsing**. Text parsing can make use of sophisticated methods that are beyond the scope of this textbook.

Consider the case where we have text describing features of a product, maybe formed in sentences like "The apartment has TV, cable, wifi, with a kitchen equipped with microwave oven and dishwasher." The simplest option is collecting all the words in such descriptions; this is called a **bag of words**, a vector of words collected from text without ordering or grammatical information. From the bag of words we can discard what we do not need such as "the" or "with," or even "the apartment," and keep the rest. Then we can simply create a binary variable for each word: wifi-bin would be 1 if the word "wifi" features in the text. This is the process we used in the **Predicting Airbnb apartment prices: selecting a regression model** case study for this chapter.

## **14.U2 UNDER THE HOOD: LOG CORRECTION**

Recall that it's good practice to transform predicted ln *y* to predicted *y* with the help of a correction factor:

$$\hat{y}_j = e^{\widehat{\ln} y_j} e^{\hat{\sigma}^2/2} \quad (14.5)$$

The rationale behind the correction comes from the lognormal distribution. Recall from Chapter 2 that a variable follows a lognormal distribution if its natural logarithm is normally distributed. In other words, *y* is lognormally distributed if ln *y* is normally distributed. Denoting the mean and standard deviation of that normally distributed (ln *y*) variable by *μ* and *σ*, the mean of the lognormally distributed variable *y* = *e* ln *y* is ¯*y* = *e μ*+*σ* <sup>2</sup>*/*2 .

The correction factor is based not on the distribution of the target variable *y* but its distribution conditional on the predictor variable (or predictor variables). This distribution is centered around the regression line (that shows the predicted values corresponding to the values of the predictor variables). Its standard deviation is best approximated by the standard deviation of the regression residuals. That's why the the correction factor is a function of the standard deviation of the regression residuals, which we denote as *σ*ˆ.

This argument highlights that the correction is based on an assumption: that the distribution of the log target variable is normal conditional on the predictor variables. If this assumption is true, the correction factor is exact. If the assumption is not true, the correction factor is an approximation. The closer the distribution to normal, the better the approximation. We can check how good the approximation is by examining the distribution of the regression residuals. The closer it is to normal, the better the approximation.

In our case study, the adjustment factor makes the prediction from the log price model often rather close to the other prediction. But that is no proof that it works how it should. Instead, we have to check the assumption behind it: that log prices conditional on age are distributed normally. That translates to looking at the distribution of the residuals. The closer their distribution is to normal, the better the correction factor.