# **2 Preparing Data for Analysis**

**How to organize, manage, and clean data**

#### **Motivation**

What are the benefits of immunization of infants against measles? In particular, does immunization save lives? To answer that question you can use data on immunization rates and mortality in various countries in various years. International organizations collect such data on many countries for many years. The data is free to download, but it's complex. How should you import, store, organize, and use the data to have all relevant information in an accessible format that lends itself to meaningful analysis? And what problems should you look for in the data, how can you identify those problems, and how should you address them?

You want to know who the most successful managers (as coaches are also called in football, or soccer) are in the top English football league. To investigate this question, you have downloaded data on all games played in the league, as well as data on managers, including which team they worked at and when. How should you combine this data to investigate your question? Moreover, how would you uncover whether there are issues with the data that prevent linking the data and investigating it, and how would you address those issues?

Before analyzing their data, data analysts spend a lot of time on organizing, managing, and cleaning it to prepare it for analysis. This is called data wrangling or data munging. It is often said that 80% of data analysis time is spent on these tasks. Data wrangling is an iterative process: we usually start by organizing and cleaning our data, then start doing the analysis, and then go back to the cleaning process as problems emerge during analysis.

This chapter is about preparing data for analysis: how to start working with data. First, we clarify some concepts: types of variables, types of observations, data tables, and datasets. We then turn to the concept of tidy data: data tables with data on the same kinds of observations. We discuss potential issues with observations and variables, and how to deal with those issues. We describe good practices for the process of data cleaning and discuss the additional challenges of working with Big Data.

This chapter includes three case studies. The first one, **Finding a good deal among hotels: data preparation**, continues to work towards finding hotels that are underpriced relative to their location and quality. In this chapter, the case study illustrates how to find problems with observations and variables and how to solve those problems. It uses the hotels-vienna dataset. The second case study, **Identifying successful football managers**, combines information on English football (soccer) games and managers, using the football dataset. We'll use this data in a case study in Chapter 24 to uncover whether replacing football managers improves team performance. This case study illustrates linking data tables with different kinds of observations, problems that may arise with such linkages, and their solutions. The third case study, **Displaying immunization rates across countries**, illustrates how to store multi-dimensional data. It uses the world-bank-immunization dataset. We'll use this data in a case study to investigate whether immunization saves lives, in Chapter 23.

#### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* understand types of variables and observations;
- *•* organize data in a tidy way;
- *•* clean the data: identify and address problems with observations and variables;
- *•* create a reproducible workflow to clean and organize data;
- *•* document data cleaning and understand such documentation.

## **2.1 Types of Variables**

Data is made up of observations and variables. Observations are the units for which the information is collected (customers, countries, days when an asset is traded). Variables contain the information (income, size, price). Variables take on specific values. The name variable comes from the fact that they have more than one value: the values vary across observations.

We first discuss the various kinds of variables, and the following sections will discuss the various kinds of observations. We describe types of variables by what kind of information they capture and how the values of the variable are stored in the data. It is useful to understand the variable types as they help explain what we can do with the variables. Sometimes statistical software also asks data analysts to specify the type of each variable.

**Quantitative variables** are born as numbers, and they are stored as numbers, in numeric format. Typically, they can take many values. Examples include prices, numbers of countries, costs, revenues, age, distance. Date and time are special cases of quantitative variable. They are often measured in specific scales and stored in a specific date/time format.

**Qualitative variables**, also called **categorical variables** or **factor variables**, are not born as numbers. Instead, their values have a specific interpretation, typically denoting that the observation belongs to a category. Types or brands of products, name of countries, highest levels of education of individuals are examples. Most often, qualitative variables have few values, but sometimes they have many values. A special type of qualitative variable has the sole purpose of identifying observations – they are identifiers, or ID variables. With many observations, an ID variable has many values. (We introduced ID variables earlier in Chapter 1, Section 1.1.)

Finally, quantitative variables are also called **continuous** and qualitative variables are also called **discrete** variables. These names come from mathematics, where a continuous variable have values without gaps, while a discrete variable can have specific values only, with gaps in-between. These labels are a little misleading for real data where few variables are measured in a truly continuous way because of integer units of measurement (dollars, thousand dollars, kilometers, and so on).

The values of qualitative variables are sometimes stored as text, describing the categories. Text in data is also called a **string**. Most data analysts prefer storing qualitative variables as numbers. In that case each number should correspond to a category, and value labels show this correspondence, giving the meaning of each number value. For example, the brand of chocolate chosen by a chocolate customer, a qualitative variable, may be stored as string with the name or abbreviation of the brand, or as a number with appropriate labels (e.g., 1 = Lindt, 2 = Godiva).

**Binary variables** are a special case of qualitative variable: they can take on two values. Most often the information represented by binary variables is a yes/no answer to whether the observation belongs to some group. Examples include whether the respondent to a survey is female or not, whether a firm is in the manufacturing sector or not. For the purpose of data analysis it is best to have them take values 0 or 1: 0 for no, 1 for yes. Binary variables with 0/1 values are also called **dummy variables** or **indicator variables**.

In terms of measurement scale, data analysts often distinguish four types of data: nominal, ordinal, interval, and ratio. These may be thought as refinements of the qualitative/quantitative classification.

- *•* **Nominal variables** are qualitative variables with values that cannot be unambiguously ordered. Examples include the chocolate brand names a costumer purchased or headquarter cities for chocolate makers. Individual decision makers may have some ordering of these options, but there is no universally agreed ranking of all options for these types of variables.
- *•* **Ordinal** or **ordered variables** take on values that are unambiguously ordered. All quantitative variables can be ordered; some qualitative variables can be ordered, too. Examples include subjective health measures (whether someone rates their health as poor, fair, good, very good, or excellent) or the strength of an opinion (e.g., whether one strongly agrees, agrees, disagrees, or strongly disagrees with a statement).
- *•* **Interval variables** have the property that a difference between values means the same thing regardless of the magnitudes. All quantitative variables have this property, but qualitative variables don't have this property. A one degree Celsius difference in temperature is the same when 20 is compared with 21 or 30 is compared with 31. A one dollar price difference of \$3 versus \$4 is the same as \$10 versus \$11.
- *•* **Ratio variables**, also known as **scale variables**, are interval variables with the additional property that their ratios mean the same regardless of the magnitudes. This additional property also implies a meaningful zero in the scale. Many but not all quantitative variables have this property. Measures of length, elapsed time, age, value, or size are typically ratio variables. Zero distance is unambiguous, and a 10 km run is twice as long as a 5 km run. A used car sold for zero dollars costs nothing unambiguously, and a used car sold for 8000 dollars is twice as expensive as one sold for 4000 dollars. An example of an interval variable that is not a ratio variable is temperature: 20 degrees is not twice as warm as 10 degrees, be it Celsius or Fahrenheit.

Often, the raw data already has variables that fall into the groups described above, and they are ready for cleaning and then analysis. Sometimes, though, variables need to be created from the information we access. That may be challenging. Such difficult cases include texts, pictures, voice, and videos. For example, variables that we may want to create from text are the frequency of specific words or the proportion of positive or negative adjectives. Working with such information is a fast developing branch of data science, but it's beyond the scope of our textbook.

#### **Review Box 2.1 Types of variables**

- *•* Qualitative (factor, categorical) variables have few values, often denoting a category to which the observation belongs. They may be nominal or ordered.

- *•* Binary (dummy) variables are a special case of qualitative variable, with only two values; it's best to have those as 0 and 1.
- *•* Quantitative (numeric) variables are born as numbers and can take many values that are meaningful in themselves. They are always interval variables with meaningful differences, and sometimes they are ratio variables.

### **2.2 Stock Variables, Flow Variables**

Before turning to observations, let's consider one more way we can distinguish quantitative variables. In business, economics, and policy analysis we often work with quantities that could measure a flow or capture a stock.

**Flow variables** are results of processes during some time. Typically, they are the result of activities over time. The textbook example of a flow variable is the amount of water in a river that flowed through a reservoir gate yesterday; economic examples include sales of chocolate last month and government deficit last year.

**Stock variables** refer to quantities at a given point in time. Often, they are a snapshot of a business, a market, an economy, or a society. The textbook example is the amount of water in a reservoir at 8 a.m. this morning. Economic examples include the inventory of chocolate in a shop at the end of last month, or the amount of government debt at the end of last year.

The importance of distinguishing flow and stock variables comes from how we typically work with them. For example, their meaningful aggregation differs: often, flow variables are summed (monthly sales to annual sales); stock variables are averaged (average inventory at the end of each month last year). But flow and stock variables may be related: the difference between stocks at different points in time are often related to flow variables. For example, the difference between inventories of a chocolate factory at the end of this month and the end of last month is the difference between chocolate production and chocolate sales during last month, two flow variables.

Not every quantitative variable is either flow or stock: counterexamples include price and distance. But when a variable is either a flow or a stock, it may be important to keep that in mind.

#### **2.3 Types of Observations**

Just as it makes life easier to distinguish various kinds of variables, it makes sense to introduce concepts for types of observations. Recall that observations are the rows of a data table (Chapter 1, Section 1.1). But in different data tables observations may mean very different things. Those "things" are related to the actual physical or legal entities, or dimensions, our data is about, such as companies, individuals, days, or transactions. There are two main entity types in economic data analysis: crosssectional entities and time series entities. These may result in data with cross-sectional observations, time series observations, or observations that have both a cross-sectional and a time series dimension (Table 2.1).

In **cross-sectional data** (**xsec data**), observations are cross-sectional entities, such as people, firms, or countries. Such entities are also called cross-sectional units. In xsec data, each variable refers to the same time across units (same month, same year). Cross-sectional units are denoted by index *i*, so that *x<sup>i</sup>* refers to variable *x* for cross-sectional unit *i*. The ID variable in cross-sectional data tables should identify each cross-sectional unit.

In **time series data** (**tseries data**), observations are different points or intervals in time, such as closing time of the stock market, or the duration of a calendar year. These time series entities are also called time periods. In tseries data, all observations refer to the same entity (person, firm, country), and they are different in terms of the time period of observation. Time series observations are denoted by index *t*. The ID variables in time series data denote the time period of observation.

Time periods are characterized by their **time series frequency**, also called periodicity. Time series frequency is the time difference between observations. Time series frequency may be yearly, monthly, weekly, daily, hourly, and so on. Time series frequency is lower if observations are less frequent; time series frequency is higher if the observations are more frequent. For example, yearly data is of lower frequency than monthly data; weekly data is of higher frequency than monthly data.

Time series frequency may also be irregular. For example, adjacent observations may refer to times of transactions, separated by as much time as happens to pass between the transactions. In fact most frequencies have some irregularities: years and months may have different numbers of days, or the effective time relevant for the variable may be different (such as the number of working days in a year to produce GDP in a country or the number of working hours in a month to produce output at a company). Whether and how one should address such irregularities is to be decided on a case by case basis.

Multi-dimensional data have observations across multiple dimensions. The most common multidimensional data is **cross-section time series data** – also called **xt data**, **longitudinal data**, or **panel data**. xt data include multiple cross-sectional units observed multiple times. Examples include yearly financial data on all companies in a country, weekly sales at various retail stores, or quarterly macroeconomic data on various countries.

Observations in xt data are one unit observed in one time period. Typically, observations in xt data are referred to using two indices – *i* for the cross-section and *t* for the time series – so that *xit* denotes variable *x* for xsec unit *i* at time *t*.

**Table 2.1** Types of observation

| Observation type Observations ID variable | Example                    |
|-------------------------------------------|----------------------------|
| x i : different cross-sectional           |                            |
| units observed at same time               |                            |
| Identifies                                | each                       |
|                                           | People, companies,         |
|                                           | countries observed in the  |
|                                           | same year/month            |
| Time series                               |                            |
| x t : same cross-sectional unit           |                            |
| observed at different time                |                            |
| Identifies                                | each                       |
| time                                      | period                     |
|                                           | A single person/           |
|                                           | company/country observed   |
|                                           | at different times         |
| time series (xt,                          |                            |
| longitudinal, or                          |                            |
| x it multiple cross-sectional             |                            |
| units observed across                     |                            |
| multiple time periods                     |                            |
| One ID                                    | identifies                 |
| units;                                    | one ID                     |
| identifies                                | time                       |
|                                           | Retailer stores observed   |
|                                           | weekly, countries observed |

# **2.4 Tidy Data**

After learning about types of variables and observations, let's introduce some concepts on how data is, or should be, organized. A useful guide to organize and storing data is the **tidy data** approach. In this section we'll introduce the principles of tidy data organization.

Data is stored in one or more **data tables**, each consisting of rows of observations and columns of variables. A **dataset** may consist of a single data table or multiple data tables that are related. In short, the tidy data approach prescribes that:

- 1. In a data table, each observation forms a row.
- 2. In a data table, each variable forms a column.
- 3. Each kind of observation forms a data table.

The last point means that when the dataset has information on different kinds of observations made up of different kinds of entities, the information on them should be stored in different data tables. For example, a dataset on customer purchases of various products may include a data table on customers (their age, income, and so on), a data table on products (type, brand, price, quality indicators), and a data table on purchase events (which customer purchased which product when).

We introduced ID variables earlier, in Section 2.1. They are especially important for datasets with multiple data tables. To keep track of entities within and across data tables, each kind of entity should have its own ID variable, and that should be stored in each data table with information on that kind of entity. The purpose of an ID variable is to uniquely and unambiguously identify each entity in the data table as well as across data tables in a dataset.

Consider our example of a dataset with three data tables, the first one on customers and their characteristics, the second one on products and their characteristics, and the third one on purchase events. Customers need to have their ID that identifies them in the first and the third data table; products need to have their ID that identifies them in the second and the third data table; the third data table should have yet one more ID variable that identifies the event of purchase.

The tidy data approach prescribes that data tables should have one observation in one and only one row. It's a simple principle, but various issues may arise in practice. Sometimes there are nonobservation rows in the data table. These should be erased. If such rows contain important information they should be stored in some other way, e.g., in the data documentation. One potential exception is the header row that contains the names of the variables. In spreadsheet and text format, the header occupies the first row in the data table. When read into statistical software, this header row becomes a separate object so that when we look at the data table, the first row is the first observation.

The tidy data approach has many advantages. It offers a simple guiding principle to organize all kinds of data, including complicated datasets with many data tables. Working with data, such as coding and recoding variable types or generally resolving issues with observations and variables, is easier with **tidy data tables**. Tidy data tables are also transparent, which helps other users to understand them and work with them. Moreover, tidy data can be extended easily. New observations are added as new rows; new variables as new columns.

Data tables are a fundamental unit of data analysis. All processes of cleaning and analyzing are best done within tidy data tables. For the actual analysis, data analysts create a new data table from those tidy data tables. This new data table is called a **workfile**. With a tidy dataset including multiple data tables, this requires combining variables from those multiple data tables, with the help of appropriate ID variables. We will discuss the details of this process in the next few sections.

# **2.A1 CASE STUDY – Finding a Good Deal among Hotels: Data Preparation**

#### *Types of variables, tidy data table*

Let us continue our case study from the previous chapter. Recall that the question of the case study is to find a good deal among hotels in a particular European city on a particular night. We collected the data from the web, which we call the hotels-vienna dataset. The dataset consists of information on hotels that have an available room for a weekday night in November 2017. We have 428 observations in the dataset. In this chapter we'll learn how to start working with this data. Before doing so, let's consider its most important variables.

The first variable is a number that denotes each hotel. We created these numbers to replace the names of the hotels for confidentiality reasons. It is a qualitative and nominal variable stored in numeric format. A particular value has no meaning besides identifying a particular hotel. This variable is our identifier (ID).

The type of accommodation is another qualitative and nominal variable. It denotes whether the hotel is in fact a hotel, or a hostel, an apartment-hotel, and so on.

Important quantitative variables are the hotel's price and its distance from the city center. Both are stored as numeric variables and are measured in a ratio scale.

Stars is a qualitative variable, and an ordinal one. To earn stars, hotels need to satisfy certain criteria. More stars mean more criteria checked. Stars have values of 1, 2, …, 5, and there are some in-between values, too (2.5, 3.5, 4.5).

Customer rating was originally collected as an ordered qualitative variable, 1 through 5. This allowed the price comparison site to compute the average customer rating. The variable in our data is the average of those individual ratings. It is a number with many values, so we treat it as a quantitative variable. However, we need to keep in mind that its source is an ordered qualitative variable, thus the same difference may mean different things at different levels (4.2 versus 4.0 is not the same as 3.2 versus 3.0).

The number of ratings that were used for this average is a quantitative variable, and a ratio variable with a meaningful zero.

Table 2.2 summarizes the types of these variables and gives an example of each from the actual data.

**Table 2.2** List of the variables in the hotels-vienna dataset

| Variable name              | Type                            | Example value |
|----------------------------|---------------------------------|---------------|
| ID (hotel identifier)      | qualitative, nominal            | 21897         |
| accommodation type         | qualitative, nominal            | hotel         |
| price                      | quantitative                    | 81            |
| distance                   | quantitative                    | 1.7           |
| star                       | qualitative, ordered            | 4             |
| average customer rating    | assumed quantitative, based on  |               |
|                            | a qualitative, ordered variable |               |
| number of customer ratings | quantitative                    | 189           |

The data is stored as tidy data. Its rows are observations, its columns are the variables, and this table contains one kind of observations, hotels. The data table in Table 2.3 shows a few rows and columns of a data table, using the hotels-vienna dataset.

| <b>Table 2.3</b> A simple tidy data table |                 |              |                          |
|-------------------------------------------|-----------------|--------------|--------------------------|
|                                           |                 |              | <b>Variables/columns</b> |
|                                           | <b>hotel_id</b> | <b>price</b> | <b>distance</b>          |
| Observations/rows                         | 21897           | 81           | 1.7                      |
|                                           | 21901           | 85           | 1.4                      |
|                                           | 21902           | 83           | 1.7                      |

**Source:** hotels–vienna dataset. Vienna, November 2017 weekday. N=428, of which 264 are hotels.

# **2.5 Tidy Approach for Multi-dimensional Data**

Multi-dimensional data may be stored in more than one way in data tables. Let us focus on xt data (cross-section time series data).

The tidy approach recommends storing xt data in a data table with each row referring to one crosssectional unit (*i* ) observed in one time period (*t*). Thus, one row is one observation (*it*). This is called the **long format for xt data**. The first row is the first time period of the first cross-sectional unit. The next row is the same cross-sectional unit observed in the next time period. After the last time period observed for this cross-sectional unit, the next row in the data table is the first time period for the next cross-sectional unit. Correspondingly, observations in xt data are identified by two ID variables, one for each cross-sectional unit and one for each time period.

An alternative, but not tidy, way of storing multi-dimensional data is called the **wide format for xt data**. Here one row would refer to one cross-sectional unit, and different time periods are represented in different columns. Thus, there are as many columns for each variable as the number of time periods in the data. Here each observation is a different cross-sectional unit to be identified by the cross-sectional identifier *i*. Time should be "identified" in the names of the variables.

Sometimes doing analysis is easier with wide format, especially if there are only a few time periods. However, it is good practice not to store data in wide format. Instead, the tidy approach prescribes storing multi-dimensional data in long format and transforming it for analysis when necessary. The advantages to the long format for xt data are transparency and ease of management. It is straightforward to add new observations to long format tables, be those new cross-sectional units or new time periods, and it is easier to transform and clean variables.

# **2.B1 CASE STUDY – Displaying Immunization Rates across Countries**

#### *Tidy tables*

As an example, consider an xt panel of countries with yearly observations, downloaded from the World Development Indicators data website maintained by the World Bank. We'll use this world-bank-immunization dataset in Chapter 23, Section 23.B1 where we'll try to uncover the extent to which measles immunization saves the lives of children. Here we illustrate the data structure focusing on the two ID variables (country and year) and two other variables, immunization rate and GDP per capita.

Table 2.4 shows parts of this xt panel data table in long format. Table 2.5 shows the same part of this xt panel data table, but now in wide format. We can see the main difference: in the long format we have multiple rows for a country, as each country is shown three times for the three years we cover. We can also see the advantage of the long and tidy format: if we were to add a new variable such as population, it would be simply adding a new column.

| Table 2.4 Country | Country–year panel on immunization Year | and GDP per capita – imm | tidy, long data table gdppc |
|-------------------|-----------------------------------------|--------------------------|-----------------------------|
| India             | 2015                                    | 87                       | 5743                        |
| India             | 2016                                    | 88                       | 6145                        |
| India             | 2017                                    | 88                       | 6516                        |
| Pakistan          | 2015                                    | 75                       | 4459                        |
| Pakistan          | 2016                                    | 75                       | 4608                        |
| Pakistan          | 2017                                    | 76                       | 4771                        |

**Note:** Tidy (long) format of country–year panel data, each row is one country in one year. imm: rate of immunization against measles among 12–23-month-old infants. gdppc: GDP per capita, PPP, constant 2011 USD.

**Source:** world-bank-immunization dataset. 2015–17. N=573.

| <b>Table 2.5</b> Country–year panel on immunization and GDP per capita – wide data table |                |                |                |                  |                  |                  |
|------------------------------------------------------------------------------------------|----------------|----------------|----------------|------------------|------------------|------------------|
| <b>Country</b>                                                                           | <b>imm2015</b> | <b>imm2016</b> | <b>imm2017</b> | <b>gdppc2015</b> | <b>gdppc2016</b> | <b>gdppc2017</b> |
| India                                                                                    | 87             | 88             | 88             | 5743             | 6145             | 6516             |
| Pakistan                                                                                 | 75             | 75             | 76             | 4459             | 4608             | 4771             |

**Note:** Wide format of country–year panel data, each row is one country, different years are different variables. imm: rate of immunization against measles among 12–23-month-old infants. gdppc: GDP per capita, PPP, constant 2011 USD.

**Source:** world-bank-immunization dataset. 2015–17. N=191.

# **2.6 Relational Data and Linking Data Tables**

After discussing how to organize and store data in tidy data tables with appropriate ID variables, we turn to how to combine such tables into a workfile. Sometimes, with complex data, that can be challenging. We may have macroeconomic data on many countries in many years, geographic information on the same countries for continents with many countries that is the same across time, and variables describing the global economy in each year that are the same for all countries. As another example, we may have data on companies and their managers, with some variables describing companies that may change through time, other variables describing the characteristics of managers that don't change, and data that tell us which manager worked for which company and when.

**Relational data** (or relational database) is the term often used for such datasets: they have various kinds of observations that are linked to each other through various relations.

Data analysts clean and describe the data tables one by one in a tidy relational dataset. Then, to actually work with such data, they combine the variables they need from the various data tables to form a single data table, their workfile. Sometimes they use all variables from all data tables to create the workfile. More often, they pick certain variables from each data table and work with those only. In either case, data analysts need appropriate ID variables to find the same entities across data tables.

The process of pulling different variables from different data tables for well-identified entities to create a new data table is called **linking**, **joining**, **merging**, or **matching** data tables.

To do so, data analysts start with one data table, and they merge with it observations from another data table. The most straightforward linkage is one-to-one (1:1) matching: merging tables with the same type of observations. For example, a data table with customers as observations with their age and income as variables may be merged with another data table on customers with a variable describing how they rated their last visit to the retail store. As another example, a country–year data table with population as a variable may be merged with another country–year data table with GDP per capita as a variable.

Other times we may want to do many-to-one (m:1) matching. For example, we may want to link average family income in zip code locations, a data table with observations on zip codes, to a data table with customers as observations whose zip code of residence is a variable. In the customer-level data table multiple customers may live in the same zip code area, thus the same zip code information may be merged with many customers. As another example, a data table with country–year observations with macro data may be merged with a data table with countries as observations and area as a variable. Here many country–year observations on the same country are merged with the same country observation.

An alternative is one-to-many (1:m) matching. One-to-many matching can be thought of as the same as many-to-one (m:1) matching but changing the order of the data tables: starting with the data table with the more aggregated observations (zip codes, countries) and merging with it the observations from the other dataset (customers, country–year observations).

The most complex case is many-to-many (m:m) matching: one observation in the first table may be matched with many observations in the second table, and an observation in the second data table may be matched with many observations in the first data table. In such an instance, we may need to have a separate table that connects IDs. For example we may want to link information on companies and information on managers. Each company may have had more than one manager during the time span of our data; each manager may have worked for more than one company. In such complicated cases, we often need to think a bit and rephrase the problem as a set of 1:m and m:1 matching problems.

When merging two data tables, be that 1:1, 1:m, m:1, or m:m matching, data analysts may be able to link all observations or only some of them. The latter may happen in two ways: observations in the first data table have no matching observations in the second data table, or observations in the second data table have no matching observations in the first data table. Depending on their goals, data analysts may keep all observations whether matched and unmatched, or they may keep matched observations only.

#### **Review Box 2.2 Tidy data tables**

- 1. In tidy data tables, each observation is a row and each column is a variable.
- 2. Multi-dimensional data may need to be reformatted to a tidy data version, with ID variables for each dimension (such as country and year).
- 3. In relational datasets, a set of tidy data tables can be linked via appropriate ID variables.

# **2.C1 CASE STUDY – Identifying Successful Football Managers**

#### *Question and data*

In this case study, we are interested to identify the most successful football managers in England. We'll extend this case study to focus on the impact of replacing managers later, in Chapter 24. We combine data from two sources for this analysis, one on teams and games, and one on managers. Our focus in this chapter is how to combine the two data sources and what problems may arise while doing so.

Before we start, let us introduce some concepts. We will talk about football, called soccer in the USA and a few other countries. In England and some other countries, coaches are called managers – as they take on managerial duties beyond coaching. We will focus on the English Premier League (EPL, for short) – the top football division in England. A season runs for about 9 months, from mid-August to mid-May, and the league consists of 20 teams each season.

Our data cover 11 seasons of EPL games – 2008/2009 to 2018/2019 – and come from the publicly available Football-Data.co.uk website. At the end of every season, some teams are relegated to the second division, while some are promoted to join the EPL from the second division. In this 11-season long period, some teams feature in all seasons (such as Arsenal, Chelsea, or Manchester United), while others play in the EPL just once (such as Cardiff).

Each observation in the data table is a single game. Key variables are the date of the game, the name of the home team, the name of the away team, the goals scored by the home team, and the goals scored by the away team. Each team features 19 times as "home team" and 19 times as "away team." We have 380 rows for each season. With 11 seasons, the total number of observations is 4180. A small snippet of the data is presented in Table 2.6.

Is this a tidy data table? It is; each observation is a game, and each game is a separate row in the data table. Three ID variables identify each observation: date, home team, away team. The

**Table 2.6** Football game results – game-level data

| Date       | Home     | team   | Away team    | Home goals | Away goals |
|------------|----------|--------|--------------|------------|------------|
| 2018-08-19 | Brighton |        | Man United   | 3          | 2          |
| 2018-08-19 | Burnley  |        | Watford      | 1          | 3          |
| 2018-08-19 | Man      | City   | Huddersfield | 6          | 1          |
| 2018-08-20 | Crystal  | Palace | Liverpool    | 0          | 2          |

| Table 2.6 (cont.)       |           |            |            |
|-------------------------|-----------|------------|------------|
| Date Home team          | Away team | Home goals | Away goals |
| 2018-08-25 Arsenal      | West Ham  | 3          | 1          |
| 2018-08-25 Bournemouth  | Everton   | 2          | 2          |
| 2018-08-25 Huddersfield | Cardiff   | 0          | 0          |

**Note:** One observation is one game.

**Source:** football dataset. English Premier League, all games, 11 seasons from 2008/9

through 2018/9. N=4180.

other variables describe the result of the game. From the two scores we know who won, by what margin, how many goals they scored, and how many goals they conceded.

But there is an alternative way to structure the same data table, which will serve our analysis better – in this data table, each row is a game played by a team. It includes variables from the perspective of that team: when they played, who the opponent was, and what the score was. That is also a tidy data table, albeit a different one. It has twice as many rows as the original data table: 38 weeks x 20 teams = 760 observations per season, 8360 observations in total.

Table 2.7 shows a small part of this tidy data table. Each game appears twice in this data table, once for each of the playing team's perspectives. For each row here we had to introduce a new variable to denote whether the team at that game was the home team or the away team. Now we have two ID variables, one denoting the team, and one denoting the date of the game. The identity of the opponent team is a qualitative variable.

**Table 2.7** Football game results – team–game-level data

| Table      | 2.7 Football | game         | results –    | team–game-level | data     |       |        |
|------------|--------------|--------------|--------------|-----------------|----------|-------|--------|
|            |              |              | Opponent     |                 | Opponent | Home/ |        |
| Date       |              | Team         | team         | Goals           | goals    | away  | Points |
| 2018-08-19 |              | Brighton     | Man United   | 3               | 2        | home  | 3      |
| 2018-08-19 |              | Burnley      | Watford      | 1               | 3        | home  | 0      |
| 2018-08-19 | Man          | City         | Huddersfield | 6               | 1        | home  | 3      |
| 2018-08-19 | Man          | United       | Brighton     | 2               | 3        | away  | 0      |
| 2018-08-19 |              | Watford      | Burnley      | 3               | 1        | away  | 3      |
| 2018-08-19 |              | Huddersfield | Man City     | 1               | 6        | away  | 0      |

**Note:** One observation is one game for one team.

**Source:** football dataset. English Premier League, all games, 11 seasons from 2008/9 through 2018/9. N=8360.

Our second data table is on managers. We collected data on the managers from Wikipedia. One row is one manager–team relationship: a job spell by a manager at a team. So each manager may feature more than once in this data table if they worked for multiple teams. For each observation, we have the name of the manager, their nationality, the name of the team (club), the start time of the manager's work at the team, and the end time. Table 2.8 lists a few rows.

**Table 2.8** Football managers - spells at teams

| Name   |          | Nat.    | Club      |        | From |      |      | Until    |     |      |
|--------|----------|---------|-----------|--------|------|------|------|----------|-----|------|
| Arsene | Wenger   | France  | Arsenal   |        | 1    | Oct  | 1996 | 13       | May | 2018 |
| Unai   | Emery    | Spain   | Arsenal   |        | 23   | May  | 2018 | Present* |     |      |
| Ron    | Atkinson | England | Aston     | Villa  | 7    | June | 1991 | 10       | Nov | 1994 |
| Brian  | Little   | England | Aston     | Villa  | 25   | Nov  | 1995 | 24       | Feb | 1998 |
| John   | Gregory  | England | Aston     | Villa  | 25   | Feb  | 1998 | 24       | Jan | 2002 |
| Dean   | Smith    | England | Aston     | Villa  | 10   | Oct  | 2018 | Present* |     |      |
| Alan   | Pardew   | England | Crystal   | Palace | 2    | Jan  | 2015 | 22       | Dec | 2016 |
| Alan   | Pardew   | England | Newcastle |        | 9    | Dec  | 2010 | 2        | Jan | 2015 |

**Note:** Managers in EPL. One observation is a job spell by a manager at a team. \* As of September 2019. **Source:** football dataset. N=395.

As we can see, some managers had a long spell, others a shorter spell at teams. Some managers coached more than one team: Alan Pardew, for instance, worked for both Crystal Palace and Newcastle. We have 395 observations for 241 managers.

So we have a relational dataset. It has one data table with team–game observations, and one data table with manager–team observations. The first data table contains dates for the games; the second data table contains the start dates and end dates for the time each manager worked for each team. To work with the information in the two data tables together, we need to create a workfile, which is a single data table that is at the team–game level with the additional variable of who the manager was at the time of that game.

We have all the information to link managers to team–games: which manager was in charge at the time a team played a game. But creating that linkage is not straightforward. We discuss some of the problems and its solutions in the next section, and we'll return to our case study afterwards.

# **2.7 Entity Resolution: Duplicates, Ambiguous Identification, and Non-entity Rows**

In many data tables that we start working with, we may observe strange things: the ID variable is not unique when it should be, we appear to have multiple observations with different ID variables for entities that should be the same, or we may have rows that are not for the kinds of entities we want. These are issues with the entities in the data table. Before doing any meaningful analysis, such issues need to be resolved, to the extent it is possible. That process is called **entity resolution**.

One potential issue is having **duplicate observations**, or, simply, **duplicates**, in the data table. Duplicates appear when some entities that should be a single observation appear more than once in the data table. While the name suggests two appearances, it may refer to three or more appearances as well. Duplicates may be the result of human error (when data is entered by hand), or the features of the data source (e.g., data scraped from classified ads with some items posted more than once). When possible, duplicates need to be reduced to a single observation.

In the simplest case, duplicates are perfect: the value of all variables is the same. In such cases we have to delete the duplicates and leave one data row for each observation only. In more difficult cases, the value of one or more variables is different across data rows that appear to correspond to the same observation. Then, we have to make a decision about whether to keep all observations or select one, and if the latter, which value to keep – or maybe create a new value, such as the average.

A related, but conceptually different issue is to have **ambiguous identification**: the same entity having different IDs across different data tables. The task here is to make sure that each entity has the same ID across data tables. That is necessary to link them properly. Entities are frequently identified by names. Unfortunately, though, names may cause issues for two main reasons: they are not unique (more than one person may be called John Smith), and different data tables may have different versions of the same name (e.g., middle names sometimes used, sometimes not: Ronald Fisher, Ronald A. Fisher, and Sir Ronald Aylmer Fisher is the same person, a famous statistician). This task is called **disambiguation**: making identification of entities not ambiguous.

Yet another issue is having non-entity observations: rows that do not belong to an entity we want in the data table. Examples include a summary row in a table that adds up variables across some entities. For example, a data table downloaded from the World Bank on countries often includes observations on larger regions, such as Sub-Saharan Africa, or the entire World, and they are included just like other rows in the data table together with the rows for individual countries. Before any meaningful analysis can be done, we need to erase such rows from the data table.

The important message is this: assigning unique IDs is important. As a ground rule, we should avoid names as ID since people or firm names are not unique (remember, even the two authors have the same first name) and can be frequently misspelled. Using numerical ID variables is good practice.

Finally, note that, very often, there is no single best solution to entity resolution. We may not be 100% certain if different rows in the data table belong to the same real-life observation or not. Moreover, often it is not evident what to do when different values of a variable show up for the same real-life observation. As a result, our clean data table may end up not really 100 percent clean. But that is all right for the purpose of data analysis. Data analysts have to learn to live with such imperfections. When the magnitude of the problem is small, it is unlikely to have a substantial effect on the results of our subsequent analysis. When the magnitude of the problem is large, we may have to try different versions of solving it, and see if they have an effect on the results of our analysis.

### **2.C2 CASE STUDY – Identifying Successful Football Managers**

#### *Entity resolution*

Let us look at data issues for the football manager case study and see if we need to resolve entities. Indeed, the data does have ambiguous entities that we need to deal with. For instance, consider Manchester City and Manchester United, the two major football teams from the city of Manchester. When we looked through official sites, news reports, and datasets, we could find many different versions of how teams were named, as summarized in Table 2.9. Entity resolution here is defining unique IDs and deciding which names do actually belong to the same team.

| Table | 2.9 Different | names  | of         | football teams in Manchester, UK |
|-------|---------------|--------|------------|----------------------------------|
| Team  | ID Unified    | name   | Original   | name                             |
| 19    | Man           | City   | Manchester | City                             |
| 19    | Man           | City   | Man        | City                             |
| 19    | Man           | City   | Man.       | City                             |
| 19    | Man           | City   | Manchester | City F.C.                        |
| 20    | Man           | United | Manchester | United                           |
| 20    | Man           | United | Manchester | United F.C.                      |
| 20    | Man           | United | Manchester | United Football Club             |
| 20    | Man           | United | Man        | United                           |

**Source:** Various sources including source for the football dataset.

For the manager names, we sometimes see one or more space characters in the name, and sometimes we don't see them. Another issue is whether and how accents are included in names, such as "Arsène Wenger", a former manager of Arsenal. On a very few occasions, the manager's name may be missing. One example is that there are no records for the team Reading for mid-March 2013. In our case this comes from a caretaker manager who somehow was not recorded. In such cases we can create a separate ID, with the name missing.

Having made these corrections and combined the datasets, we can create unambiguous ID variables for teams in the first data table and managers and teams in the second data table. With these ID variables and the dates of the games and the date for the managers' job spells, we can create a workfile by joining the managers data table to the team–games data table of the appropriate date. This procedure is not straightforward, and it can be done in multiple ways. You are invited to check our code on the textbook website to see one way to do it.

With the workfile at hand, we can describe it. The workfile has 8360 team–game observations: in each of the 11 seasons, 20 teams playing 38 games (19 opponent teams twice; <sup>11</sup>*×*<sup>20</sup>*×*<sup>19</sup>*×*<sup>2</sup> <sup>=</sup> 8360). For these 11 seasons, we have 124 managers in the data.

From this case study, we learned that entity resolution, having the data structured right, and having proper ID variables are essential when working with relational data. Only with clearly identified teams and managers can we hope to match managers to teams and the games they play.

# **2.8 Discovering Missing Values**

With tidy data and no issues with entities to resolve, we can turn our attention to the actual content of variables. And there may be issues there, too. A frequent and important issue with variables is **missing values**. Missing values mean that the value of a variable is not available for some observations. They present an important problem, for three main reasons.

First, missing values are not always straightforward to identify, and they may be mistakenly interpreted as some valid value. That is not a problem when missing values are represented by a specific character in the data, such as "NA" (for "not available"), a dot ".", or an empty space "". Statistical software recognizes missing values if stored appropriately. Sometimes, however, missing values are recorded with number values, outside the range (e.g., 0 for no, 1 for yes, 9 for missing). Such values need to be replaced with a value that the software recognizes as missing. Identifying missing values and storing them in formats recognizable by the statistical software is always a must. It should be the first step for dealing with missing values, and it needs to be done even if it affects one single observation.

The second issue with missing values is that they mean fewer observations in the data with valid information. As we shall see in subsequent chapters, the number of observations is an important determinant of how confidently we can generalize our results from the particular dataset to the situation we truly care about. When a large fraction of the observations is missing for an important variable in the analysis, we have a lot fewer observations to work with than the size of the original dataset.

The magnitude of the problem matters in two ways: what fraction of the observations is affected, and how many variables are affected. The problem is small if values are missing for one or two variables and only a few percent of the observations for each variable. The problem is bigger the larger fraction is missing and/or the more variables affected. For an example with small missing rates of many variables, consider a dataset on 1000 people with 50 variables that aim to capture personality characteristics. For each of these variables, 2% of the observations have missing values – i.e., we do not have information on a given characteristic for 20 of the 1000 people. Suppose, moreover, that for each variable on personal characteristics, the occurrence of missing values is independent across variables. In this case we end up with as few as 360 people with valid values for all 50 variables, which is 36% of the original number of observations (0.98 raised to the power of 50 = 0.36). This is a large drop even though each missing rate is tiny in itself.

The third issue is potential **selection bias**. One way to think about missing values is that they lead to a dataset used for the analysis that covers fewer observations than the entire dataset. We discussed coverage earlier in Chapter 1, Section 1.3. As always, when coverage is incomplete, an important question is whether this smaller sample represents the larger dataset. When the missing observations are very similar to the included ones, thus there is no selection bias, we say that the observations are **missing at random**.

How can we tell whether values are missing at random or there is selection bias? The two approaches that work for assessing whether a sample represents a population work here as well: benchmarking and understanding the selection process.

**Benchmarking** means comparing the distribution of variables that are available for all observations. Think of missing values of a variable *y*. Then benchmarking involves comparing some statistics, such as the mean or median (see more in Chapter 3, Section 3.6) of variables *x*, *z*, …, each of which is thought to be related to variable *y*, in two groups: observations with missing *y* and observations with non-missing *y*. If these statistics are different, we know there is a problem.

Understanding the selection process requires knowing how the data was born and a good understanding of the content of the variables. In some other cases, missing is really just that: no information. Then we should understand why it is so – e.g., why some respondents refused to answer the survey question, or why some companies failed to report a value. However, in some cases missing doesn't really mean missing but zero, only the value zero was not filled in for the relevant observations. For example, a variable for export revenues in company-level data may be left missing for companies that do not have such revenue. But it means zero. When missing values can be replaced with meaningful ones, we should do so. In other cases, missing values decrease the quality of data, just like incomplete coverage.

### **2.9 Managing Missing Values**

Having missing values for some variables is a frequent problem. Whatever the magnitude, we need to do something about them. But what can we do about them?

There are two main options. First, we can work with observations that have non-missing values for all variables used in the analysis. This is the most natural and most common approach. It is usually a reasonable choice if the fraction of missing values is not too high, there are few variables affected, and selection bias is not too severe. One version of this approach is to work with observations that make up a well-defined subsample, in which the missing data problem is a lot less severe. For example, if missing values are a lot more prevalent among small firms in administrative data on firms, we may exclude all small firms from the data. The advantage of such a choice is transparency: the results of the analysis will refer to medium and large firms.

The second option is filling in some value for the missing values, such as the average value. This is called **imputation**. Imputation may make sense in some cases but not in others. In any case, imputation does not add information to the data. For that reason, it is usually not advised to do imputation for the most important variables in the analysis. When data analysts use many variables, imputation may make sense for some of them. There are sophisticated methods of imputation, but those are beyond the scope of this textbook. Partly for that reason, we advise against imputing missing values in general.

Let us offer three practical pieces of advice regarding managing missing observations.

First, when possible, focus on more fully filled variables. Sometimes the variable that best captures the information we need has many missing values, but a less perfect variable is available with few missing variables. For instance, working with data on customers, we may have a variable describing family income for each customer, but that information may be missing for most customers. Instead, we may have information on the zip code of their residence available for virtually all customers. In this case it makes sense not to use the family income variable at all, and instead use a variable on the average family income in zip code locations available from another source. Importantly, when missing values are replaced with some other value, it is good practice to create a binary variable that indicates that the original value was missing. Such a variable is called a **flag**.

Second, imputation for qualitative variables should be done differently: these variables have no average value. Instead, we should add an additional category for missing values. For instance, consider the district of a hotel within a city. We would need to add "missing" as a new district value. For ordinal variables, we may also impute the median category and add a new variable denoting that the original value was missing.

Third, whatever we choose to do with missing values, we should make a conscious choice and document that choice. Some choices are more reasonable than others, depending on the situation. But all choices have consequences for the analysis.

As with other steps of **data cleaning**, there may not be an obviously best solution to deal with missing values. Such imperfections are a fact of life for data analysts. Magnitudes matter: small issues are likely to have small effects on the results of our analysis; issues that affect many observations may have substantial effects. In the latter case, data analysts often try alternative decisions during the cleaning process and see whether and how they affect their results in the end.

#### **Review Box 2.3 Missing values**

- *•* Missing values of variables may be an issue for several reasons:
  - *◦* they may be interpreted as values, often as extreme values;
  - *◦* they yield fewer observations to analyze;
  - *◦* observations with missing values may be different, which could cause selection bias.
- *•* There are several options to deal with missing values:
  - *◦* drop variables with too many missing values;
  - *◦* drop observations with missing values if there aren't many;
  - *◦* replace missing values with some other value (imputation) and add a binary variable to indicate missing values (a flag).

# **2.A2 CASE STUDY – Finding a Good Deal among Hotels: Data Preparation**

#### *Duplicates and missing values*

We illustrate the above data problems with the raw hotels-vienna dataset with observations on hotels in Vienna for a weekday in November 2017.

Recall that we replaced hotel names with a numerical ID variable for confidentiality reasons. The way we did that ensured that each hotel name corresponds to a single number. Thus, duplicates with hotel names would show up as duplicates in the ID variable, too. And there are duplicates. There are 430 observations in the raw data, yet there are only 428 different ID values. It turns out that the reason for this difference is that there are two hotels that are featured twice in the raw data table. They are listed in Table 2.10, together with the most important variables.

**Table 2.10** Duplicates in the hotels-vienna dataset

| ID    | Accommodation type | Price | Distance to center | Stars | Avg. rating | Number of ratings |
|-------|--------------------|-------|--------------------|-------|-------------|-------------------|
| 22050 | hotel              | 242   | 0.0                | 4     | 4.8         | 404               |
| 22050 | hotel              | 242   | 0.0                | 4     | 4.8         | 404               |
| 22185 | hotel              | 84    | 0.8                | 3     | 2.2         | 3                 |
| 22185 | hotel              | 84    | 0.8                | 3     | 2.2         | 3                 |

**Source:** hotels-vienna dataset. Vienna, November 2017 weekday. N=428.

The table shows that these duplicates are of the simple kind: all variables have the same value. To resolve the issue we need to drop one of each of the duplicates. The result is 428 hotels in the data table (this is the number of observations we described in Chapter 1, Section 1.A1).

Next let's turn to missing values. The most important variables have no missing values except for average customer rating, which is missing for 35 of the 428 observations. This is an 8% missing rate. When we dig deeper into the data, we can see that the type of accommodation is strongly related to whether average customer rating is missing. In particular, 34 of the 35 observations with missing values are for apartments, guest houses, or vacation homes. Of the 264 regular hotels in the data, only 1 has a missing value for average customer rating. It's a hotel with 2.5 stars, 0.7 miles from the city center, charging 106 dollars. Later, when we analyze the data to find a good deal, we'll restrict the data to regular hotels with 3 to 4 stars; this hotel would not be in that data (see Chapter 7, Section 7.A1).

### **2.10 The Process of Cleaning Data**

The **data cleaning process** starts with the raw data and results in clean and tidy data. It involves making sure the observations are structured in an appropriate way and variables are in appropriate formats.

Data cleaning may involve many steps, and it's good practice to document every step.

An important step of data cleaning is to make sure all important variables are stored in an appropriate format. Binary variables are best stored as 0 or 1. Qualitative variables with several values may be stored as text or number. It is usually good practice to store them as numbers, in which case there should be a correspondence to say what number means what: this is called **value labeling** . Cleaning variables may include slicing up text, extracting numerical information, or transforming text into numbers.

Another important step is identifying missing values and making appropriate decisions on them. As we have described above, we have several options. We may opt to leave them as missing; then missing values need to be stored in a way that the statistical software recognizes.

Data cleaning also involves making sure that values of each variable are within their admissible range. Values outside the range are best replaced as missing unless it is obvious what the value was meant to be (e.g., an obvious misplacement of digits). Sometimes we need to change the units of measurement, such as prices in another currency or replace very large numbers with measures in thousands or millions. Units of measurement should always be indicated with the variables. Sometimes it makes sense to keep both the original and the new, generated variable to be able to cross-check them later in the analysis.

As part of data cleaning, variable description (also called **variable labels**) should be prepared showing the content of variables with all the important details. Similarly, when qualitative variables are stored as numbers, value labels that show the correspondence between values and the content of the categories need to be stored as well. In a spreadsheet, those labels should be stored in a separate sheet or document. Some software can include such labels together with the data table.

In any case, it is important to be economical with one's time. Often, there are variables in the data that we think we won't use for our analysis. Most of the time it does not make sense to invest time and energy to clean such variables. It is good practice to make the tidy data file leaner, containing the variables we need, and work with that data file. As the raw data is stored anyway, we can always go back and add and clean additional variables if necessary.

**Data wrangling** is part of a larger process. Data analysts start with structuring and cleaning the data, then turn to data description and analysis. They almost always find errors and problems in those latter stages, and they go back to structuring and cleaning. For instance, in some cases, missing values tell us that there is a problem in the data management and cleaning process, and in some cases we can improve the process and reduce the number of missing values. Maybe we actually made some coding mistakes causing errors, such as mishandled joining of two data tables.

Data analysts make many choices during the process of data wrangling. Those choices need to be the results of conscious decisions and have to be properly documented. Often, there are multiple ways to address the same issue, and there may not be a single best solution available. We have seen examples of this for handling apparent duplicates in the data with different values of the same variable, or handling missing values. When the issue in question affects few observations, that ambiguity is unlikely to be a problem. When it affects many observations, it may have effects on the results of our analysis. In such a case it is good practice to try different solutions to the problem and see whether and how that affects the results of the analysis. This process is called **robustness checking**.

# **2.11 Reproducible Workflow: Write Code and Document Your Steps**

Data wrangling should be executed in a way that is easy to repeat and reproduce. This means documenting what we do and writing code so that steps can be repeated.

Documentation is very important. It is good practice to produce a short document, called README, that describes the most important information about the data used in any analysis. This document may be helpful during the analysis to recall important features of the data.

Another, often longer, document can describe all data management and cleaning steps we have done. It is also essential to enable other analysts to check your work, replicate your analysis, or build on your analysis in the future (including the future version of yourself). Such a document should allow recalling the steps as well as communicating them. It is important to cite the data source, too.

Table 2.11 offers a checklist to guide describing datasets.

| Table 2.11 Describing data |       |           |                  |          |         |         |                                      |
|----------------------------|-------|-----------|------------------|----------|---------|---------|--------------------------------------|
| Topic                      |       | Content   | to include       |          |         |         |                                      |
| Birth of data              | When, | how,      | for what         | purpose  |         | it      | was collected                        |
|                            | By    | whom,     | and how          | is the   | data    |         | available                            |
|                            |       | Whether   | it’s the result  | of       | an      |         | experiment                           |
| Observations               | Type: |           | cross-sectional, | time     |         | series, | and so on                            |
|                            | What  | an        | observation      | is,      | how     | it is   | identified, number of observations   |
| Variables                  | List  | of        | variables to     | be used, |         | their   | type, their content, range of values |
|                            |       | Number or | percentage       | of       | missing |         | values                               |
| If                         | a     | generated | variable,        | how      | it      | was     | created                              |
| Data cleaning              | Steps | of the    | process          |          |         |         |                                      |

It is also useful to write code for for all data wrangling steps. Yes, writing code takes more time than making edits in a spreadsheet or clicking through commands in software. However, investing some time can be rewarding. In most cases, we have to redo data cleaning after new issues emerge or the raw data changes. There the benefits of code tend to massively outweigh its costs:

- 1. It makes it easy to modify part of the data wrangling and cleaning procedure and re-do the entire procedure from the beginning to the end.
- 2. An automated process can be repeated when needed, perhaps due to a slight change in the underlying raw data.
- 3. It makes it easy for anyone else to reproduce the procedure thus increasing the credibility of the subsequent analysis.
- 4. Code becomes the skeleton for documentation: it shows the steps in the procedure itself.
- 5. Many existing platforms, such as GitHub, assist and promote collaboration.

Of course, there are trade-offs between all those benefits and the work needed to write code, especially for short tasks, small datasets, and for novice data analysts. Yes, it's OK to use a spreadsheet to make some quick changes in order to save time. However, we think that it makes sense to write code all the time, or very frequently, even if it seems too big an effort at first sight. We typically don't know in advance what data cleaning decisions we'll have to make and what their consequences will be. Thus, it is quite possible that we would have to re-do the whole process when things change, or for a robustness check, even for a straightforward-looking data cleaning process. Moreover, writing code all the time helps in mastering the coding required for data cleaning and thus helps in future projects.

As we have emphasized many times, data cleaning is an iterative process. We start by cleaning and creating a tidy data version and then a workfile. Then, while describing the data and working on the analysis, it is very common to discover further issues that require going back to the data cleaning step. This is yet one more reason to work with code: repeating everything and adding new elements to data cleaning is a lot easier and a lot less time consuming if written in code.

#### **Review Box 2.4 Data wrangling: common steps**

- 1. Write code it can be repeated and improved later.
- 2. Understand the types of observations and what actual entities make an observation.
- 3. Understand the types of variables and select the ones you'll need.
- 4. Store data in tidy data tables.
- 5. Resolve entities: find and deal with duplicates, ambiguous entities, non-entity rows.
- 6. Get each variable in an appropriate format; give variable and value labels when necessary.
- 7. Make sure values are in meaningful ranges; correct non-admissible values or set them as missing.
- 8. Identify missing values and store them in an appropriate format; make edits if needed.
- 9. Make a habit of looking into the actual data tables to spot issues you didn't think of.
- 10. Have a description of variables.
- 11. Document every step of data cleaning.

# **2.12 Organizing Data Tables for a Project**

After having discussed how to detect issues with observations and variables in a data table and what to do with such issues, let's turn to how the various data tables should be organized. It is good practice to organize and store the data at three levels. These are:

- *•* Raw data tables
- *•* Clean and tidy data tables
- *•* Workfile(s) for analysis.

**Raw data**, the data as it was obtained in the first place, should always be stored. Raw data may come in a single file or in multiple files. It should be stored in the original format before anything is done to it. This way we can always go back and modify steps of data cleaning if necessary. And, most often it is necessary: something may go wrong, or we may uncover new issues during the process of data cleaning or data analysis. Having the raw data is also key for replicating our analysis. That becomes especially important if similar analyses are to be done in the future.

The next step is producing clean and tidy data from raw data. That's the process of data cleaning. It involves making sure each observation is in one row, each variable is in one column, and variables are ready for analysis. This is the long and tedious process of data cleaning that we have discussed in the larger part of this chapter.

Often tidy data means multiple data tables. It often makes sense to create different data tables for data coming from different sources. That makes the process of creating tidy data from raw data transparent. We should always create different data tables for data with different kinds of observations.

In cross-sectional data this means potentially different kinds of entities, such as individuals, families, neighborhoods, schools of children, employers of workers. In time series data this means potentially different time periods, such as daily observation of prices but weekly observations of quantities. For multi-dimensional data this may mean all of the above, plus different data tables for information at different levels of observations.

In cross-sectional time series data we may have data tables with one row for each cross-sectional unit *i* without any change in time, data tables with aggregate time series with observations *t* (that are the same for all cross-sectional units), and some data tables with observations *i,t* – in the long format of course.

The last of the three levels of the file structure is the workfile. This is the one file on which the analysis is to be done. The rows of workfiles are observations that form the basis of the analysis. Typically, they contain only a subset of all available variables, and, with more than one tidy data file, they may use data from all or only a subset of those files. Workfiles may or may not be in tidy data format.

Let us emphasize the advantage of having tidy data before turning them into a workfile for the analysis. Tidy data files tend to be more transparent. Thus they are better suited to identifying problems in the data, addressing those problems and producing clean data, and adding or taking away observations and variables. With tidy data we can add new variables to be included in the analysis, and we can produce various kinds of workfiles for various kinds of analyses.

Consider the organization of files for this textbook. For all case studies, we stored raw files as they were collected. The clean folder contains cleaned tidy data tables as well as the code that produces these clean files from the raw ones. The folder for each case study includes the code that creates the workfile and performs the analysis itself. It may also include the workfile as well. We also added an output folder for storing graphs and tables.

# **2.C3 CASE STUDY – Identifying Successful Football Managers**

#### *Organizing files*

As always, we produced three kinds of files during the process of cleaning the football managers data: data files, code, and documentation files. We have three kinds of data files: raw data files (the original ones without any modification), tidy data files, and a workfile for our analysis.

We have two raw data files here, one on every game from 11 seasons of the English Premier League, and one on football managers who worked for any of the teams that appeared in the English Premier League during those 11 years. In fact, the data on games from those 11 years are 11 separate data files that we downloaded. We then combined these 11 files to form a single data file.

From these raw data files, we created three tidy data files, one with games as an observation (epl\_games), one with one team playing one game as an observation (epl\_teams\_games), and one with one spell for a manager working for a team as an observation (epl\_managers). Then, for our analysis, we combined the second and third tidy data tables to form a workfile, with one team playing one game as an observation, together with the information of who the manager was then. That's our workfile for this chapter (football\_managers\_workfile).

Table 2.12 shows these data files together with the file name of the R, Python, and Stata code that produces them (.R, .py and .do). Besides data and code, the file list includes a README file that contains the most important information on the data and our code.

| Table 2.12      | Structure of storing data     | and code files                      |
|-----------------|-------------------------------|-------------------------------------|
| path            | folder                        | files                               |
| da_data_repo    | football                      | README                              |
|                 | football/raw                  | fdata_pl_2008.csv fdata_pl_2018.csv |
|                 | football/clean                | epl_games.csv                       |
| da_case_studies | ch02-football-manager-success | ch02-football-manager-success.do    |

# **2.C4 CASE STUDY – Identifying Successful Football Managers**

#### *Finding the most successful managers*

Having compiled the data we need, we can answer our question: which managers have been the most successful ones over the 11 seasons of EPL. We continue considering managerial spells at teams: if a manager worked for two teams, we consider it two cases. First, we need to define success. Let us consider average points per game as a measure of success.

To calculate it, we simply add up both the points earned over a career at a team and the number of games he managed, and divide total points by the number of games. We rank them, and take a look at those with at least 2 points per game – we have eleven such manager–team combinations.

Figure 2.1 shows the top managers. We can see some well-known names in European football, like Alex Ferguson (Manchester United), Pep Guardiola (Manchester City), or Carlo Ancelotti (Chelsea) among top managers.

One interesting aspect is the presence of a few lesser known names, starting with Michael Appleton topping the chart with a perfect 3/3 ratio. The reason behind that is that some managers were only sitting in on a few games, and if lucky, they could get a high win ratio. To make this clear, we used a different color for manager–team spells that lasted less than 18 games, such as in the case of caretakers.

![](_page_23_Figure_8.jpeg)

**Figure 2.1** The most successful managers

**Note:** Manager–team spells. Yellow denotes spells less than 18 games (caretakers).

**Source:** football dataset. English Premier League, 11 seasons. N=177.

Once we discount caretakers, we have the most successful managers. In terms of average points per game, Pep Guardiola tops our league of managers, with 2.42 points per game for his entire spell of 3 years (114 games) at Manchester City followed by Alex Ferguson (2.28 points) having managed Manchester United for 190 games in this 11-year period.

#### **2.13 Main Takeaways**

You'll have to spend a lot of time on data wrangling, and you'll have to make many decisions.

- *•* Your data wrangling decisions may affect the conclusions of your analysis.
- *•* Write code to repeat, reproduce, or change your decisions.
- *•* Document everything you do.
- *•* Tidy structure helps all subsequent work with data.

# **PRACTICE QUESTIONS**

- **1.** What's the difference between a dataset and a data table, and which do we use for actual analysis?
- **2.** What is panel (multi-dimensional) data, and what is xt panel data? Give one example of xt panel data and one of non-xt panel data.
- **3.** What's a binary variable? Give two examples.
- **4.** What are nominal and ordinal qualitative variables? Give two examples for each.
- **5.** What are interval and ratio quantitative variables? Give two examples for each.
- **6.** What are stock and flow variables? Give two examples for each.
- **7.** What's the difference between long and wide format xt panel data? Which one would you prefer and why?
- **8.** What are missing values and how can we discover them? What options do we have to work with variables that have missing data, and which should we choose when?
- **9.** What's entity resolution? Give an example.
- **10.** List four topics that data cleaning documentation should address.
- **11.** What are the benefits of writing code for cleaning data?
- **12.** What does merging two data tables mean, and how do we do it? Give an example.
- **13.** Decide what types of variables the following are. Are they qualitative or quantitative? Are they binary variables? Also think about whether they are measured on a nominal, ordinal, interval, or ratio scale.
  - (a) IQ
  - (b) Country of origin
  - (c) Number of years spent in higher education
  - (d) The answer to the question in a survey that says: "Indicate on the scale below how much you agree with the following statement: Everyone has to learn data analysis for at least two semesters." with options "5 – Fully agree" "4 – Somewhat agree" "3 – Indifferent" "2 – Somewhat disagree" "1 – Fully disagree"
  - (e) A variable that is 1 if an individual bought a car in a given month
  - (f) Eye color
- **14.** Consider the following data tables. Data table 1 includes countries in its rows; its columns are the name of the country, its area, and whether it has access to the sea. Data table 2 includes countries in its rows; its columns are GDP and population for various years, each year in a

different column. Is this a tidy dataset? If yes, why? If not, why not, and how can you transform it into a tidy dataset?

- **15.** Consider the following data tables. Data table 1 includes single-plant manufacturing companies in its rows; its columns are the name of the company, the zip code of its plant, its industry, and the average wage the company pays in 2019. Data table 2 includes zip codes in its rows; its columns are total population, population density, and average house prices in 2019 in the zip code area. You want to analyze how the average wage paid by companies is related to the average house prices. How would you create a workfile from these data tables for that analysis?

# **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Use the hotels-europe data for another city (not Vienna). Load and clean the data, document the cleaning, and describe the clean dataset. In particular, look at the raw data and make it into tidy data. [\*]
- **2.** Use a classified ads site and get data on the price and some of the most important characteristics of used cars. Pick a city and a make and type of car (e.g., Ford Fusion). Load and clean the data, document the cleaning, and describe the clean dataset. Discuss any decisions you may have made. [\*\*]
- **3.** Consider a department that uses this textbook for a sequence of four courses: DA1, DA2, DA3, and DA4. Below you will find textual descriptions of the organization of teaching. Create a tidy table with this info in any spreadsheet (Excel, Google Sheets, etc). [\*] (courses and programs) The department has five programs running some courses: EC1, EC2, EC3, BA, FIN. A course may be core or elective. Courses DA1 and DA2 are core for all programs. DA3 is core for BA and elective for FIN. DA4 is core for EC1 and elective for all other programs. (lectures and seminars) Each course is composed of a lecture and a seminar. For FIN, there is one lecture for DA1 and DA2, and another lecture for all other programs. For all relevant programs there is one shared lecture in DA3 and DA4. In courses DA1 and DA2, there is one seminar for BA, one for EC1, EC2 and EC3 together, and one for FIN. In DA3 there is a single seminar for relevant programs. In DA4, there is a joint seminar for BA and FIN, and another one for EC1, EC2, EC3. (professors) For FIN, lectures and seminars in DA1 and DA2 are taught by Prof X. All other lectures are taught by Prof Y. Seminars with students from BA are taught by Prof W. Remaining seminars are taught by Prof Z.
- **4.** Consider the world-bank-immunization dataset based on World Bank data. Generate a new variable for the growth rate of GDP per capita, in percentage terms, (*gdppcit/gdppc<sup>i</sup>,<sup>t</sup>−*<sup>1</sup> *−* <sup>1</sup>) *∗* <sup>100</sup>. Add this variable to the long and wide format of the data and to Tables 2.4 and 2.5. [\*]
- **5.** Consider the football dataset we used. Create a table counting the number of seasons each team spent in the Premier League. List the teams that featured in all 11 seasons. List the teams that were in the League for only one season. [\*]

# **REFERENCES AND FURTHER READING**

On tidy data, the original paper is Wickham (2014).

A similar set of suggestions to ours for spreadsheet users may be found in Broman & Woo (2018). The discussion on naming conventions and quite a few points come from Brian (2015).

### **2.U1 UNDER THE HOOD: NAMING FILES**

Many seemingly mundane issues can make a big difference when working with data and code. Naming files is one of them.

Good names are easy to understand and informative for other people who may want to work with our files. That includes our future selves: we shouldn't count on remembering all the details that are not documented.

There are three useful criteria for naming files: names should be machine readable, human readable, and work well with default ordering.

**Machine readable** means it will be easy to extract information by splitting bits of text; for searching files, or narrowing the list of files by terms such as "graph", "table", "chapter05", "cleaner".

It also means to keep it plain and simple so that a variety of software could read it. In particular, it means having **no**:

- *•* spaces
- *•* punctuation(.,;)
- *•* accented characters
- *•* capitalized letters.

**Human readable** means that the name should also contain information on content – so that it is easy to figure out what a particular program or document is about. We may add a word or two on the purpose or the topic of the file (such as data-cleaner, financials-merger) as well as adding the type of the file (draft, presentation, conf-talk).

We suggest a deliberate use of "\_" and "-", which allows us to recover meta-data from the file names. One approach is to use only "\_" or "-"; another one is to use both in a systematic way, such as:

- *•* "\_" underscore used to delimit units to use for search, differentiate between parts of information. These parts will be easy to search on later. E.g., "firms\_financials\_2012."
- *•* "-" hyphen used to delimit words for easy readability such as "compare-means-age."

**Works well with default ordering** as the computer default sorting already makes some sense.

For cases where we have several similar files, put something numeric first (or early on). This will help natural ordering (01, 02 or ch01, ch02). The date can be at the beginning, if it is crucial, or it can go at the end of a file name.

A useful little trick is to **left pad** other numbers with zeros, i.e. have 01 and not 1. Otherwise 10 will be before 2.

Finally, use the **ISO 8601 standard for dates:** "YYYY-MM-DD" – for example, "2018-06-01." While this order may look strange in some countries this is indeed the global standard.

These are not essential to data science, but they are easy to implement, and the payoffs will accumulate as your skills evolve and projects get more complex.

Below are some examples of file names that we like:

- *•* "bekes-kezdi\_textbook-presentation\_2018-06-01.pdf" it uses "-" and "\_" deliberately, has a date in ISO format, all is in lower case, no special characters, and accents on names are gone.
- *•* "ch02\_organizing-data\_world-bank-download\_2017-06-01.tex" it starts with a number early on, can be ordered, has left padding (02 and not 2), combines title (organizing data) and type (draft-text), all lower case.

Examples of file names we do not like include: thesis.pdf, mytext.doc, calculations1112018.xls, Gábor's-01.nov.19\_work.pdf.