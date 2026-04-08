SELECT*
FROM dbo.[Crime Statistics New]

-- Remove Leading/Trailing Whitespace
UPDATE [Crime Statistics New]
SET [Reported_Date] = LTRIM(RTRIM([Reported_Date])),
    [Suburb_Incident] = LTRIM(RTRIM([Suburb_Incident])),
    [Postcode_Incident] = LTRIM(RTRIM([Postcode_Incident])),
	[Offence_count] =  LTRIM(RTRIM([Offence_count])),
    [Offence_Level_1_Description] = LTRIM(RTRIM([Offence_Level_1_Description])),
    [Offence_Level_2_Description] = LTRIM(RTRIM([Offence_Level_2_Description])),
    [Offence_Level_3_Description] = LTRIM(RTRIM([Offence_Level_3_Description]));

-- Handle Missing Postcodes
UPDATE [Crime Statistics New]
SET [Postcode_Incident] = -1
WHERE [Postcode_Incident] IS NULL;

-- Standardize Postcodes
UPDATE [Crime Statistics New]
SET [Postcode_Incident] = UPPER(REPLACE([Postcode_Incident], ' ', ''));

-- Remove Duplicate Rows
WITH CTE AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY 
              [Reported_Date], 
              [Suburb_Incident], 
              [Postcode_Incident], 
              [Offence_Level_1_Description], 
              [Offence_Level_2_Description], 
			  [Offence_Level_3_Description], 
              [Offence_count]
           ORDER BY (SELECT NULL)) AS RowNum
    FROM [Crime Statistics New]
)
DELETE FROM CTE WHERE RowNum > 1;

-- Validate Data Types 
UPDATE [Crime Statistics New]
SET [Offence_count] = NULL
WHERE TRY_CAST([Offence_count] AS INT) IS NULL;

