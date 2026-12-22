-- Revenue leakage by cause (warehouse version of the checks in analysis.py)
SELECT
  SUM(charged_price * GREATEST(discount_rate - discount_cap, 0)) AS leak_discount_above_cap,
  SUM(GREATEST(rate_card - charged_price, 0))                    AS leak_below_rate_card,
  SUM(net_gmv * GREATEST(take_rate_floor - take_rate, 0))        AS leak_take_below_floor,
  SUM(net_gmv * GREATEST(payout_rate - payout_cap, 0))           AS leak_payout_above_cap,
  SUM(charged_price) AS gross_gmv, SUM(revenue_rs) AS revenue, COUNT(*) AS orders
FROM orders;

-- Worst city-category slices by leakage as a share of GMV
SELECT city, category, COUNT(*) AS orders,
       SUM(leakage_total) AS leakage,
       100.0 * SUM(leakage_total) / SUM(charged_price) AS leakage_pct_gmv,
       AVG(discount_rate) * 100 AS avg_discount_pct
FROM orders
GROUP BY city, category
ORDER BY leakage_pct_gmv DESC;
