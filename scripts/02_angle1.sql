SELECT 
    strftime('%Y', "Date Joined") AS Year,
    Industry,
    COUNT(*) AS New_Unicorns
FROM unicorns
GROUP BY Year, Industry
ORDER BY Year, Industry;
