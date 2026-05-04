-- Распределение по зонам риска
SELECT risk_level, COUNT(*) FROM churn_scores 
WHERE scored_at > NOW() - INTERVAL '7 days' 
GROUP BY risk_level;

-- Динамика среднего score
SELECT DATE(scored_at) AS date, AVG(score) 
FROM churn_scores 
WHERE scored_at > NOW() - INTERVAL '30 days' 
GROUP BY date ORDER BY date;

-- Частота интервенций
SELECT action_type, COUNT(*) FROM retention_actions 
WHERE acted_at > NOW() - INTERVAL '30 days' 
GROUP BY action_type;

-- Причины оттока (топ-5)
SELECT reason, COUNT(*) FROM retention_actions 
WHERE reason != 'Не удалось определить' 
GROUP BY reason ORDER BY 2 DESC LIMIT 5;
