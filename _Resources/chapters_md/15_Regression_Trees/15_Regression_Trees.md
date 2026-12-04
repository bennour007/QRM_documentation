# **15 Regression Trees**

**How to build a regression tree to predict a quantitative** *y* **variable**

### **Motivation**

You want to predict the price of used cars as a function of their age and other features. You want to specify a model that includes the most important interactions and nonlinearities of those features, but you don't know how to start. In particular, you are worried that you can't start with a very complex regression model and use LASSO or some other method to simplify it, because there are way too many potential interactions. Is there an alternative approach to regression that includes the most important interactions without you having to specify them?

To carry out the prediction of used car prices, you have learned to use the regression tree, an alternative to linear regressions that is designed to build a model with the most important interactions and nonlinearities for a prediction. However, the regression tree you build appears to overfit your original data. How can you build a regression tree model that is less prone to overfitting the original data and can thus give a better prediction in the live data?

We know that, when trying to predict *y* with the help of many *x* variables, we can't specify all possible models that we can select from. We also know that we can use LASSO to get to a less complex linear regression model from a more complex linear regression model, which helps avoid overfitting the original data. However, when we have many variables with many potential interactions and nonlinearities, we may not be able to specify one very complex model and thus would not be able to start the LASSO algorithm. Instead, we would need a method that finds the most important variables, interactions, and nonlinearities in a different way.

This chapter introduces the regression tree, an alternative to linear regression for prediction purposes that can find the most important predictor variables and their interactions and can approximate any functional form automatically. Regression trees split the data into small bins (subsamples) by the value of the *x* variables. For a quantitative *y*, they use the average *y* value in those small sets to predict ˆ*y*. We introduce the regression tree model and the most widely used algorithm to build a regression tree model. Somewhat confusingly, both the model and the algorithm are called CART (for classification and regression trees), but we reserve this name for the algorithm. We show that a regression tree is an intuitively appealing method to model nonlinearities and interactions among the *x* variables, but it is rarely used for prediction in itself because it is prone to overfit the original data. Instead, the regression tree forms the basic element of very powerful prediction methods that we'll cover in the next chapter.

The case study **Predicting used car value with regression trees** in this chapter illustrates how we can build a regression tree model with the help of a CART algorithm and how such a model would overfit the original data. This case study uses the used-cars dataset.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* build regression trees with the CART algorithm to predict *<sup>y</sup>* with the help of *<sup>x</sup>* variables;
- *•* understand how the CART algorithm approximates nonlinear functional forms and finds important interactions;
- *•* understand why regression trees likely overfit the data;
- *•* understand how pruning works and why it reduces overfitting;
- *•* understand the similarities and differences between using the CART algorithm to grow a regression tree and building a linear regression.

# **15.1 The Case for Regression Trees**

In the previous chapter we saw that it's impossible to specify all possible regression models to predict *y* using the data we have. Therefore, we can't be sure to find the best regression model for prediction by trying all models and evaluating their performance by, for example, cross-validation. Our evaluation tools allow us to find the best one from the regression models we try, but there may be an even better one among the regression models that we did not try. To help with that situation, we introduced LASSO, an algorithm that helps select *x* variables from a large candidate set of *x* variables to arrive at a good prediction.

As we also discussed, selecting the *x* variables means deciding on which original variables from our data to include as well as in what functional forms and with what interactions with each other. In fact, the latter are far more difficult tasks, because the number of variables that can approximate functional forms and the number of possible interactions is huge even with a small number of original *x* variables. The logic of LASSO is to start with a large set of them (complicated functional forms, many interactions) and narrow the set down. However, it's our decision to define that original set, and we simply can't include in it every possible interaction and every flexible functional form. LASSO cannot find variables and interactions that we don't include in the candidate set of variables.

In this chapter, we'll introduce regression trees that follow a different approach. A regression tree is designed to capture the most important *<sup>x</sup>* variables, approximate the functional forms of the *<sup>x</sup>−<sup>y</sup>* relationships whether they are linear or not, and identify the most important interactions among the *x* variables to predict *y*. A regression tree creates the prediction using a step-by-step process, first including the most important *x* variable, then going forward to include other variables, approximating nonlinearities and creating interactions among *x* variables in the process. The end of the process is a prediction that assigns ˆ*y* values to all observations depending on the values of the *x* variables included in the tree.

As we'll see, building a regression tree is an intuitive procedure, but it, too, requires some shortcuts compared to what would be a theoretically optimal way. Nevertheless, a regression tree can arrive at very good predictions of *y* from a given set of *x* variables. Unfortunately, that is true for the training sample fit; regression trees tend to severely overfit the training data and thus produce poor fits in test samples. And that implies that they tend to overfit the original data and would produce inferior predictions in the live data.

There are ways to improve upon this shortcoming of regression trees, and we'll introduce them in this chapter. However, in most cases, those tools don't do a good enough job. For that reason, regression trees are rarely used in themselves for prediction. Instead, they are the building blocks of much more successful prediction models that tend to outperform most other prediction methods, including regressions with or without LASSO. Those more successful prediction models will be the subject of the next chapter.

## **15.2 Regression Tree Basics**

A **regression tree** is a model that produces predicted values ˆ*y* for observations with particular values of the *x* variables. The basic idea of a regression tree is **splitting** the data into small **bins** by the values of the *x* variables, and predicting *y* as the average value of *y* within those bins. That is, at least, how things work for a quantitative *y* variable, which will continue to be the focus in this chapter. When *y* is a binary variable, we can use a similar algorithm to build a classification tree – we'll return to the prediction of binary *y* variables in Chapter 17.

Regression trees are also called **CART**, standing for Classification And Regression Trees. However, CART is used not only for the tree models themselves but also for the specific algorithm that is used to create them. In this textbook, we will reserve the CART name for the algorithm that is used to build a regression tree (or a classification tree).

Creating a regression tree model is called **building** or **growing** a tree. Trees are built by the **CART algorithm**, which has no formula. The goal of the algorithm is to arrive at a set of bins, defined by the values of the various *x* variables, in such a way that the average value of *y* in these bins comprises the best prediction of *y*. By doing so, the bins are defined so that they best represent the patterns of association between *x* and *y* that leads to the best prediction of *y*. As we'll see, the CART algorithm doesn't exactly target that goal explicitly. Instead, it approximates that goal by going step by step, setting intermediate goals for each successive step that are easier to achieve than the ultimate goal of a best final prediction. Each step of the CART algorithm consists of splitting the sample into smaller and smaller bins.

Let's describe the CART algorithm with a single *x* variable. The algorithm starts with the entire sample (the entire training sample in the case of cross-validation). This first step is called the **top node** of the tree. It consists of splitting the sample into two parts.

When *x* is binary, there is only one way to split the sample along its values: one part has all observations with *x* = 0, the other part has all observations with *x* = 1. And that would be the end of the process with a single *x* variable. When *x* is not binary, there are multiple ways to do the splitting. Of those, the algorithm finds the split that makes the best prediction of *y* from among all potential splits, using some criterion. This is done with a **search algorithm**. The result of the search algorithm is the *x* value, along with the split that improves the prediction the most. The value at which the split happens is the **cutoff point** for that particular *x* variable.

The first split produces two **branches** going from the top node. At the end of each branch is one new **node**, corresponding to two respective bins (subsamples). Then the algorithm re-starts for each bin and considers a subsequent split for each, following the same approach as it did in the previous step. Naturally, when the algorithm continues from a node, it considers observations that are in the relevant bin. The result of the second step is one split from each of the two nodes, which results in four new subsamples, represented by four new nodes, at the end of two branches from each previous node. And so on.

The process stops when a pre-defined **stopping rule** tells it to stop. We'll discuss how to set stopping rules in the next section. The set of nodes after the algorithm stops are called **terminal nodes**; the collection of terminal nodes is also called the **bucket**. Each and every observation in the data corresponds to one bin in the bucket. The bucket is the set of bins that produces the prediction of *y*. The predicted ˆ*y* values are the average *y* values within each bin.

The process may stop after a different number of steps on the different branches of the tree, depending on when it arrives at a subsample where no further splits can improve the prediction. Thus, the number of splits may differ for different branches. The size of the tree is often expressed as the number of **levels**: the largest number of splits it took to get to a terminal node, plus one.

The tree itself is a visualization of all of the steps of the procedure. It's a funny tree, because it's upside down. The first node is at the top of the tree, that's why it's also called the top node. The nodes after the first split are one level below, and so on, until we reach the terminal nodes that are at the bottom of the tree. Different branches may have different terminal nodes at their ends.

However, with a single quantitative *x* variable, we can visualize the regression tree in a different, and perhaps more intuitive, way. The regression tree creates bins from the *x* variable, which are intervals that cover its entire range. The regression tree then assigns the same average *y* value to each observation within the same bin as the prediction. That's nothing other than a visualization of the conditional mean, covered in Chapter 4, Section 4.5 and again in Chapter 7, Section 4.U1. It's a **step function**. In a step function, the values (here ˆ*y*, the predicted *y* values) are the same for all *x* values within an interval, then jump to another value in the next interval, and so on. We'll see examples for visualized step functions in the case study below. Before that, let's spend a little time on measures of fit and stopping rules.

### **15.3 Measuring Fit and Stopping Rules**

The fit of the prediction from a regression tree can be measured in the same way as the fit of any prediction model. The end of the algorithm gives a predicted value ˆ*y* that corresponds to particular *x* values. To measure the fit we compare these ˆ*y* values to the actual *y* values. The best tree is found via cross-validation.

One measure of fit often used for regression trees is called the **relative error**. It is calculated as the ratio of the sum of squared errors of the prediction and the total sum of squared deviation of *y* from its overall mean. This is, of course, simply <sup>1</sup>*−<sup>R</sup>* 2 (recall the R-squared formula from Chapter 7, Section 4.U1). Lower relative error means a higher R-squared, which implies better model fit. Alternatively, we can use MSE or its square root, RMSE. MSE is nothing else than the numerator of relative error. Thus, whether we use MSE, RMSE, R-squared, or relative error, we arrive at the same ranking of different predictions.

However, just as with any other prediction model, we should keep in mind that we could end up with a model so complex that it overfits the data. That's a very real possibility with a regression tree because it is built by successive steps, each step designed to improve the fit. In fact, left alone, the algorithm would go on as long as splits are possible. In principle, this could go on until all observations in the bin have the exact same value for the *x* variable. That bin cannot be split further. So a fully grown regression tree would have final bins with observations having the same *x* values, with a corresponding average *y* as the predicted value ˆ*y*. At the extreme, we may end up with only one observation in some of the bins, or all of the bins, with the corresponding *y* value as the prediction. That would obviously produce an overfitted model.

To decrease the likelihood of overfitting, the splitting algorithm stops at some point, as prompted by a rule. The **stopping rule** is a condition, or a set of conditions, that defines when the algorithm stops, based on results from the most recent step. Data analysts use various stopping rules when growing a regression tree, such as the minimum number of observations in a bin for further splitting or the number of observations in any terminal node. One widely used stopping rule requires that a split is made only if it improves the fit of the by a minimum amount. Such a minimum improvement on the fit prediction is called the **complexity parameter**, often abbreviated as *cp*. One example is that the split needs to improve the R-squared by at least 0.001. That would correspond to a complexity parameter *cp* = 0*.*001. Thus, this rule tells the algorithm to stop and make the bin a terminal node if splitting it would improve the R-squared by less than 0.001.

#### **Review Box 15.1 Regression trees with one** *x* **variable**

- *•* A regression tree is the result of a series of binary splits of the sample.
- *•* The subsamples that result from splits are called bins and are represented as nodes of the tree.
- *•* With a single binary *<sup>x</sup>*, there is only one split possible; thus the tree has two levels with two terminal nodes.
- *•* With a single non-binary *<sup>x</sup>*, the algorithm starts with one split that improves the fit the most, and carries on to further splits within each bin.
- *•* The splitting algorithm stops as dictated by a stopping rule.
- *•* The result of the algorithm is a set of bins (the terminal nodes) that cover the entire sample. The predicted ˆ*y* values are the average *y* value within each bin.

# **15.A1 CASE STUDY – Predicting Used Car Value with a Regression Tree**

#### *One quantitative x variable*

The question of this case study is how to find the best price of a used car, or multiple used cars, that we want to sell. To that aim we need to know how the various features of used cars are related to their sales price. One observation in the dataset is one advertisement. All observations are Toyota Camry ads. This is the same question as in our case study in Chapter 13, using the same data source, but while there we used ads from Chicago only, here we add ads from Los Angeles, too, to be able to consider more complex models with more observations. In total, the number of observations is 477. The *y* variable to predict is price; average price is 5844 US dollars in the data.

For the sake of this case study, we grossly simplify the prediction process. In particular, we don't leave out a holdout sample, and we use a single training–test split instead of k-fold cross-validation. Our training set is a random 70 percent of the original data (*N* = 333). We made these decisions in order to keep the example simple and illustrate the most important aspects of, and issues with, building a regression tree. You are invited to reproduce the analysis with k-fold cross-validation as a data exercise.

First, let us use the age of the car as the only predictor variable. The average age in the training set is 12.4 years. In the CART M1 model, the first split in the regression tree finds the age value that divides cars into two groups with the largest difference in average price. The algorithm finds the split at the age of 8: is the car age greater or equal to 8 years (yes or no). The left branch will include cars at least 8 years old; the right branch below 8 (i.e., 7 or less).

There are 77 cars below the age cutoff (age 0–7 years), with average price 11 771 dollars. There are 256 cars above the cutoff (age 8 or older), with average price 3788 dollars. Figures 15.1a and 15.1b show two visualizations of this single-split tree: the tree form and the step function form – the latter together with the scatterplot.

![](_page_5_Diagram_4.jpeg)

![](_page_5_Figure_5.jpeg)

**Figure 15.1** Two visualizations of a regression tree with two levels: price and age of used cars

**Note:** CART M1: Regression tree grown by CART, allowing for two levels (a single split).

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas, N=477 (training set, N=333).

Going forward, in the next step the CART algorithm starts from each of the two bins and considers further splits. In the CART M2 model we see that in the 0–7 age bin it splits creating a bin for cars of 5–7 years and another for 0–4 years. For the age bin of 8 years and older, it creates two groups: 8–12 and 13+. Thus, we have four groups as shown in Table 15.1.

|     | Table 15.1 CART Category | M2 output summary Number of observations |       | Average_price |
|-----|--------------------------|------------------------------------------|-------|---------------|
| Age | 0–4                      | 38                                       | 14194 | 84            |
| Age | 5–7                      | 39                                       | 9408  | 56            |
| Age | 8–12                     | 86                                       | 5870  | 52            |
| Age | 13 or more               | 170                                      | 2734  | 54            |

**Note:** The predicted *y* values from CART M2, a regression tree grown by CART allowing for three levels.

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas, N=477(training set, N=333).

We can see how price falls with age. Also, we can see that the different bins have different numbers of observations: in the youngest age bin there are 38 observations, and there are 170 observations in the oldest age bin. Figures 15.2a and 15.2b show the corresponding tree visualization and step function visualization.

![](_page_6_Diagram_3.jpeg)

![](_page_6_Figure_4.jpeg)

**Figure 15.2** Two visualizations of CART M2, a three-level regression tree: price and age of used cars

**Note:** The predicted *y* values from a regression tree grown by CART, allowing for three levels.

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas, N=477(training set, N=333).

We can let the algorithm go on with a decision rule to stop. In the previous model with four terminal nodes, we used a stopping rule defining the level to be three. Now, instead of setting the stopping rule in terms of the number of splits, we set it in terms of the minimum improvement on the fit, requiring a minimum *cp* = 0*.*001. Figures 15.3a and 15.3b show this CART M3 model: the tree and step function visualizations.

We can compare the predictive performance of this tree with two alternative prediction models. The simple model OLS M1 is a linear regression estimated by OLS with a single predictor: age (Figure 15.4a). The scatterplot with the lowess regression in Figure 15.4b shows that the pattern is clearly nonlinear. The CART can capture nonlinear patterns but produces a non-smooth step-function. The simple linear regression cannot capture nonlinear patterns but fits a smooth line.

Table 15.2 compares the performance of these models. Recall that the models were estimated in a training set. We evaluated their fit by the RMSE of their predictions using the single test set we set aside. In particular, we compare the three regression trees we have grown and the linear regression we estimated. We do not include the lowess results here. The reason is that the lowess is practically useless for prediction purposes, because it doesn't allow to include more predictor variables. Instead, we used it as an illustration benchmark for capturing the nonlinearity in terms of a single predictor variable (age here).

![](_page_7_Figure_2.jpeg)

![](_page_7_Diagram_3.jpeg)

**Figure 15.3** Two visualizations of CART M3: a regression tree grown with a stopping rule: price and age of used cars

**Note:** A regression tree grown by CART, with stopping rule of *cp* = 0*.*001.

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas, N=477 (training set, N=333).

The results show that, as we add additional splits, the test set RMSE falls with each level of added splits. Already with four terminal nodes, the regression tree does better than a simple regression that is linear in age. The most complex regression tree we have here, the one that is grown with a stopping rule of *cp* = 0*.*001, improves further on that, but only by very little.

**Table 15.2** Predicting price with age: a comparison of CART and OLS models

| Model |    | Description |          |       | RMSE    |
|-------|----|-------------|----------|-------|---------|
| CART  | M1 | 2           | term.    | nodes | 2781.06 |
| CART  | M2 | 4           | term.    | nodes | 2074.46 |
| CART  | M3 | 5           | term.    | nodes | 1969.52 |
| OLS   | M1 | 1           | variable | only  | 2357.01 |

**Note:** Age is the only predictor. RMSE from single 30% test set.

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas, N=477 (training set, N=333; test set, N=144).

![](_page_8_Figure_2.jpeg)

**Figure 15.4** Linear and non-parametric lowess regressions

**Note:** Price regressed on age.

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas, N=477 (training set, N=333).

# **15.4 Regression Tree with Multiple Predictor Variables**

Having discussed the simplest case with a single predictor variable *x*, we can move on to include more *x* variables. The idea of building a regression tree is the same as before: finding the best split at each and every step. The new thing is that, here, the algorithm compares splits according to many variables, in addition to comparing splits along different values of the same variable. At each node, the algorithm finds the best potential split for each *x* variable, which includes finding the best cutoff value for each non-binary *x*, and then selects the *x* variable that produces the best split. This procedure is repeated for each and every node.

Consider, for example, predicting the spending of customers of the loyalty program of a clothing store based on their age and gender. Age is a quantitative variable, and, for simplicity of the analysis, assume that gender is binary. Suppose that, in its first step, the algorithm finds that the largest improvement in RMSE of the prediction (compared to prediction without any *x*, which is using average spending for all observations) is splitting at age 30. That is, from among all possible values, age 30 is the cutoff that results in the best prediction using age. Also suppose that the improvement of the prediction by using this age cutoff is larger than using gender as a predictor in the first step. Thus, the first split results in two bins, one with people below 30 years of age, and one with people above 30 years of age. Then, moving forward, the algorithm looks for the split that gives the best prediction separately in the two bins. Suppose that, among the below-30 customers, the best split is differentiating customers below 25 and above 25. And, suppose that, among customers above 30, the best split is differentiating men and women. Although it's very unlikely to happen in real life, suppose that the algorithm stops after these splits.

The tree we have grown here has three levels: initial sample, first split, second and final split. The tree has four final terminal nodes: customers younger than 25, customers between 25 and 30 years of age, female customers older than 30, and male customers older than 30.

### **15.5 Pruning a Regression Tree**

As it turns out, the stopping rule we introduced earlier tends not to produce the best prediction. With a very strict rule (e.g., requiring a big improvement in the fit with a large *cp* value), we tend to underfit the data: we could get better predictions with more variables, more interactions, or more refined step function approximations to the quantitative variables. With a more lenient stopping rule (a smaller *cp* value), we tend to overfit the data. Even worse, it's not simply that we can't know what the best stopping rule is – that we could remedy with the help of a search algorithm to find which *cp* value would give the best fit in the test sets by cross-validation, similarly to the way we find the best value of the tuning parameter for a LASSO (Chapter 14, Section 14.8). The real problem is that even with the best such value, our prediction is usually not the best.

A better solution is called **pruning** the tree. The name of this process is another example for a word taken from gardening. When we grow a plant, pruning is the process of cutting back branches. The purpose of pruning is to make the plant more robust and healthy in the long run. That is the idea here, too: grow a large regression tree first, with a stopping rule that lets it grow big, and prune it afterwards by deleting some of the splits, with the goal of arriving at a better prediction. We will use one type of pruning, called **cost complexity pruning**.

A CART with pruning is a complicated procedure. First we grow a large tree by applying a lenient stopping rule (such as a very small complexity parameter). Then, starting from that large tree, we start deleting splits at the end of the tree, one by one. As we do not know which final split is the least useful, we try deleting one split at a time at the last level, and re-evaluate the model fit in the test sample (or test samples for k-fold cross-validation). We try this with all such splits, and, in this way, we eventually compare many trees that are smaller by just one node. The result is a tree that is one node smaller, and this tree has a new set of terminal nodes (because one terminal node disappeared from the previous tree, and its observations are assigned to a different node, according to the previous level). Then we carry on, and delete one more split at the new terminal level using the same approach, and so on. We use cross-validation to evaluate the fit after each deletion. The process goes on until the fit is improved, and it stops when we can't improve the fit by deleting any of the nodes.

Pruning turns out to produce a better fit than simply stopping before growing a large tree. However, it can still lead to overfitting the data – something that we can remedy using the more complicated methods we'll cover in the next chapter.

# **15.6 A Regression Tree is a Non-parametric Regression**

A regression tree is a non-parametric regression. It is a regression, because it calculates average *y* as a function of the *x* variables. Recall that a regression is a model of average *y* as a function of *x*: *y <sup>E</sup>* = *f*(*x*) (Chapter 7).

The regression tree is non-parametric because there are no intercept or slope coefficients or other parameters that would characterize how average *y* depends on the values of the *x* variables. Or, in other words, there is no formula that would link average *y* to the *x* variables. Instead, the result is the set of the bins that make up the terminal nodes, the values of the *x* variables that define those bins, and the corresponding ˆ*y* values. For example, with a single quantitative *x* variable, the regression tree approximates the *y <sup>E</sup>* = *f*(*x*) function by a step function, whatever the true form of that *f* function is.

Consider our previous example, predicting how much customers of the loyalty program of a clothing store spend, based on their age and gender. Recall that the result of our small tree is four terminal nodes (bins): customers younger than 25 years of age, customers between 25 and 30 years of age, female customers older than 30, and male customers older than 30. This can be viewed as a nonparametric function of age, interacted with gender. From the quantitative age variable we created three categories, we assigned average *y* to all observations within the same category, and we have gender interacted for one age bin.

Importantly, gender and age are not fully interacted in this example. We could specify a linear regression that would give the exact same ˆ*y* values. This regression would have three binary variables for the age categories instead of the quantitative age variable, and it would interact the oldest age category with gender. But we wouldn't specify such a regression if we started model building ourselves. Instead, following the advice we gave in Chapter 10, Section 10.10, we would interact all age categories with gender. Yet the CART algorithm doesn't do that here: gender is interacted with only one of the age categories. This is of course a very artificial example, with a very small tree. But the fact that not all interactions are included is a feature of almost all regression trees. In fact, it's a very important feature of them: regression trees tend to include only a few of the many possible interactions – the ones that are the most important for predicting *y*.

Viewing the regression tree as a non-parametric regression helps appreciate the power of the CART algorithm in selecting *x* variables, functional forms, and interactions. With many *x* variables, we could not possibly specify all possible ways to model nonlinearity, and we couldn't possibly include all interactions, and thus we couldn't rely on model selection or LASSO to find the ones that matter. Instead, the CART algorithm builds such a model for us, making use of a simple approximation to any functional form and considering the most important interactions.

#### **Review Box 15.2 Regression tree with multiple** *x* **variables, pruning, and regression trees as non-parametric regressions**

- *•* A regression tree with multiple *<sup>x</sup>* variables considers all splits across all *<sup>x</sup>* variables and chooses the split that improves the fit the most.
- *•* The regression tree is a non-parametric regression, one which approximates any functional form with a step function and includes interactions.
- *•* A regression tree grown with CART includes only the most important interactions and the most important steps of a step function.
- *•* Pruning means first growing a large regression tree with a lenient stopping rule, and then erasing final splits one by one to improve fit in the test set (or cross-validated test sets).
- *•* Pruning tends to produce a better fit in the test sets than a strict stopping rule, but even pruning tends to leave regression trees overfitting the original data.

### **15.A2 CASE STUDY – Predicting Used Car Value with a Regression Tree**

#### *Multiple x variables and pruning*

We now further develop the used car price prediction exercise. Besides age, we consider all other available predictor variables. We show two regression trees that we have built using two different stopping rules. With a new CART M4 model, we grew a smaller tree based on setting the complexity parameter as stopping rule, with *cp* = 0*.*01. That is, we stopped the regression tree when the subsequent split would have improved the R-squared in the test sample by less than 0.01.

Then, we grew a larger tree with a combined stopping rule. For CART M5, the minimum improvement in complexity parameter was set to be *cp* = 0*.*002 and the minimum number of observations at a node was set at 20. The smaller tree has 4 levels and 7 terminal nodes; the larger tree has 7 levels and 17 terminal nodes. Figure 15.5a shows the smaller tree; Figure 15.5b shows the larger tree. Despite the fact that we have many potential predictor variables in the data, the smaller regression tree uses age and odometer reading only. In the larger tree of Figure 15.5b, the binary variables, dealer, car type, and excellent condition become predictors by which a split happens. Thus, the larger regression tree captures many interactions between age, odometer, and the dealer binary variable.

| Table | 15.3 CART M4 cp | output as model is being N split | fitted Rel error |
|-------|-----------------|----------------------------------|------------------|
| 1     | 0.62976         | 0                                | 1.0000           |
| 2     | 0.09376         | 1                                | 0.3702           |
| 3     | 0.07500         | 2                                | 0.2764           |
| 4     | 0.01660         | 3                                | 0.2014           |
| 5     | 0.01507         | 4                                | 0.1848           |
| 6     | 0.01478         | 5                                | 0.1697           |
| 7     | 0.01000         | 6                                | 0.1549           |

**Note:** Relative error. Regression tree grown with CART M4, using multiple predictors and a stopping rule of *cp*=0.01.

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas, N=477

![](_page_11_Diagram_7.jpeg)

**Figure 15.5** Regression trees grown with many predictors

**Note:** Regression trees grown with CART. Predictors: age, odometer reading, condition, type, city, dealer, cylinders. **Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas, N=477 (training set, N=333).

![](_page_12_Diagram_0.jpeg)

![](_page_12_Figure_1.jpeg)

(a) CART M6, *cp* 0.0001 before pruning

**Figure15.6a**RegressiontreesgrownbyCARTbeforepruning(CARTM6)

**Note:**Graphsdrawnthetrainingdata.Predictors:age,odometerreading,condition,type,city,dealer,cylinders.**Source:**used-carsdataset.UsedToyotaCamrycars,ChicagoandAngelesareas,N=477(trainingset,N=333).

![](_page_13_Diagram_2.jpeg)

**Figure 15.6b** Regression trees grown by CART after pruning (CART M7)

**Note:** Graphs are drawn on the training data. Predictors: age, odometer reading, condition, type, city, dealer, cylinders.

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas, N=477 (training set, N=333).

Table 15.3 shows details of the smaller tree of CART M4 (Figure 15.5a). It shows how the relative error (<sup>1</sup> *− <sup>R</sup>* 2 ) is reduced as we add splits. We can see how every new split yields an improvement, but that improvement gets smaller and smaller. The first split (by age) already yields a very large increase in explanatory power, as the relative error falls to 0.37. As the process continues, it picks the best way to improve the fit, and thus picks the next largest improvement. This goes on until no improvement could be made that would increase the fit by at least 0.01. In the end, the relative error is 0.155, which corresponds to R² = 0.845.

Finally, we illustrate how we can use pruning to arrive at an even better prediction. We start by growing a large tree (Figure 15.6a) with the complexity parameter set at 0.0001 (CART M6). Then we can apply pruning to yield a second tree (Figure 15.6b, CART M7). We will examine the test set fit of the pruned regression tree and compare it to other models in the concluding section of our case study.

# **15.7 Variable Importance**

The result of a regression tree is the set of terminal nodes with the corresponding *x* values and average *y* values. We can also visualize how we got there by drawing the tree itself. Regression trees are nonparametric regressions. Thus, they do not have coefficient estimates that would tell us how each *x* variable, or each interaction of *x* variables, is related to *y*. That is not a problem for the prediction itself, because the result of a regression tree completely describes what ˆ*y* should be for each and every *<sup>x</sup>* value in the data. Moreover, we don't need to know more about the *<sup>y</sup>−<sup>x</sup>* relationship to use

cross-validation so we can find the best regression tree to predict *y*. That prediction would be the best one in the population, or general pattern, our original data represents. However, what we do care about is prediction in the live data, not our original data or the population, or general pattern, our original data represents. As we have emphasized many times (first in Chapter 13, Section 13.11), that additional step requires high external validity: that the patterns of association between *y* and *x* are similar in the two. In order to assess whether, and to what extent, that's true, we need to know about the patterns of associations that drive our prediction in the first place.

Thus, after all, we do need to understand which *x* variables are the most important for our prediction, and how those *x* variables affect ˆ*y*. With a few *x* variables and a single regression tree, we assess that by examining the tree itself. However, with many *x* variables, that approach is challenging.

The most widely used measure data analysts use to assess the important of each *x* variable in the regression tree is called **variable importance**. It measures how much the fit of the prediction is improved when a particular *x* variable is used for splitting, summed across all splits in which that variable occurs. Variable importance is expressed as the share of fit improvement (MSE reduction) due to the particular *x* variable relative to the overall improvement of fit achieved by the regression tree (as opposed to a prediction that doesn't use any *x* variables). The graph expresses variable importance in relative terms – as percent of total reduction in MSE.

Variable importance is a post-prediction diagnostic tool (see Chapter 14, Section 14.9). Therefore, it should be performed on the holdout set.

High variable importance means that the given variable plays an important role in prediction; low variable importance means it doesn't play an important role. The graphical representation of the variable importance of all *x* variables is called the variable importance plot. Most CART packages compute variable importance for all *x* variables and show the variable importance plot among their outputs.

#### **Review Box 15.3 Variable importance**

- *•* For a regression tree, variable importance summarizes the relative contribution of a predictor variable *x* to the prediction.
- *•* Variable importance shows the reduction in the test set MSE (or the average cross-validated test set MSE) when a particular *x* variable is used for splitting.
- *•* Variable importance sums across all splits in which that variable occurs, relative to the overall improvement of fit achieved by the regression tree.
- *•* The variable importance plot is a visualization of the importance of the predictor variables used in the regression tree.

# **15.8 Pros and Cons of Using a Regression Tree for Prediction**

The promise of regression trees and the CART algorithm is that they can find the best prediction of *y* using only the most important *x* variables, their most important interactions, and the most important aspects of potential nonlinear associations. The algorithm builds the regression tree by successively adding the next most important split at each node. For this reason, CART is also called a top-down algorithm because it begins at the top of the tree, although this name is based on the upside-down tree visualization and can be misleading. In any case, this approach has the important advantage that it considers all variables and all of their potential interactions. This is in contrast with the approach of LASSO, which starts with a model with a candidate set of many *x* variables and interactions and selects

the most important ones from them. LASSO doesn't consider all variables and potential interactions, only those that are in the candidate set. However, the CART approach has its issues, too.

The algorithm itself is sometimes characterized as a **greedy algorithm**. To understand what this means, let's first recall what the algorithm does. At each and every step, it looks at the consequences of the upcoming split: which variable and what cutoff value to use for that split. It does not consider how that upcoming split will affect the possibilities for all subsequent splits. In that sense, this algorithm is myopic. That may or may not matter. It may matter for strategic splits that would generate advantageous split options in the future, even if the splitting itself would not improve fit that much. The greedy algorithm does not make such strategic splits and can thus result in a less good prediction in the end. A less myopic algorithm would also consider strategic splits, by evaluating how a specific split would affect the set of possible subsequent splits and how doing so would affect the fit of the final prediction.

CART applies a greedy algorithm because a less myopic algorithm would be a lot more complex, and it would take a lot of time to run. In fact, an optimal non-myopic algorithm would amount to considering all possible combinations of the *x* variables with all possible cutoff values and all possible interactions. However, as we explained earlier in Chapter 14, it's impossible to consider all such models – this is another example of np-hard problems.

Thus, the CART algorithm offers a solution to the problem by another imperfect method. The question then is which of the various imperfect methods produce a better prediction: a linear regression with hand-picked variables, a linear regression that is the result of regularization such as LASSO, or a regression tree. In the spirit of machine learning, that question should be answered by comparing the predictive performance of each approach instead of some theoretical consideration. And we can do that, at least with respect to the population, or general pattern, represented by the data. It turns out that a regression tree can, but not always does, outperform those alternative approaches.

The reason why a regression tree can do better is because the CART algorithm performs **automatic pattern detection**. We do not need to decide which variables to include or on a functional form. For this reason, we cannot make mistakes by omitting something that would be important. As a bonus, the CART algorithm saves human work: the model building is completely automated.

But the specific features of the CART algorithm have several disadvantages, too.

We have already covered the first disadvantage: deciding on where to stop the algorithm is not easy. We have argued that growing a large tree and then pruning it tends to give better predictions than tinkering with the stopping rule. It turns out, however, that even pruning can leave us with a model that overfits the original data.

The second disadvantage is that the algorithm is rather sensitive to extreme values and, thus, errors in the data. The presence or absence of an extreme value in *y* or one of the *x* variables can determine which *x* variable is used for a particular split, and with what cutoff value it is used. But that has farreaching consequences for the tree, because it affects all subsequent splits. Thus, small changes in the data, such as including or excluding an observation with an extreme value, can lead to very different regression trees and thus very different predictions.

The third disadvantage is the black box nature of the regression tree. As we argued earlier, we need to know the most important aspects of the patterns of association between *y* and *x*, because we need to use that knowledge to assess the external validity of our prediction. Variable importance, a measure we introduced above, can rank the *x* variables by how important they are in predicting *y*. But that measure doesn't tell us how exactly an important *x* variable is associated with *y*, in what functional form, or through what interactions.

To appreciate the advantages and disadvantages of regression trees grown with a CART algorithm, let's compare its main features with the corresponding features of the linear regression estimated by OLS. Table 15.4 summarizes these features.

| Table 15.4 OLS linear regression versus CART regression    | tree:        | a   | comparison                      |
|------------------------------------------------------------|--------------|-----|---------------------------------|
| Feature Linear regression                                  | (OLS)        |     | Regression tree (CART)          |
| Solution method Formula                                    |              |     | Algorithm without a formula     |
| Solution goal Minimize loss (MSE)                          |              |     | Minimize loss (MSE)             |
| Solution optimality Finds best possible                    | linear       |     |                                 |
| regression, but only                                       | given        | the |                                 |
| included x variables                                       |              |     |                                 |
|                                                            |              |     | Greedy algorithm; does not      |
|                                                            |              |     | find best possible tree         |
| Variable selection Pre-defined list of x                   | variables    |     | No pre-defined list             |
| Main results Set of coefficient                            | estimates;   |     |                                 |
| prediction by plugging                                     | into         |     |                                 |
|                                                            |              |     | Set of terminal nodes;          |
|                                                            |              |     | prediction by specifying values |
|                                                            |              |     | of x variables                  |
| Predicted y value and x values Different ˆ y for different | x            |     |                                 |
|                                                            |              |     | May have same ˆ y for different |
|                                                            |              |     | x values if in the same bin     |
| Linear relationship between x                              |              |     |                                 |
| and average y                                              |              |     |                                 |
| Captures a linear                                          | relationship |     | Approximates linearity by step  |
| Nonlinear relationship between                             |              |     |                                 |
| x and average y                                            |              |     |                                 |
| Need to pre-specify                                        | functional   |     |                                 |
| form to approximate                                        |              |     |                                 |
|                                                            |              |     | Approximates nonlinearity by    |
|                                                            |              |     | step function                   |

# **15.A3 CASE STUDY – Predicting Used Car Value with a Regression Tree**

#### *Regression tree (CART) summary and discussion*

In this case study, we built several regression tree models with CART. As our last model, we grew a large tree using several predictors and then pruned it to a smaller one to avoid overfitting.

In Figure 15.7, we can look at variable importance for a regression tree on the holdout set. Note that the role of the holdout set is played by the single test set of 144 observations in this oversimplified case study. Here we see that odometer and age are about equally important predictors while other variables help substantially less.

Finally, we evaluate the predictive performance of all regression tree models by the test set RMSE. Recall that, for simplicity, we have a single training–test split in the case study. Table 15.5 shows the results. For comparison purposes we estimated two more linear regressions, too. OLS M2 linearly includes all seven variables we used for the CART, which also means that both age and odometer reading are included linearly. OLS M3 then adds quadratic terms for age and odometer reading.

![](_page_17_Figure_2.jpeg)

**Figure 15.7** Variable importance plot of a regression tree

**Note:** Regression tree grown with CART Model 4 with *cp* set at 0.01.

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas, N=477 (holdout set, N=144).

**Table 15.5** A comparison of prediction models: regression trees and linear regressions

|      | Model | Number of variables |    | Model      | details |      | RMSE |
|------|-------|---------------------|----|------------|---------|------|------|
| CART | M1    | 1                   |    | 2          | levels  | 2781 | 06   |
| CART | M2    | 1                   |    | 3          | levels  | 2074 | 46   |
| CART | M3    | 1                   |    | 4          | levels  | 1969 | 52   |
| CART | M4    | 7                   |    | cp         | = 0.01  | 1892 | 96   |
| CART | M5    | 7                   |    | cp =       | 0.002   | 1892 | 35   |
| CART | M6    | 7                   | cp | =          | 0.0001  | 2072 | 60   |
| CART | M7    | 7                   |    |            | pruned  | 1818 | 09   |
| OLS  | M1    | 1                   |    |            | linear  | 2357 | 01   |
| OLS  | M2    | 7                   |    |            | linear  | 1905 | 85   |
| OLS  | M3    | 7                   | w/ | polynomial | terms   | 1636 | 50   |

**Note:** *cp* is complexity parameter; all RMSE on the 30% test sample.

**Source:** used-cars dataset. Used Toyota Camry cars, Chicago and Los Angeles areas; N=477 (test set, N = 144).

When comparing the regression trees, we can see how the test set RMSE falls as we build more and more complicated trees. However, at some point we overfit, and the test set RMSE rises. This is where pruning helps – the last model RMSE is the lowest. At the same time, the linear regression model that includes quadratic terms for age and odometer reading outperforms the best regression tree.

This concludes our case study. We saw how the regression tree fits a step function to approximate the *<sup>y</sup>−<sup>x</sup>* pattern of association with a quantitative *<sup>x</sup>* variable. Perhaps surprisingly, even a relatively simple model, with a few steps of the step function, can give a reasonably good prediction. When we considered more predictor variables, we saw more complex trees, with better fit in the test set. The best regression tree was the one that we grew large and applied pruning to it.

The comparison with linear regression nevertheless highlights the often unremarkable performance of a single regression tree in prediction. It is the key reason we need something better for actual work. In Chapter 16, we will introduce a more complicated method that builds on, but improves upon, the single regression tree. The result will be a method that is robust and tends to work very well, especially with large datasets.

### **15.9 Main Takeaways**

A regression tree is a method for predicting *y* based on *x* variables using an automated algorithm that approximates any functional form and any interaction between the *x* variables.

- *•* A regression tree splits the sample into many bins according to values of the *<sup>x</sup>* variables and predicts *y* as the average within those bins.
- *•* Regression trees can be thought of as non-parametric regressions.
- *•* A regression tree is prone to overfitting the data even after pruning. For this reason, it is rarely used for prediction in itself.

### **PRACTICE QUESTIONS**

- **1.** The regression tree produces bins from the original sample. How does it predict *y* using those bins?
- **2.** What are the terminal nodes of a regression tree?
- **3.** We say that the regression tree can be thought of as a non-parametric regression. Why?
- **4.** What's a step function?
- **5.** The regression tree with a quantitative *y* and a single quantitative *x* approximates *y <sup>E</sup>* = *f*(*x*), whatever the form of *f* is, by a step function. How?
- **6.** Without a stopping rule or pruning but many *x* variables, a regression tree would likely overfit the data. Why?
- **7.** The CART algorithm is greedy. What does this mean, and why is it an important feature of the algorithm?
- **8.** Give an example for a stopping rule when growing a regression tree.
- **9.** What does "pruning a regression tree" mean, and why would we want to do it?
- **10.** You want to predict the percentage of votes for a political candidate (*y*) using polling data from two weeks before the election with the percentage of respondents supporting the candidate (*x*). Observations in your data are elections; you have the results of many elections (*y*), and for each election, you have the polling data from two weeks before (*x*). You grow a regression tree for prediction. What would be the first step of the CART algorithm when growing that tree?

- **11.** In the same example of predicting the percentage of votes using polling data, you observe not only the support in the polls but also whether the candidate was an incumbent. Explain how a regression tree can capture the interaction between those variables to predict *y*.
- **12.** You want to predict the GPA (grade point average, *y*) of university students using data on which program they are enrolled in and in which year of that program, what country they come from, and whether they participated in various activities at their university such as sports, clubs. Explain what kinds of *x* variables these are, and how a regression tree would use these variables to predict *y*. Give a hypothetical example for the first two levels of a regression tree using these variables.
- **13.** In the same example of predicting GPA (*y*) using many variables on program, year, and activities, explain how a regression tree would capture interactions. Give an example.
- **14.** You want to predict the number of medals in the next summer Olympic games. You have data on all countries that participated in the past five games, with the number of their medals, their population, GDP per capita, and whether they were the hosts of the games. Explain how a regression tree would capture potential interactions between the three predictor variables, and give a hypothetical example.
- **15.** Using the same prediction exercise (Olympic medals), give an example of how a fully grown regression tree without pruning could overfit the data.

# **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Consider the used-cars dataset. Build a linear regression model that would do better than the ones in the case study by way of feature engineering. Use a single training set (of, say, 70%) and a single test set (the remaining 30%). Compare its fit to the CART results and discuss your finding. [\*]
- **2.** Consider again the used-cars dataset, a single training set and a test set, and build a linear regression model with the help of LASSO. Compare its fit to the CART results and discuss your finding. [\*\*]
- **3.** All predictions in this chapter were produced with a single train–test cut. Reproduce all results with k-fold cross-validation. Choose *k* and explain your pick. Compare model performance metrics to what we have in the text and discuss your findings. [\*\*]
- **4.** Use the hotels-vienna dataset to predict hotel price with hotel characteristics employing a regression tree with pruning. Use k-fold cross-validation. Describe each step of your analysis, and describe the tree you obtain. Find the five best deals in the entire original data and compare them to the list from Chapter 10. [\*\*]
- **5.** Consider the cps-earnings dataset we used in Chapter 10 and focus on employees of age 40–60 with a graduate degree and 20 or more work hours per week. Take a single test set of 30% of the observations. Build a CART regression tree predictive model for the log earnings per hour. Compare the model performance of this model on the test set to the OLS models (2) and
  - (4) in Table 10.5 of Chapter 10. Repeat the same exercise with the plain earnings per hour. Discuss your findings. [\*\*]

# **REFERENCES AND FURTHER READING**

For more on decision trees, see Chapter 8 of James et al. (2014) and Chapter 8 in Kuhn & Johnson (2019).

Athey & Imbens (2016) developed an alternative to the CART algorithm that is less sensitive to extreme values.