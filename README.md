# AI USAGE AND IMPACT ON STUDENTS & PROFESSIONALS
## Introduction

Artificial Intelligence (AI) has become an important part of education and professional work, supporting activities such as studying, writing, coding, research, data analysis and content creation.

This project focuses on analyzing AI usage among students and professionals, exploring the tools they use, their purposes and the perceived impact of AI on productivity, accuracy, satisfaction and time savings.

The analysis was carried out using SQL, Python, Power Query and Power BI to create interactive dashboards and present key findings.

## Problem Statement

The growing adoption of Artificial Intelligence has raised questions about how individuals use these tools and the value they derive from them. AI usage, productivity, satisfaction and associated costs may vary across age groups, education levels, professional fields and AI tool involved.

The challenge in this project is to explore and interpret these patterns by analyzing survey data and building interactive dashboards that provide insights into AI adoption, tool performance and its perceived value among students and professionals.

## Data Sourcing
The dataset was obtained from Kaggle.\
**Dataset:** AI Usage and Impact on Students & Professionals\
**Dataset Creator:** **Eisha Tuz Zuhra**\
**Source:** [Kaggle Dataset](https://www.kaggle.com/datasets/eishatuzzuhra/ai-usage-and-impact-on-students-and-professionals/data)\
**Records:** 288 respondents in the final dashboard analysis.

## Key Fields:

- User ID
- Age
- Gender
- Country
- User Type
- Education Level
- Profession
- AI Tool
- AI Purpose
- AI Usage Hours Per Day
- Tasks Performed
- Productivity Score
- Accuracy Rating
- Satisfaction Score
- Monthly Income
- Monthly AI Cost
- Time Saved Hours Per Week
- Would Recommend
  
## Data Transformation and Cleaning

- Before analysis, the dataset was prepared using MySQL, Python and Power Query to improve data quality, accuracy and consistency.
- Created a database and staging table in MySQL for data preparation.
- Inspected the dataset structure and corrected the User_ID column name affected by an encoding marker.
- Identified duplicate user records using ROW_NUMBER() and User_ID.
- Checked for missing and blank values and replaced missing categorical entries with N/A.
- Standardized selected categorical values and grouped profession titles into broader professional fields.
- Used Python and Pandas to correct text encoding issues and translate profession titles into English.
- Assessed missing values and exported the corrected dataset for further processing.
- Used Power Query to promote headers, adjust column names and data types, trim text, standardize capitalization, replace selected values and create conditional and custom columns.
  
View the cleaned data below.
<img width="1490" height="615" alt="Clean DataSet" src="https://github.com/user-attachments/assets/d4c91044-a5c5-4336-bf90-464a64d73f03" />


## Data Modelling

The prepared dataset was loaded into Power BI for analysis.\
The report was structured to support analysis across respondent demographics, AI usage patterns, AI tools, professional fields and user-reported outcomes.
The dashboard uses interactive visuals and filters to explore the different dimensions of AI adoption and impact.

## Analytics and Measures

Key DAX measures were created to monitor AI usage and user-reported outcomes:

| Measure | Description |
| --- | --- | 
| Total Respondents | Measures the total number of respondents included in the analysis |
| Professional Respondents | Measures the number of respondents classified as professionals |
| Student Respondents | Measures the number of respondents classified as students |
| Average Age | Calculates the average age of respondents |
| Average AI Usage Hours | Measures average daily AI usage |
| Average Productivity Score | Measures the average reported productivity score |
| Average Accuracy Rating | Measures the average reported accuracy rating |
| Average Satisfaction Score | Measures average user satisfaction |
| Average Hours Saved | Measures average weekly time saved |
| Average Monthly AI Cost | Measures average reported monthly AI expenditure |
| Recommendation Rate | Measures the percentage of respondents who would recommend AI tools |

## Dashboard and Visuals
The Power BI report consists of three interactive dashboard pages.

## Page 1: AI Adoption – Who Uses AI the Most?
<img width="1101" height="546" alt="AI Adoption" src="https://github.com/user-attachments/assets/bbca463a-5d7e-4bce-b8ed-37f864212da4" />

**KPI Cards:**

- Total Respondents
- Professional Respondents
- Student Respondents
- Average Age
- Average AI Usage Hours
- Recommendation Rate
  
**Charts and Visuals:**
- Average AI Usage by Age Group
- Respondents by AI Purpose
- Respondents by Professional Field
- Total Respondents by Country
- Average AI Usage by Education Level
- Gender Distribution
  
## Page 2: AI Tool Performance – Which Tools Deliver Better User-Reported Results?
<img width="1098" height="546" alt="AI Tool Performance" src="https://github.com/user-attachments/assets/fd5fc501-f4dc-41f7-9265-b881c065724d" />

**KPI Cards:**

- Average Productivity Score
- Average Accuracy Rating
- Average Satisfaction Score
- Average Hours Saved Per Week
  
**Charts and Visuals:**

- Average Accuracy Rating by AI Tool
- Average Hours Saved Per Week by AI Tool
- Average Daily Usage Hours by AI Tool
- Average Productivity Score by AI Tool
- Average Monthly AI Cost by AI Tool
- Total Recommendations by AI Tool
  
## Page 3: AI Value – Productivity, Income & Cost
<img width="1096" height="549" alt="AI Value" src="https://github.com/user-attachments/assets/61bc0a90-24e8-480e-a990-c9a7b798dc20" />

**KPI Cards:**
- Average Monthly Income
- Average Monthly AI Cost
- Average Hours Saved Per Week
- Average Productivity Score
- Recommendation Rate
  
**Charts and Visuals:**

- Average AI Cost by Monthly Income
- Satisfaction by Education Level
- AI Recommendation Distribution
- Average Monthly AI Cost by AI Purpose
- Average Weekly Hours Saved by Professional Field
- Monthly AI Cost vs. Hours Saved Per Week
- Monthly AI Cost vs. Productivity Score
  
## Insights and Findings

The dataset comprises **288** respondents, including **151** students and **137** professionals.\
The average age is approximately **30** years, while average daily AI usage is **2.94** hours.

**AI Adoption Analysis**

**Coding** is the most reported Purpose for AI Usage, with **65** respondents, followed by **writing** with 49 respondents and office work as the least with **11** respondents.\
**Software Development and Information Technology** is the largest professional field represented, with **68** respondents.\
Respondents aged **55 and above** record the highest average daily AI usage at **3.85 hours**.\
**High School** respondents record the highest average usage by education level at **3.51 hours**.\
Male respondents account for **52.35%** of the dataset, while female respondents account for **42.24%.**

**AI Tool Performance Analysis**

**Grammarly** records the highest average accuracy rating at **3.98**, followed by DeepSeek at **3.8**.\
**Microsoft Copilot** and **DeepSeek** record the highest average productivity score at **5.5**.\
**Microsoft Copilot** and **DeepSeek** record the highest average weekly time saved at **6.6 hours**.\
**DeepSeek** records the highest average daily usage at **3.8 hours**.\
**ChatGPT** is the most recommended AI Tool, with **42.6** of Yes responses.\
**Claude** records the highest monthly AI cost averaging at **14.1**

**AI Value Analysis**

The average **productivity score is 5.24**, while the **average satisfaction score is 6.13**.\
Approximately **60.07%** of respondents would recommend AI tools,**25.09%** would not, and **14.84%** selected maybe.\
**Content Creation** records the highest average monthly AI cost at **15.2**.\
**Business and Administration** records the highest average weekly time savings by professional field at **7.6 hours**.\
The scatter charts do not show a clear, consistent relationship between monthly AI cost and productivity or time saved.

## Recommendations

1. Educational institutions and organizations should encourage responsible AI adoption and provide guidance on effective AI use.
2. Users should select AI tools based on their specific needs, reported performance and affordability.
3. Students and professionals should evaluate whether AI tools genuinely improve their workflows and save time.
4. Further research using larger and more representative datasets could provide deeper insights into AI adoption and its impact.
   
## Conclusion
This analysis provides an overview of how students and professionals use AI tools and how they perceive their impact on productivity, accuracy, satisfaction, and time savings.\
The findings highlight differences in AI adoption across age groups, education levels, professional fields and usage purposes. They also reveal variations in reported performance and costs across AI tools.

The findings are based on self-reported survey responses and do not establish causal relationships between AI usage and productivity.

## Author
Blessing Ogbonna (Data Analyst)


