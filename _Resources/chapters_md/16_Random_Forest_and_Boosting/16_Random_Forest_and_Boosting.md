# **16 Random Forest and Boosting**

### **How to use random forest and boosting to combine many regression trees to get a good prediction**

### **Motivation**

You need to predict rental prices of apartments using various features. You don't know that the various features may interact with each other in determining price, so you would like to use a regression tree. But you want to build a model that gives the best possible prediction, better than a single tree. What methods are available that keep the advantage of regression trees but give a better prediction? How should you choose from those methods?

How can you grow a random forest, the most widely used tree-based method, to carry out the prediction of apartment rental prices? What details do you have to decide on, how should you decide on them, and how can you evaluate the results?

A regression tree can capture complicated interactions and nonlinearities for predicting a quantitative *y* variable, but it is prone to overfit the original data, even after appropriate pruning. It turns out, however, that combining multiple regression trees grown on the same data can yield a much better prediction. Such methods are called ensemble methods. There are many ensemble methods based on regression trees, and some are known to produce very good predictions. But these methods are rather complex and some of them are not straightforward to use.

This chapter introduces two ensemble methods based on regression trees: the random forest and boosting. We start by introducing the main idea of ensemble methods: combining results from many imperfect models can lead to a much better prediction than a single model that we try to build to perfection. Of the two methods, we discuss the random forest (RF) in more detail. The random forest is perhaps the most frequently used method to predict a quantitative *y* variable, both because of its excellent predictive performance and because it is relatively simple to use. Even more than with a single tree, it is hard to understand the underlying patterns of association between *y* and *x* that drive the predictions of ensemble methods. We discuss some diagnostic tools that can help with that: variable importance plots, partial dependence plots, and examining the quality of predictions in subgroups. Finally, we briefly introduce the idea of boosting, an alternative approach to make predictions based on an ensemble of regression trees. There are various boosting methods, and they can produce even better predictions. However, it is hard to choose from the various methods, and none of them are easy to understand or to use. We illustrate the power of boosting through the performance of the gradient boosting machine (GBM) method.

The case study in this chapter, **Predicting apartment prices with random forest**, uses the airbnb dataset to illustrate prediction with random forest and boosting and evaluate such predictions.

### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* understand the basic idea of ensemble models;
- *•* understand the most important elements of the random forest algorithm, including bagging and decorrelating trees;
- *•* carry out prediction of a quantitative *<sup>y</sup>* variable using random forest;
- *•* use diagnostics to understand how various predictors contribute to the prediction in a random forest model;
- *•* understand the basic idea behind boosting, and how it differs from bagging.

### **16.1 From a Tree to a Forest: Ensemble Methods**

In Chapter 15, we introduced the regression tree, which predicts *y* by splitting the data into many small bins according to the values of the *x* variables, and the CART algorithm, which builds that model in an automatic way, approximating any kind of function and including the most important interactions. We have also seen that, unfortunately, a regression tree built by the CART algorithm has some important weaknesses. The tree tends to overfit the data despite pruning. It is also sensitive to extreme values and small changes in the data. Thus, a single regression tree built by the CART algorithm is best viewed as an intuitive way to find complicated patterns of association between *y* and *x* and use them for prediction, but a single regression tree is rarely the best model to predict *y*.

In this chapter we will introduce two new methods that keep the advantages of regression trees but greatly improve upon their predictive performance. Both use many trees instead of a single tree. They are examples of **ensemble methods**. Ensemble methods use the results of many predictive models and combine those results to generate a final prediction. They are based on the idea that a combination of many imperfect models can generate a much better prediction than a single predictive model that we try to build to perfection.

The idea behind ensemble methods is related to another idea, known as the **wisdom of crowds**. The wisdom of crowds posits that a combination of many predictions tends to generate a much better prediction than any individual prediction, even one that uses the best methods. This is of course not always true: counterexamples include groupthink, when one prediction influences all the rest, or homogeneity, when all predictions are based on the same information and method. In fact, it is generally thought that the wisdom of crowds works under some specific conditions. These conditions include that the individual predictions are made independently, using different parts of the relevant information or using different methods that are not biased in the same way. There are several institutional solutions to combining predictions by humans and harnessing the wisdom of crowds, including prediction markets that operate as betting markets on whether an event will occur.

Ensemble methods use data and combine predictive models to produce a prediction of *y* using *x*. Different ensemble methods do that in different ways. We introduce two such methods in this chapter. The first one, **random forest**, combines many independently grown trees from random parts of the data to produce a prediction. In spirit, the random forest is close to the wisdom of crowds: it combines many imperfect predictions. It is perhaps the most widely used predictive model for quantitative outcomes. Its basic idea is relatively easy to understand, and it is really easy to use. After discussing the random forest and associated diagnostic tools to understand which are the most important *x* variables to drive the prediction, we give a short introduction to the basic idea behind a set of other ensemble methods: **boosting**. Instead of combining many independent models, boosting builds better and better trees using the results of previous ones and combines the results of them in the end. Of the many models that use boosting, we show results from **gradient boosting**, abbreviated as **GBM** for gradient boosting machine. In practice, both random forest and boosting methods tend to work well, with small difference in predictive performance.

### **Review Box 16.1 Ensemble methods**

- *•* Ensemble methods combine the results of many imperfect models to produce a prediction.
- *•* Compared to a single model built to perfection, ensemble methods tend to produce much better predictions.

# **16.2 Random Forest**

The random forest is an ensemble prediction method in that it uses many regression trees that are grown to predict *y* with the help of variables *x*. The basic idea is to use the same data to grow many trees, each of which is very imperfect, and then combine those many imperfect trees into one prediction. The method that implements that basic idea is called **Bootstrap aggregation**, abbreviated as **bagging** ("bagg" for bootstrap aggregation).

To understand bagging, let's refresh our memory on bootstrap, an algorithm we introduced in Chapter 5, Section 5.6. The algorithm takes the original data (or the training set if cross-validated), and draws many repeated samples, each of which is a different sample but has the same size as the original data. For each bootstrap sample, the algorithm takes a random sample with replacement from the observations in the original data. As a result, a bootstrap sample includes some of the original observations multiple times, and it does not include some of the original observations. In fact, a typical bootstrap includes about two thirds of the observations of the original sample – some of them just once and some of them multiple times.

The result of the bootstrap algorithm is many different samples. The set of observations included in the different bootstrap samples overlap to some degree, but they are not the same. At the same time, all of them are representative of the same population, or general pattern, as the original data. And they contain the same *y* and *x* variables.

The bagging algorithm starts by taking bootstrap samples from the original data, say *K* of them, where *K* is a large number, usually in the hundreds (more on this later). Then, within each bootstrap sample, it grows a large tree, without pruning. Each tree is used to generate its own predictions. Then the algorithm takes these *K* prediction rules and combines them. In a training–test setup, it makes *K* predictions for each observation in the test sample, according to the terminal nodes of each of the *K* trees. The final step is aggregation: the final predicted *y* value is the simple mean of the *K* predicted *y* values for each observation.

Bagging keeps the advantages of trees: each tree is built from scratch, and each approximates any function and selects the most important interactions. At the same time, the procedure helps avoid the disadvantages of a single tree. Although each individual prediction overfits the data of its own bootstrap sample, the average prediction is a lot less prone to overfitting the entire original data. Moreover, the average prediction is less sensitive to including or excluding observations with specific values, such as extreme values, because the different bootstrap samples include and exclude different observations.

It turns out that the prediction can be further improved by an additional modification. This modification affects the way each tree is grown. It is based on an ingenious idea, which makes a lot of difference, but it is not easy to understand why. Let's give it a try anyway.

The additional procedure built into a random forest is growing **decorrelated trees**. When growing a decorrelated tree on a bootstrap sample, we don't use all *x* variables. Instead, at each splitting decision within the same tree, we select only a few of the *x* variables and use only those few for the splitting. These *x* variables we choose randomly from the set of all *x* variables, and we set the number of variables to choose in advance, for all splits. In practice, the number of variables to choose is about the square root of the number of all *x* variables (4 is often used as minimum). At the end of this procedure, there is one tree for each bootstrap sample, which is *K* trees in total. From these *K* trees we produce the final prediction as described above.

Why does this modified way to grow trees make sense? By using only a few of the *x* variables for each split, we use less information in the data. That, in itself, would make each tree underfit the data. However, we use different *x* variables at each splitting when growing a tree. That decreases the risk of underfitting. What it buys is giving more chance to all *x* variables to predict *y*.

Suppose, for example, that we have a very strong predictor in the data, along with a number of weaker predictors. That means that the values of *y* differ a lot with respect to the values of the strong predictor, while the values of *y* differ only a little with respect to the values of each weaker predictor. But there are lot of those weaker predictors, and, combined, they would be important for the prediction. It is possible, for example, that *y* is very different for some value combinations of those weaker predictors. Without decorrelating the trees, all trees grown with the bagging procedure would use the strong predictor for the first few splits. As a result, all bagged trees would look similar, and each would give less chance for those value combinations of the weaker predictor to make a difference. That would make the predictions from the bagged trees highly correlated. And recall that ensemble methods work best if they aggregate independent predictions.

Decorrelating trees fits with the basic idea of ensemble methods: it can be good to make each individual prediction work by making them use less information, if doing so makes them more independent of each other. We can make up for the inferiority of each prediction by making a lot of them and aggregating their results. Both bootstrapping and decorrelating trees mean using random sets of the information (observations, *x* variables). By taking many of them we end up using all the information in the end. What's important is to make each prediction use the same data in different ways to make a prediction.

A random forest tends to better predict a quantitative *y* variable than any other method we have considered so far, including single trees or linear regressions estimated with LASSO. But that better performance comes at a cost. Even more than before, it's hard to tell what patterns of association between *y* and *x* are important for the prediction. And, as we have argued, we need to understand that for assessing the external validity of our prediction. To that aim, we'll introduce some more diagnostic tools. Before doing so though, let's discuss how to carry out a random forest prediction in practice, and let's illustrate that with our case study.

# **16.3 The Practice of Prediction with Random Forest**

It turns out that predicting *y* with the help of a random forest is relatively straightforward in practice. There is a lot of computation that goes into bootstrapping, growing decorrelated trees, and aggregating the results. But it's the computer's work, not the data analyst's.

Moreover, there are few parameters to set when running a random forest algorithm, and there are good rules of thumb for setting each of those parameters. Recall these are called **tuning parameters**; earlier examples include the *λ* parameter for LASSO or the required improvement of fit for the stopping rule when growing a regression tree.

The first parameter is the number of bootstrap samples to draw. The more the better, but computational time is a constraint. Usually, a few hundred bootstrap samples are enough.

The second parameter is the number of *x* variables to consider for each split when growing the decorrelated trees. As we indicated above, a good rule of thumb is the square root of the number of all *x* variables we want to use. Thus, for example, with about 100 *x* variables, the number of variables to use for each split is 10. When the number of variables is small, it's good practice to use a minimum number of four of the *x* variables.

The third parameter to set is the stopping rule for each tree. Recall that the idea is to grow large trees, without pruning. So we should set a lenient stopping rule that allows for growing many levels. Also, we should adopt a stopping rule that takes little time to implement. Thus, a stopping rule based on improved fit in the test sample is not a good candidate because it would take a lot of time to calculate. Instead, it is good practice to set the stopping rule in terms of the minimum number of observations required for the terminal nodes, and to set a small number for it. Usual choices include 5, 10, or 20 observations.

In practice, we may embed many random forests in a search algorithm that tries out various values of these parameters and settles for the one with the best prediction in terms of cross-validated MSE. That may take a lot of time, though. Having good rules of thumb helps save time.

As we'll see later, there are other ensemble methods that are based on many trees, and some can give a better prediction than a random forest. However, we consider the random forest a good benchmark prediction model. Besides its usually good performance, the main argument for the random forest is its relative ease of use. In particular, we are unlikely to make big mistakes when running a random forest algorithm. That is because we only have three tuning parameters, and we have good rules of thumb for each of them.

### **Review Box 16.2 Random forest**

- *•* Random forest is an ensemble method combining the results of hundreds of regression trees.
- *•* The most important elements of the random forest are:
  - *◦* bagging: aggregating the predictions of many trees grown on bootstrap samples of the data;
  - *◦* each tree is grown to be large, using a simple stopping rule;
  - *◦* decorrelating trees: when growing each tree, we use only a subset of the variables for each split.
- *•* In practice, carrying out prediction with a random forest is quite easy due to good software solutions with sensible default options.

# **16.A1 CASE STUDY – Predicting Airbnb Apartment Prices with Random Forest**

### *Random forest models*

In our case study, we continue working with information on Airbnb rentals and use the dataset we started working with in Chapter 14, Section 14.5. We have illustrated the basics of growing a regression tree using the airbnb dataset in a single London borough. In this case study we use data from all of London to predict rental prices. The location (borough) of the apartments will be one of their features. With a wide range of locations, our predictive model has to be able to capture potential interactions between locations and other apartment features. We need a model that is expected to give a very good prediction, but we also need a model that can be implemented quickly. The random forest is a good choice to carry out the prediction with these goals.

Regarding the extended dataset, we are using the full London airbnb dataset. It is the same data table we used in Chapter 14, but including all observations for Greater London. Similarly to the related case study in Chapter 14, the data includes various types of apartments (houses, rooms, apartments). Unless it's necessary to distinguish among these, we'll call them apartments. The full London dataset has N = 51 646 observations. We dropped very large units (that can accommodate eight or more people), and we dropped some observations for which important variables were missing. The final dataset that we used for our analysis has 49 826 observations.

We first split the sample into two sub-samples, a holdout sample and the work (training+test) sample. We reserve 30 percent of data for the holdout set. On the work sample we will do 5-fold cross-validation: divide the work set into five 20-percent random subsamples for test sets, and use the other 80 percent as a training set.

We considered all predictor variables in the data. This is a large set of variables, so let's describe them as smaller lists. We included the number of guests the rental can accommodate ("n\_accommodates"), the number of beds ("n\_beds"), the type of property – apartment/house ("f\_property\_type"), the room type – full apartment, single room, or shared ("f\_room\_type"), the number of days in operation ("n\_days\_since"), number of bathrooms ("n\_bathroom"), cancellation policy types ("f\_cancellation\_policy"), and bed type – couch or real bed ("f\_bed\_type"). We also includes dummies for the 33 London boroughs ("f\_neighbourhood\_cleansed"). In addition, we included information on reviews ("n\_number\_of\_reviews," "n\_review\_scores\_rating") and a large number of binary variables for amenities such as TV, hairdryer, and wifi. We added a flag for the case when the number of reviews ("n\_number\_of\_reviews") is 0, as for a third of the observations there are no reviews. Note that we use prefix "n\_" for quantitative variables and prefix "f\_" for qualitative (factor) variables, all of which are converted into appropriate binary variables. These amenity features were parsed from the ad text as described in Chapter 14, Section 14.B1. After feature engineering, we have 94 variables in total, including a set of binary variables for the boroughs of London.

A random forest needs little tuning, just three parameters: the number of bootstrap samples, the number of variables considered for each split, and the minimum number of observations in the terminal nodes of each tree as a stopping rule. We argued that the choice of these values matters little, as long as they are in a reasonable range. To illustrate that, let's consider a few values and see how our prediction depends on them. For the number of bootstrap draws, we went with the default option of 500. For the number of variables, one rule of thumb is to pick the square root of the total number of variables, which would be around 10, so we tried 8, 10, and 12. For the minimum number of observations in the terminal nodes we choose 5, 10, and 15.

Table 16.1 shows the cross-validated test set RMSE values for the nine combinations of these tuning parameters. The lowest RMSE values is for 5 observations in the terminal nodes and 12 variables to consider at each split. We also carried out an automated search for those tuning parameters in the R package, called autotune. The cross-validated RMSE for autotune produced a cross-validated RMSE of 44.7 with 5 observations in terminal nodes and 49 variables for each split. This RMSE value is actually a little worse than the best model from among the parameter values we considered explicitly. Thus, we have chosen the tuning parameters that produced the best RMSE according to our own search not the autotune algorithm. Our benchmark random forest model is with tuning parameters of 500 bootstrap draws, 5 observations in terminal nodes, and 12 variables at each split.

The most important conclusion from this exercise is that the differences in RMSE are very small. They are within 0.8 US dollars, which is about one fiftieth of the mean RMSE values. Another way to appreciate how small these differences are is to compare them to what we would have if we left out some predictor variables from the prediction. Even when we leave out the text-parsed amenities variables, which will turn out to be not very important, the best-fitting random forest model produces an RMSE of 46.7. These small differences support our earlier claim that the random forest tends to be robust to what tuning parameter values we choose.

| Table 16.1 | Random forest RMSE by tuning | parameters Variables |       |
|------------|------------------------------|----------------------|-------|
| Min. nodes | 8                            | 10                   | 12    |
| 5          | 44.93                        | 44.69                | 44.54 |
| 10         | 45.14                        | 44.87                | 44.72 |
| 15         | 45.34                        | 45.05                | 44.84 |

**Note:** Predictor variables described in text. Min nodes: minimum number of observations in the terminal nodes. 5-fold cross-validated RMSE shown in the cells of the table.

**Source:** airbnb dataset. London, for one night in March 2017, N=49 826 (work set, N=34 880).

# **16.4 Diagnostics: The Variable Importance Plot**

What patterns of association between *y* and *x* the random forest uses, and how, is hard to understand. A linear regression produces coefficients that we can interpret. A single tree doesn't do that, but at least it allows us to look at the tree itself (if only with a magnifying glass). In a random forest we have many trees, each one grown in a decorrelated fashion, and each one grown to be large. There is no way we can directly look into this forest. Instead, we use diagnostic tools after we have made our prediction, using the holdout sample that we set aside (Chapter 14, Section 14.7).

Our main diagnostic tool captures which *x* variables matter most for the prediction: the **variable importance plot** that we introduced in Chapter 15, Section 15.7. The variable importance plot is a bar chart that shows the *x* variables and the average improvement of the fit (reduction in average test sample MSE) when we use that *x* variable for splitting the data. The variable importance plot for a single tree is based on the fit improvement averaged over all splits. The variable importance plot for a random forest is based on the fit improvement averaged over all splits and all trees.

There are two ways we can show the variable importance for a qualitative (factor) variable that has multiple categories, such as color, brand, or city. We enter such a variable in the model as a series of binary variables (dummies). By default, the variable importance plot shows the contribution of each of the binary variables. In some cases this is what we want – does the information of whether a product is red or not red help predict sales? However, often what we want is to know if color as a categorical variable helps the prediction in an important fashion. We can calculate this by grouping variables and re-calculating variable importance with color as a group of binary variables.

# **16.5 Diagnostics: The Partial Dependence Plot**

The variable importance plot informs us about how much each *x* variable contributes to predicting *y*. It does not tell us about how they do so. More specifically, it does not tell us about the direction and shape of association with *y*. And, because the random forest and the underlying trees have no coefficients – unlike a linear regression – we can't directly get measures of association from the estimated model.

However, there are several diagnostic tools that can compute and visualize the patterns of association. One such tool is the **partial dependence plot** (**PDP**). The PDP is a graph with the values of the *x* variable on the horizontal axis and the values of average *y* on the vertical axis. It shows how average *y* differs for different values of *x* when all the other *x* values are the same. The "partial" in PDP means that it considers differences with respect to this *x* variable, conditional on all other *x* variables (differences attributed to them are "partialled out").

One way to think about the PDP is that it's a non-parametric regression, like a bin scatter or a lowess. The PDP can uncover and visualize any kind of shape, be that linear, nonlinear, monotonic, or non-monotonic. But, unlike a bin scatter or a lowess, the PDP shows the *<sup>y</sup>−<sup>x</sup>* relationship conditional on all other *x* variables. Or, viewed in another way, it's like visualizing a slope in a multiple linear regression, except it's non-parametric.

The PDP uncovers the *x*–average *y* relationship making use of an algorithm that is intuitive but requires a lot of computation. Let's start with how it works when *x* has a few values only. The algorithm starts by taking the original data and creating as many copies of it as there are possible values of the *x* variable. Then, within each copy of the data, it replaces the observed *x* value with the same value for all observations: the first potential *x* value in the first copy of the data, the second potential value in the second copy, and so on. Then, within each copy of the data, it predicts *y* by a random forest algorithm in the usual way, by cross-validation. Finally, it computes the average predicted *y* value across all observations within each of the copies of the data. The partial dependence plot shows the values of the *x* variables within each copy of the data against the average predicted *y* from that data. The process is similar for a quantitative *x* variable, except that a few values are selected instead of using all values.

It turns out that we can carry out this algorithm with any kind of predictive model, not just a tree or a random forest. For this reason, we say that the partial dependence plot is an example of a **model-agnostic tool**.

# **16.6 Diagnostics: Fit in Various Subsets**

The third tool we introduce looks at how the fit of a predictive model differs for different subsets of the data, when these subsamples are defined by values of an *x* variable we use. As always, we carry out diagnostics in the holdout sample, so we look for differences in how the prediction fits various parts of the holdout data.

Learning about how good our prediction is in various subsamples can be important because it informs us about the external validity of our prediction across groups represented by the subsamples. Moreover, it informs us about how we should use our prediction when supporting a decision. If our prediction works a lot better for some kinds of observations than others, we may be explicit and use the prediction for the former types of observations only. If we are interested in the less well predicted groups as well, we know that we have to collect more information on them.

Calculating the differences of fit across subsamples is straightforward: we just calculate RMSE for each subsample separately and compare them. However, we should keep in mind that a larger RMSE may mean a different thing at different levels of the *y* variable. When *y* is larger, the same RMSE indicates less error in relative terms than when *y* is smaller. Thus, we should normalize the RMSE for comparison across subsamples – e.g., by dividing it by the within-subsample average *y*.

### **Review Box 16.3 Prediction diagnostics after ensemble methods**

- *•* Ensemble methods are black box models: they don't reveal the patterns of association that drive the predictions.
- *•* Several diagnostic tools can be used to uncover information about the patterns of association that drive the prediction:
  - *◦* The variable importance plot shows the average improvement of fit when we use an *<sup>x</sup>* variable, or a group of *x* variables.
  - *◦* The partial dependence plot shows how average *<sup>y</sup>* differs for different values of *<sup>x</sup>* conditional on all other predictor variables.
  - *◦* Examining the fit in various subsamples can inform us about the external validity of the prediction.

# **16.A2 CASE STUDY – Predicting Airbnb Apartment Prices with Random Forest**

### *Diagnostics: Understanding the patterns of the x–y association*

For diagnostics, we use our benchmark random forest model with tuning parameters chosen previously. Let us start with variable importance, displayed in Figure 16.1. Variable importance on the horizontal axis is measured in percent. To get it, we first averaged improvement in the model fit – (MSE reduction averaged across the trees), and then divided by its sum across all variables. Even though we showed variables with at least half a percent contribution to MSE reduction, this graph is hard to read. Let us suggest two methods to generate better graphs.

One way to get a clearer picture is focusing on the most important variables only. Figure 16.2a shows the ten variables with the largest average MSE reduction. We see that the most important

predictors are size and room type (whether it's private or not), and that location matters as well, such as being in the boroughs of Westminster, Kensington, and Chelsea.

![](_page_9_Figure_13.jpeg)

**Figure 16.1** Variable importance plot

**Note:** Benchmark random forest model described in text. Factor variables are represented as separate binary variables. Variable importance based on predictions for the holdout set.

**Source:** airbnb dataset. London, for one night in March 2017, N=49 826 (holdout set, N=14 946).

Another way is to group qualitative (factor) variables that are entered as several binary variables. Variable importance then is a sum of gains (in terms of MSE reduction) by splits involving the factor variable. For instance, rather than considering splits by the borough binary variable Westminster, we now consider all the splits by any values of the neighborhood variable. Figure 16.2b has these factor variables grouped. The variables that matter the most for the prediction are the type of room, the number of people it can accommodate, the neighborhood, the number of beds, and whether it has a bathroom.

Next, we turn to examining the shape of the association between average  $y$  and some of the  $x$  variables, conditional on the rest. We picked two important variables: the number of guests to accommodate (Figure 16.3a) and the type of room (Figure 16.3b). We created partial dependence

plots (PDPs) for each. The plots suggest a pretty linear relationship between predicted price and number of guests. For room types, entire apartment is the most expensive. Interestingly, shared room (a larger place but may be shared with others) is more expensive than private room (no room-mates, but may be a smaller room).

![](_page_10_Figure_3.jpeg)

**Figure 16.2** Modified variable importance plots

**Note:** Benchmark random forest model described in text. Factor variables are represented as separate binary variables. Variable importance based on predictions for the holdout set.

**Source:** airbnb dataset. London, for one night in March 2017, N=49 826 (holdout set, N=14 946).

![](_page_10_Figure_7.jpeg)

**Figure 16.3** Partial dependence plots

**Note:** Vertical axis is predicted average price. Benchmark random forest model described in text. Partial dependence plot is based on predictions for the holdout set.

**Source:** airbnb dataset. London, for one night in March 2017, N=49 826 (holdout set, N=14 946).

To further investigate the performance of our random forest model, we look at subsamples by three *x* variables in Table 16.2. First, we divided the sample into two groups based on how many guests the apartment can accommodate: smaller apartments with three or fewer guests, and larger apartments with more than three guests. We calculated the RMSE for both groups to see whether our prediction is equally good in the two groups. But this is not necessarily a meaningful measure: RMSE is based on price differences and is hence by definition lower when prices are lower. Instead, we can compare RMSE values relative to the corresponding mean predicted *y*. Indeed, when we compare RMSE divided by mean price, we see no difference.

We compared the predictive performance of our model in six boroughs in similar fashion: the three richest boroughs and the three poorest ones. There is some difference, but nothing major – the relative RMSE values suggest a fairly balanced model performance.

Where we see a difference is by property type: prices of houses are harder to predict than prices of apartments, indicating that there may be more unobserved features there. Thus the conclusion of this diagnostic exercise is that the prediction errors are similar across apartment size and boroughs, but house prices are harder to predict than the prices of apartments.

**Table 16.2** Performance across subsamples

| Apartment size         | RMSE  | Mean | price |   | RMSE/price |
|------------------------|-------|------|-------|---|------------|
| Large apt              | 62.11 | 144  | 6     | 0 | 43         |
| Small apt Type         | 28.53 | 62   | 3     | 0 | 46         |
| Apartment              | 42.32 | 92   | 8     | 0 | 46         |
| House Borough          | 42.47 | 76   | 3     | 0 | 56         |
| Kensington and Chelsea | 65.11 | 146  | 3     | 0 | 45         |
| Westminster            | 62.39 | 131  | 0     | 0 | 48         |
| Camden                 | 50.23 | 108  | 5     | 0 | 46         |
| Hackney                | 33.99 | 78   | 2     | 0 | 43         |
| Tower Hamlets          | 34.29 | 72   | 0     | 0 | 48         |
| Newham                 | 31.94 | 63   | 3     | 0 | 50         |
| All                    | 42.36 | 88   | 8     | 0 | 48         |

**Note:** Benchmark random forest model described in text. Predictions are for the holdout set. Prices in US dollars.

**Source:** airbnb dataset. London, for one night in March 2017, N=49 826 (holdout set, N=14 946).

# **16.7 An Introduction to Boosting and the GBM Model**

After discussing the idea and practice of predicting a quantitative *y* with random forest, we briefly discuss **boosting**, an alternative ensemble method. Whereas bagging in general, and the random forest in particular, aims at growing independent trees, boosting grows trees that build on each other. Then, similarly to bagging, it combines all those trees to make a prediction.

The basic idea of boosting is to grow trees sequentially, using information from the previous tree to grow a better tree the next time. The information used from the previous tree is which observations were harder to predict. The new tree then puts more emphasis on fitting those observations. Typically, this is done by taking the residuals from the previous prediction and fitting a model on those residuals instead of the original *y* variable. As an additional twist, the prediction after having grown this next tree is not from the new tree only, but a combination of the new tree and the previous tree. Then, in the following step, the algorithm grows a yet newer tree building on that combined prediction, taking its residuals, and so on. The algorithm stops according to a stopping rule, such as the total number of trees grown.

The final ingredient in boosting is aggregation. Instead of settling for the last tree that was built after improving sequentially on all previous trees, the approach takes all previous trees as well to make the final prediction. That's very much in the spirit of ensemble methods. Instead of using the results from one tree, we combine results from many trees even if they are known to be imperfect. What's new is that we don't want those many trees to be independent of each other.

One particular method that uses this approach is called the **gradient boosting machine**, or **GBM**. The gradient part of its name refers to a search algorithm that it uses to find a better fit. The method also builds in a process that ensures that, at every step, the new model doesn't differ very much from the previous one.

The GBM, similarly to other boosting methods, has more tuning parameters than random forest. They determine the complexity of trees, the number of trees, how we combine the trees to form the new prediction at each step, and how large each tree should be. We can build a search algorithm to find the parameter combination that provides the best fit (using cross-validation), but we need to specify a range for each parameter in which the algorithm should search. That can take a lot of time, and nothing guarantees that there is no better fitting model with parameters outside the range that we specified. Thus, more expertise is required to build GBM models.

Thus, our advice is to experiment with boosting models only after learning more about them. Luckily, there are many available resources to do so, and we list some of those at the end of the chapter. The list of good descriptions of the models, and, indeed, the list of models itself, is growing fast, so interested readers should do their own search.

### **Review Box 16.4 Boosting**

- *•* Boosting is an ensemble method based on regression trees.
- *•* Boosting is based on combining predictions of many trees that are built sequentially, each tree improving on the previous one.
- *•* GBM (gradient boosting machine) is a popular boosting method.
- *•* Finding the appropriate tuning parameters is more important, and more difficult, for boosting methods than for the random forest.

### **16.A3 CASE STUDY – Predicting Airbnb Apartment Prices with Random Forest**

### *Comparing predictions from RF, GBM, a single CART, and linear regression estimated by OLS and LASSO*

The main task of our case study in this chapter is to build a model to predict property rental prices. This could be useful, for instance, in case we want to price new properties we manage. Eventually, we would like to use a single model – the best one. For a loss function, we used mean squared error (MSE or RMSE). To figure out which model to use, we ran a horse race for all the models we have covered in Chapter 14, Sections B2 and B3, as well as earlier in this chapter.

We ran several models including linear regression using all variables, a LASSO using all variables and many interactions, a single regression tree with CART, two random forest models (our benchmark model plus the autotuned version), and two GBMs.

The LASSO model started off with the OLS model with all variables and kept 81 coefficients. For the random forest models, we repeated the RMSE values shown earlier. For GBM1, we only tried a few parameters: complexity of tree (1, 5, 9); number of trees (50, 100,..., 500), while others were fixed: learning rate = 0.1, minimum samples = 20. For GBM2, we tried 1200 different combinations.

For all models, we computed a cross-validated RMSE. The results are shown in Table 16.3.

| Table      | 16.3       | Predictive performance | of different models |
|------------|------------|------------------------|---------------------|
| Model      |            |                        | RMSE                |
| Linear     | regression | (OLS)                  | 48.1                |
| Linear     | regression | (LASSO)                | 46.8                |
| Regression |            | Tree (CART)            | 50.4                |
| Random     | forest     | (basic tuning)         | 44.5                |
| Random     | forest     | (atotuned)             | 44.7                |
| GBM        | (basic     | tuning)                | 44.6                |
| GBM        | (broad     | tuning)                | 44.4                |

**Note:** Model descriptions in text. 5-fold cross-validation for all models. Some results may be package dependent.

**Source:** airbnb dataset. London, for one night in March 2017, N=49 826 (work set, N=34 880).

GBM and Random Forest performed about equally well, with tuning making just a very small difference. These models are followed by linear regression with LASSO. The last contender is the single regression tree. The relatively good performance of the OLS regression without any nonlinear functional forms and interactions suggests that those are not very important for the prediction. Indeed, we have seen when we examined the partial dependence plot for the random forest model that the number of guests is practically linearly related to price. At the same time, the more sophisticated models that do take those complicated patterns into account, such as LASSO and the ensemble models, do perform better.

As suggested in Chapter 14, Section 14.7, we finally take the best model, estimate it on the work set, and evaluate it on the holdout set. That's GBM with broad tuning; its holdout set RMSE is 42.1: we can expect to make an error of 42 dollars when using our model on the live data if we can assume high external validity. The holdout set RMSE here is very close to the cross-validated RMSE. It's actually a little smaller, which can happen, due to differences in sample sizes used to estimate and evaluate the models during cross-validation and for holdout set predictions.

This concludes our case study. Our task was to build a model for predicting Airbnb rental prices for one night in Greater London, using apartment location and features as predictors. The GBM model won the contest in terms of best fit, if just marginally beating random forest. The random forest model worked well and was faster (we'll return to this issue in the next section). Perhaps most importantly, the random forest was relatively easy to implement, especially relative to the GBM models. Moreover, parameter tuning mattered only marginally for the random forest, while it mattered more for GBM.

If we are interested in getting the lowest expected error, we would choose the GBM model. However, the random forest is an excellent alternative if we want to do something that is close to be the best and a lot easier to implement.

# **16.8 A Review of Different Approaches to Predict a Quantitative** *y*

In Chapters 13 through 16, we introduced and discussed several methods that have the same goal: predicting a quantitative *y* variable with the help of *x* variables. We focused on five such models. We started with linear regression estimated by OLS, then discussed linear regression with LASSO. After these we turned to tree-based methods, starting with a single tree (with pruning) and, in this chapter, random forest and boosting (GBM).

These models differ along a lot of dimensions. In Table 16.4 we list several of those dimensions and rate the five models along them. Our rating is admittedly oversimplified; however, it should serve as a rough guide that works in many, but probably not all, cases.

|                | Table        | 16.4 Models       | summary OLS | LASSO | CART | RF        | GBM       |
|----------------|--------------|-------------------|-------------|-------|------|-----------|-----------|
| Performance    |              | (RMSE)            | 48.1        | 46.8  | 50.4 | 44.5      | 44.4      |
| Speed          | (in          | min)              | 0.07        | 0.3   | 0.4  | 19        | 756       |
| Solution       |              |                   | formula     | algo  | algo | algo      | algo      |
| Choice         | of           | tuning parameters | n.a.        | easy  | easy | easy      | difficult |
| Interpretation |              |                   | easy        | easy  | easy | difficult | difficult |
| FE:            | Variable     | selection         | hand        | algo  | algo | algo      | algo      |
| FE:            | Nonlinear    | patterns          | hand        | hand  | algo | algo      | algo      |
| FE:            | Interactions |                   | hand        | hand  | algo | algo      | algo      |

**Note:** Speed is measured as run time for the Airbnb case study on a good but not great laptop. RF (random forest) results are for the benchmark model (basic tuning). GBM results are for the broadly tuned model. (The autotuned RF model runs for 46 minutes; the basic tuned GBM model runs for 20 minutes.) FE is feature engineering.

First, let's repeat the most important conclusion of the case study: ensemble tree methods give better predictions than linear regression methods and a single tree. Of these, GBM with broad tuning gives a better prediction than random forest, but the random forest prediction is almost as good.

In terms of human input for feature engineering, tree-based methods are a lot easier to use. Regression trees approximate the kind of functions and their nonlinearities, and they find the most important interactions. In contrast, in a linear regression we need to define functional forms and interactions from the original *x* variables. To estimate a linear regression with OLS, we need to do that by hand, and to examine several regression models, we need to define all those models by hand, even though we didn't do that for the baseline OLS model only for the LASSO. Tree-based models save us from all that work. Perhaps as importantly, they also save us from all the potential mistakes we can make when deciding how to define functional forms and what interactions to consider. Of the ensemble methods, random forest is easier to implement than GBM, because it has fewer tuning parameters to set and the results are more robust to those settings.

The advantages of ensemble tree methods come at the cost of computational time and ease of interpretation. The first one is not really an issue for datasets of moderate size: in our Airbnb case study with close to 50 000 observations (of which we allocated 70 percent to training and cross-validation sets), the difference between linear regression with OLS and Random Forest is a few seconds versus 20 minutes, 46 minutes if autotuned. At the same time, GBM with broad tuning took over 12 hours to run. Thus, machine learning with just some tuning can be used with ease on personal computers, while heavy tuning is rather time consuming. Of the two ensemble methods, random forest takes less time, especially without autotuning.

The most important disadvantage of the ensemble methods is that they make it hard to interpret the results. In themselves, neither the random forest nor the GBM reveals anything about the patterns of association between *y* and *x* that form the basis of their predictions. For that reason, these models are often referred to as **black box** models, even more than regression trees. As we argued, that's a problem particularly because it makes it difficult to assess external validity. In the end, we want to predict *y* in the live data, not the original data. Our prediction using the original data has higher external validity, the closer the patterns of association between *y* and *x* are in the two. To assess that, we need to know a lot about those patterns in our original data, and the population, or general pattern, it represents.

For this reason, and perhaps because of a general fear of the unknown, people tend not to trust black box models. Usually, we make predictions to support business or policy decisions, and thus decision makers need to trust in our results. Decision makers would certainly ask questions about the patterns of association behind a prediction (e.g., how apartment size is related to price, which neighborhoods are more expensive). Sometimes, decision makers have a legal obligation to be able to argue how certain predictions were made. In such cases a linear regression has a big advantage. This aspect is a barrier to using black box models in business and policy.

We covered a few diagnostic tools in this chapter (variable importance plot, partial dependence plot, subsample results) that can help uncover some aspects of the patterns of association behind a black box predictive model. There are many more tools that may be helpful, and many data scientists are working on developing yet more tools. In the end, data analysts may end up spending more time on using diagnostic tools to understand what drives their predictions from black box models than developing and running those models themselves to make the predictions. However, many of those diagnostic tools take a lot of time to run. For example, the partial dependence plot needs to re-run the entire estimation procedure for specific values of each variable of interest. Here the time requirements of ensemble methods, especially GBM, may be an important obstacle.

Another approach is to use two predictive models: one that we can interpret and a black box model that tells us what a good prediction should look like. For example, we may use random forest as a benchmark, to see what RMSE we can achieve with a really good model. Then, we can develop a linear regression model by hand, and try to get as close as possible to that benchmark RMSE. If the gap in terms of performance is large, we should probably abandon our linear regression and opt for the random forest model, because it uses patterns that our linear regression doesn't include. Then, we need to work hard on diagnostics to interpret the patterns our random forest uses. If, however, the gap in performance is small, we may be more confident that the linear regression shows the same patterns of association that the random forest uses to make its prediction. In this case, we can use the coefficient estimates of our linear regression to interpret the results of our prediction.

In the end, our prediction will have error. With a good choice of model, we can minimize the role of model error in total prediction error (see the error components in Chapter 13, Section 13.3). Choosing a good model may help reduce estimation error, too, but that's more strongly determined by the number of observations. Thus, with bigger data we can achieve a better prediction even with a less good model. Similarly, it is our data, not our method, that determines the third component, irreducible error. Recall that irreducible error is the part that we couldn't reduce with the best possible prediction model using infinitely many observations. It is constrained by the variables we have in our data. Any predictive model can only use the *x* variables we have in our data, the way they are measured. Thus, to reduce "irreducible" error, we need to measure more *x* variables or, perhaps, measure them in better ways. Thus, while choosing a good prediction model is obviously important, we should also work on the size, content, and quality of our data if possible.

# **16.9 Main Takeaways**

Random forest is a prediction method that uses several regression trees.

- *•* Ensemble methods that combine predictions from many imperfect models can produce very good predictions.
- *•* Random forest is the most widely used ensemble method based on regression trees; boosting is a more complicated but often better alternative.
- *•* Both random forest and boosting are black box methods. We need to do additional diagnostics to uncover how the *x* variables contribute to our prediction.

### **PRACTICE QUESTIONS**

- **1.** What's an ensemble prediction method based on trees, and what's the basic idea behind it?
- **2.** What does the wisdom of crowds mean in the context of prediction, and when is it more likely to work?
- **3.** What's bagging?
- **4.** The random forest method combines bagging with decorrelating trees. What's the purpose of the second and how does it work?
- **5.** What's the variable importance plot, and how is it created from a random forest prediction?
- **6.** Let us compare two predictions, one with random forest and one with a single tree. Which model do you expect to produce a larger cross-validated RMSE and why?
- **7.** After a prediction with random forest, do you expect a larger or smaller RMSE in the holdout sample than the cross-validated RMSE? Why?
- **8.** What do we mean when we say that the random forest is a black box model and why is it a problem?
- **9.** Is it possible to arrive at a better prediction using more observations but a less sophisticated model? Why or why not?
- **10.** Is it possible to arrive at a better prediction using more and better measured *x* variables but a less sophisticated model? Why or why not?

- **11.** Comparing a linear regression estimated with OLS and a random forest, which one is likely to better predict a quantitative *y* variable in the live data if the live data is similar to the original data? What if it is very different from it?
- **12.** After predicting rental prices of apartments, the variable importance plot shows a higher percentage for the neighborhood variables than for the variables that show what amenities the apartment has. What does this mean?
- **13.** After predicting rental prices of apartments, the partial dependence plot shows a positive and linear slope for the number of persons the apartment can accommodate. What does this mean?
- **14.** When predicting the price of used cars of a certain type and make using data from various cities, we see that the cross-validated RMSE of a linear regression estimated with OLS is 1% higher than the cross-validated RMSE of a random forest. Which model would you use for prediction, and what would you use to understand the patterns of association that drive your prediction?
- **15.** What would be your answer to the previous question if the difference was not 1% but 10%?

### **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the airbnb dataset we used in our case study. Consider the variable importance plot we showed for our benchmark random forest model. For diagnostic purposes, repeat it for one of the random forest models with different tuning parameters and discuss any difference you may see. [\*]
- **2.** Use the airbnb dataset we used in our case study. Pick a borough in London (such as Hackney); this will be the holdout set. Build a prediction model for all London except for the borough you picked. Use the model on the holdout set (the borough you picked) and evaluate. Discuss your results and compare them to those of the case study. [\*\*]
- **3.** Visit the website we got the airbnb dataset from: http://insideairbnb.com/get-the-data .html and download data from another city. Build a prediction model similarly to how we did in our case study for London. Discuss your modeling decisions and compare your results to those of the case study. [\*\*]
- **4.** Use all observations from the used-cars dataset from previous chapters. Take a 30 percent random holdout sample, and build a random forest prediction model by 5-fold cross-validation using the rest. Then build a linear regression prediction with LASSO using the same work sample and cross-validation. Report the cross-validated RMSE from the two predictions. Discuss your modeling decisions and your results. [\*\*]
- **5.** Do a hotel price prediction exercise for hotels. Use all observations from the hotels-europe dataset from previous chapters. Filter for a single date. Take a 30 percent random holdout sample, and build a random forest prediction model by 5-fold cross-validation using the rest. Report the cross-validated RMSE and the holdout set RMSE and interpret them. Then create two versions of the variable importance plot, one with each city as a separate binary variable and one with cities as a group of variables. Discuss your modeling decisions and your results. [\*\*]

# **REFERENCES AND FURTHER READING**

A great summary essay on machine learning used for policy problems is Athey (2017). An excellent book on understanding machine learning models is Molnar (2019). A great technical discussion on partial dependence plots is Greenwell (2019). On building models, a nice advanced book is Kuhn & Johnson (2019), also at http://appliedpredictivemodeling.com/. All computations in this chapter are run in R using the Ranger and Caret packages. We highly recommend readers who use R to study the Caret package developed by Max Kuhn (2019). On benchmarking and comparing machine learning software implementations, a good source is Pafka

(2019).