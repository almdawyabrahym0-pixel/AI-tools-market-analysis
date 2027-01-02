use TEST 
GO 
SELECT *
FROM ai_tools
SELECT MAX(Release_Year) 
FROM ai_tools;
----------------------------------------
---إيه هي أكتر 5 أدوات ليهازيارا ت شهريه 
SELECT TOP 5 Tool_Name, Monthly_Traffic_Est
FROM ai_tools
ORDER BY Monthly_Traffic_Est DESC;
---كام أداة موجودة في كل فئة رئيسية
---ده بيعرفك إيه المجالات اللي فيها زحمة وتنافس عالي.
SELECT Primary_Category, COUNT(*) AS Total_Tools
FROM ai_tools
GROUP BY Primary_Category
ORDER BY Total_Tools DESC;
---إيه هي أقدم وأحدث أداة في كل فئة رئيسية؟
SELECT Primary_Category, MIN(Release_Year) AS First_Release, MAX(Release_Year) AS Latest_Release
FROM ai_tools
GROUP BY Primary_Category;
---مين هي الأدوات اللي لسه محافظة على تقييم عالي
SELECT Tool_Name,Release_Year,User_Rating, Agentic_Capability_Score
FROM ai_tools
WHERE User_Rating >= 4.5
ORDER BY Release_Year ASC;
---تعرف إيه أكتر مجال فيه زحمة أدوات
SELECT TOP 3 Primary_Category, COUNT(Tool_Name) AS Number_of_Tools
FROM ai_tools
GROUP BY Primary_Category
ORDER BY Number_of_Tools DESC;
------------------------------------------------------------------------------------------------
---إيه هو متوسط سعر الأدوات اللي بتدعم الـ API؟
---ده بيجاوب على سؤال: هل الأدوات اللي بتوفر ربط برمجى أغلى من غيرها
SELECT API_Available, AVG(Starting_Price_USD) AS Average_Price
FROM ai_tools
GROUP BY API_Available;
---هاتلي الأدوات اللي تقييمها أعلى من 4.5 وسعرها أقل من 20 دولار
SELECT Tool_Name, User_Rating, Starting_Price_USD
FROM ai_tools
WHERE User_Rating > 4.5 AND Starting_Price_USD < 20;
---إيه هي الأدوات المجانية اللي عدد زياراتها عالي
---الفلتر كان ناقص: من غير شرط الزيارات الاستعلام بيرجّع كل أداة مجانية (71 أداة)
SELECT Tool_Name, Starting_Price_USD, Monthly_Traffic_Est
FROM ai_tools
WHERE Starting_Price_USD = 0
  AND Monthly_Traffic_Est >= 10000000
ORDER BY Monthly_Traffic_Est DESC;
---أقصى إيراد شهري ممكن لو كل مستخدم نشط دفع سعر البداية
---ده سقف نظري، مش إيراد فعلي: السعر شهري والمستخدمين تقدير، ومش كلهم بيدفعوا
SELECT Tool_Name, Starting_Price_USD, Active_Users_Est,
       (Starting_Price_USD * Active_Users_Est) AS Max_Monthly_Revenue_If_All_Paid_USD
FROM ai_tools
ORDER BY Max_Monthly_Revenue_If_All_Paid_USD DESC;
---مقارنة الأسعار بين الفئات المختلفةالعلي والاقل والمتوسط
SELECT Primary_Category, 
       MIN(Starting_Price_USD) AS Min_Price, 
       MAX(Starting_Price_USD) AS Max_Price,
       AVG(Starting_Price_USD) AS Avg_Price
FROM ai_tools
GROUP BY Primary_Category;
