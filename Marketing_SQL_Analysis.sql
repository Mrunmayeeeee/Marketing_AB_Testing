CREATE DATABASE IF NOT EXISTS marketing_analytics;

USE marketing_analytics;
SELECT COUNT(*) 
FROM marketing_analytics.marketing_cleaned;
USE marketing_analytics;

SELECT *
FROM marketing_cleaned
LIMIT 10;

DESCRIBE marketing_cleaned;
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT user_id) AS unique_users,
    COUNT(*) - COUNT(DISTINCT user_id) AS duplicate_users
FROM marketing_cleaned;
SELECT converted, COUNT(*) AS total_users
FROM marketing_cleaned
GROUP BY converted;
SELECT
    test_group,
    COUNT(*) AS total_users,
    SUM(
        CASE
            WHEN LOWER(converted) IN ('true', '1')
            THEN 1 ELSE 0
        END
    ) AS total_conversions,
    ROUND(
        AVG(
            CASE
                WHEN LOWER(converted) IN ('true', '1')
                THEN 1 ELSE 0
            END
        ) * 100, 2
    ) AS conversion_rate,
    ROUND(AVG(total_ads), 2) AS average_ad_exposure
FROM marketing_cleaned
GROUP BY test_group;
SELECT
    most_ads_day,
    COUNT(*) AS total_users,
    ROUND(
        AVG(
            CASE
                WHEN LOWER(converted) IN ('true', '1')
                THEN 1 ELSE 0
            END
        ) * 100, 2
    ) AS conversion_rate
FROM marketing_cleaned
GROUP BY most_ads_day
ORDER BY conversion_rate DESC;
WITH campaign_performance AS (
    SELECT
        test_group,
        COUNT(*) AS total_users,
        AVG(
            CASE
                WHEN LOWER(converted) IN ('true', '1')
                THEN 1 ELSE 0
            END
        ) * 100 AS conversion_rate
    FROM marketing_cleaned
    GROUP BY test_group
)

SELECT
    a.conversion_rate AS ad_conversion_rate,
    b.conversion_rate AS control_conversion_rate,
    ROUND(a.conversion_rate - b.conversion_rate, 4)
        AS absolute_lift,
    ROUND(
        (a.conversion_rate - b.conversion_rate)
        / NULLIF(b.conversion_rate, 0) * 100, 2
    ) AS relative_lift
FROM campaign_performance a
CROSS JOIN campaign_performance b
WHERE a.test_group = 'ad'
AND b.test_group = 'psa';WITH exposure_segments AS (
    SELECT *,
        CASE
            WHEN total_ads <= 10 THEN 'Low'
            WHEN total_ads <= 50 THEN 'Medium'
            WHEN total_ads <= 100 THEN 'High'
            ELSE 'Very High'
        END AS exposure_level
    FROM marketing_cleaned
)

SELECT
    exposure_level,
    COUNT(*) AS total_users,
    ROUND(
        AVG(
            CASE
                WHEN LOWER(converted) IN ('true', '1')
                THEN 1 ELSE 0
            END
        ) * 100, 2
    ) AS conversion_rate
FROM exposure_segments
GROUP BY exposure_level
ORDER BY conversion_rate DESC;