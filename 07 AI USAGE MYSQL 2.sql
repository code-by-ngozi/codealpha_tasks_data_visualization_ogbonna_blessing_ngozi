USE AI_Usage_Analysis;

SELECT DATABASE();
SELECT *
FROM ai_usage_encoding_corrected;
#limit 10;

ALTER TABLE ai_usage_encoding_corrected
RENAME COLUMN `ï»¿User_ID` TO User_ID;

DESCRIBE ai_usage_encoding_corrected;

SELECT *
FROM ai_usage_encoding_corrected
WHERE User_ID = "U0055";

#CREATE TABLE ai_usage_and_impact_clean AS
SELECT * FROM (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY User_ID ORDER BY User_ID) AS Row_Num
    FROM ai_usage_encoding_corrected
) AS t
WHERE Row_Num > 1;

# Drop the row_num column
ALTER TABLE ai_usage_and_impact_clean DROP COLUMN Row_Num;

# Replace the staging table
DROP TABLE ai_usage_encoding_corrected;
RENAME TABLE ai_usage_and_impact_clean TO ai_usage_encoding_corrected;

#ALTER TABLE ai_usage_encoding_corrected
#RENAME COLUMN `ï»¿User_ID` TO User_ID;

Select *, Age 
FROM ai_usage_and_impact_staging
WHERE Age IS NULL OR TRIM(Age) = '';

Select *, Gender 
FROM ai_usage_encoding_corrected
WHERE Gender IS NULL OR TRIM(Gender) = '';

SET SQL_SAFE_UPDATES = 0;

UPDATE ai_usage_encoding_corrected
SET Gender = "N/A"
WHERE Gender IS NULL OR TRIM(Gender) = '';

SET SQL_SAFE_UPDATES = 0;

Select *, Gender 
FROM ai_usage_encoding_corrected;

Select *, Country 
FROM ai_usage_encoding_corrected
WHERE Country IS NULL OR TRIM(Country) = '';

UPDATE ai_usage_encoding_corrected
SET Country = "N/A"
WHERE Country IS NULL OR TRIM(Country) = '';

UPDATE ai_usage_encoding_corrected
SET User_Type = "N/A"
WHERE User_Type IS NULL OR TRIM(User_Type) = '';

UPDATE ai_usage_encoding_corrected
SET Education_Level = "N/A"
WHERE Education_Level IS NULL OR TRIM(Education_Level) = '';
    
UPDATE ai_usage_encoding_corrected
SET Profession = "N/A"
WHERE Profession IS NULL OR TRIM(Profession) = '';
  
UPDATE ai_usage_encoding_corrected
SET AI_Purpose = "N/A"
WHERE AI_Purpose IS NULL OR TRIM(AI_Purpose) = '';

UPDATE ai_usage_encoding_corrected
SET Would_Recommend = "N/A"
WHERE Would_Recommend IS NULL OR TRIM(Would_Recommend) = ''; 

UPDATE ai_usage_encoding_corrected
SET AI_Tool = "N/A"
WHERE AI_Tool IS NULL OR TRIM(AI_Tool) = ''; 

SELECT *
FROM ai_usage_encoding_corrected
;

UPDATE ai_usage_encoding_corrected
SET Profession_Fields = CASE
WHEN LOWER(Profession) LIKE 'n/a' THEN 'N/A'
ELSE Profession_Fields
END;

UPDATE ai_usage_encoding_corrected
SET Tasks_Performed = "N/A"
WHERE Tasks_Performed IS NULL OR TRIM(Tasks_Performed) = '';

SELECT DISTINCT Profession_Fields, Profession
FROM ai_usage_and_impact_staging
ORDER BY Profession_Fields;

SHOW VARIABLES LIKE 'character_set%';
