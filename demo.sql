-- Synthetic transportation demand example; SQL Server
DECLARE @weekly TABLE (carrier varchar(10), report_date date, passengers int, PRIMARY KEY(carrier,report_date));
;WITH n AS (SELECT 0 AS i UNION ALL SELECT i+1 FROM n WHERE i<103)
INSERT @weekly SELECT c.carrier, DATEADD(week,i,CONVERT(date,'20230102')), 1000+10*i+100*(i%13)+c.offset_value FROM n CROSS JOIN (VALUES ('A',0),('B',300)) c(carrier,offset_value) OPTION (MAXRECURSION 104);
WITH weekly AS (SELECT report_date,SUM(passengers) AS total FROM @weekly GROUP BY report_date), monthly AS (SELECT DATEFROMPARTS(YEAR(report_date),MONTH(report_date),1) AS month_start, AVG(CAST(total AS decimal(18,2))) AS demand FROM weekly GROUP BY YEAR(report_date),MONTH(report_date))
SELECT a.month_start,a.demand AS actual,b.demand AS forecast,ABS(a.demand-b.demand) AS absolute_error FROM monthly a JOIN monthly b ON b.month_start=DATEADD(year,-1,a.month_start) ORDER BY a.month_start;
