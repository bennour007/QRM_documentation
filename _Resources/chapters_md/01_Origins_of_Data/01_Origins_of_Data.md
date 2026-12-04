# **1 Origins of Data**

**What data is, how to collect it, and how to assess its quality**

### **Motivation**

You want to understand whether and by how much online and offline prices differ. To that end you need data on the online and offline prices of the same products. How would you collect such data? In particular, how would you select for which products to collect the data, and how could you make sure that the online and offline prices are for the same products?

The quality of management of companies may be an important determinant of their performance, and it may be affected by a host of important factors, such as ownership or the characteristics of the managers. How would you collect data on the management practices of companies, and how would you measure the quality of those practices? In addition, how would you collect data on other features of the companies?

Part I of our textbook introduces how to think about what kind of data would help answer a question, how to collect such data, and how to start working with data. It also includes chapters that introduce important concepts and tools that are fundamental building blocks of methods that we'll introduce in the rest of the textbook.

We start our textbook by discussing how data is collected, what the most important aspects of data quality are, and how we can assess those aspects. First we introduce data collection methods and data quality because of their prime importance. Data doesn't grow on trees but needs to be collected with a lot of effort, and it's essential to have high-quality data to get meaningful answers to our questions. In the end, data quality is determined by how the data was collected. Thus, it's fundamental for data analysts to understand various data collection methods, how they affect data quality in general, and what the details of the actual collection of their data imply for its quality.

The chapter starts by introducing key concepts of data. It then describes the most important methods of data collection used in business, economics, and policy analysis, such as web scraping, using administrative sources, and conducting surveys. We introduce aspects of data quality, such as validity and reliability of variables and coverage of observations. We discuss how to assess and link data quality to how the data was collected. We devote a section to Big Data to understand what it is and how it may differ from more traditional data. This chapter also covers sampling, ethical issues, and some good practices in data collection.

This chapter includes three case studies. The case study **Finding a good deal among hotels: data collection** looks at hotel prices in a European city, using data collected from a price comparison website, to help find a good deal: a hotel that is inexpensive relative to its features. It describes the collection of the hotels-vienna dataset. This case study illustrates data collection from online information by web scraping. The second case study, **Comparing online and** **offline prices: data collection**, describes the billion-prices dataset. The ultimate goal of this case study is comparing online prices and offline prices of the same products, and we'll return to that question later in the textbook. In this chapter we discuss how the data was collected, with an emphasis on what products it covered and how it measured prices. The third case study, **Management quality and firm size: data collection**, is about measuring the quality of management in many organizations in many countries. It describes the wms-management-survey dataset. We'll use this data in subsequent case studies, too. In this chapter we describe this survey, focusing on sampling and the measurement of the abstract concept of management quality. The three case studies illustrate the choices and tradeoffs data collection involves, practical issues that may arise during implementation, and how all that may affect data quality.

### **Learning outcomes**

After working through this chapter, you should be able to:

- *•* understand the basic aspects of data;
- *•* understand the most important data collection methods;
- *•* assess various aspects of data quality based on how the data was collected;
- *•* understand some of the trade-offs in the design and implementation of data collection;
- *•* carry out a small-scale data collection exercise from the web or through a survey.

## **1.1 What Is Data?**

A good definition of data is "factual information (such as measurements or statistics) used as a basis for reasoning, discussion, or calculation" (Merriam-Webster dictionary). According to this definition, information is considered data if its content is based on some measurement ("factual") and if it may be used to support some "reasoning or discussion" either by itself or after structuring, cleaning, and analysis. There is a lot of data out there, and the amount of data, or information that can be turned into data, is growing rapidly. Some of it is easier to get and use for meaningful analysis, some of it requires a lot of work, and some of it may turn out to be useless for answering interesting questions.

An almost universal feature of data is that it rarely comes in a form that can directly help answer our questions. Instead, data analysts need to work a lot with data: structuring, cleaning, and analyzing it. Even after a lot of work, the information and the quality of information contained in the original data determines what conclusions analysts can draw in the end. That's why in this chapter, after introducing the most important elements of data, we focus on data quality and methods of data collection.

Data is most straightforward to analyze if it forms a single **data table**. A data table consists of **observations** and **variables**. Observations are also known as cases. Variables are also called features. When using the mathematical name for tables, the data table is called the data matrix. A **dataset** is a broader concept that includes, potentially, multiple data tables with different kinds of information to be used in the same analysis. We'll return to working with multiple data tables in Chapter 2.

In a data table, the rows are the observations: each row is a different observation, and whatever is in a row is information about that specific observation. Columns are variables, so that column one is variable one, column two is another variable, and so on.

A common file format for data tables is the **csv file** (for "comma separated values"). csv files are text files of a data table, with rows and columns. Rows are separated by end of line signs; columns are separated by a character called a delimiter (often a comma or a semicolon). csv files can be imported in all statistical software.

Variables are identified by names. The data table may have variable names already, and analysts are free to use those names or rename the variables. Personal taste plays a role here: some prefer short names that are easier to work with in code; others prefer long names that are more informative; yet others prefer variable names that refer to something other than their content (such as the question number in a survey questionnaire). It is good practice to include the names of the variables in the first row of a csv data table. The observations start with the second row and go on until the end of the file.

Observations are identified by **identifier** or **ID variables**. An observation is identified by a single ID variable, or by a combination of multiple ID variables. ID variables, or their combinations, should uniquely identify each observation. They may be numeric or text containing letters or other characters. They are usually contained in the first column of data tables.

We use the notation *x<sup>i</sup>* to refer to the value of variable *x* for observation *i*, where *i* typically refers to the position of the observation in the dataset. This way *i* starts with 1 and goes up to the number of observations in the dataset (often denoted as *n* or *N* ). In a dataset with *n* observations, *i* = 1*,* 2*, . . . , n*. (Note that in some programming languages, indexing may start from 0.)

## **1.2 Data Structures**

Observations can have a cross-sectional, time series, or a multi-dimensional structure.

Observations in **cross-sectional data**, often abbreviated as **xsec** data, come from the same time, and they refer to different units such as different individuals, families, firms, and countries. Ideally, all observations in a cross-sectional dataset are observed at the exact same time. In practice this often means a particular time interval. When that interval is narrow, data analysts treat it as if it were a single point in time.

In most cross-sectional data, the ordering of observations in the dataset does not matter: the first data row may be switched with the second data row, and the information content of the data would be the same. Cross-sectional data has the simplest structure. Therefore we introduce most methods and tools of data analysis using cross-sectional data and turn to other data structures later.

Observations in **time series data** refer to a single unit observed multiple times, such as a shop's monthly sales values. In time series data, there is a natural ordering of the observations, which is typically important for the analysis. A common abbreviation used for time series data is **tseries** data. We shall discuss the specific features of time series data in Chapter 12, where we introduce time series analysis.

Multi-dimensional data, as its name suggests, has more than one dimension. It is also called **panel data**. A common type of panel data has many units, each observed multiple times. Such data is called **longitudinal data**, or cross-section time series data, abbreviated as **xt data**. Examples include countries observed repeatedly for several years, data on employees of a firm on a monthly basis, or prices of several company stocks observed on many days.

Multi-dimensional datasets can be represented in table formats in various ways. For xt data, the most convenient format has one observation representing one unit observed at one time (country– year observations, person–month observations, company-day observations) so that one unit (country, employee, company) is represented by multiple observations. In xt data tables, observations are identified by two ID variables: one for the cross-sectional units and one for time. xt data is called **balanced** if all cross-sectional units have observations for the very same time periods. It is called unbalanced if some cross-sectional units are observed more times than others. We shall discuss other specific features of multi-dimensional data in Chapter 23 where we discuss the analysis of panel data in detail.

Another important feature of data is the level of aggregation of observations. Data with information on people may have observations at different levels: age is at the individual level, home location is at the family level, and real estate prices may be available as averages for zip code areas. Data with information on manufacturing firms may have observations at the level of plants, firms as legal entities (possibly with multiple plants), industries with multiple firms, and so on. Time series data on transactions may have observations for each transaction or for transactions aggregated over some time period.

Chapter 2, Section 2.5 will discuss how to structure data that comes with multiple levels of aggregation and how to prepare such data for analysis. As a guiding principle, the analysis is best done using data aggregated at a level that makes most sense for the decisions examined: if we wish to analyze patterns in customer choices, it is best to use customer-level data; if we are analyzing the effect of firms' decisions, it is best to use firm-level data.

Sometimes data is available at a level of aggregation that is different from the ideal level. If data is too disaggregated (i.e., by establishments within firms when decisions are made at the firm level), we may want to aggregate all variables to the preferred level. If, however, the data is too aggregated (i.e., industry-level data when we want firm-level data), there isn't much that can be done. Such data misses potentially important information. Analyzing such data may uncover interesting patterns, but the discrepancy between the ideal level of aggregation and the available level of aggregation may have important consequences for the results and has to be kept in mind throughout the analysis.

### **Review Box 1.1 Structure and elements of data**

- *•* Most datasets are best contained in a data table, or several data tables.
- *•* In a data table, observations are the rows; variables are its columns.
- *•* Notation: *<sup>x</sup><sup>i</sup>* refers to the value of variable *<sup>x</sup>* for observation *<sup>i</sup>*. In a dataset with *<sup>n</sup>* observations, *i* = 1*,* 2*, . . . , n*.
- *•* Cross-sectional (xsec) data has information on many units observed at the same time.
- *•* Time series (tseries) data has information on a single unit observed many times.
- *•* Panel data has multiple dimensions often, many cross-sectional units observed many times (this is also called longitudinal or xt data).

## **1.A1 CASE STUDY – Finding a Good Deal among Hotels: Data Collection**

### *Introducing the hotels-vienna dataset*

The ultimate goal of our first case study is to use data on all hotels in a city to find good deals: hotels that are underpriced relative to their location and quality. We'll come back to this question and data in subsequent chapters. In the case study of this chapter, our question is how to collect data that we can then use to answer our question.

Comprehensive data on hotel prices is not available ready made, so we have to collect the data ourselves. The data we'll use was collected from a price comparison website using a web scraping algorithm (see more in Section 1.5).

The hotels-vienna dataset contains information on hotels, hostels, and other types of accommodation in one city, Vienna, and one weekday night, November 2017. For each accommodation, the data includes information on the name and address, the price on the night in focus, in US dollars (USD), average customer rating from two sources plus the corresponding number of such ratings, stars, distance to the city center, and distance to the main railway station.

The data includes *N* = 428 accommodations in Vienna. Each row refers to a separate accommodation. All prices refer to the same weekday night in November 2017, and the data was downloaded at the same time (within one minute). Both are important: the price for different nights may be different, and the price for the same night at the same hotel may change if looked up at a different time. Our dataset has both of these time points fixed. It is therefore a cross-section of hotels – the variables with index *i* denote individual accommodations, and *i* = 1*...*428.

The data comes in a single data table, in csv format. The data table has 429 rows: the top row for variable names and 428 hotels. After some data cleaning (to be discussed in Chapter 2, Section 2.10), the data table has 25 columns corresponding to 25 variables.

The first column is a hotel\_id uniquely identifying the hotel, hostel, or other accommodation in the dataset. This is a technical number without actual meaning. We created this variable to replace names, for confidentiality reasons (see more on this in Section 1.11). Uniqueness of the identifying number is key here: every hotel has a different number. See more about such identifiers in Chapter 2, Section 2.3.

The second column is a variable that describes the type of the accommodation (i.e., hotel, hostel, or bed-and-breakfast), and the following columns are variables with the name of the city (two versions), distance to the city center, stars of the hotel, average customer rating collected by the price comparison website, the number of ratings used for that average, and price. Other variables contain information regarding the night of stay such as a weekday flag, month, and year, and the size of promotional offer if any. The file VARIABLES.xls has all the information on variables.

Table 1.1 shows what the data table looks like. The variables have short names that are meant to convey their content.

**Table 1.1** List of observations

| hotel_id | accom_type | country | city   | city_actual | dist | stars | rating | price |
|----------|------------|---------|--------|-------------|------|-------|--------|-------|
| 21894    | Apartment  | Austria | Vienna | Vienna      | 2.7  | 4     | 4.4    | 81    |
| 21897    | Hotel      | Austria | Vienna | Vienna      | 1.7  | 4     | 3.9    | 81    |
| 21901    | Hotel      | Austria | Vienna | Vienna      | 1.4  | 4     | 3.7    | 85    |
| 21902    | Hotel      | Austria | Vienna | Vienna      | 1.7  | 3     | 4      | 83    |
| 21903    | Hotel      | Austria | Vienna | Vienna      | 1.2  | 4     | 3.9    | 82    |

**Note:** List of five observations with variable values. accom\_type is the type of accommodation. city is the city based on the search; city\_actual is the municipality.

**Source:** hotels-vienna dataset. Vienna, for a November 2017 weekday. N=428.

## **1.3 Data Quality**

Data analysts should know their data. They should know how the data was born, with all details of measurement that may be relevant for their analysis. They should know their data better than their audience. Few things have more devastating consequences for a data analyst's reputation than someone in the audience pointing out serious measurement issues the analyst didn't consider.

**Garbage in – garbage out.** This summarizes the prime importance of data quality. The results of an analysis cannot be better than the data it uses. If our data is useless to answer our question, the results of our analysis are bound to be useless, no matter how fancy a method we apply to it. Conversely, with excellent data even the simplest methods may deliver very useful results. Sophisticated data analysis may uncover patterns from complicated and messy data but only if the information is there.

We list specific aspects of data quality in Table 1.2. Good data collection pays attention to these as much as possible. This list should guide data analysts on what they should know about the data they use. This is our checklist. Other people may add more items, define specific items in different ways, or de-emphasize some items. We think that our version includes the most important aspects of data quality organized in a meaningful way. We shall illustrate the use of this list by applying it in the context of the data collection methods and case studies in this book.

**Table 1.2** Key aspects of data quality

| Table 1.2 Key aspects of | data         | quality      |             |             |              |               |         |            |               |      |          |          |                |
|--------------------------|--------------|--------------|-------------|-------------|--------------|---------------|---------|------------|---------------|------|----------|----------|----------------|
| Aspect                   | Explanation  |              |             |             |              |               |         |            |               |      |          |          |                |
| Content The              | content      | of           | a variable  |             | is           | determined by | how it  | was        | measured,     |      | not      | by       | what it was    |
| meant                    | to           | measure.     | As          | a           | consequence, | just          | because | a          | variable      | is   | given    | a        | particular     |
| name,                    | it           | does         | not         | necessarily |              | measure that. |         |            |               |      |          |          |                |
| Validity The             | content      | of           | a variable  |             | (actual      | content)      | should  | be as      | close         | as   | possible | to       | what it is     |
| meant                    | to           | measure      |             | (intended   |              | content).     |         |            |               |      |          |          |                |
| Reliability              | Measurement  |              | of a        | variable    | should       | be stable,    |         | leading to | the           | same | value    | if       | measured       |
| the                      | same         | way          | again.      |             |              |               |         |            |               |      |          |          |                |
| Comparability A          | variable     | should       | be          |             | measured     | the same      | way for | all        | observations. |      |          |          |                |
| Coverage Ideally,        |              | observations | in          | the         | collected    | dataset       | should  |            | include       | all  | of those | that     | were           |
|                          | intended     | to be        | covered     |             | (complete    | coverage).    | In      | practice,  | they          |      | may not  |          | (incomplete    |
| Unbiased selection If    | coverage     | is           | incomplete, |             | the          | observations  | that    | are        | included      |      | should   | be       | similar to all |
|                          | observations |              | that were   |             | intended     | to be         | covered | (and,      | thus, to      |      | those    | that are | left           |

We should note that in real life, there are problems with even the highest-quality datasets. But the existence of data problems should not deter someone from using a dataset. Nothing is perfect. It will be our job to understand the possible problems and how they affect our analysis and the conclusions we can draw from our analysis.

The following two case studies illustrate how data collection may affect data quality. In both cases, analysts carried out the data collection with specific questions in mind. After introducing the data collection projects, we shall, in subsequent sections, discuss the data collection in detail and how its various features may affect data quality. Here we start by describing the aim of each project and discussing the most important questions of data quality it had to address.

A final point on quality: as we would expect, high-quality data may well be costly to gather. These case study projects were initiated by analysts who wanted answers to questions that required collecting new data. As data analysts, we often find ourselves in such a situation. Whether collecting our own data is feasible depends on its costs, difficulty, and the resources available to us. Collecting data on hotels from a website is relatively inexpensive and simple (especially for someone with the necessary coding skills). Collecting online and offline prices and collecting data on the quality of management practices are expensive and highly complex projects that required teams of experts to work together for many years. It takes a lot of effort, resources, and luck to be able to collect such complex data; but, as these examples show, it's not impossible.

### **Review Box 1.2 Data quality**

Important aspects of data quality include:

- *•* content of variables: what they truly measure;
- *•* validity of variables: whether they measure what they are supposed to;
- *•* reliability of variables: whether they would lead to the same value if measured the same way again;
- *•* comparability of variables: the extent to which they are measured the same way across different observations;
- *•* coverage is complete if all observations that were intended to be included are in the data;
- *•* data with incomplete coverage may or may not have the problem of selection bias; selection bias means that the observations in the data are systematically different from the total.

## **1.B1 CASE STUDY – Comparing Online and Offline Prices: Data Collection**

### *Introducing the billion-prices dataset*

The second case study is about comparing online prices and offline prices of the same products. Potential differences between online and offline prices are interesting for many reasons, including making better purchase choices, understanding the business practices of retailers, and using online data in approximating offline prices for policy analysis.

The main question is how to collect data that would allow us to compare online and offline (i.e., in-store) prices for the very same product. The hard task is to ensure that we capture many products and that they are actually the same product in both sources.

The data was collected as part of the Billion Prices Project (BPP; www.thebillionprices project.com), an umbrella of multiple projects that collect price data for various purposes using various methods. The online–offline project combines several data collection methods, including data collected from the web and data collected "offline" by visiting physical stores.

BPP is about measuring prices for the same products sold through different channels. The two main issues are identifying products (are they really the same?) and recording their prices. The actual content of the price variable is the price as recorded for the product that was identified. Errors in product identification or in entering the price would lower the validity of the price measures. Recording the prices of two similar products that are not the same would be an issue, and so would be recording the wrong price (e.g., do recorded prices include taxes or temporary sales?).

The reliability of the price variable also depends on these issues (would a different measurement pick the same product and measure its price the same way?) as well as inherent variability in prices. If prices change very frequently, any particular measurement would have imperfect reliability. The extent to which the price data are comparable across observations is influenced by the extent to which the products are identified the same way and the prices are recorded the same way.

Coverage of products is an important decision of the price comparison project. Conclusions from any analysis would refer to the kinds of products the data covers.

## **1.C1 CASE STUDY – Management Quality and Firm Performance: Data Collection**

### *Introducing the wms-management-survey dataset*

The third case study is about measuring the quality of management in organizations. The quality of management practices are understood to be an important determinant of the success of firms, hospitals, schools, and many other organizations. Yet there is little comparable evidence of such practices across firms, organizations, sectors, or countries.

There are two research questions here: how to collect data on management quality of a firm and how to measure management practices themselves. Similarly to previous case studies, no such dataset existed before the project although management consultancies have had experience in studying management quality at firms they have advised.

The data for this case study is from a large-scale research project aiming to fill this gap. The World Management Survey (WMS; http://worldmanagementsurvey.org) collects data on management practices from many firms and other organizations across various industries and countries. This is a major international survey that combines a traditional survey methodology with other methods; see Sections 1.5 and 1.6 below on data collection methods.

The most important variables in the WMS are the management practice "scores." Eighteen such scores are in the data, each measuring the quality of management practices in an important area, such as tracking and reviewing performance, the time horizon and breadth of targets, or attracting and retaining human capital. The scores range from 1 through 5, with 1 indicating worst practice and 5 indicating best practice. Importantly, this is the intended content of the variable. The actual content is determined by how it is measured: what information is used to construct the score, where that information comes from, how the scores are constructed from that information, whether there is room for error in that process, and so on.

Having a good understanding of the actual content of these measures will inform us about their validity: how close actual content is to intended content. The details of measurement will help us assess their reliability, too: if measured again, would we get the same score or maybe a different one? Similarly, those details would inform us about the extent to which the scores are comparable – i.e., they measure the same thing, across organizations, sectors, and countries.

The goal of the WMS is to measure and compare the quality of management practices across organizations in various sectors and countries. In principle the WMS could have collected data from all organizations in all sectors and countries it targeted. Such complete coverage would have been prohibitively expensive. Instead, the survey covers a sample: a small subset of all organizations. Therefore, we need to assess whether this sample gives a good picture of the management practices of all organizations – or, in other words, if selection is unbiased. For this we need to learn how the organizations covered were selected, a question we'll return to in Section 1.8 below.

## **1.4 How Data Is Born: The Big Picture**

Data can be collected for the purpose of the analysis, or it can be derived from information collected for other purposes.

The structure and content of data purposely collected for the analysis are usually better suited to analysis. Such data is more likely to include variables that are the focus of the analysis, measured in a way that best suits the analysis, and structured in a way that is convenient for the analysis. Frequent methods to collect data include scraping the Web for information (web scraping) or conducting a survey (see Section 1.5 and Section 1.6).

Data collected for other purposes can be also very useful to answer our inquiries. Data collected for the purpose of administering, monitoring, or controlling processes in business, public administration, or other environments are called administrative data ("admin" data). If they are related to transactions, they are also called transaction data. Examples include payment, promotion, and training data of employees of a firm; transactions using credit cards issued by a bank; and personal income tax forms submitted in a country.

Admin data usually cover a complete population: all employees in a firm, all customers of a bank, or all tax filers in a country. A special case is Big Data, to be discussed in more detail in Section 1.9, which may have its specific promises and issues due to its size and other characteristics.

Often, data collected for other purposes is available at low cost for many observations. At the same time, the structure and content of such data are usually further away from the needs of the analysis compared to purposely collected data. This trade-off has consequences that vary across data, methods, and questions to be answered.

Data quality is determined by how the data was born, and data collection affects various aspects of data quality in different ways. For example, validity of the most important variables tends to be higher in purposely collected data, while coverage tends to be more complete in admin data. However, that's not always the case, and even when it is, we shouldn't think in terms of extremes. Instead, it is best to think of these issues as part of a continuum. For example, we rarely have the variables we ideally want even if we collected the data for the purpose of the analysis, and admin data may have variables with high validity for our purposes. Or, purposely collected data may have incomplete coverage but without much selection bias, whereas admin data may be closer to complete coverage but may have severe selection bias.

However the data was born, its value may increase if it can be used together with information collected elsewhere. Linking data from different sources can result in very valuable datasets. The purpose of linking data is to leverage the advantages of each while compensating for some of their disadvantages. Different datasets may include different variables that may offer excellent opportunities for analysis when combined even if they would be less valuable on their own.

Data may be linked at the level of observations, for the same firms, individuals, or countries. Alternatively, data may be linked at different levels of aggregation: industry-level information linked to firms, zip-code-level information linked to individuals, and so on. We shall discuss the technical details of linking data tables in Chapter 2, Section 2.6. In the end, linkages are rarely perfect: there are usually observations that cannot be linked. Therefore, when working with linked data, data analysts should worry about coverage and selection bias: how many observations are missed by imperfect linking, and whether the included and missing observations are different in important ways.

A promising case of data linkage is a large administrative dataset complemented with data collected for the purpose of the analysis, perhaps at a smaller scale. The variables in the large but inexpensive data may allow uncovering some important patterns, but they may not be enough to gain a deeper understanding of those patterns. Collecting additional data for a subset of the observations may provide valuable insights at extra cost, but keeping this additional data collection small can keep those costs contained.

For example, gender differences in earnings at a company may be best analyzed by linking two kinds of data. Admin data may provide variables describing current and previous earnings and job titles for all employees. But it may not have information on previous jobs, skill qualifications, or family circumstances, all of which may be relevant for gender differences in what kind of jobs employees have and how much they earn. If we are lucky, we may be able to collect such information through a survey that we administer to all employees, or to some of them (called a sample, see Section 1.7). To answer some questions, such as the extent of gender differences, analyzing the admin data may suffice. To answer other questions, such as potential drivers of such differences, we may need to analyze the survey data linked to the admin data.

## **1.5 Collecting Data from Existing Sources**

Data collected from existing sources, for a purpose other than our analysis, may come in many forms. Analysis of such data is called secondary analysis of data. One type of such data is purposely collected to do some other analysis, and we are re-using it for our own purposes. Another type is collected with a general research purpose to facilitate many kinds of data analysis. These kinds of data are usually close to what we would collect for our purposes.

Some international organizations, governments, central banks, and some other organizations collect and store data to be used for analysis. Often, such data is available free of charge. For example, the World Bank collects many time series of government finances, business activity, health, and many others, for all countries. We shall use some of that data in our case studies. Another example is FRED, collected and stored by the US Federal Reserve system, which includes economic time series data on the USA and some other countries.

One way to gather information from such providers is to visit their website and download a data table – say, on GDP for countries in a year, or population for countries for many years. Then we import that data table into our software. However, some of these data providers allow direct computer access to their data. Instead of clicking and downloading, data analysts may use an Application Programming Interface, or **API**, to directly load data into a statistical software package. An API is a software intermediary, or an interface, that allows programs, or scripts, to talk to each other. Using an API, data analysts may load these datasets into their statistical software as part of the code they write for that software.

Besides data collected and provided for the purposes of analysis, there is a lot of information out there that can be turned into useful data even though it is not collected for the purpose of analysis. Here we discuss the two most important such sources: information on the web and administrative data. The emergence of Big Data (see Section 1.9) is due to the availability and use of more and more such information.

Collecting data from the web can yield useful data for many kinds of analysis as more and more economic and social activity takes place on the web or leaves an information trace there. Examples include collecting price data from classified ads or price comparison websites, collecting data on the results of sports tournaments, and collecting data on the frequency of online web search for certain words.

In principle we can collect data from the web manually, by creating a data table and entering relevant information by hand. Manual data collection may make sense when the number of observations is very small. Whenever possible, though, automated data collection is superior. It involves writing code that collects all relevant data and puts it into an appropriate data table. Collecting data from the web using code is called **web scraping**. Well-written web scraping code can load and extract data from multiple web pages. Some websites are easier to scrape than others, depending on how they structure and present information. There are many web scraping software solutions available, and there is a lot of help available online. In the end, scraping is writing code so it requires both general experience in coding and learning the specifics of scraping.

Collecting **data from administrative sources** is another important case. As we discussed briefly in Section 1.4, a lot of information, often in digital format, is collected for administrative purposes in business organizations and governments.

Important advantages of most administrative data include high reliability of the variables they measure, and high, often complete, coverage, which also leads to large size in most cases. Data on employees in a firm tends to include all employees, typically going back in time for many years. Such data may contain many variables with respect to their performance and pay at the firm. Credit card transactions may cover all customers of a financial firm and include all of their transactions, including the identity of the sellers. Individual tax data usually covers all tax filers in a country with all income information entered on the tax form, and perhaps some characteristics of the individual tax filers such as their age and location of residence.

Admin data tends to have two disadvantages, First, typically, it includes few variables and misses many that may be useful for analysis. Second, important variables may have low validity: their content may be quite different from what analysts would want to measure. Employee records in firms contain little information on other jobs, previous employment, or family characteristics. Credit card transaction data has no information on the income, wealth, and other expenditures of the customer. The income variable in individual tax records may be very different from total family income because the tax records of spouses and other family members may not be linked, and some income sources may not be reported.

All advantages and disadvantages of admin data stem from the original purpose of administrative data: facilitating administration in an organization as opposed to lending itself to analysis to answer the specific questions analysts might ask. Data analysts should pay special attention to the content and validity of variables in admin data.

### **Review Box 1.3 Collecting data from existing sources**

- *•* Web scraping is using code to retrieve information available on the web.
- *•* Administrative sources of data collect information for goals other than data analysis.
- *•* Frequent advantages of data collected from existing sources: low costs (especially low marginal costs), many observations.
- *•* Frequent disadvantages: fewer variables, lower validity of variables.

## **1.A2 CASE STUDY – Finding a Good Deal among Hotels: Data Collection**

#### *How the data was born*

The dataset on hotels in Vienna was collected from a price comparison website, by web scraping. The purpose of the website is not facilitating data analysis. It is to offer a list of hotels, hostels, and other accommodation with prices and other features to customers and induce them to choose one of their offerings. Customers are requested to enter a date for check-in, a date for check-out, number of visitors, and, optionally, other information on their planned stay.

The price the website lists is the price that customers pay if they choose to make a reservation right away. The website lists all hotels from its registry that have vacancies and meet the criteria. Not all hotels in Vienna may be covered by the website, and not all that are covered may have rooms available for the date in question. When listing hotels, the website shows not only the variables we collected but also photos and other information that our data does not include.

Many of these features have important consequences for the analysis. The dataset was collected on a specific date. The analysis may take time and results will be available on some later date. Prices are valid on the date of data collection; they may change by the time the results of the analysis are available. That may decrease the validity of the price variable for the purpose of the analysis. The data does not contain all information available on the website. Most importantly, it does not use the photos even though those are likely important determinants of the decision. If the analysis is carried out to help find a good price, we should not let the analysis result in a single choice: what looks best in the data may not be the best if prices change or the photos are examined. Instead, it is probably best to produce a shortlist with several candidates and do manual checking of those options to find the best deal from among them.

Coverage of hotels in Vienna is not complete. First, the data contains only hotels with rooms available on the night asked. That is fine if we are analyzing the data to choose a hotel for that night. It may be less fine for other purposes, such as understanding the pricing practices of hotels. Another concern is that not all hotels in the city are covered by the website. That may be an issue as other hotels may offer better deals: that's what selection bias would mean in this case. The only way to check this is to use data from other sources. This case study is restricted to this particular data source. We would need to collect data from other sources to assess how incomplete the coverage is and whether that affects the conclusions of our analysis.

The hotel data looks rather useful and offers a great many options to study hotel features that would affect the room price. It is good quality and rather reliable, and we did manage to capture prices at a given moment. However, it unfortunately does not include detailed descriptions of hotel quality, services, or what the room looks like.

## **1.B2 CASE STUDY – Comparing Online and Offline Prices: Data Collection**

### *How the data was born*

The BPP online–offline price project collected data, in ten countries, from retailers that sold their products both online and offline (in physical stores). (We'll discuss the selection of stores and products later.) Only those retailers were selected that had a unique product identificaion number both online and in their stores. The unique identifiers ensured that online and offline price data was collected on the same products.

The project was managed by a team of researchers and research assistants (the "BPP team"). They hired data collectors in each country using online crowdsourcing platforms (Mechanical Turk, Elane) to carry out the offline data collection. Data collectors were responsible for selecting products in the physical stores they were assigned to (more on selection later). They received a mobile phone app designed to scan prices in physical stores in a quick and standardized fashion. With the help of this mobile app, the data collectors scanned the barcode of products, marked whether the product was on promotion or this was a regular price, and took a photo of the price tag. The data entered in the mobile app was synchronized with a central server and was verified by a member of the BPP team. Once the offline price data was collected, the BPP team searched for and entered the online price of the same product.

Online prices were collected on, or shortly after, the day when the corresponding offline prices were entered. Whether taxes were included or not was determined by how prices were presented in offline stores (without sales taxes in the USA; with value-added tax and, potentially, sales tax in most other countries).

The unique product identifiers ensured that offline and online prices were collected for the exact same products. The manual entry of prices might have left room for error, but the price tag photos ensured that those errors were rare. The data collection harmonized online and offline prices in terms of whether the products were on promotion and whether taxes were included. Shipping costs were not included, and neither were transportation costs for visiting physical stores.

This data collection procedure ensures high validity and high reliability for the price data collected. Comparability of the price data across products and stores is likely high, too. Frequent changes of prices may make measurement result in different prices if carried out at different times, but online and offline data were collected on the same date, or very soon before or after, so the effect of such changes were minimal for the comparison of online and offline prices. Note that the time difference between recording the online and offline price of a product may be informative about the reliability of these variables. Similarly, institutional differences across countries may make the content of price differ (e.g., whether taxes are included), but those differences affect online and offline prices the same way.

## **1.6 Surveys**

Surveys collect data by asking people questions and recording their answers. Typically, the answers are short and easily transformed into variables, either qualitative (factor) or quantitative (numerical; see Chapter 2, Section 2.1 for information about variable types). The people answering questions are called respondents. The set of questions presented to respondents is called a questionnaire. There are two major kinds of surveys: self-administered surveys and interviews.

In self-administered surveys, respondents are left on their own to answer questions. Typically, the questions are presented to them in writing. Web surveys are the most important example. Respondents see the questions on the screen of a web-connected device, and they tap, click, or enter text to answer the questions. The answers are immediately recorded and transformed into an appropriate data table. This feature is an important advantage of web surveys: there is no need for anyone else to enter the data or put it into an appropriate structure. That means lower costs and less room for error.

Respondents need to be recruited to participate in web surveys just like in any other survey. Apart from that, however, web surveys have low marginal costs: once the web questionnaire is up and running, having more respondents answer them incurs practically no extra cost. Before the web, self-administered surveys were done on paper, and respondents were most often required to mail the filled out questionnaires. That method entailed higher costs and, arguably, more burden on respondents.

Besides low costs and quick access to data, web surveys have other advantages. They can present questions with visual aids and interactive tools, and they can embed videos and sound. They may be programmed to adapt the list and content of questions based on what respondents entered previously. Web surveys can include checks to ensure cleaner data. For example, they can give alerts to respondents if their answers do not seem to make sense or are inconsistent with information given earlier.

A disadvantage of self-administered questionnaires is that they leave little room for clarifying what the questions are after. This may affect the validity of measurement: respondents may answer questions thinking that some questions are about something different from what was intended. Web surveys have an advantage over traditional paper-based surveys in that they can accommodate explanations or help. However, it is up to the respondents to invoke such help, and there is little room to follow up if the help received is not enough.

Another disadvantage of some self-administered surveys is a high risk of incomplete and biased coverage. Potential respondents are left on their own to decide whether to participate, and those that can and choose to participate may be different from everyone else. People without access to the Internet can't answer web surveys. People who can't read well can't answer self-administered surveys that are presented in writing. The coverage issue is more severe in some cases (e.g., surveys of children, of the elderly, or in developing countries) than in others (e.g., surveys of university students). Moreover, when respondents are left on their own, they may be less likely to participate in surveys than when someone is there to talk them into it. With ingenuity and investment these issues may be mitigated (offering web connection, presenting questions in voice, offering compensation). Nevertheless, incomplete and biased coverage need special attention in the case of self-administered surveys.

Interviews are the other main way to conduct surveys besides self-administration. They create a survey situation with two participants: an interviewer and a respondent. During survey interviews, interviewers ask the questions of the survey and nothing else. In a broader sense, interviews may include freer conversations, but here we focus on surveys.

Interviews may be conducted in-person or over the telephone. Modern interviews are often done with the help of a laptop, tablet, or other device. Such computer-aided interviews share some advantages with web surveys. They allow for checks on admissible answers and consistency across answers, and, sometimes, the use of visualization, videos, and voice. With answers entered into such devices, they can then produce data tables that are ready to use.

An advantage of interviewers is the potential for high validity. Interviewers can, and are often instructed to, help respondents understand questions as they are intended to be understood. Interviewers may also help convince respondents to participate in surveys thus leading to better coverage.

At the same time, comparability of answers may be an issue with interviews. Different interviewers may ask the same survey question in different ways, add different details, may help in different ways, or record answers differently. All this may result in interviewer effects: systematic differences between answers recorded by different interviewers even if the underlying variables have no such differences. It is good practice to mitigate these interviewer effects during data collection by precise instructions to interviewers and thorough training.

The main disadvantage of interviews is their cost. Interviewers need to be compensated for the time they spend recruiting respondents, interviewing them, and, in the case of personal interviews, traveling to meet them. Interviews are thus substantially more expensive than self-administered surveys, especially if they invest in insuring high data quality by using computer-aided techniques and intensive training.

Mixed-mode surveys use different methods within the same survey: telephone for some and web for others; in-person for some and telephone for others, and so on. Sometimes the same person is asked to answer different questions in different survey modes. Sometimes different people are asked to participate in different modes. Usually, the idea behind mixed mode surveys is saving on costs while maintaining appropriate coverage. They allow for data to be collected at lower costs for some variables, or some observations, using the more costly survey mode only when needed. Comparability may be an issue in mixed-mode surveys when different people answer the same question in different modes. Extensive research shows that answers to many kinds of questions compare well across survey modes but that some kinds of questions tend to produce less comparable answers.

### **Review Box 1.4 Collecting data by surveys**

- *•* Surveys ask people (respondents) and record their answers.
- *•* In self-administered surveys, such as web surveys, respondents answer questions on their own.
- *•* Interviews (personal, telephone) involve interviewers as well as respondents.
- *•* Mixed-mode surveys use multiple ways for different respondents or different parts of the survey for the same respondents.

## **1.C2 CASE STUDY – Management Quality and Firm Size: Data Collection**

### *How the data was born*

The World Management Survey is a telephone interview survey conducted in multiple countries. The interviewers were graduate students in management. All participated in a lengthy and intensive training. An important task for interviewers was to select the respondents within each firm that were knowledgeable about management practices. To make this selection comparable, interviewers had to follow instructions. How to apply those rules in particular situations was practiced during the training sessions.

The key variables of the survey are the 18 management practice scores. The scores were assigned by the interviewers after collecting information on each area. For each of the 18 areas, interviewers were instructed to ask a series of questions. Each interviewer had to read out the exact same questions. Then they recorded the answers and assigned scores based on those answers. The assignment of scores for each area was laid out by the survey in detail with examples (e.g., for tracking performance, score 1 has to be assigned if "measures tracked do not indicate directly if overall business objectives are being met"). Interviewers practiced applying these rules during the training sessions.

The content of each score is therefore based on information that the interviewers gathered in a standardized way and translated to scores using standardized rules. Their validity, reliability, and comparability is difficult to assess without further investigation. Nevertheless, it is safe to say that they have substantially higher validity and are more comparable across observations than an alternative measure: asking each respondent to score their own management practices.

## **1.7 Sampling**

Sometimes data is collected on all possible observations, attempting complete coverage. This makes sense when we are targeting few observations (e.g., employees of a medium-sized firm) or the marginal cost of data collection is negligible (as with web scraping). Often, though, finding more observations may be costly (e.g., recruiting respondents for surveys), and collecting data on new observations may also have high costs (e.g., additional personal interviews). In such cases it makes sense to gather information on only a subset of all potential observations. Data collection here is preceded by **sampling**: selecting observations for which data should be collected. The set of observations on which data is collected in the end is called the **sample**. The larger set of observations from which a sample is selected is called the **population** or universe.

Samples have to represent the population. A sample is **representative** if the distribution of all variables in the sample are the same as, or very close to, their corresponding distribution in the population. (The distribution of variables is the frequency of their values, e.g., fraction female, percent with income within a certain range. Chapter 3, Under the Hood section 3.A, will discuss distributions in more detail.) A representative sample of products in a supermarket has the same distribution of prices, sales, and frequency of purchase as all products in the supermarket. A representative sample of transactions in a financial institution has the same distribution of value, volume, and so on, as when all transactions are considered. A representative sample of workers in an economy has the same distribution of demographic characteristics, skills, wages, and so on, as all workers in the economy. Representative samples do not cover all observations in the population, but they are free from selection bias.

Whether a sample is representative is impossible to tell directly. We don't know the value of all variables for all observations in the population, otherwise we would not need to collect data from a sample in the first place. There are two ways of assessing whether a sample is representative: evaluating the data collection process and, if possible, **benchmarking** the few variables for which we know the distribution in the population.

Benchmarking looks at variables for which we know something in the population. We can benchmark our sample by comparing the distribution of those variables in the sample to those in the population. One example could be comparing the share of various industries in a sample of companies to the share of industries published by the government, based on data that includes the population of companies.

If this kind of benchmarking reveals substantial differences then the sample is not representative. If it shows similar distributions then the sample is representative for the variable, or variables, used in the comparison. It may or may not be representative for other variables. A successful benchmarking is necessary but not sufficient for a sample to be representative.

The other way to establish whether a sample is representative, besides benchmarking, is evaluating the sampling process. That means understanding how exactly the observations were selected, what rules were supposed to be followed, and to what extent those rules were followed. To understand what good sampling methods are, the next section introduces the concept of random sampling, argues why it leads to representative samples, and provides examples of random samples.

## **1.8 Random Sampling**

**Random sampling** is the process that most likely leads to representative samples. With the simplest ideal random sampling, all observations in the population have the same chance of being selected into the sample. In practice that chance can vary. Which observations are selected is determined by a random rule. For the purpose of getting representative samples, selection rules are random if they are not related to the distribution of the variables in the data. Textbook examples of random rules include throwing dice or drawing balls from urns.

In practice, most random samples are selected with the help of random numbers generated by computers. These numbers are parts of a sequence of numbers that is built into the computer. The sequence produces numbers without a recognizable pattern. Where the sequence starts is either specified by someone or determined by the date and time the process is launched. In a sense these numbers are not truly random as they always come up the same if started from the same point, in contrast with repeatedly throwing dice or drawing balls from urns. Nevertheless, that is not a real concern here because this selection rule is unrelated to the distribution of variables in any real-life data.

Other methods of random sampling include fixed rules that are unrelated to the distribution of variables in the data. Good examples are selecting people with odd-numbered birth dates (a 50% sample), or people with birthdays on the 15th of every month (approx. 3% sample). Again, these rules may not be viewed as "truly random" in a stricter sense, but that's not a concern for representation as long as the rules are not related to the variables used in the analysis.

In contrast, non-random sampling methods may lead to selection bias. Non-random sampling methods are related to important variables. In other words, they have a higher or lower likelihood of selecting observations that are different in some important variables. As a result, the selected observations tend to be systematically different from the population they are drawn from.

Consider two examples of non-random sampling methods. Selecting people from the first half of an alphabetic order is likely to lead to selection bias because people with different names may belong to different groups of society. Selecting the most recently established 10% of firms is surely not random for many reasons. One reason is called survivor bias: newly established firms include those that would fail within a short time after their establishment while such firms are not present among older firms. The practice questions will invite you to evaluate particular sampling methods and come up with other good and not-so-good methods.

Random sampling works very well if the sample is large enough. In small samples, it is possible that by chance, we pick observations that are not representative of the population. Consider for instance whether samples represent the age distribution of the population of a city. By picking a sample of two people, the share of young and older people may very well be different from their shares in the entire population. Thus, there is a considerable chance that this sample ends up being not representative even though it's a random sample. However, in a random sample of a thousand people, the share of young and old people is likely to be very similar to their shares in the population, leading to a representative sample. The larger the sample, the larger the chance of picking a representative sample.

An important, although not necessarily intuitive, fact is that it is the size of the sample that matters and not its size as a proportion of the entire population. A sample of five thousand observations may equally well represent populations of fifty thousand, ten million, or three hundred million.

Quite naturally, the larger the random sample, the better. But real life raises other considerations such as costs and time of data collection. How large a random sample is large enough depends on many things. We shall return to this question when we first discuss inference from samples to populations, in Chapter 5.

Random sampling is the best method of producing representative samples. True, it is not bulletproof, with a tiny chance a sample may be way off. But that tiny chance is really tiny, especially for large samples. Nevertheless, the fact that it is not literally bullet-proof makes some people uncomfortable when they first encounter it. In fact, it took a lot of evidence to convince most data users of the merits of random sampling.

In practice, sampling often starts with a sampling frame: the list of all observations from which the sample is to be drawn. Incomplete and biased coverage may arise at this stage: the sampling frame may not include the entire population or may include observations that are not part of the population to be represented.

Ideally, data is collected from all members of a sample. Often, however, that is not possible. Surveys need respondents who are willing to participate and answer the questions. The fraction of people that were successfully contacted and who answered the questionnaire is called the response rate. A low response rate increases the chance of selection bias. That is, of course, not necessarily true: a sample with an 80% response rate may be more biased than another sample with a 40% response rate. It is good practice to report response rates with the data description and, if possible, to benchmark variables available in the population.

### **Review Box 1.5 Basic concepts of sampling**

- *•* The set of all observations relevant for the analysis is called the population.
- *•* The subset for which data is collected is called a sample.
- *•* A representative sample has very similar distributions of all variables to that of the population.

- *•* To assess if a sample is representative we can benchmark statistics available both in the sample and the population. It is a good sign if they are similar, but it's not a guarantee.
- *•* Random sampling means selecting observations by a rule that is unrelated to any variable in the data.
- *•* Random sampling is the best way to get a representative sample.
- *•* Incomplete sampling frames and nonresponse are frequent issues; whether they affect the representative nature of the sample needs to be assessed.

## **1.B3 CASE STUDY – Comparing Online and Offline Prices: Data Collection**

### *The process of sampling*

The BPP online–offline prices project carried out data collection in ten countries. In each country, it selected the largest retailers that sold their products both online and offline and were in the top twenty in terms of market share in their respective countries. The set of all products in these stores is the sampling frame. Sampling of products was done in the physical stores by the data collectors. The number of products to include was kept small to ensure a smooth process (e.g., to avoid conflicts with store personnel).

The sample of products selected by data collectors may not have been representative of all products in the store. For example, products in more eye-catching displays may have been more likely to be sampled. At the same time, we have no reason to suspect that the online–offline price differences of these products were different from the rest. Thus, the sample of products may very well be representative of the online–offline price differences of the entire population, even though it may not be representative of the products themselves.

This case study asked how to collect data so that we could compare online and offline prices. With careful sampling, and a massive effort to ensure that the very same products are compared, the project did a good job in data collection. A potential shortcoming is the fact that the products collected may not be fully representative of the consumption basket.

## **1.C3 CASE STUDY – Management Quality and Firm Size: Data Collection**

#### *The process of sampling*

The WMS is an ongoing data collection project. By 2019, it has collected data from samples of organizations in 35 countries, using sampling methods that have varied by country. Initially, in 2004, it carried out surveys in the USA and three large European countries. The starting point for the sampling frame was a list of all firms maintained by data providers Compustat in the USA and the Bureau van Dijk's Orbis/Amadeus in the European countries. The sampling frame was then adjusted by keeping only firms in selected sectors and of medium size (50 to 10 000 employees). The survey took a random sample. The response rate was 54%. This is considered a relatively high rate provided that participation was voluntary and respondents received no compensation.

The data collectors benchmarked many variables and concluded that there were two deviations: response rate was smaller in one country than the rest, and it was usually higher in larger firms. The distribution of other variables were similar in the sampling frame and the sample.

The project aimed to collect systematic data on management quality that could be compared across firms and countries. The way it was set up created a unified data collection process across countries. Systematic checks were introduced to avoid bias in collecting answers. A possible shortcoming is biased selection due to nonresponse: firms that answered the survey may not fully represent all firms in the surveyed countries.

## **1.9 Big Data**

Data, or less structured information that can be turned into data, became ubiquitous in the twenty-first century as websites, apps, machines, sensors, and other sources, collect and store it in increasing and unfathomable amounts. The resulting information from each source is often massive to an unprecedented scale. For example, scanned barcodes at retail stores can lead to millions of observations for a retail chain in a single day. For another example, Twitter, a social media site, generates 500 million tweets per day that can be turned into data to analyze many questions. The commonly used term for such data is **Big Data**. It is a fairly fluid concept, and there are several definitions around. Nevertheless, most data analysts agree that Big Data provides unique opportunities but also specific challenges that often need extra care and specific tools.

A frequently used definition of Big Data is **the four Vs**: volume (scale of data), variety (different forms), velocity (real-time data collection), and veracity (accuracy). The fourth v is actually a question of data quality that we think is better left out from the definition. Rephrasing the first three of the Vs, Big Data refers to data that is:

- *•* massive: contains many observations and/or variables;
- *•* complex: does not fit into a single data table;
- *•* continuous: often automatically and continuously collected and stored.

Big Data is massive. Sometimes that means datasets whose size is beyond the ability of typical hardware and software to store, manage, and analyze it. A simpler, and more popular version, is that Big Data is data that we cannot store on our laptop computer.

Big Data often has a complex structure, making it rather difficult to convert into data tables. A variety of new types of data have appeared that require special analytical tools. For example, networks have observations that are linked to each other, which may be stored in various forms. Maps are multidimensional objects with spatial relationship between observations. Text, pictures, or video content may be transformed into data, but its structure is often complex. In particular, text mining has become an important source of information both for social scientists and business data scientists.

Big Data is often automatically and continuously collected. Apps and sensors collect data as part of their routine, continuously updating and storing information. As part of the functioning of social media or the operation of machines such as airplane turbines, all the data is stored.

Big Data almost always arises from existing information as opposed to being collected purposely by analysts. That existing information typically comes from administrative sources, transactions, and as other by-products of day-to-day operations. Thus Big Data may be thought of as admin data with additional characteristics. As a result, it tends to share the advantages and disadvantages of admin data.

A main advantage of Big Data, shared with other kinds of admin data, is that it can be collected from existing sources, which often leads to low costs. The volume, complexity, or continuous updating of information may make Big Data collection more challenging, but there are usually appropriate methods and new technology to help there.

Coverage of Big Data is often high, sometimes complete. Complete coverage is a major advantage. When coverage is incomplete, though, the left-out observations are typically different from the included ones, leading to selection bias. In other words, Big Data with incomplete coverage is rarely a random sample of the population we'd like to cover. To re-iterate a point we made earlier with respect to non-coverage: higher coverage does not necessarily mean better representation. In fact a relatively small random sample may be more representative of a population than Big Data that covers a large but selected subset of, say, 80%. Thus, if its coverage is incomplete, Big Data may be susceptible to selection bias – something that data analysts need to address.

Another common feature of Big Data, shared with admin data, is that it may very well miss important variables, and the ones included may not have high validity for the purpose of our analysis. That can be a major disadvantage. At the same time, because of the automatic process of information gathering, the variables tend to be measured with high reliability and in comparable ways.

The specific characteristics of Big Data have additional implications for data management and analysis as well as data quality.

The massive size of Big Data can offer new opportunities, but it typically requires advanced technical solutions to collect, structure, store, and work with the data. Size may have implications for what data analysis methods are best to use and how to interpret their results. We'll discuss these implications as we go along. Here we just note that sometimes when the data is big because there are many observations, all analysis can be done on a random sample of the observations. Sometimes, going from a massive number of observations (say, billions or trillions) to a large but manageable number of observations (say, a few millions) can make the analysis possible without making any difference to the results. This is not always an option, but when it is, it's one to consider.

We'll see an example for such massive data when we analyze the effect of a merger between two airlines on prices in Chapter 22. The original data is all tickets issued for routes in the USA. A 10 % sample of the data is made available for public use (without personal information). Even this sample data is available in multiple data files. We'll have to select parts of the data and aggregate it to apply the methods we'll cover in the textbook.

If Big Data is of a complex nature, this has consequences for the management and structuring of the data. Sometimes, with thorough re-structuring, even complex data can be transformed into a single data table that we can work with. For example, connections in a network may be represented in panel data, or features of texts may be summarized by variables, such as the frequency of specific words, that can be stored as a data table. Other times, though, complexity calls for methods that are beyond what we cover in this textbook and may also be beyond the traditional toolkit of statistical analysis. For example, the features of routes on maps or the sound of the human voice are less straightforward to transform into data tables.

With Big Data that is continuously collected and updated, the process of data work and analysis is different from the more traditional way of doing data analysis that we'll focus on in this textbook. For example, instead of having a final data table ready for analysis, such cases require constant updating of the data and with it, updating all analysis as new data comes in. This approach implies some fundamental differences to data analysis that are beyond the scope of this textbook.

In the remainder of this textbook, we will focus on the most common kind of Big Data: very large numbers of observations. In addition, we'll note some issues with data that has a massive number of variables. We'll ignore complexity and continuous data collection. And we won't discuss technical issues such as the need for additional computational power or specific data management tools to store and manipulate data with billions of observations. Our focus will be on what the massive number of observations, or sometimes variables, implies for the substantive conclusions of data analysis.

A final comment: most of the traditional, "small data" issues and solutions we will discuss in this textbook will remain relevant for Big Data as well. We shall always note when that is not the case. Similarly, when relevant, we shall always discuss the additional issues Big Data may imply for the methods and tools we cover.

#### **Review Box 1.6 Big Data**

- *•* Big Data is characterized by a massive number of observations or variables.
- *•* Sometimes Big Data is also complex in its structure and/or continuously updated.
- *•* Typically, Big Data is collected for purposes other than analysis. Thus it shares all the advantages and disadvantages of other kinds of admin data.
- *•* Its size, complexity, and continuous updating present additional challenges for its collection, structuring, storage, and analysis.

## **1.10 Good Practices in Data Collection**

Several good practices in data collection are recognized to increase or help assess data quality. Some are general across many methods; others are specific.

Carrying out one or more pilot studies before data collection is general advice. To pilot a data collection method means to try it out in microcosm before doing the whole thing. Piloting is more powerful the more features of the final data collection are included. In web scraping this may mean small-scale collection of data from all websites across all kinds of items that will be relevant. In web surveys it may include recruiting a few respondents as well as asking them to fill out the entire questionnaire. With complex data collection, piloting may come in several steps, such as identifying the sampling frame, drawing a sample, identifying observations or recruiting respondents, and collecting the data itself by scraping, interviewing. Sometimes these steps are given different names as they get to include more and more parts of the entire data collection process (pilot, pretest, field rehearsal, and so on).

When people are involved in data collection, it is good practice to give them precise instructions to follow. An important objective of these is to get the actual content of measured variables as close as possible to their intended contents, thus increasing their validity. These practices also help with comparability and reliability by inducing different people to measure similar things in similar ways. For example, in interview-based surveys, precise instructions usually include questions to be read out (as opposed to letting interviewers ask questions using their own words), when and exactly how to clarify things, and how to translate answers into what is to be recorded. Instructions need to be easy to follow, so a balance needs to be found in how detailed and how accessible instructions are.

Another good practice is training people that participate in data collection in how to follow those instructions and how to make other kinds of decisions. Good training involves many hands-on exercises with examples that are likely to come up during data collection. Training of interviewers for complex surveys may take several days and is often very costly. Nevertheless, it is important to give thorough training to people involved in the data collection in order to ensure high data quality.

Less frequent but very useful practices aim at assessing data quality as part of the data collection. For example, the validity of measures in surveys may be assessed with the help of cognitive interviews. These ask respondents to explain why they answered a survey question the way they did. Another technique is asking a survey question in slightly different ways for different respondents (or the same respondents) to see if differences in wording that should not matter make a difference in the answers.

A useful practice to evaluate reliability is test–retest measurement: measuring the same thing more than once within the same data collection process. For example, the price of the same product in the same store may be recorded by two people, independent of each other. Or the same question may be asked of the same respondent twice within the same questionnaire, preferably with many questions in-between. Such a test–retest measurement took place within the World Management Survey: it re-interviewed several hundred firms to assess the reliability of the management quality scores.

There are good practices that help assess coverage issues, too. Whether **nonresponse** in a survey leads to severe biases may be assessed by giving some of the would-be respondents higher incentives to participate. If that results in a higher response rate, we may compare the distributions of variables across respondents with and without the extra incentives to see if different response rates lead to different distributions.

There are many other techniques and practices that data collection may include to assess various dimensions of data quality. Making use of all is practically impossible. Nevertheless, it can be very useful to include one or two of them if data collectors are concerned with one or two issues in particular. The results of these techniques can not only shed light on the extent of particular issues but they may be used to mitigate their consequences in the course of the analysis.

Very often, data collection is a complex task. Teamwork here is especially useful as designing and implementing data collection may require a wide range of expertise. The more complex the process, the larger the benefits of advice and collaboration. However, even seemingly simple data collection tasks may have issues that inexperienced researchers are not aware of and can result in inferior data quality. Thus, we think it always makes sense to seek advice and, if needed, mentoring during all stages of data collection. Garbage in, garbage out: if the data we collect ends up having crucial flaws, our analysis will not be able to answer our question. It's better to minimize that possibility if we can.

### **Review Box 1.7 Some good practices for data collection**

- *•* Piloting data collection.
- *•* Assessing the validity and reliability of the most important variables by, for example, cognitive interviews or test–retest measurement – when feasible and economical.
- *•* Examining sources of imperfect coverage to assess potential selection bias.
- *•* Working in teams with experts to design data collection.

## **1.11 Ethical and Legal Issues of Data Collection**

Observations in data analyzed in business, economics, or policy most often concern people or firms. Collecting and using such data is subject to strong legal and ethical constraints and rules. These constraints and rules are meant to protect the subjects of data collection: the business interests of firms, the physical and mental health, safety, and integrity of people. Observing these constraints and rules is extremely important: breaching them can have severe consequences for the ongoing data collection and beyond. When the rules are not observed, firms or people may decline participation or take legal action during or after data collection. These, in turn, may affect not only the ongoing data collection but also the general attitude of potential respondents toward data collection in society.

One general principle is confidentiality. In general, data users should not be able to learn sensitive information about identifiable subjects of the data collection. Sensitive information includes, but is not restricted to, information that may harm firms or individuals. When the data contains sensitive information, the principle of confidentiality implies that respondents should be impossible to identify. At a minimum that means that data needs to be de-identified: names and addresses should not be part of the dataset. But it is more than that. Some variables, or combinations of variables, may help identify firms or persons even without names and addresses. Ensuring confidentiality also means ensuring that no such combination allows respondents to be identified from observations.

The collection of data on people, or, as sometimes referred to, human subjects, is subject to a large body of regulation at both international and national levels. The regulation originates from medical research, but it has been adapted for data collection for non-medical purposes, too. The most important guiding principles include respect for persons (people should be treated as autonomous human beings), their protection from harm, and their equal treatment during data collection. It is good practice to obtain informed consent from people for collecting data on them. This means not only data collected here and now but also potential linkages to other data sources. In fact, when data collection is supported by research grants from government or non-governmental foundations, these, and many more, principles are required to be observed.

Another general principle is ownership of information. A lot of information and a lot of data is available on the web or offline. However, availability does not imply the right to analyze that data for any purpose. Who owns that information and what the owner permits to be done with that information is not always easy to find out. Nevertheless, we should always aim to understand the details of ownership and usage rights to make sure it is ethical and legal to collect and use the data.

The rules of data collection are complex. One seemingly good way to think about these issues is to consider ourselves to be a subject of the data collection and think about what protection we would need to feel safe and be willing to participate. Another seemingly good starting point is to consider whether similar data was collected recently. But these are not enough. Practices may not be OK just because we, as data analysts, would feel comfortable with them, or a recent data collection project got away with them. Instead, it is strongly advised to consult experts in the legal and ethical aspects of data collection.

### **Review Box 1.8 Ethical and legal principles**

- *•* Ethical and legal rules need to be fully observed; consulting experts is good practice before collecting data.
- *•* Important rules include ensuring confidentiality and observing ownership rights.

## **1.12 Main Takeaways**

Know your data: how it was born and what its major advantages and disadvantages are to answer your question.

- *•* Data quality is determined by how the data was born.
- *•* Data is stored in data tables, with observations in rows and variables in columns.

## **PRACTICE QUESTIONS**

- **1.** What are in the rows and columns of a data table? What are ID variables?
- **2.** What are xsec, tseries, and xt panel data? What's an observation in each? Give an example for each.
- **3.** What's the validity and what's the reliability of a variable? Give an example of a variable with high validity and one with low validity.
- **4.** What's selection bias? Give an example of data with selection bias and are without.
- **5.** List two common advantages of admin data and two potential disadvantages.
- **6.** How can we tell if a sample is representative of a population?
- **7.** List two sampling rules that likely lead to a representative sample and two sampling rules that don't.
- **8.** List three common features of Big Data. Why does each feature make data analysis difficult?
- **9.** An important principle for research is maintaining confidentiality. How can we achieve that when we collect survey data?
- **10.** You want to collect data on the learning habits of students in your data analysis class. List two survey methods that you may use and highlight their advantages and disadvantages.
- **11.** You want to collect data on the friendship network of students in a class. You consider two options: (1) collect their networks of Facebook users using data there (80% of them are on Facebook), or (2) conduct an online survey where they are asked to mark their friends from a list of all students. List arguments for each option, paying attention to representation, costs, and ethical issues.
- **12.** You consider surveying a sample of employees at a large firm. List four selection methods and assess whether each would result in a representative sample.

- **13.** You want to examine the growth of manufacturing firms in a country. You have data on all firms that are listed on the stock exchange. Discuss the potential issues of coverage and its consequences. Does it matter which country it is?
- **14.** 1000 firms are randomly selected from all the SMEs (small and medium enterprises) in a country. What is the population, what is the sample, and is the sample representative?
- **15.** You are doing a survey about the smoking habits of the students of your university and want to reach a 20% sample. Here are some potential sampling rules. Would each lead to a representative sample? Why or why not? (1) Stand at the main entrance and select every fifth entering student. (2) Get the students' email list from the administration and select every fifth person in alphabetic order. (3) The same, but select the first fifth of the students in alphabetic order. (4) The same, but now sort the students according to a random number generated by a computer and select the first fifth of them.

## **DATA EXERCISES**

Easier and/or shorter exercises are denoted by [\*]; harder and/or longer exercises are denoted by [\*\*].

- **1.** Take the hotels-vienna dataset used in this chapter and use your computer to pick samples of size 25, 50, and 200. Calculate the simple average of hotel price in each sample and compare them to those in the entire dataset. Repeat this exercise three times and record the results. Comment on how the average varies across samples of different sizes. [\*]
- **2.** Choose a course that you take, and design a short survey to measure how much time your classmates spend on this course, broken down by activities (lectures, practice sessions, study groups, individual study time, and so on). Carry out a web survey (e.g., using Survey Monkey, Google Forms ) among your classmates. Report the response rate and average of the main variables. Comment on your results. Write a short report on the challenges of designing and executing the survey. [\*\*]
- **3.** Choose two products that are sold in most supermarkets and gas stations. Visit ten retailers and record the price of each product. What difficulties, if any, did you encounter during this data collection? Are there differences in the prices you collected? Do you see an interesting pattern there? [\*\*]
- **4.** Collect data on used cars of a specific make and model (e.g., Ford Focus) in a city, from the Web, using a classified ads website or a used cars website as a source. Use web scraping to collect all available data on these cars. (Alternatively, collect the most important variables by hand from the 100 most recently advertised cars.) Write a short report on what you did, how many cars you ended up with in the data, and what difficulties you encountered, if any. [\*\*]
- **5.** Download country–year panel data on three variables ("indicators") of your choice from the World Bank website. Write a short report on what you did, how many countries and years you ended up with in the data, and what difficulties you encountered, if any. [\*]

## **REFERENCES AND FURTHER READING**

On surveys, we recommend Tourangeau et al. (2000). On sampling, a classic book is Kish (1965). A more recent overview is Bethlehem (2009).

On Big Data and data collection in marketing, Faro & Ohana (2018) is an informative discussion. Regarding technical issues, there is more on the World Bank API at http://datahelpdesk .worldbank.org The first surveys collected by the World Management Survey are summarized by Bloom et al. (2007). See also https://worldmanagementsurvey.org/ The online versus offline price data collection of the Billion Prices Project is described by Cavallo (2017). See also www.thebillionpricesproject.com/