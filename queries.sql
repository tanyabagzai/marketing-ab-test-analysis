# Marketing A/B Test Analysis - SQL Queries
# Dataset: 588,101 users, ad (treatment) vs psa (control)



# Query 1 - Overall conversion rate by group

SELECT test_group,
       COUNT(*) AS users,
       SUM(converted) AS conversions,
       ROUND(AVG(converted)*100, 3) AS conv_rate_pct
FROM ab_test
GROUP BY test_group;



# Query 2 - Conversion by exposure bucket (4 buckets)
# Used for the segmented A/B test in Section 5

SELECT
  CASE
    WHEN total_ads <= 30  THEN '01-30'
    WHEN total_ads <= 75  THEN '31-75'
    WHEN total_ads <= 150 THEN '76-150'
    ELSE '150+'
  END AS exposure_bucket,
  test_group,
  COUNT(*) AS users,
  SUM(converted) AS conversions,
  ROUND(AVG(converted)*100, 2) AS conv_rate_pct
FROM ab_test
GROUP BY exposure_bucket, test_group
ORDER BY exposure_bucket, test_group;



# Query 3 - Frequency saturation (8 fine-grained buckets, ad group only)
# Used to identify the diminishing returns point

SELECT
  CASE
    WHEN total_ads <= 10  THEN '01-10'
    WHEN total_ads <= 25  THEN '11-25'
    WHEN total_ads <= 50  THEN '26-50'
    WHEN total_ads <= 75  THEN '51-75'
    WHEN total_ads <= 100 THEN '76-100'
    WHEN total_ads <= 150 THEN '101-150'
    WHEN total_ads <= 250 THEN '151-250'
    ELSE '250+'
  END AS bucket,
  COUNT(*) AS users,
  SUM(converted) AS conversions,
  ROUND(AVG(converted)*100, 2) AS conv_rate_pct
FROM ab_test
WHERE test_group = 'ad'
GROUP BY bucket
ORDER BY MIN(total_ads);



# Query 4 - Cost efficiency (impressions per conversion)
# Lower impressions_per_conv = more efficient

SELECT
  CASE
    WHEN total_ads <= 10  THEN '01-10'
    WHEN total_ads <= 25  THEN '11-25'
    WHEN total_ads <= 50  THEN '26-50'
    WHEN total_ads <= 75  THEN '51-75'
    WHEN total_ads <= 100 THEN '76-100'
    WHEN total_ads <= 150 THEN '101-150'
    WHEN total_ads <= 250 THEN '151-250'
    ELSE '250+'
  END AS bucket,
  SUM(total_ads) AS total_impressions,
  SUM(converted) AS conversions,
  ROUND(AVG(converted)*100, 2) AS conv_rate_pct,
  ROUND(SUM(total_ads) * 1.0 / NULLIF(SUM(converted), 0), 0) AS impressions_per_conv
FROM ab_test
WHERE test_group = 'ad'
GROUP BY bucket
ORDER BY MIN(total_ads);



# Query 5 - Day of week, both groups side by side

SELECT most_ads_day,
       ROUND(AVG(CASE WHEN test_group='ad'  THEN converted END)*100, 2) AS ad_pct,
       ROUND(AVG(CASE WHEN test_group='psa' THEN converted END)*100, 2) AS psa_pct
FROM ab_test
GROUP BY most_ads_day;



# Query 6 - Hour of day, ad group only

SELECT most_ads_hour,
       ROUND(AVG(converted)*100, 2) AS conv_pct,
       COUNT(*) AS users
FROM ab_test
WHERE test_group = 'ad'
GROUP BY most_ads_hour
ORDER BY most_ads_hour;



# Query 7 - Day x hour heatmap data

SELECT most_ads_day,
       most_ads_hour,
       ROUND(AVG(converted)*100, 2) AS conv_pct,
       COUNT(*) AS users
FROM ab_test
WHERE test_group = 'ad'
GROUP BY most_ads_day, most_ads_hour;
