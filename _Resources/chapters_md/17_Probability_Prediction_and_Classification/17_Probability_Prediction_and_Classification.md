# **17 Probability Prediction and Classification**

**How to predict the probability of a binary variable (***y* **= 1 versus** *y* **= 0), and how to carry out a classification**

### **Motivation**

Predicting whether people will repay their loans or default on them is important to a bank that sells such loans. Should the bank predict the default probability for applicants? Or, rather, should it classify applicants into prospective defaulters and prospective repayers? And how are the two kinds of predictions related? In particular, can the bank use probability predictions to classify applicants into defaulters and repayers, in a way that takes into account the bank's costs when a default happens and its costs when it forgoes a good applicant?

Many companies have relationships with other companies, as suppliers or clients. Whether those other companies stay in business in the future is an important question for them. You have rich data on many companies across the years that allows you to see which companies stayed in business and which companies exited, and relate that to various features of the companies. How should you use that data to predict the probability of exit for each company? How should you predict which companies will exit and which will stay in business in the future?

In the previous chapters we discussed the logic of predictive analytics and its most important steps, and we introduced specific methods to predict a quantitative *y* variable. But sometimes our *y* variable is not quantitative. The most important case is when *y* is binary: *y* = 1 or *y* = 0. How can we predict such a variable?

This chapter introduces the framework and methods of probability prediction and classification analysis for binary *y* variables. Probability prediction means predicting the probability that *y* = 1, with the help of the predictor variables. Classification means predicting the binary *y* variable itself, with the help of the predictor variables: putting each observation in one of the *y* categories, also called classes. We build on what we know about probability models and the basics of probability prediction from Chapter 11. In this chapter, we put that into the framework of predictive analytics to arrive at the best probability model for prediction purposes and to evaluate its performance. We then discuss how we can turn probability predictions into classification with the help of a classification threshold and how we should use a loss function to find the optimal threshold. We discuss how to evaluate a classification making use of a confusion table and expected loss. We introduce the ROC curve, which illustrates the trade-off of selecting different classification threshold values. We discuss how we can use random forest based on classification trees. Finally, we note the potential issues with the probability prediction and classification of rare events.

We use the case study **Predicting firm exit: probability and classification** in this chapter. The goal is to predict corporate exit: firms going out of business. We use the bisnode-firms dataset, which covers all firms in specific industries in a European country. We use this case study to illustrate all steps of probability prediction and classification.

### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* understand situations that call for probability prediction versus classification;
- *•* carry out probability predictions with the help of logit and random forest models and crossvalidation;
- *•* convert predicted probabilities into classification using a threshold value, create confusion tables, and understand the various measures computed from confusion tables;
- *•* understand what ROC curves show and how the area under the ROC curve can be used in model selection;
- *•* find the optimal classification threshold with the help of a loss function, and find the best model for classification by cross-validation of probability models and optimal classification thresholds.

# **17.1 Predicting a Binary y: Probability Prediction and Classification**

In Chapter 11 we introduced probability models that have a binary *y* variable: *y* = 1 or *y* = 0. A binary *y* variable often denotes whether an event happens or not, or whether an observation belongs to a specific category or not. Probability models aim to uncover the patterns of association between the probability of *y* = 1 and the *x* variables.

In Chapter 4, Section 4.3, we introduced the concept of conditional probability that summarizes such patterns: *Pr*[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*]. In Chapter <sup>11</sup> we discussed the linear probability model, which is nothing other than linear regression with a binary *y*, and we introduced two nonlinear alternatives, the logit and the probit. We have seen that the linear probability model is usually fine when we are interested in the average patterns of association between the probability of *y* = 1 and the *x* variables. However, the logit and the probit tend to be better when our goal is prediction. The kinds of prediction we discussed in Chapter 11 are **probability predictions**: their aim is predicting the probability that *y* = 1, conditional on the *x* variables.

As an example, consider a bank that sells unsecured loans to people and wants to know how likely an applicant is to repay their loan (*y* = 1) instead of defaulting (*y* = 0). This is a probability to predict. Observing many features of the applicants may help, such as their age, income, occupation, and credit history (these are the *x* variables). With data on past customers, some of whom defaulted on their loans and some who repaid their loans, we can build a model that predicts the probability of default.

For many decisions, predicting the conditional probability is the important thing. One example is planning for losses because of defaults on personal loans. To that end the bank needs to have a good idea about the proportion of its customers who will repay versus default in the future. Having a good prediction *Pr*[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*] from the past can help the bank know what repayment proportion to expect in the future, by applying that prediction to its current customers (whose *x* variables it observes).

For other decisions, however, the probability is not really what we care about. Rather, we want each observation to be classified into one of the possible *y* values or **classes**. That's **classification**: predicting whether *y* = 1 or *y* = 0.

When the bank wants to decide to which applicants to extend a loan and to which applicants to deny a loan, it needs to classify applicants into prospective repayers (ˆ*y* = 1) and prospective defaulters (ˆ*y* = 0). It may use data from the past to see which kinds of customers are likely repayers and which are likely defaulters, based on their *x* features, and it would give loans only to applicants that it classifies to be prospective repayers not defaulters.

We can think of classification as an extra step after predicting probabilities. Observations with a high predicted probability are to be classified as ˆ*y* = 1; observations with a low predicted probability are to be classified as ˆ*y* = 0. One topic of this chapter will be how to make that extra step, which is really the question of what threshold value to use. A related question that we'll discuss is how to evaluate the results of such a classification.

### **Review Box 17.1 Probability prediction and classification**

With a binary *y* variable, we can make two kinds of predictions:

- *•* Probability prediction: predicting the probability of *<sup>y</sup>* <sup>=</sup> <sup>1</sup> for each observation, <sup>ˆ</sup>*<sup>y</sup> P* , which is the shorthand notation for *<sup>P</sup>*ˆ[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*].
- *•* Classification: predicting whether <sup>ˆ</sup>*<sup>y</sup>* <sup>=</sup> <sup>0</sup> or <sup>ˆ</sup>*<sup>y</sup>* <sup>=</sup> <sup>1</sup> for each observation.

# **17.A1 CASE STUDY – Predicting Firm Exit: Probability and Classification**

### *Question, data, and feature engineering*

In this case study, our aim is to predict corporate exit: a company going out of business, or, as is sometimes said, exiting.

Some business questions need the predicted probability of exit. When a company is thinking about which supplier to select for a long-term relationship, the probability that each candidate will be around in the future is an important factor to include in its decision. Other business questions also need classification. When a bank wants to decide whether to approve a loan application from a firm, it wants to decide whether that firm is going to be in business by the time it needs to repay its loan. Similarly, when the owner of an office building wants to decide whether to lease space to a company for a fixed term, it would like to know whether the company will still be in business at the end of that term.

In this case study, called **Predicting firm exit: probability and classification**, we use a lot of information on a set of firms in a European country to predict the probability of firm exit and to classify firms into prospective exiting firms and prospective staying in business firms, from the bisnode-firms dataset. The data was collected, maintained, and cleaned by Bisnode, a major European business information company.

Our original dataset covers the entire population of companies between 2005 and 2016 for a few industries in manufacturing (Electronic and optical products, Electrical equipment, Machinery and equipment, Motor vehicles, Other transport equipment, Repair and installation of machinery) and services (Accommodation and Food and beverage service activities). In the data, there are some firms who changed their main classification over time. Large firms are excluded for data protection (above 100 million euros in annual revenues).

The dataset is made up of several data tables, which makes it a little complicated to use. Data tables included are presented in Table 17.1.

| Table 17.1 Data tables for firm-level data |                                          |
|--------------------------------------------|------------------------------------------|
| Data table Unit of observations            | Important variables                      |
| Financial data firm–year                   | revenue, material cost, EBITDA, assets,  |
| Managers person–time interval–firm         | CEO age, gender                          |
| Employment firm–year                       | average wages                            |
| Corporate registry firm                    | city of headquarters, year of firm birth |
| Industry classification firm               | NACE industrial classification           |

**Source:** bisnode-firms dataset.

We combined these tidy data tables into a single workfile. This workfile is an xt panel at the company–year level (rows are identified by company id and year), following each company during their active operation. Many companies entered the dataset during the 2005–2016 period, and many exited. Important variables include sales, assets, manager age, and ownership type. We know when the firm was established and when it exited (the last year it was in business).

In this case study, we focus on a cross-section of companies in 2012, and we'll ask whether they stayed in business in subsequent years.

Let us start with label engineering: defining our *y* variable. In the data, going out of business (exit) is not directly measured. In this case study, we say that a firm went out of business if it was operational in 2012 but not in 2014. The *y* variable is hence a binary variable called exit. It is 1 if the firm exited within 2 years and 0 otherwise.

The second task is sample design: making decisions regarding which firms to keep in the data. That decision determines for what kinds of firms we'll predict exit. We focus on the small and medium enterprise (SME) sector, captured by firms' sales. We only keep firms below 10 million euros of annual sales. We also drop firms that seem to be non-operational in 2012: those with sales below 1000 euros. There are about a thousand firms established in 2012, and we keep them in the data. These decisions make it clear for what kinds of firms our predictions will be valid, but they are arbitrary. You are invited to replicate the analysis for a different set of firms as a data exercise.

As a result of our sample design, we have 19 036 firms in the full cleaned original dataset. These are firms that reported sales between 1 thousand and 10 million euros in 2012. After these sample design steps, we find that 3848, or 20% of firms will have exited within two years.

The third task is feature engineering: selecting our *x* variables, cleaning them, and putting them in appropriate form for the predictive models. The variables can be organized into four groups: size, management, financial variables, and other characteristics.

Part of feature engineering is deciding on functional forms. That turns out to be tricky for the financial variables: there is a range of possibilities for potential extreme values, including error (as people filled in the forms), and genuinely unusual values. There are a dozen variables with potential extreme values, and we decided to do feature engineering driven by a mix of domain knowledge and patterns we see in the data. Our focus was making decisions on functional form, and we created several new variables based on a single existing one.

First, there are variables that should not be negative in a financial account (such as inventories, current liabilities, or subscribed capital). In these cases, we replaced negative values with zero and added a binary variable to flag error. Second, for all our variables, we created ratios: balance sheet variables were expressed as ratios to the size of the balance sheet (total assets), while profit and loss items were scaled by total sales. This helps not only interpretation but also finding extreme values.

| Table        | 17.2 Firm exit | predictor |              | variables    |            |              |            |              |             |               |              |                       |
|--------------|----------------|-----------|--------------|--------------|------------|--------------|------------|--------------|-------------|---------------|--------------|-----------------------|
| Group        | N vars         |           |              |              |            |              |            |              | Description |               |              |                       |
| Firm         | 5              | Age       | of           | firm,        | squared    | age,         | a          | dummy        | if          | newly         | established, | industry              |
|              |                |           | categories,  |              | location   | regions      |            | for its      |             | headquarters, | and          | dummy if located in   |
|              |                | a         | big city.    |              |            |              |            |              |             |               |              |                       |
| Financial    | 1 16           |           | Winsorized   |              | financial  |              | variables: | sales,       | fixed,      | liquid,       | current,     | intangible            |
|              |                |           | assets,      | current      |            | liabilities, |            | inventories, | equity      | shares,       |              | subscribed capital,   |
|              |                | sales     |              | revenues,    | income     |              | before     | tax,         | extra       | income,       | material,    | personal and          |
|              |                | extra     |              | expenditure, |            | extra        | profit.    |              |             |               |              |                       |
| Financial    | 2 0            | Flags     |              | (extreme,    | low,       | high,        | zero       | –            | when        | applicable)   | and          | polynomials:          |
|              |                |           | quadratic    | terms        | are        | created      |            | for profit   | and         | loss,         | extra profit | and loss,             |
|              |                |           | income       | before       | tax,       | and          | share      | equity.      |             |               |              |                       |
| Growth       | 1              | Sales     |              | growth       | is         | captured     | by a       |              | winsorized  | growth        | variable,    | its quadratic         |
|              |                | term      | and          | flags        | for        | extreme      |            | low and      | high        | values.       |              |                       |
| HR           | 5              | For       | the          | CEO:         | female     | dummy,       |            | winsorized   |             | age and       | flags,       | flag for missing      |
|              |                |           | information; |              | foreign    |              | management |              | dummy;      | labor         | cost,        | and flag for          |
|              |                |           | missing      | labor        | cost       | information. |            |              |             |               |              |                       |
| Data         | Quality 3      |           | Variables    |              | related to | the          | data       | quality      | of the      | financial     |              | information, flag for |
|              |                | a         | problem,     |              | and the    | length       | of         | the          | year that   | the           | balance      | sheet covers.         |
| Interactions | 0              |           | Interactions |              | with       | sales        | growth,    | firm         | size,       | and           | industry.    |                       |

**Note:** N vars means the number of original variables. Flags denoting specific values and polynomial terms are not original variables.

**Source:** bisnode-firms dataset. N=19 036.

To capture extreme values (but not obvious errors), we also made use of a method called **winsorization**. This is a process where, for each variable, we identify a threshold value, and replace values outside that threshold with the threshold value itself and add a flag variable. A frequent use of winsorization is an automatic approach, where the lowest and highest 1 percent or 5 percent is replaced and flagged. Instead, we picked thresholds by domain knowledge as well as by looking at non-parametric regressions. For instance, some firms have extremely high or extremely low profits, often a signal of substantive change happening. Thus, profit to sales ratio above 1 or below *−*<sup>1</sup> were winsorized.

Finally, for some variables we also added quadratic terms to capture nonlinearity.

Zero value for financial variables is another potential signal – often it is a sign of very little activity. Hence, we added a binary variable to flag zero values. For instance, having no fixed assets is a different piece of information from having fixed assets with a low value, and exactly zero profit could be a signal, too. Thus, we have a set of flags for zeros for each financial variable.

As a result, we have several groups of predictor variables as shown in Table 17.2.

# **17.2 The Practice of Predicting Probabilities**

As a starting point, let's discuss how to carry out probability predictions. When our aim is to predict probabilities, this is the process to follow. When our goal is classification, this can be our first step before turning probabilities into 1 or 0 values.

It turns out that we know all the ingredients to carry out probability predictions. We have discussed the models to use and the measures of fit in Chapter 11. We have discussed the process of carrying out predictions in Chapters 13 and 14. All we need to do is to put those together.

In Chapter 11 we introduced the *y <sup>P</sup>* <sup>=</sup> *<sup>P</sup>*[*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*|<sup>x</sup>*] notation for conditional probabilities. We also introduced the **logit** as a good probability model for prediction. In addition, we argued that another model, the probit, tends to give very similar predictions to the logit. For historical reasons, and because estimating the logit tends to take a little less computer time, data analysts making predictions prefer the logit. We'll keep to that tradition. The logit is a nonlinear twist to a linear regression: the linear combination of the *x* variables with their *β* coefficients are fed into a link function called *Λ*:

$$y^P = \Lambda(\beta_0 + \beta_1 x_1 + \beta_2 x_2 + \cdots) \quad (17.1)$$

The predicted probabilities from the logit model are

$$\hat{y}_{logit}^P = \Lambda(\hat{b}_0 + \hat{b}_1x_1 + \hat{b}_2x_2 + \cdots) \quad (17.2)$$

One result of the *Λ* transformation is that the predicted probabilities are always greater than zero and less than one.

To carry out an actual prediction we need to build models, select the best model, make the prediction using that model, and evaluate its performance. When predicting probabilities, the models to consider are logit models. They take the place of the linear regressions that we considered in Chapters 13 and 14. Just like with predictions using linear regression, we can build various logit models after extensive feature engineering and considering functional forms and interactions. That is a lot of work taking a lot of the data analyst's time. Some of that work is unavoidable, including creating binary variables from qualitative ones with multiple categories, and checking missing values and extreme values and deciding what to do about them. But some of the extensive model building time can be saved by deploying an algorithm.

Just as with predictions using linear regression, we can specify a logit model with a large number of variables including flexible functional forms and many interactions, and use LASSO to select the ones that should remain there (and estimate its coefficients). The logit LASSO is a little different from the one used for linear regression, but it exists, and it is available for the statistical software we use.

As usual, we should select a holdout sample of, say, 20 percent of the observations in the original data for diagnostics, and use the rest for model building and model selection. And, as usual, we should use k-fold cross-validation to select our preferred model.

The measure of fit to use in model selection can remain the same: **mean squared error** (MSE) or its square root, the **root mean squared error** (RMSE). Recall from Chapter 11, Section 11.5, that the MSE is called the **Brier score** with respect to probability predictions. But it's the same thing. So for a symmetric convex loss function, the Brier score is a good choice. If we happen to know the shape of the **loss function**, or we want to use another approximation with different features such as asymmetry, we would use that loss function for evaluating the fit in the test samples. The result of cross-validation is picking the model that delivers the smallest average Brier score (MSE), or other loss, averaged over the test samples.

Once we pick the best model, we should estimate it on the entire work set, make a prediction using the holdout sample, and evaluate its performance using the holdout sample. That amounts to comparing the probability predictions to the values of the original *y* variable in the holdout sample. The original *y* variable is either zero or one; the prediction from a logit is always some number between zero and one (but never actually zero or one). What we look for is how close the predicted probabilities are to the actual zero or one values. We covered several tools for this in Chapter 11, one of which is the Brier score (MSE) we discussed earlier.

Another measure is calibration. **Calibration**, as we discussed it in Chapter 11, Section 11.7, is about whether a probability prediction is biased or unbiased. Bias means the difference between the actual proportion of *y* = 1 and the predicted probability of *y* = 1. Calibration looks at the bias for each and every value of the predicted probability. A calibration curve is a visualization of this measure: it plots the proportion of observations with *y* = 1 on the vertical axis for various values of the predicted probabilities on the horizontal axis. The calibration curve of a well-calibrated prediction is the 45 degree line, or at least very close to it. We can use other tools for evaluating probability predictions, too, such as comparing the distribution of predicted probabilities across observations with *y* = 1 versus *y* = 0, using visualizations such as the histogram, the box plot, or the violin plot.

# **17.A2 CASE STUDY – Predicting Firm Exit: Probability and Classification**

### *Probability prediction and model selection*

Next in our case study we carry out a probability prediction by logit, select the best logit model by cross-validation, and evaluate the prediction from that model using the holdout. The work sample has 15 229 observations (3056 exits) and the holdout has 3807 firms (792 exits).

Our first task is to build a predictive model of the probability of a firm's exit from business.

We consider five logit models. The models differ in the way they approximate nonlinearity and the numbers and kinds of variables and interactions they include. We also consider LASSO, with flexible functional forms (many dummies for tail values) and a large set of potential interactions.

First, we only pick variables that could be important based on our domain knowledge. For the logit M1 model, the basic variables are: sales, sales growth, profit and loss, and industry categories (with squared sales and seven industry dummies, the model also includes fixed assets, equity, current liability and its flags, age, foreign management dummy (nine variables and 19 coefficients). For additional models we include financial and firm variable groups followed by growth, HR, and data quality. For the last logit model and the logit LASSO model, we also include interactions. Table 17.3 summarizes our six models.

| Table 17.3  | Probability model specifications: number of variables in models |         |              |
|-------------|-----------------------------------------------------------------|---------|--------------|
|             | Hand-                                                           | Data    |              |
|             | picked Firm Financial 1 Financial 2 Growth HR                   | quality | Interactions |
| Logit M1    | x                                                               |         |              |
| Logit M2    | x x                                                             |         |              |
| Logit M3    | x x x                                                           |         |              |
| Logit M4    | x x x x x                                                       | x       |              |
| Logit M5    | x x x x x                                                       | x       | x            |
| Logit LASSO | x x x x x                                                       | x       | x            |

**Note:** See model variable description in text. Financial 2 includes all the flags.

**Source:** bisnode-firms dataset. N=19 036.

**Table 17.4** Simple logit model coefficients

|               | Variable            | Coefficient | Marginal | difference |
|---------------|---------------------|-------------|----------|------------|
| Age           |                     | -0.035      | − 0      | 005        |
| Current       | liabilities         | 0.171       | 0        | 023        |
| Curr.         | liab. flag error    | 0.318       | 0        | 043        |
| Curr.         | liab. flag high     | 0.135       | 0        | 018        |
| Change        | in log sales        | -0.482      | − 0      | 065        |
| Fixed         | assets              | -0.811      | − 0      | 109        |
| Foreign       | management          | 0.216       | 0        | 029        |
| Electrical    | equipment           | 0.145       | 0        | 018        |
| Machinery     | and equipment       | 0.033       | 0        | 004        |
| Motor         | vehicles            | 0.406       | 0        | 052        |
| Other         | transport equipment | -0.033      | − 0      | 004        |
| Repair        | and installation    | -0.158      | − 0      | 018        |
| Accommodation | services            | 0.129       | 0        | 015        |
| Food          | & beverage services | 0.464       | 0        | 061        |
| Profit        | loss last year      | -0.450      | − 0      | 060        |
| Log sales     |                     | -0.180      | − 0      | 024        |
| Log sales     | sq                  | 0.015       | 0        | 002        |
| Share         | equity              | -0.388      | − 0      | 052        |

**Note:** Logit Model 2 on the full sample. Logit coefficients and corresponding marginal differences. Reference industry category: electronic and optical products.

**Source:** bisnode-firms dataset, 2012. N=19 036.

First, let us have a look at some important patterns, by displaying coefficients and marginal differences (as introduced in Chapter 11, Section 11.4) based on the logit M4 model. In Table 17.4, we can see that some predictors are correlated as expected: older, larger, better capitalized firms and those that have growing sales are less likely to exit, while those with high current liabilities or those operating in the food and beverage services business (e.g., restaurants) are more likely to exit. Interestingly, foreign management (once we have taken into account financial variables) is positively correlated with exit.

Our set of models includes a LASSO for logit. We start with a logit M5 model that includes all our variables and interactions, and ask the LASSO algorithm to select variables (and shrink coefficients) for a better predictive model. The LASSO produces a model that includes most but not all variables, reducing the number of predictors from 154 to 143. In particular, it drops some interactions and some flags on financial variables.

Now let us look at the predictive performance of our models. For our predictive purpose, we take a 20% random sample of the data for holdout: the remaining 80% is our work set. The work set will be divided into training and test sets five times as we are doing 5-fold cross-validation. We evaluate each model by its cross-validated average RMSE. Table 17.5 presents results and also lists the number of variables.

**Table 17.5** Cross-validated RMSE of logit models

|       |       | N Vars | N coeffs | CV RMSE |
|-------|-------|--------|----------|---------|
| Logit | M1    | 4      | 12       | 0.374   |
| Logit | M2    | 9      | 19       | 0.366   |
| Logit | M3    | 22     | 36       | 0.364   |
| Logit | M4    | 30     | 80       | 0.362   |
| Logit | M5    | 30     | 154      | 0.363   |
| Logit | LASSO | 30     | 143      | 0.362   |

**Note:** See model details in text. Models may include additional terms as

polynomials or interactions. 5-fold cross-validated average RMSE.

**Source:** bisnode-firms dataset, 2012. N=19 036 (work set, N=15 229).

The logit M4, logit M5, and the logit LASSO models seem to work comparably well. Based on the cross-validated RMSE (0.362), we will consider the logit M4 model as our benchmark model. It has all the variables including flags but does not have interactions. We evaluate its performance using data from the holdout sample. In particular, we estimate the model coefficients on the entire work set and use those coefficients to predict the probability of exit on the holdout set.

Figure 17.1 shows the calibration curve for these predictions. We grouped predicted probabilities from the logit M4 model into 10 bins, and plotted the average predicted probability for each bin with the proportion of *y* = 1 cases for those observations. The calibration curve shows that the model is quite well calibrated.

![](_page_9_Figure_2.jpeg)

**Figure 17.1** Calibration curve

**Note:** Logit M4 model, estimated on work set, prediction evaluated on holdout set. 20 bins. **Source:** bisnode-firms dataset. N=19 036 (holdout set, N=3807).

# **17.3 Classification and the Confusion Table**

As introduced earlier, classification assigns each observation to one of the two *y* values, also called one of the two classes of *y*. In effect, classification is a process that converts probabilities to predicted zero–one variables. Predicted probabilities are turned into classifications by applying a **classification threshold**. Observations with predicted probabilities at or below the threshold are assigned to ˆ*y* = 0; observations with predicted probabilities above the threshold are assigned to ˆ*y* = 1.

The starting point is predicting probabilities in the best possible way; the next step is turning them into classifications. There is one decision here: the threshold value. An intuitive threshold is 0.5: ˆ*y* =0 if ˆ*y <sup>P</sup> ≤* 0.5, <sup>ˆ</sup>*<sup>y</sup>* <sup>=</sup>1 if <sup>ˆ</sup>*<sup>y</sup> <sup>P</sup> >* 0.5. This rule is intuitive because it instructs us to assign membership to the class that is more likely.

However intuitive the 0.5 rule is, it may not be optimal for all classifications. Consider, for example, relatively rare events, so that *y* = 1 for 10 percent of the observations. An unbiased probability prediction has an average predicted probability of 0.1 in this case. Depending on the refinement of our prediction (Chapter 11, Section 11.7), we may have predicted probabilities in the close neighborhood of that average of 0.1, or we may have a lot of spread around it. However, even with a reasonably good model with a reasonably good refinement, we may end up with all of our predicted probabilities below 0.5. Using the 0.5 threshold would then classify every observation into the *y* = 0 class. But, from a classification point of view, that's as useful as not estimating a model at all but simply saying that we classify all observations as 0. We should be able to do better than that with the probability predictions we have. For example, we could choose a threshold value so that we classify the top 10 percent of the observations as ˆ*y* = 1. That sounds like an intuitive choice, too, because that would yield 10 percent of the observations classified as 1. But is this intuition good enough to produce the best threshold for classification? Not necessarily, it turns out.

The threshold that we apply is our choice. This choice should be guided by what we intend to do with the classification, and the consequences of that classification for the decisions we truly care about. In the framework of predictive analytics, those consequences are formalized by loss functions (Chapter 13, Section 13.4). We'll discuss the role of a loss function in choosing a threshold value later, in Section 17.5. Before doing so, let's introduce some more terminology that helps in thinking about classification.

To think about how the results of classification can be right or wrong, data analysts often draw a **confusion table**, also known as a **confusion matrix**. In the case of a binary *y* variable, the confusion table is a <sup>2</sup> *×* <sup>2</sup> table. The rows show predicted *<sup>y</sup>* values, the columns show actual *<sup>y</sup>* values. Of the four combinations, two denote correct classifications and two denote false classifications. The cells of a confusion table show numbers of observations that belong to each of the four combinations. When we calculate the confusion table for a test sample, these are numbers of observations in the test sample. When we calculate the confusion table for the holdout sample, these are numbers of observations in the holdout sample.

Table 17.6 shows the confusion table for binary *y*. In the context of a confusion table, values of 0 are called **negatives**, values of 1 are called **positives**, correct classifications are called **true classifications**, and true *y* values are called **actual values**. **False positive** and **false negative** cases are called **misclassification**.

| Table 17.6 The confusion table for binary y |                         |                             |
|---------------------------------------------|-------------------------|-----------------------------|
| y j = 0                                     | y j = 1                 |                             |
| Actual negative                             | Actual positive         | Total                       |
| ˆ y j = 0 TN                                | FN                      | TN + FN                     |
| Predicted negative ( true negative )        | ( false negative )      | ( all classified negative ) |
| ˆ y j = 1 FP                                | TP                      | FP + TP                     |
| Predicted positive ( false positive )       | ( true positive )       | ( all classified positive ) |
| Total TN + FP                               | FN + TP                 | N = TN + FN + FP + TP       |
| ( all actual negative )                     | ( all actual positive ) | ( all observations )        |

The confusion table can help us specify the loss function and the threshold value for predicted probabilities or, at least, think about them. It also helps understand various measures of fit for classification. The most intuitive measure is the proportion of correctly classified observations: it's the number of true positives *(TP)* plus true negatives *(TN)* divided by the total number of observations (*N*). That is called the **accuracy** of the classification:

$$accuracy = \frac{TP + TN}{N} \quad (17.3)$$

Let us introduce two more measures of correct classification first, using the confusion table. These are the proportions of correct classifications among observations with the same actual *y* value. The first one is called **sensitivity**: the proportion of true positives among all actual positives:

$$\text{sensitivity} = P[\hat{y} = 1|y = 1] = \frac{TP}{TP + FN} \quad (17.4)$$

The second measure is **specificity**: the proportion of true negatives among all actual negatives:

$$\text{specificity} = P[\hat{y} = 0|y = 0] = \frac{TN}{TN + FP} \quad (17.5)$$

Whenever we have a confusion table, we can calculate these measures. In turn, for a classification table, we need a classification threshold chosen by the analyst. Different thresholds lead to different values for accuracy, sensitivity, and specificity. In fact, there is a trade-off between specificity and sensitivity, and we discuss that in the next section.

### **Review Box 17.2 The confusion table**

- *•* The confusion table shows the number of observations by their predicted class (ˆ*<sup>y</sup>* <sup>=</sup> <sup>0</sup> or <sup>ˆ</sup>*<sup>y</sup>* <sup>=</sup> <sup>1</sup>) and actual class (*y* = 0 or *y* = 1).
- *•* In the table, correctly classified observations are called true positives (*TP*; <sup>ˆ</sup>*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*, <sup>y</sup>* <sup>=</sup> <sup>1</sup>) and true negatives (*TN*; ˆ*y* = 0*, y* = 0).
- *•* Incorrectly classified observations are called false positives (*FP*; <sup>ˆ</sup>*<sup>y</sup>* <sup>=</sup> <sup>1</sup>*, <sup>y</sup>* <sup>=</sup> <sup>0</sup>) and false negatives (*FN*; ˆ*y* = 0*, y* = 1).

# **17.4 Illustrating the Trade-Off between Different Classification Thresholds: The ROC Curve**

The **ROC curve** is a widely used tool that graphically presents the trade-offs between false positives and false negatives that arise when we apply different classification thresholds to the probability predictions from an estimated model. The name is an abbreviation of Receiver Operating Characteristic curve, and it comes from engineering. The ROC curve has false positive rate (one minus specificity) on its horizontal axis, showing the proportion of false positives among actual negatives. The vertical axis is true positive rate (sensitivity), showing the proportion of true positives among actual positives.

The main idea behind the ROC curve is to illustrate that choosing a threshold value creates a tradeoff between how well a probability prediction leads to correct classification of *y* = 1 observations versus *y* = 0 observations. But this trade-off should be less severe for better probability predictions. The curve shows this across all possible threshold values. The ROC curve doesn't show the threshold values themselves. But a higher threshold means fewer positives and thus fewer false positives and/or fewer true positives. Conversely, a lower threshold means more positives and thus more false positives and/or more true positives. Therefore, starting with a threshold value of one and decreasing it bit by bit, we move to the right on the horizontal axis and upwards on the vertical axis. But true positives and false positives do not necessarily increase at the same rate. In fact, the idea behind the ROC curve is to see how one increases relative to the other.

To see how the ROC curve works, consider what happens when we look at lower and lower threshold values of the predicted probability to classify observations as positive (ˆ*y* = 1). When the threshold value is one, no observation is classified as positive, so the proportion of false positives to all actual negatives is zero. That means one minus specificity is zero, and we are at the zero point of the horizontal axis. Similarly, because at a threshold value of one no observation is classified as positive, the proportion of true positives to all actual positives is zero, too. That means sensitivity is zero, and we are at the zero point of the vertical axis. That's the bottom left corner of the ROC curve.

If the classification were totally random, the proportion of true positives and false positives would increase at the same rate as we decreased the threshold. That would be moving North-East along the 45 degree line. Random classification would result from a probability prediction that is completely non-informative, such as assigning a completely random number as the predicted probability to the various observations regardless of the values of their *x* variables.

However, if the predicted probabilities capture meaningful patterns of association between *x* and *y*, and thus our predictions are better than random, we expect true positives to increase more than false positives as we decrease the threshold. That would move the curve above the 45 degree line. In fact, the better the prediction, the more true positives we expect for any level of false positives. Thus, the better the prediction, the higher the ROC curve should be compared to the 45 degree line. We show an example of the ROC curve in our case study below.

The better the predictions, the further away the ROC curve is from the 45 degree line and the closer it is to the upper edge of the box. That idea is captured in a single measure, the **area under the ROC curve**, often abbreviated as **AUC**, for "area under the curve." A perfect prediction would give an area of 1. The ROC curve for a completely random prediction would be the 45 degree line, yielding an area under the ROC curve of 1/2. Real-life predictions yield an area under the ROC curve between 1/2 and 1 – the higher, the better.

Thus the AUC can be used as a model selection criterion for probability predictions. It is thus an alternative to MSE (which is equal to the Brier score), or its square root, RMSE.

### **Review Box 17.3 The ROC curve and the area under the ROC curve (AUC)**

- *•* The ROC curve illustrates the trade-off between false positives and false negatives for when various thresholds are used to turn probability predictions from an estimated model into classification.
- *•* The ROC curve shows the proportion of false positives among all *<sup>y</sup>* <sup>=</sup> <sup>0</sup> observations (one minus specificity) and the proportion of true positives among all *y* = 1 observations (sensitivity); the threshold values are not shown on the graph.
- *•* The ROC curve of a completely random probability prediction is the 45 degree line.
- *•* The ROC curve of a perfect probability prediction would jump from zero to one and stay at one (running along the upper edge of the box).
- *•* The area under the ROC curve (also called AUC) summarizes how good a probability prediction is; it would be one for a perfect prediction and 0.5 for a completely random prediction.

# **17.A3 CASE STUDY – Predicting Firm Exit: Probability and Classification**

### *ROC curve, model selection by AUC, and classification diagnostics by the confusion table*

Previously, as part of cross-validation, we estimated the logit M4 model on the five training sets. To illustrate the ROC curve, we picked one of these, predicted the probabilities using the corresponding test set, and drew the ROC curve. In fact, we drew two versions. The first version, Figure 17.2a, shows values of the ROC curve for selected threshold values, between 0.05 and 0.75, by steps of 0.05. It also uses color coding to denote the approximate values of the corresponding thresholds, which are not shown directly on the ROC curve. The second version, Figure 17.2b, is similar to how the ROC curve is usually shown. It fills in for threshold values in-between, but it has no reference to the corresponding threshold values.

![](_page_13_Figure_2.jpeg)

**Figure 17.2** ROC curve for predicting firm exit

**Note:** ROC curve based on the logit M4 model, estimated on one of the training sets; predictions on the corresponding test set. **Source:** bisnode-firms dataset. N=19 036 (work set, N=15 229).

The shaded area below the ROC curve is the area under the curve. Table 17.7 below shows the 5-fold cross-validated RMSE and AUC (the average of the five folds). The logit M4 model has the lowest RMSE and highest AUC, followed by M3 (AUC) or LASSO (RMSE). The order suggested by RMSE and AUC is very similar but not exactly the same. That's a rather typical outcome.

|       | Table 17.7 RMSE and Model | AUC for various models of firm RMSE | exit | AUC |
|-------|---------------------------|-------------------------------------|------|-----|
| Logit | M1                        | 0.374                               | 0    | 738 |
| Logit | M2                        | 0.366                               | 0    | 771 |
| Logit | M3                        | 0.364                               | 0    | 777 |
| Logit | M4                        | 0.362                               | 0    | 782 |
| Logit | M5                        | 0.363                               | 0    | 777 |
| Logit | LASSO                     | 0.362                               | 0    | 768 |

**Note:** Models are described in the text. Five-fold cross-validated RMSE and AUC (area under the ROC curve) values.

**Source:** bisnode-firms dataset. N=19 036 (work set, N=15 229,).

Having picked the best model for predicting probabilities, we illustrate classification using the holdout set. We show the confusion table for two possible thresholds: 0.5 and 0.2. Recall that the proportion of exiting firms is about 20 percent in the data so the second threshold classifies firms as "likely to exit" (ˆ*y* = 1) whenever the predicted probability is greater than the sample proportion. Table 17.8 shows the confusion tables for both of these thresholds.

**Table 17.8** Confusion tables with thresholds 0.5 and 0.2

|                | Actual stay | Threshold: 0.5 Actual exit | Total | Actual stay | Threshold: 0.2 Actual exit | Total |
|----------------|-------------|----------------------------|-------|-------------|----------------------------|-------|
| Predicted stay | 75%         | 15%                        | 90%   | 57%         | 7%                         | 64%   |
| Predicted exit | 4%          | 6%                         | 10%   | 22%         | 14%                        | 36%   |
| Total          | 79%         | 21%                        | 100%  | 79%         | 21%                        | 100%  |

**Note:** Percentage of observations in cells. Firm exit predictions based on the logit M4 model. Classification on the holdout sample; two confusion tables next to each other.

**Source:** bisnode-firms dataset. N=19 036 (holdout set, N=3807).

Having a higher threshold leads to fewer predicted exits: 10% when the threshold is 0.5 versus 36% for threshold 0.2. With a higher threshold, we also have fewer false positives (4% versus 22%) but more false negatives (15% versus 7%). Perhaps surprisingly, the 0.5 threshold leads to a higher accuracy rate than the 0.2 threshold (75% + 6% = 81% versus 57% + 14% = 71%) even though the 0.2 threshold is very close to the actual proportion of exiting firms.

Table 17.9 shows the same information using measures we introduced earlier: accuracy, sensitivity, and specificity. Indeed, the 0.2 threshold results in worse accuracy and lower specificity, but it results in higher sensitivity. To practice reading ROC curves, you are invited to find the corresponding points on Figures 17.2b, and you can also verify the corresponding thresholds, at least approximately, on Figure 17.2a.

**Table 17.9** Accuracy, sensitivity, and specificity for threshold values 0.5 and 0.2 (in percent)

|             | Threshold: 0.5 | Threshold: 0.2 |
|-------------|----------------|----------------|
| Accuracy    | 81%            | 71%            |
| Sensitivity | 28%            | 68%            |
| Specificity | 95%            | 72%            |

**Note:** Firm exit predictions based on the Logit M4 model. Classification on the holdout sample based on two thresholds.

**Source:** bisnode-firms dataset. N=19 036 (holdout set, N=3807).

# **17.5 Loss Function and Finding the Optimal Classification Threshold**

As we discussed in Section 17.3, we need a threshold value to convert predicted probability into classification. We have seen that different thresholds lead to different frequencies of false positives and **false negatives**.

The goal of classification is to use the predicted probabilities and find the value of the classification threshold that is best for the purpose of answering the question of the analysis. We need a loss function to do that. Similarly to any loss function (Chapter 13, Section 13.4), a **classification loss function** quantifies the consequences of decisions that are driven by the prediction. As we have seen, when classifying observations into classes of a binary *y* variable, we can be wrong in two ways: making a false negative classification (FN) or making a **false positive** classification (FP). A loss function would have only two values here: a loss due to false negatives and a loss due to false positives.

The expected loss of a classification is the probability of false negatives multiplied by the loss due to a false negative plus the probability of false positives multiplied by the loss due to a false positive. When estimated from the data, those probabilities are relative frequencies: the proportion of false negatives and the proportion of false positives.

$$E[loss] = P[FN] \times loss(FN) + P[FP] \times loss(FP) \quad (17.6)$$

$$= \frac{FN}{N} \times loss(FN) + \frac{FP}{N} \times loss(FP). \quad (17.7)$$

With predicted probabilities, we need to find the threshold value for classification that results in the smallest expected loss. That is the best threshold we can have, also called the **optimal classification threshold**.

It turns out that, under ideal circumstances, we can compute the optimal classification threshold from the relative magnitude of the two losses. It is simply

$$\text{optimal classification threshold} = \frac{\text{loss}(FP)}{\text{loss}(FP) + \text{loss}(FN)} \quad (17.8)$$

Thus, for example, if the two losses were equal, this value would be 0*.*5; if the loss due to false positives were three times larger, the value would be 0*.*75. But this calculation is true only under ideal circumstances. More precisely, it is true if the model that predicts the probabilities is the best one, in the sense that it uses the *x* variables in the best possible way to predict the probabilities. While we try to find the best model using cross-validation, we can never be sure to have found it.

A more robust, although more cumbersome, solution is to find the optimal classification threshold using the data. That means looking for the classification threshold that gives us the smallest expected loss, by cross-validation. This then becomes a search problem. The problem is straightforward in principle, because the classification threshold has a value that is somewhere between zero and one. It takes time and computing power though. Based on the probability predictions, the search algorithm needs to try various values between zero and one for the classification threshold, calculate the expected loss for each, and pick the one that produces the smallest expected loss. We should find the best classification (model + threshold) through the same k-fold cross-validation. This procedure is more robust than applying the simple formula for the optimal threshold because it allows for the model to be imperfect, and it finds the threshold value that would lead to the smallest expected loss with that imperfect model.

Note a technical detail about this search problem. Some software routines that search for the optimal classification threshold don't look for the smallest expected loss. Instead, they search for the threshold that maximizes a different function, sometimes called the probability cost function or the cost-sensitive Youden index. But that's just a technical detail as the classification threshold that maximizes this different function is the same one that minimizes expected loss. We show that formally in Under the Hood section 17.U2.

Finding the optimal classification threshold by cross-validation is more robust, because it allows for the underlying probability model to be imperfect in capturing how the *x* variables are related to the probability of *y* = 1. So we advise using that approach when there is enough time and computing power. Nevertheless, we can usually be close to correct by choosing the formula value for the optimal classification threshold. Our case study will illustrate these points.

Note that, whether we apply the formula or search for the optimal threshold by cross-validation, what matters is not the levels of the losses (*loss*(*FN*) and *loss*(*FP*)) but their relative magnitudes. Intuitively, that's because with different thresholds we end up with a different relative proportion of false negatives and false positives, and the best classification has their proportion in line with the relative losses they cause. Because it's the relative magnitudes that matter, data analysts often set one of the two loss amounts to one.

Finally, we should remember that classification makes sense only when we have a loss function. Without a loss function, there is no optimal classification threshold and so we can't find it. We could select a threshold value based on some other criterion, but, in fact, that threshold value would be optimal only with some loss function. Thus, implicitly, we impose a loss function anytime we impose a classification threshold even if we didn't say what loss function would make it optimal. For this reason, when we do not have a loss function, the transparent choice is to select the best model to predict the probabilities according to some probability-model criterion (such as MSE).

### **Review Box 17.4 Classification and optimal threshold selection**

- *•* A loss function for classification attaches loss values for incorrect predictions (*FP* and *FN*).
- *•* The best classification produces the lowest expected loss: *<sup>E</sup>*[*loss*] = *<sup>P</sup>*[*FN*] *× loss*(*FN*) + *<sup>P</sup>*[*FP*] *× loss*(*FP*).
- *•* Based on predicted probabilities, the best classification is achieved with the optimal classification threshold, which minimizes expected loss.
- *•* One way to find the optimal threshold is to use the formula *loss*(*FP*) *loss*(*FP*) + *loss*(*FN*) .
- *•* Another method of finding the optimal threshold is a search algorithm, which selects the probability model and the optimal classification threshold together.

# **17.A4 CASE STUDY – Predicting Firm Exit: Probability and Classification**

### *Classification from predicted probabilities*

In this section, we consider the case when we do have a loss function and look to find the threshold that gets the lowest expected loss.

Let's assume that we are advising a bank that decides to give a loan of 10 thousand euros to a company based on our model's recommendation. The "positive" event is exit, which leads to non-repayment. The "negative" event is staying in business, which leads to repayment. Let's assume that the bank loses all 10 thousand euros if it extends the loan but the firm exits. This would happen if our classification told the bank that the company would not exit but it did in fact exit: a false negative. The other mistake is having our classification say the company would exit, making the bank deny the loan when the company stayed in business in fact (a false positive). This is a loss because the bank loses the profit opportunity, and let's assume that this loss is 1 thousand euros. With correct decisions, there is no loss. Table 17.10 shows the values of this loss function.

**Table 17.10** Loss function for classification

|           |          | Actual negative | Actual positive |
|-----------|----------|-----------------|-----------------|
| Predicted | negative | 0               | 10              |
| Predicted | positive | 1               | 0               |

According to the formula, the optimal classification threshold is 1*/*11 = 0*.*091. We also used the more robust way to find the optimal threshold by a search algorithm. Consider our M4 logit model, its predicted probabilities, and the loss function in Table 17.10. We run the optimal threshold selection algorithm on the work set, with 5-fold cross-validation. The selected threshold is 0.082 with expected loss of 0.619. Figure 17.3 shows all expected loss values for the grid of possible threshold values from 0 to 1, for a single test set. (The expected loss value turns out to be 0.60 on this single test set; it's cross-validated average is 0.619.)

![](_page_17_Figure_5.jpeg)

**Figure 17.3** Threshold–loss curve

**Note:** Firm exit predictions based on the M4 logit model. Selection of the optimal classification threshold with loss function in Table 17.10 with 5-fold cross-validation on the work set. The graph is based on a single test set, fold5.

**Source:** bisnode-firms dataset, 2012. N=19 036 (work set, N=15 229 ).

Indeed, the formula and the search algorithm give approximately the same threshold value. That is reassuring. Figure 17.3 also shows that the expected loss would be quite similar if, instead, we chose a threshold value that is a little smaller or a little larger, because the expected loss is similar, around 0.09. Thus, even if we had chosen a slightly different threshold value, say, 0.08 or 0.1, our expected loss would have remained very similar.

As we described in Section 17.5, to find the best classification via the search algorithm, we need to estimate each probability model and find its corresponding optimal threshold in cross-validation, and we need to calculate the cross-validated expected loss. The best classification is given by the model, and its corresponding optimal threshold that produces the smallest expected loss.

Table 17.11 summarizes our results, repeating the cross-validated RMSE values. To describe the process in a little more detail, we started with the work set and carried out 5-fold cross-validation. For example, for fold 1, we estimated the probability model on the training set 1, used the model to predict the probabilities on test set 1, and searched for the optimal classification threshold on test set 1. In practice, we used an algorithm that searches for that optimal classification threshold by maximizing the cost-sensitive Youden index. However, as we explained, the result of this maximization is the same as if we had searched for the threshold that minimizes expected loss. We repeated this for all five folds, and took the average of these five estimated thresholds and the five expected losses.

|       | Table 17.11 | Cross-validated ranking RMSE | of classifications (models and Optimal threshold | optimal classification thresholds) Expected loss |
|-------|-------------|------------------------------|--------------------------------------------------|--------------------------------------------------|
| Logit | M1          | 0.374                        | 0.089                                            | 0.722                                            |
| Logit | M2          | 0.366                        | 0.096                                            | 0.660                                            |
| Logit | M3          | 0.364                        | 0.092                                            | 0.630                                            |
| Logit | M4          | 0.362                        | 0.082                                            | 0.619                                            |
| Logit | M5          | 0.363                        | 0.091                                            | 0.637                                            |
| Logit | LASSO       | 0.362                        | 0.104                                            | 0.665                                            |

**Note:** Models are described in the text. RMSE, optimal threshold selection, and expected loss are results of 5-fold cross-validation (averages).

**Source:** bisnode-firms dataset, 2012. N=19 036 (work set, N=15 229).

The optimal classification threshold turns out to be similar, but not exactly the same, for the six models. The model that has the smallest RMSE (M4) turns out to be the same one that has the smallest expected loss. In general, we expect best thresholds to be close, but not necessarily the same. The variation illustrates why optimal threshold selection may help finding the best probability model when our goal is classification.

# **17.6 Probability Prediction and Classification with Random Forest**

In Chapters 15 and 16, we considered quantitative outcomes and their prediction with a single regression tree grown with the CART algorithm and a random forest based on many such regression trees. Recall that the main advantage of tree-based methods is that they can automatically capture important nonlinearities and interactions. Single regression trees are not used in actual prediction because they tend to severely overfit the data. However, ensemble methods that combine multiple regression trees grown on the same data can give excellent predictions. Of them, we focused on the random forest method, which is relatively easy to implement and tends to give very good predictions. Its disadvantage is its black box nature: we need to carry out extensive diagnostic evaluation to understand how the specific *x* variables contribute to the prediction, which is important for assessing the external validity of a prediction. Thus, when our goal is to predict a quantitative *y* variable, random forest is an excellent method to choose, with the caveat that we would need to carry out diagnostics afterwards.

We can use the same methods to predict a binary *y* variable. Not much changes from predicting probabilities, but, as we'll see, there is some new terminology, and we have to be a little more careful when we carry out a classification. A tree with a binary *y* variable is called a **classification tree**.

It turns out that the classification tree and the regression tree are essentially the same thing, and the CART algorithm to grow them is the same, too. (See Chapter 15, Section 15.2, for how a regression tree is grown.) The process is based on binary splitting; the algorithm is greedy and top-down, based on the improvement of each step to the fit. In a regression tree, the measure of fit is MSE. In a classification tree, the measure of fit is called **Gini impurity**. It turns out, however, that the MSE and Gini impurity measures of fit are essentially the same for binary *y* variables and thus lead to the exact same splitting decisions. We show the details in Under the Hood section 17.U1.

The terminal nodes of a classification tree consist of observations, some of which have *y* = 1 and some *y* = 0. The proportion of *y* = 1 observations in the terminal node is the probability prediction generated by the classification tree. To these probabilities, a classification tree applies a classification threshold to classify observations into ˆ*y* = 1 or ˆ*y* = 0.

Importantly, as with any classification, the selection of the classification threshold should be based on a loss function. We should use one of the two approaches we described in Section 17.5: apply the formula using relative losses (*loss*(*FP*)*/*(*loss*(*FP*) + *loss*(*FN*))) or find the optimal classification threshold via a search algorithm. The first approach is easier, it's the correct one when the model is the best possible model, and it's usually fine at other times, too. The second approach is more robust in that it finds the optimal threshold for the model whether it's the best possible model or not, but it requires more work. In our case studies we use the second approach, but the first one is good practice, too.

Note that many software implementations of classification trees don't follow these good practices. Instead, they apply a default classification threshold of 0.5 calling it "the majority rule." We strongly advise against using this default option. The 0.5 threshold is optimal only if the losses due to a **false positive** and a **false negative** are equal (*loss*(*FP*) = *loss*(*FN*)). It can lead to bad classification results otherwise. Most default options for trees and random forest are fine; this one is an important exception.

A single classification tree is almost never used for classification in practice, just as a single regression tree is almost never used for predicting a quantitative variable. Instead, ensemble methods with many trees are used here, too. Of them, we advise using the random forest method that we introduced in Chapter 16 for predicting a quantitative *y* variable. The approach is the same here: we build many decorrelated trees on bootstrapped datasets and aggregate them. However, with a binary *y* variable, there are two versions of the random forest that can be used, depending on what actually is aggregated from the individual trees.

The first version of the random forest predicts probabilities. It is sometimes called a **probability random forest**. It aggregates the probability predictions of each tree by averaging them across all trees. The model's predicted probabilities are simply these averages. If our goal is predicting probabilities, this is the version to use. But we can use it for classification, too, by simply applying the optimal classification threshold to the predicted probabilities.

The second version carries out the classification at the end of each individual tree and then aggregates those classifications to arrive at the final classification by the random forest. This is sometimes called the **classification random forest**. When our goal is predicting probabilities, this is not a good approach. When our goal is classification, we can use either version, and their results tend to be very similar – with the caveat that we have to find the optimal classification threshold using a loss function.

The random forest is a good model to use for probability prediction or classification. It is a black box model so we need to do extra work to evaluate how each *x* variable contributes to the prediction. But it tends to be among the best models to combine the *x* variables for the prediction, and it requires less work for model building from data analysts than, for example, logit models.

### **Review Box 17.5 The classification tree and random forest for probability prediction and classification**

- *•* The classification tree is similar to a regression tree. Its terminal nodes are predicted class probabilities that can be turned into classifications.
- *•* A probability random forest aggregates probability predictions from each tree to arrive at predicted probabilities.
- *•* A classification random forest aggregates classifications from each tree to arrive at a classification.
- *•* For classification purposes, we should always set the threshold value based on a loss function instead of using an ad-hoc value.

# **17.A5 CASE STUDY – Predicting Firm Exit: Probability and Classification**

### *Probability prediction and classification with random forest*

In this section, we use random forest to predict class probabilities and make classification decisions.

We start with a single classification tree. As we make consecutive splits, the eventual outcome will be a tree with predicted probabilities at each terminal node. The tree in Figure 17.4 is a small tree we built for illustration purposes with only three variables: firm size (sales\_mil), annual profit or loss, and a binary variable for having a foreign management. It shows the share of exiting firms, which will be the predicted probability. In this illustration, very small firms with large losses have a higher predicted probability of exit, while the predicted probability is much smaller for larger firms.

We built a probability random forest model to predict probabilities. We used the same variables as in model M4, except we didn't do any feature engineering. We didn't enter polynomials, add flag variables to extreme values, or winsorize values above or below certain thresholds. The main advantage of the tree-based models is that they are supposed to find good ways to approximate the most important nonlinearities and interactions. We used the default options of growing 500 trees, and a simple tuning ending up with 15 observations as the minimum per terminal node, and 5 variables used for each split; and we used 5-fold cross-validation with the Gini impurity index (which, as we know, is the same as using MSE or the Brier score).

The random forest outperformed the logit models in terms of predicting probabilities, with a cross-validated RMSE of 0.358 and AUC of 0.808. We used predicted probabilities to find the optimal threshold by cross-validation (0.098), and used this value to make the classification. The cross-validated expected loss was smaller (0.587) than for the best logit model in terms of expected loss, the logit M4 (0.619). We'll return to ranking models at the end of our case study. For the random forest, we re-estimate the model on the work set and do the prediction on the holdout set. Holdout RMSE is 0.358 and holdout AUC is 0.808.

![](_page_21_Diagram_2.jpeg)

**Figure 17.4** Classification tree

**Note:** Simple classification tree grown by CART, with three variables.

**Source:** bisnode-firms dataset. N=19 036 (work set, N=15 229).

To evaluate the result we can take the holdout set and look at the classification results in the appropriate confusion table, in Table 17.12.

**Table 17.12** Confusion table for random forest classification

|           |      | Actual stay | Actual exit |
|-----------|------|-------------|-------------|
| Predicted | stay | 33.6%       | 1.3%        |
| Predicted | exit | 45.4%       | 19.7%       |

**Note:** Probabilities are predicted by random forest; optimal classification threshold, selected by cross-validation, is 0.098. Confusion table computed for the holdout set, based on the probability prediction model using the entire work set.

**Source:** bisnode-firms dataset, 2012. N=19 036 (holdout set, N=3807).

With our loss function and the confusion table, we can directly calculate the expected loss on the holdout set as: (<sup>10</sup> *∗* <sup>0</sup>*.*<sup>013</sup> <sup>+</sup> <sup>0</sup>*.*454) = <sup>0</sup>*.*587. If external validity is high, this means that we can expect to make a loss of 587 euros per classification on the live data. This is what will have to be offset by revenues we get for the project. Note that this low loss value is achieved by minimizing false negatives (predicted stay, actual exit) at the cost of allowing for many false positives (predicted exit, actual stay). This is the result of the strong asymmetry of the loss function.

Let us emphasize again that using the optimal threshold is important. Had we used a 0.5 threshold, the expected loss would have been 1540 vs. 587 euros for the best threshold model. This is 2.6 times the loss from the optimal threshold.

Having tried out several models, we can finally compare their performance in predicting probabilities and in classifying observations. Table 17.13 compares the random forest and the most important models we have seen earlier, focusing on our various measures of performance – all coming from 5-fold cross-validation on the work set.

**Table 17.13** Summary of model performance measures

|       |             | N predictors | N coefficients | CV RMSE | CV AUC | CV threshold | Expected loss |
|-------|-------------|--------------|----------------|---------|--------|--------------|---------------|
| Logit | M1          | 11           | 12             | 0.374   | 0.736  | 0.089        | 0.722         |
| Logit | M4          | 36           | 79             | 0.362   | 0.784  | 0.082        | 0.619         |
| Logit | LASSO       | 36           | 143            | 0.362   | 0.768  | 0.106        | 0.642         |
| RF    | probability | 36           | n.a.           | 0.354   | 0.808  | 0.098        | 0.587         |

**Note:** 5-fold cross-validation averages. Optimal classification threshold is selected by 5-fold cross-validation, for each model. AUC is area under the ROC curve.

**Source:** bisnode-firms dataset, 2012. N=19 036 (work set, N=15 229; holdout set, N=3807).

The best model is the random forest model, both for probability prediction and classification. It is followed by the M4, M5, and LASSO logit models, which are very similar in all fit measures, with somewhat different ranking within them. The worst model is the simple logit model M1. The optimal classification threshold selected for the different models is somewhat different, ranging from 0.082 for logit M4 to 0.106 for LASSO. All threshold values are close to what the formula would suggest (1*/*11 = 0*.*091).

To appreciate the differences in the classification performance of the different models, let's return to the example behind our loss function. Suppose that the bank extends loans of 10 000 euros and earns 1000 euros for loans that are repaid. The classification tells the bank whether to extend the loan (if the firm is predicted not to exit, the negative) or deny the loan (if the firm is predicted to exit, the positive). We have our loss function: a false negative yields a loss of 10 000 euros, while a false positive yields a loss of 1 000 euros. Our simplest logit M1 model classifies with the expected loss of *−*722 euros per firm, the random forest model results in an expected loss of *−*587 euros. So building a better model yields 139 euros higher profit per firm. If the bank reviews 1000 applying firms, this translates into an increase of 139 000 euros in profits due to better decisions.

Often, government agencies, such as industry regulators, legally oblige companies to produce predictions in which the role of each predictor variable is clearly understood. To comply with such regulations, it is often better to use an interpretable model, such as a logit, instead of a black box model, such as a random forest. Here, logit M4 model gives the best classification. Comparing the expected loss from logit M4 with the expected loss from the simplest model, logit M1, the increase in expected profits is 103 000 euros.

Having a good estimate for the increase in expected profit due to better models matters because this is the number we can compare to model development costs (such as adding more financial variables and training and selecting models).

Finally, let us discuss the external validity of these results. The starting point of this analysis was a single cross-section: taking financial variable values for 2012 and predicting 2-year exit probability. A check on external validity would be to see how the very same model works for predicting exit for another period, say 2013–2015. You are invited to carry this out as a data exercise.

This concludes our case study. We have used a rich but complex dataset to predict exit of firms. We have specified various logit models, a LASSO logit model, and random forest, to predict the probability of exit. We then specified a decision situation with losses due to bad decisions, and we used the loss function together with the predicted probabilities to classify firms into those that would likely exit and those that would likely stay in business. In this case study we searched for the optimal classification threshold for each model by cross-validation; we leave the simpler but less robust method of using a formula as a data exercise. We found that the random forest is best both in predicting the probability of exit and classifying firms that are likely to exit.

# **17.7 Class Imbalance**

Before taking stock, let us make a small detour and discuss a practical issue of working with binary outcomes.

A potential issue may arise for some datasets with respect to the relative frequency of the classes. **Class imbalance** refers to the situation when one of the two "classes" of our *y* variable (*y* = 1 or *y* = 0) is a lot more frequent than the other one. In other words, the event is very rare or very frequent. Sometimes, such events are called tail events: events that happen only when some underlying thing has a very extreme ("tail") value.

What constitutes an imbalance as opposed to a balance doesn't have a clear-cut definition. For sure we have imbalance if *P*[*y* = 1] = 0*.*999 or *P*[*y* = 1] = 0*.*001; and we are likely to have imbalance for *P*[*y* = 1] = 0*.*01. The size of the dataset matters: in a larger dataset we can identify rare patterns better. For 10 thousand observations, 1% means 100 observations with, say, *y* = 1, but when we have millions of observations, we have tens of thousands of these.

Class imbalance turns out to be pretty frequent in real-life prediction. For instance, data on fraudulent consumers typically has very few fraudsters, and, at the level of transactions, fraud is even less frequent. Large losses on one's portfolio are rare but extremely important events. Serious sport injuries matter a great deal to the player who suffers them as well as to their employing team, but – in most sports – serious injuries fortunately happen rarely.

The problem with class imbalance is that the methods that we use for probability prediction and classification are not good at handling it. That is true both for the models to predict probabilities and for the measures of fit we use for model selection. For example, the functional form assumptions behind the logit model tend to matter more, the closer the probabilities are to zero or one. And those functional form assumptions, like any such assumption, are unlikely to be true in real-life situations. Cross-validation can be less effective at avoiding overfitting with very rare or very frequent events if the dataset is not very large. Usual measures of fit can be less good at differentiating models.

What can we do when we have class imbalance? First, we should acknowledge that such a feature of our data will hamper our prediction efforts: it is very hard to identify reasons behind rare events. Second, there are some technical solutions that can yield better predictive models.

A frequent solution is **class rebalancing**, which reduces class imbalance: making the event not as extremely rare (or frequent) in the data as it is in real life. Suppose *y* = 1 is rare in our dataset. One way to do class rebalancing is called **downsampling**: randomly delete observations with the very frequent *y* = 0 value from our data. Another option is to resample observations with *y* = 1. There are more complicated methods such as Synthetic Minority Over-Sampling Technique or **SMOTE** that does balancing automatically.

Class rebalancing approaches will eventually result in a higher proportion of observations in the rare class than its true proportion. Importantly, we should do it on the training set only. Model selection and calculating expected performance should be done on unmodified sets. This comes from the approach of having test and holdout sets as close as possible to how live data would look.

Alternatively, sometimes, we can address class imbalance during data collection. If possible, we can collect the data paying attention to class balance and sample more observations with the rare *y* value in the data collection phase.

# **17.8 The Process of Prediction with a Binary Target Variable**

Let us review the process and the use of various tools for prediction problems with a binary target variable and draw a few methodological conclusions.

First, we need to decide whether the goal of the prediction is predicting probabilities (ˆ*y P* between 0 and 1) or classification (ˆ*y* = 0 or ˆ*y* = 1). Sometimes the predicted probabilities, or the ranking of them (who is more likely to default on a loan?), is what a decision needs. Other times, the decision needs classification (is this client going to default on a loan?).

Second, whatever the ultimate goal, the primary outcome of prediction with a binary target variable is the set of predicted probabilities, which are functions of the *x* variables.

Third, when our goal is probability prediction, we should find the best model that predicts probabilities by cross-validation. The most widely used selection criteria are RMSE (or its square, MSE, which equals the Brier score) or the area under the ROC curve (often abbreviated as AUC).

Fourth, when our goal is classification, we should apply an optimal classification threshold to convert the predicted probabilities into predicted class. We can find the optimal classification threshold only if we have a loss function: the loss due to a **false positive** classification and the loss due to a false negative classification (in fact we only need their relative magnitudes).

Fifth, to find the optimal classification threshold, we have to do one of two things. First, we can use the formula that derives the threshold value from the relative losses. This approach requires that we have found the best possible model to predict the probability of *y* = 1 using the *x* variables, which we can't be sure of in real life. The second approach is more robust in that it doesn't require finding the best possible model. It searches for the optimal classification threshold by cross-validation, together with finding the best model that predicts the probabilities. The most widely used selection criterion is expected loss (or an equivalent criterion called the cost-sensitive Youden index).

If we are unable, or unwilling, to specify a loss function, we can predict probabilities, and we should select the best model for predicting probabilities using a selection criterion for probability prediction (RMSE or AUC). Nothing guarantees that this same model would also give the best classification with a particular loss function. But it's usually a pretty good choice. The best probability predictions can later be used to achieve good, if not necessarily the best, classification with various classification thresholds corresponding to various loss functions.

# **17.9 Main Takeaways**

With a binary target variable, we can carry out two kinds of prediction: probability prediction (the probability that an observation has *y* = 1) and classification (whether an observation has *y* = 1 or *y* = 0).

- *•* Predicting the probability that *<sup>y</sup>* <sup>=</sup> <sup>1</sup> is very similar to predicting the expected value of *<sup>y</sup>*, but it may require a different model.
- *•* We can classify by using a threshold value for predicted probabilities.
- *•* We need a loss function for finding the optimal classification threshold value and classify accordingly.

# **PRACTICE QUESTIONS**

- **1.** What's the difference between probability prediction and classification? Give an example of a decision for which one is needed and another example for which the other one is needed.
- **2.** What's the expected loss of a classification? Give an example.
- **3.** When you consider higher and higher thresholds of predicted probabilities for classification, the number of false positives and false negatives changes. How and why?
- **4.** Draw a confusion table and explain what's in its four cells.
- **5.** What are accuracy (percent correctly predicted), sensitivity, and specificity, and how do you calculate them from a confusion table?
- **6.** Accuracy, also known as percent correctly predicted, is an intuitive but imperfect measure of goodness of fit for a classification. Give an example where it's not an informative measure.
- **7.** Does a well-calibrated probability prediction yield a classification without error? Why or why not? Give an example.
- **8.** How does the ROC curve represent classifications with different probability thresholds?
- **9.** Draw two examples of the ROC curve, one representing a better prediction than the other, and explain why it's better.
- **10.** You want to classify incoming customer complaint emails into urgent (*y* = 1) and not urgent (*y* = 0). Based on the consequences of that classification, you calculate that the loss of false positives is 2 euros; the loss of false negatives is 5 euros. What do these numbers mean? What's the theoretically optimal classification threshold, and what does that mean?
- **11.** In the previous example, you produce a good probability prediction, and you want to use that for classification. Suppose that you chose a higher classification threshold than optimal. What would be the consequence for the expected loss, the rate of false positives, and the rate of false negatives? Why?
- **12.** Again using the previous example, one threshold gives you a 0.4 probability of false positives and a 0.4 probability of false negatives. Another threshold gives you a 0.2 probability of false

positives and a 0.5 probability of false negatives. Which of the two would produce a better classification and why?

- **13.** You want to classify loan applicants into two classes: those that would default on their loans (*y* = 1) and those that repay their loan (*y* = 0). Draw a confusion table and explain its four elements using the example.
- **14.** Using the example of loan applicants who either default on their loans or repay them, carry out a probability prediction and draw a ROC curve. Explain what's measured on the two axes of the ROC curve in this example and what's a point on the ROC curve.
- **15.** Again using the previous example, explain how you would carry out a classification exercise if you knew the loss values of false positives and false negatives. Describe each step of the analysis.

# **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the same bisnode-firms dataset and the same year (cross-section of 2012) that we used in the case study, but do not drop any of the firms because of too little or too much sales during sample design. Carry out the probability prediction exercise on this larger original dataset without a loss function, the same way as in the case study (same holdout sample selection, same cross-validation, same logit models). Evaluate your prediction with the help of the ROC curve using a randomly selected holdout sample. Compare the area under the ROC curve with the corresponding measure in the case study above. Discuss your findings. [\*\*]
- **2.** Use the same bisnode-firms dataset and the same data (cross-section of 2012, same sample design) that we used in the case study. Carry out the classification exercise with a loss function that is different from what we used in the case study. Consider a random forest of classification trees and find the optimal classification threshold using expected loss (cross-validated). Compute the confusion table on the holdout sample and compare it to what we had in our case study. Discuss your findings. [\*]
- **3.** Use the same bisnode-firms dataset and the same data (cross-section of 2012, same sample design) that we used in the case study. Carry out the random forest prediction process and then run similar diagnostics to what we have done in Chapter 16: variable importance plot and heterogeneity of prediction fit by type of firm. Discuss your findings. [\*]
- **4.** Use the same bisnode-firms dataset that we used in the case study, but pick a different year. Carry out the prediction exercise without a loss function, using the same logit models as in the case study, and pick the best one by the cross-validated Brier score. Evaluate your prediction using a randomly selected holdout sample. Discuss your findings. [\*\*]
- **5.** Find data on probabilistic weather predictions of a binary event such as rain or snow the next day, together with data on actual events (rain or snow). Create a calibration curve (join predicted values into bins if necessary), and discuss what you see. [\*]

# **REFERENCES AND FURTHER READING**

On LASSO for logit, an advanced but thorough discussion is in Chapter 3 on Generalized Linear Models of Hastie et al. (2015).

On building the logit prediction model to better adjust for the loss function, see the advanced paper Elliott & Lieli (2013).

On loss sensitive classification, an important technical paper is Drummond & Holte (2000).

The facts that MSE and the Gini impurity are essentially the same thing, and several other measures of fit are also closely related to each other, were shown in detail by Rogozhnikov (2016).

Regarding class imbalance and SMOTE, a classic paper is Chawla et al. (2002).

# **17.U1 UNDER THE HOOD: THE GINI NODE IMPURITY MEASURE AND MSE**

For historical reasons, classification trees make the splitting decision based on how it improves the fit as measured by Gini impurity. To define it, let's consider a split, for node *m*, and let *p*ˆ*<sup>m</sup>* represent the share of observations with *<sup>y</sup>* <sup>=</sup> <sup>1</sup> (and <sup>1</sup> *− <sup>p</sup>*ˆ*<sup>m</sup>* represent share of observations with *<sup>y</sup>* <sup>=</sup> <sup>0</sup>). To be more precise, let *n<sup>m</sup>* denote the number of observations in node *m*, let the number of observations with *y* = 0 be *n*0*m*, and let the number of observations with *y* = 1 be *n*1*m*, so that

$$\hat{p}_m = \frac{n_{1m}}{n_m} \quad (17.9)$$

$$1 - \hat{\rho}_m = \frac{n_{0m}}{n_m} \quad (17.10)$$

Then, the Gini index of node impurity is

$$Gin_m = 2\hat{p}_m(1 - \hat{p}_m) = 2 \frac{n_{1m}}{n_m} \frac{n_{0m}}{n_m} \quad (17.11)$$

The index is zero if all observations have either *y* = 0 or all have *y* = 1 (*p*ˆ*<sup>m</sup>* = 0 or *p*ˆ*<sup>m</sup>* = 1). The closer *p*ˆ*<sup>m</sup>* to 0.5, the larger the value of the index. Thus, a small value implies that the node is made up entirely of a single class.

Recall that the MSE is defined as the mean of the squared difference between the predicted and actual values. Here, the predicted values are the predicted probabilities. Among the observations in node *m*, the predicted probability of *y* = 1 is simply the fraction of observations with *y* = 1. According to our notation, that's *n*1*m/nm*. Thus, among the observations in node *m*, the MSE is

$$MSE_m = \frac{1}{n_m} \sum \left( \frac{n_{1m}}{n_m} - y_i \right)^2 \quad (17.12)$$
subscripts, all that we'll do will be relevant for code. w

For the derivations, lets' skip the *m* subscript; all that we'll do will be relevant for node *m*.

Let's expand on the MSE formula. Recognizing that some *y<sup>i</sup>* values are zero and others are one, we can write out the sum in two parts, one for the sum of ones, and the other for the sum of zeros.

$$MSE = \frac{1}{n} \left( \sum_1^n \left( \frac{n_1}{n} - 1 \right)^2 + \sum_0^n \left( \frac{n_1}{n} \right)^2 \right) \quad (17.13)$$

$$= \frac{1}{n} \left( \sum_1 \left( \frac{-n_0}{n} \right)^2 + \sum_0 \left( \frac{n_1}{n} \right)^2 \right) \quad (17.14)$$

$$= \frac{1}{n} \left( \sum_1^n \frac{n_0^2}{n^2} + \sum_0^n \frac{n_1^2}{n^2} \right) \quad (17.15)$$

$$= \frac{1}{n} \left( n_1 \frac{n_0^2}{n^2} + n_0 \frac{n_1^2}{n^2} \right) \quad (17.16)$$

$$= \frac{n_1 n_0^2}{n^3} + \frac{n_0 n_1^2}{n^3} \quad (17.17)$$

$$= \frac{n_1 n_0^2 + n_0 n_1^2}{n^3} = \frac{(n_1 + n_0)n_1 n_0}{n^3} \quad (17.18)$$

$$= \frac{n_1 n_0}{n^2} \quad (17.19)$$

where the last equation follows from *n* = (*n*<sup>1</sup> + *n*0).

But that's almost the same as the Gini node impurity index, because that index (without the *m* subscript) is

$$Gini = 2 \frac{n_1}{n} \frac{n_0}{n} = 2 \frac{n_1 n_0}{n^2} \quad (17.20)$$

The difference is that the Gini index is multiplied by 2. That multiplication doesn't matter for finding the minimum value, so using the Gini index of node impurity or using MSE to find the best fit leads to the same result.

## **17.U2 UNDER THE HOOD: ON THE METHOD OF FINDING AN OPTIMAL THRESHOLD**

In this section we show that the optimal threshold found by minimizing expected loss is the same optimal threshold that we would find if, instead, we searched for the maximum of the cost-sensitive Youden index.

Let's start by stating the two criteria. The first one is expected loss, *E*[*loss*]. We want the threshold value that minimizes this criterion. The second one is the cost-sensitive Youden index, in which both the prevalence rate and the relative losses are entered. This we denote with letter *J*, and we want the threshold value that maximizes this criterion. We will show that the two problems lead to the same selection of the threshold value.

$$E[loss] = fp \times loss(FP) + fn \times loss(FN)$$
$$J = sensitivity + specificity \times \frac{1 - prevalence}{relcost \times prevalence}$$

In the expected loss formula, *fp* = *FP N* and *fn* = *FN <sup>N</sup>* where *N* <sup>=</sup> *TP* <sup>+</sup> *FP* <sup>+</sup> *TN* <sup>+</sup> *FN* is the total number of observations. *J* is the modified Youden index, and *relcost* = *loss*(*FN*) *loss*(*FP*) is the relative cost of a false negative to positive classification. *prevalence* = *TP*+*FN N* is the share of *y* = 1 observations, and, for future reference, <sup>1</sup> *− prevalence* <sup>=</sup> *TN*+*FP* is the share of *y* = 0 observations.

*N* First rearrange the expected loss formula as

$$E[loss] = loss(FP) \times (fp + fn \times relcost)$$

This is minimized when (*fp* <sup>+</sup> *fn × relcost*) is minimized because the threshold selection doesn't affect *loss*(*FP*).

Then realize that the sensitivity and the specificity we have in the modified Youden formula can be rewritten as

$$\begin{aligned}
 \text{sensitivity} &= \frac{TP}{TP + FN} = 1 - \frac{FN}{TP + FN} = 1 - \frac{1}{N} \frac{FN}{\frac{TP+FN}{N}} \\
 &= 1 - \frac{1}{N} \frac{FN}{\text{prevalence}} = 1 - \frac{1}{\text{prevalence}} \frac{FN}{N} \\
 &= 1 - \frac{1}{\text{prevalence}} fn \\
 \text{specificity} &= \frac{TN}{TN + FP} = 1 - \frac{FP}{TN + FP} = 1 - \frac{1}{N} \frac{FP}{\frac{TN+FP}{N}} \\
 &= 1 - \frac{1}{N} \frac{FP}{1 - \text{prevalence}} = 1 - \frac{1}{1 - \text{prevalence}} \frac{FP}{N} \\
 &= 1 - \frac{1}{1 - \text{prevalence}} fp 
 \end{aligned}$$

so that the modified Youden formula simplifies to

$$\begin{aligned} J &= \left(1 - \frac{1}{\text{prevalence}} fn\right) + \left(1 - \frac{1}{1 - \text{prevalence}} fp\right) \frac{1 - \text{prevalence}}{\text{relcost} \times \text{prevalence}} \\ &= \left(1 + \frac{1 - \text{prevalence}}{\text{relcost} \times \text{prevalence}}\right) + \frac{\text{relcost}}{\text{prevalence}} (-fn \times \text{relcost} - fp) \end{aligned}$$

This is maximized if (*−fn × relcost − fp*) is maximized, because the term in the first parentheses is not affected by the threshold choice, and, similarly, the factor *relcost thefactor prevalence* that multiplies the second parentheses is not affected by the threshold choice, either. But this is maximized when its negative is minimized, and its negative is nothing other than (*fn×relcost*+*fp*). And this is exactly where expected loss is minimized.