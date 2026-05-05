-- Subscription Pricing Analysis

-- Average price
SELECT 
    company,
    AVG(monthly_price) AS avg_price
FROM subscription_pricing
GROUP BY company;

-- Price per user
SELECT 
    company,
    plan_name,
    monthly_price,
    users,
    monthly_price / users AS price_per_user
FROM subscription_pricing;

-- Price difference %
SELECT 
    plan_name,
    MAX(CASE WHEN company = 'Spotify' THEN monthly_price END) AS spotify_price,
    MAX(CASE WHEN company = 'Apple Music' THEN monthly_price END) AS apple_price,
    (
        MAX(CASE WHEN company = 'Spotify' THEN monthly_price END) -
        MAX(CASE WHEN company = 'Apple Music' THEN monthly_price END)
    ) / 
        MAX(CASE WHEN company = 'Apple Music' THEN monthly_price END) * 100 
    AS price_difference_percent
FROM subscription_pricing
GROUP BY plan_name;
