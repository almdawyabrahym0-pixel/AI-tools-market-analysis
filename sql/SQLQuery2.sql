WITH CategoryStats AS (
SELECT 
Primary_Category,COUNT(*) AS Total_Tools,MIN(Release_Year) AS Oldest_Tool,
MAX(Release_Year) AS Newest_Tool,AVG(Starting_Price_USD) AS Avg_Price_In_Category,
MAX(Starting_Price_USD) AS Max_Price_In_Category
    FROM ai_tools
    GROUP BY Primary_Category
),
APIStats AS (
SELECT 
API_Available,AVG(Starting_Price_USD) AS Avg_Price_By_API
    FROM ai_tools
    GROUP BY API_Available
)

SELECT T.Tool_Name,T.Primary_Category,T.Starting_Price_USD,
T.User_Rating, T.Monthly_Traffic_Est,T.Active_Users_Est,
(T.Starting_Price_USD * T.Active_Users_Est) AS Potential_Revenue_USD,
 CS.Total_Tools AS Tools_In_This_Category,
 CS.Avg_Price_In_Category,
 AS2.Avg_Price_By_API
FROM ai_tools T
JOIN CategoryStats CS 
ON T.Primary_Category = CS.Primary_Category
JOIN APIStats AS2
ON T.API_Available = AS2.API_Available
ORDER BY T.Monthly_Traffic_Est DESC;