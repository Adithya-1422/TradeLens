TradeLens
A self-contained financial data analysis project focussed on analysing trade execution data. SAS, SQL, statistical analysis, Power BI and DAX are utilised to analyse trade execution, and analyse the performance of different market centres to then highlight groups for further examination.
Introduction
Processed regulatory trade execution data is then used to produce insightful analysis using an automated process and interactive business intelligence tool.

This project effectively models the analysis of trade execution data and allows further examination into market centre execution times, price improvement and good quotes along with statistical outliers for the five NYSE Group market centres.
Objectives
To analyse trade execution times and quality for different market centres.
To benchmark market centre trade execution performance.
To highlight statistical outliers using the Interquartile Range (IQR) technique.
To analyse connections between execution time, order size and price improvement.
To determine groups for further examination using outlier and benchmarking information.
To utilise Power BI to communicate findings visually.
Technology
Technology Type
-------------------------------

SAS Studio – For data analysis.
SAS Macro – For automated file importing.
SAS DATA Step – For data cleansing and feature generation.
PROC SQL – Used for data aggregation and benchmarking.
PROC CORR – Conducts Spearman correlation analysis.
IQR – Highlights statistical outliers.
Power Query – For data transformation and validation.
DAX – To calculate key performance indicators.
Power BI – Interactive dashboards.
GitHub – Documentation and version control.
## Dataset
Monthly Summary Execution Quality Reports are produced by the NYSE Group.
Source: https://www.nyse.com/trade/reports/rule-605
Months analysed: August – October 2026
Market centres analysed:
New York Stock Exchange (NYSE)
NYSE American
NYSE Arca
NYSE National
NYSE Texas
Parameter
-------------------------------
Number of source CSV files 15
Number of market centres 5
Number of months analysed 3
Raw data rows 468
Number of excluded aggregate rows 58
Number of analysis groups 410
Number of analysis data columns 51
Each analysis group has been categorised by market centre, month, stock type, order type and order size.
Note: This dataset does not include granular trade data.
Project Structure
```mermaid
flowchart TD
A[NYSE Rule 605 Reports] --> B[15 Monthly CSV Files]
B --> C[SAS Macro-Based Data Ingestion]
C --> D[Data Cleaning and Validation]
D --> E[Feature Engineering]
E --> F[Exploratory Data Analysis]
F --> G[SQL Peer Benchmarking]
F --> H[Spearman Correlation Analysis]
G --> I[IQR Anomaly Detection]
I --> J[Investigation Priority Classification]
J --> K[Processed CSV Exports]
K --> L[Power Query and DAX]
L --> M[Executive Overview]
L --> N[Execution Quality]
L --> O[Risk Monitoring]
```
Analysis
1. Data Import
A SAS macro was constructed to automatically import the 15 monthly CSV files and merge them together. Information regarding the market centre and source file was included within the resulting merged dataset.
2. Data Cleansing
Validation was carried out to detect and exclude incomplete data, repeated groups and erroneous and conflicting aggregate groups.
As a precaution against double counting, aggregate data was also removed from the analysis dataset.
Parameter
-------------------------------
Raw data rows 468
Valid data rows 468
Invalid data rows 0
Repeated groups 0
Incomplete data rows 0
Aggregate data rows removed 58
Analysis data rows 410
Data validation % 100%
3. Feature Generation
Key features were generated relating to execution time, price improvement, good quotes and effective spread. Further features included comparative benchmarking information and examination priority levels.
Applying a logarithm function to execution times is a useful way of graphically displaying data which spans wide numerical ranges.
4. Data Analysis
Descriptive statistical analysis was undertaken and results were analysed for each market centre, month, stock type and order type.
Analysis was also carried out to compare the execution quality of Market Orders and Marketable Limit Orders.
5. Spearman Correlation
Spearman rank correlation analysis was undertaken to analyse the connections between execution times, order sizes, effective spread and price improvement.
Order Type
-------------------------------
Market Order -0.55375
Marketable Limit Order -0.44999
Negative correlations exist within this dataset between execution times and price improvement for both order types.
It must be noted that although these are statistical connections, they do not necessarily indicate cause and effect.
6. Benchmarking
A SQL methodology was devised to benchmark market centre performance against relevant groups.
Median execution times, execution time differences and good quote deviation values were then computed for benchmarking.
Performance Category
-------------------------------
Above Benchmark 158
Mixed Performance 171
Below Benchmark 77
Insufficient Benchmark Data 4
Total 410
Note: Below benchmark figure was derived from the 406 groups with adequate benchmark data.
7. Outlier Detection
Statistical outlier detection was performed utilising the IQR approach.
This works by subtracting the first quartile from the third quartile to obtain the IQR:
IQR = Q3 - Q1
Data was then assessed against the statistical limits and labelled accordingly to show if an outlier existed.
8. Examination Prioritisation
Examination priority levels were determined using the obtained information relating to both outliers and benchmarking.
Parameter
-------------------------------
Number of detected outliers 14
Outlier %
High priority groups 9
Medium priority groups 73
Total groups for examination 82
Examination % 20.00%
It should be noted that these are examination prioritisation indicators and do not confirm that groups have breached regulation or engaged in fraudulent behaviour.
## Power BI Dashboards
Page 1 – Executive Summary
This gives an overview of market performance, reporting groups, benchmarking and execution data.
Features:
Six interactive key performance indicators
Interactive controls for filtering by market, order type, stock type and month.
Graphical display of monthly market centre execution performance.
Market centre comparison.
Benchmarking performance visualisation.
[Click here to see screenshot: Executive Overview]
Page 2 – Execution Analysis
In-depth analysis of both execution times and execution quality is provided.
Features:
Mean and median execution times.
Price improvement and good quotes figures.
Analysis of order size performance.
Comparison of market centre price improvement data.
Graphical representation of execution time and price improvement.
Conditionally formatted matrix of market performance.
[Click here to see screenshot: Execution Quality]
Page 3 – Risk Analysis
This dashboard is designed for examination purposes and enables monitoring of both outlier and performance data.
Features:
Outlier and examination prioritisation key performance indicators.
Outlier levels per market centre.
Examination prioritisation distribution.
Interactive examination prioritisation report.
Conditionally formatted examination prioritisation information.
[Click here to see screenshot: Risk Monitoring]
Key Analysis Findings
Parameter
-------------------------------
Total groups 410
Mean execution time ~32,180ms
Median execution time 324.68ms
Good quotes % 87.95%
Price improvement % 22.31%
Mean effective spread 0.14%
Below benchmark groups 77
Below benchmark %
Detected outliers 14
Outlier %
Groups for examination 82
Insights
Variability in execution times: The mean execution time was around 99x greater than the median value, implying a highly positively skewed distribution. As such, it is beneficial to analyse data using both mean and median measures.
Below benchmark performance: Around 18.97% of analysed groups were deemed to be below benchmark. This emphasises areas where further examination of execution quality may be undertaken.
Examination prioritisation: Following analysis, 82 groups were highlighted for further examination. Of these, 9 were of high examination priority.
Execution quality connection: Negative Spearman correlations were detected between execution times and price improvement. Within the analysed groups, this suggests that lower price improvement was associated with increased execution times.
Below benchmark performance: Around 18.97% of analysed groups were deemed to be below benchmark. This emphasises areas where further examination of execution quality may be undertaken.
Examination prioritisation: Following analysis, 82 groups were highlighted for further examination. Of these, 9 were of high examination priority.
Execution quality connection: Negative Spearman correlations were detected between execution times and price improvement. Within the analysed groups, this suggests that lower price improvement was associated with increased execution times.
Repository
```text
TradeLens/
├── sas/
│   ├── 01_import.sas
│   ├── 02_cleaning.sas
│   ├── 03_analysis.sas
│   ├── 04_anomaly_detection.sas
│   └── 05_export.sas
├── data/
│   ├── raw/
│   └── processed/
│       ├── trade_final.csv
│       ├── data_quality_summary.csv
│       ├── detected_anomalies.csv
│       ├── investigation_report.csv
│       ├── market_performance.csv
│       ├── monthly_risk.csv
│       ├── order_type_risk.csv
│       └── risk_summary.csv
├── dashboard/
│   └── TradeLens.pbix
├── screenshots/
│   ├── executive_overview.png
│   ├── execution_quality.png
│   └── risk_monitoring.png
└── README.md
```
This illustrates the full local repository. Depending on re-distribution rights, source and data files may not be included within the public version of this repository.
How to Implement Project
1. Access and download the relevant monthly Summary Execution Quality Reports from the NYSE website.
2. Place the 15 source files within a ‘data/raw’ folder.
3. Load the source files into SAS Studio.
4. Amend the top level folder locations within the SAS code.
5. Run the 5 SAS files in sequence, starting with ‘01_import.sas’.
6. Output the analysed datasets.
7. Launch the Power BI report and amend the CSV source file locations within it.
8. Refresh the datasets and then navigate through the interactive dashboards.
## Limitations
Analysis has been conducted for 3 months and 5 NYSE Group market centres.
This dataset includes summary data only and not trade level data.
Furthermore, averages displayed on the dashboards are group specific, rather than weighted averages relating to the whole exchange.
Market centre analysis may be impacted by differing order make-up.
Statistical outliers do not confirm fraudulent behaviour, financial detriment or regulatory breaches.
Analysis outcomes are dependent on the downloaded dataset. On 16th November 2026, the NYSE issued a correction notice for its August 2026 reports. Therefore, source file versions should be verified when re-implementing analysis.
Future Development
Increase the analysed dataset to cover more months.
Automate data importing and dashboard refreshing on a monthly basis.
Monitor and analyse historical outlier data.
Investigate advanced statistical outlier detection.
Enable user-defined examination prioritisation.
Automate report generation.
Skills
SAS Programming
SAS Macros
ETL
PROC SQL
Data Cleansing
Feature Generation
Data Analysis
Statistical Analysis
Spearman Correlation
IQR Outlier Detection
Financial Analysis
Risk Analysis
Power Query
DAX
Power BI
Business Intelligence
Data Storytelling
## Author
Adithya Nandan
AI & Data Science | Data Analytics | Business Intelligence | SAS Programming

GitHub: https://github.com/Adithya-1422

Note: TradeLens is an independent learning and analysis project and is not affiliated with NYSE Group or the SEC.
