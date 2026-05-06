SELECT Industry, AVG(Val_2025) AS Avg_Valuation_2025
FROM unicorns
GROUP BY Industry
ORDER BY AVG(Val_2025) DESC;