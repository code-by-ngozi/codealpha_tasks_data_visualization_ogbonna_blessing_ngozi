CREATE DATABASE AI_Usage_Analysis;
USE AI_Usage_Analysis;

SELECT DATABASE();

SELECT *
FROM ai_usage_and_impact_raw;

SELECT count(*)
FROM ai_usage_and_impact_raw;

CREATE TABLE ai_usage_and_impact_staging
SELECT *
FROM ai_usage_and_impact_raw;

SELECT *
FROM ai_usage_and_impact_staging
limit 10;

# Create a new table with only Row_Num = 1
CREATE TABLE ai_usage_and_impact_clean AS
SELECT * FROM (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY User_ID ORDER BY User_ID) AS Row_Num
    FROM ai_usage_and_impact_staging
) AS t
WHERE Row_Num = 1;

# Drop the row_num column
ALTER TABLE ai_usage_and_impact_clean DROP COLUMN Row_Num;

# Replace the staging table
DROP TABLE ai_usage_and_impact_staging;
RENAME TABLE ai_usage_and_impact_clean TO ai_usage_and_impact_staging;

SELECT *
FROM ai_usage_and_impact_staging
WHERE User_ID = "U0055";

#To confirm no duplicates
SELECT * FROM(SELECT *, ROW_NUMBER() OVER(PARTITION BY User_ID ORDER BY User_ID) AS row_num
FROM ai_usage_and_impact_staging) AS non_duplicate
WHERE row_num > 1;

Select *, Age 
FROM ai_usage_and_impact_staging
WHERE Age IS NULL OR TRIM(Age) = '';

Select *, Gender 
FROM ai_usage_and_impact_staging
WHERE Gender IS NULL OR TRIM(Gender) = '';

UPDATE ai_usage_and_impact_staging
SET Gender = "N/A"
WHERE Gender IS NULL OR TRIM(Gender) = '';

SET SQL_SAFE_UPDATES = 0;

Select *, Gender 
FROM ai_usage_and_impact_staging;

Select *, Country 
FROM ai_usage_and_impact_staging
WHERE Country IS NULL OR TRIM(Country) = '';

UPDATE ai_usage_and_impact_staging
SET Country = "N/A"
WHERE Country IS NULL OR TRIM(Country) = '';

UPDATE ai_usage_and_impact_staging
SET User_Type = "N/A"
WHERE User_Type IS NULL OR TRIM(User_Type) = '';

UPDATE ai_usage_and_impact_staging
SET Education_Level = "N/A"
WHERE Education_Level IS NULL OR TRIM(Education_Level) = '';
    
UPDATE ai_usage_and_impact_staging
SET Profession = "N/A"
WHERE Profession IS NULL OR TRIM(Profession) = '';
  
UPDATE ai_usage_and_impact_staging
SET AI_Purpose = "N/A"
WHERE AI_Purpose IS NULL OR TRIM(AI_Purpose) = '';

UPDATE ai_usage_and_impact_staging
SET Would_Recommend = "N/A"
WHERE Would_Recommend IS NULL OR TRIM(Would_Recommend) = ''; 

UPDATE ai_usage_and_impact_staging
SET AI_Tool = "N/A"
WHERE AI_Tool IS NULL OR TRIM(AI_Tool) = ''; 

SELECT *
FROM ai_usage_and_impact_staging
;

SELECT DISTINCT Gender
FROM ai_usage_and_impact_staging
ORDER BY Gender;

UPDATE ai_usage_and_impact_staging
SET Gender = CASE 
				WHEN Gender IN ('F', 'Female') THEN 'Female'
                WHEN Gender IN ('m', 'Male') THEN 'Male'
                ELSE Gender
			END;
            
SELECT DISTINCT Country
FROM ai_usage_and_impact_staging
ORDER BY Country;

UPDATE ai_usage_and_impact_staging
SET Country = CASE 
				WHEN Country LIKE 'U.K%' THEN 'United Kingdom'
                WHEN Country LIKE 'United S%' THEN 'United States of America'
                ELSE Country
			END;
            
SELECT DISTINCT Education_Level
FROM ai_usage_and_impact_staging
ORDER BY Education_Level;

UPDATE ai_usage_and_impact_staging
SET Education_Level = CASE 
				WHEN Education_Level LIKE 'B%' THEN 'Bachelors'
                WHEN Education_Level LIKE 'H%' THEN 'High School'
				WHEN Education_Level LIKE 'M%' THEN 'Masters'
                  WHEN Education_Level LIKE 'P%' THEN 'PhD'
                   WHEN lower(Education_Level) LIKE 'u%' THEN 'Undergraduate'
                ELSE Education_Level
			END;
            

-- not yet done

SELECT DISTINCT AI_Tool
FROM ai_usage_and_impact_staging
ORDER BY AI_Tool;

SELECT DISTINCT AI_Purpose
FROM ai_usage_and_impact_staging
ORDER BY AI_Purpose;

UPDATE ai_usage_and_impact_staging
SET AI_Tool = CASE 
				WHEN AI_Tool LIKE 'Cha%' THEN 'ChatGPT'
                WHEN LOWER(AI_Tool) LIKE '%gemini' THEN 'Google Gemini'
                ELSE AI_Tool
			END;
            
SELECT DISTINCT Age
FROM ai_usage_and_impact_staging
ORDER BY Age
;

UPDATE ai_usage_and_impact_staging
SET Age = REGEXP_REPLACE(Age, '[^0-9.]', '');

SELECT DISTINCT Monthly_Income
FROM ai_usage_and_impact_staging
ORDER BY Monthly_Income;

UPDATE ai_usage_and_impact_staging
SET Monthly_Income = REGEXP_REPLACE(Monthly_Income, '[^0-9.]', '');

UPDATE ai_usage_and_impact_staging
SET Monthly_Income = TRIM(Monthly_Income);

SELECT DISTINCT AI_Usage_Hours_Per_Day
FROM ai_usage_and_impact_staging
ORDER BY AI_Usage_Hours_Per_Day;

UPDATE ai_usage_and_impact_staging
SET AI_Usage_Hours_Per_Day = REGEXP_REPLACE(AI_Usage_Hours_Per_Day, '[^0-9.]', '');

SELECT DISTINCT Monthly_AI_Cost
FROM ai_usage_and_impact_staging
ORDER BY Monthly_AI_Cost;

UPDATE ai_usage_and_impact_staging
SET Monthly_AI_Cost = REGEXP_REPLACE(Monthly_AI_Cost, '[^0-9.]', '');

SELECT DISTINCT Time_Saved_Hours_Per_Week
FROM ai_usage_and_impact_staging
ORDER BY Time_Saved_Hours_Per_Week;

UPDATE ai_usage_and_impact_staging
SET Time_Saved_Hours_Per_Week = REGEXP_REPLACE(Time_Saved_Hours_Per_Week, '[^0-9.]', '');

SELECT DISTINCT Work_or_Study_Hours_Per_Day
FROM ai_usage_and_impact_staging
ORDER BY Work_or_Study_Hours_Per_Day;

UPDATE ai_usage_and_impact_staging
SET Work_or_Study_Hours_Per_Day = REGEXP_REPLACE(Work_or_Study_Hours_Per_Day, '[^0-9.]', '');

SELECT *, Productivity_Score
FROM ai_usage_and_impact_staging
WHERE Productivity_Score = '2.1'
;

ALTER TABLE ai_usage_and_impact_staging
ADD COLUMN Profession_Fields VARCHAR(255);

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = Profession;

SELECT DISTINCT Profession_Fields, Profession
FROM ai_usage_and_impact_staging
ORDER BY Profession_Fields;

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession_Fields) LIKE '%analy%' THEN 'Data Analytics & Business Intelligence'
WHEN LOWER(Profession_Fields) LIKE  '%dado%' THEN 'Data Analytics & Business Intelligence'
WHEN LOWER(Profession_Fields) LIKE  '%data%' THEN 'Data Analytics & Business Intelligence'
WHEN LOWER(Profession_Fields) LIKE  '%statistics%' THEN 'Data Analytics & Business Intelligence'
WHEN LOWER(Profession_Fields) LIKE  '%Pesquisador%' THEN 'Data Analytics & Business Intelligence'
ELSE Profession_Fields
END;

SET SQL_SAFE_UPDATES = 0;

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession_Fields) LIKE '%software%' THEN 'Software Development & Information Technology'
WHEN LOWER(Profession_Fields) LIKE  '%computer%' THEN 'Software Development & Information Technology'
WHEN LOWER(Profession_Fields) LIKE  '%desenvolvedor%' THEN 'Software Development & Information Technology'
WHEN LOWER(Profession_Fields) LIKE  '%junior%' THEN 'Software Development & Information Technology'
WHEN LOWER(Profession_Fields) LIKE  '%veloppeur%' THEN 'Software Development & Information Technology'
WHEN LOWER(Profession_Fields) LIKE  '%information%' THEN 'Software Development & Information Technology'
ELSE Profession_Fields
END;

SELECT DISTINCT Profession_Fields, Profession
FROM ai_usage_and_impact_staging
WHERE LOWER(Profession) LIKE '%engineer%';

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession_Fields) LIKE '%learning%' THEN 'Artificial Intelligence & Machine Learning'
WHEN LOWER(Profession_Fields) LIKE  '%Artificial Intelligence Research Student%' THEN 'Artificial Intelligence & Machine Learning'
ELSE Profession_Fields
END;

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession_Fields) LIKE '%Academic Research Professor%' THEN 'Research'
WHEN LOWER(Profession_Fields) LIKE  '%Research Technician%' THEN 'Research'
WHEN LOWER(Profession_Fields) LIKE  '%Research Assistant%' THEN 'Research'
WHEN LOWER(Profession_Fields) LIKE  '%Research Scientist%' THEN 'Research'
WHEN LOWER(Profession_Fields) LIKE  '%Research Technician%' THEN 'Research'
ELSE Profession_Fields
END;

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession_Fields) LIKE '%Bio%' THEN 'Natural and Applied Sciences'
WHEN LOWER(Profession_Fields) LIKE  '%physics%' THEN 'Natural and Applied Sciences'
WHEN LOWER(Profession_Fields) LIKE  '%environmental%' THEN 'Natural and Applied Sciences'
WHEN LOWER(Profession_Fields) LIKE  '%mathematics%' THEN 'Natural and Applied Sciences'
ELSE Profession_Fields
END;

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession) LIKE '%electronics%' THEN 'Engineering & Technology'
WHEN LOWER(Profession) LIKE  'Engineering%' THEN  'Engineering & Technology'
WHEN LOWER(Profession) LIKE  '%Mechanical Engineering%' THEN 'Engineering & Technology'
ELSE Profession_Fields
END;

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession) LIKE '%content%' THEN 'Content Creation & Writing'
WHEN LOWER(Profession) LIKE  'Technical Writer' THEN  'Content Creation & Writing'
WHEN LOWER(Profession) LIKE  '%Contenu%' THEN 'Content Creation & Writing'
ELSE Profession_Fields
END;

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession) LIKE '%marketing%' THEN 'Digital Marketing and Media'
WHEN LOWER(Profession) LIKE  '%media%' THEN  'Digital Marketing and Media'
ELSE Profession_Fields
END;

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession) LIKE '%customer%' THEN 'Customer Service & Support'
WHEN LOWER(Profession) LIKE  '%Cliente%' THEN  'Customer Service & Support'
WHEN LOWER(Profession) LIKE  '%Kunden%' THEN  'Customer Service & Support'
ELSE Profession_Fields
END;
 
UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession) LIKE '%admin%' THEN 'Business & Administration'
WHEN LOWER(Profession) LIKE  '%Project%' THEN 'Business & Administration'
ELSE Profession_Fields
END;
    
UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession) LIKE '%literature%' THEN 'Art and Humanities'
WHEN LOWER(Profession) LIKE  'creative writing%' THEN 'Art and Humanities'
WHEN LOWER(Profession) LIKE  'history%' THEN 'Art and Humanities'
ELSE Profession_Fields
END;

UPDATE ai_usage_and_impact_staging
SET Profession_Fields = CASE
WHEN LOWER(Profession) LIKE '%Psychology%' THEN 'Psychology'
ELSE Profession_Fields
END;


SELECT *
FROM ai_usage_and_impact_staging;
#WHERE LOWER(Profession) LIKE '%Project%';

DESCRIBE ai_usage_and_impact_staging;

