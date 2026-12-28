-- portfolio_summary
SELECT COUNT(*) AS clients, SUM(defaulted) AS defaults,
               ROUND(100.0 * AVG(defaulted), 2) AS default_pct,
               ROUND(AVG(credit_limit), 2) AS average_limit_ntd
        FROM accounts;

-- latest_status
WITH segments AS (
          SELECT CASE WHEN last_status >= 1 THEN '1+ months late'
                      ELSE 'Other recorded status' END AS segment, defaulted
          FROM accounts
        )
        SELECT segment, COUNT(*) AS clients, SUM(defaulted) AS defaults,
               ROUND(100.0 * AVG(defaulted), 2) AS default_pct
        FROM segments GROUP BY segment ORDER BY default_pct DESC;

-- late_months
WITH grouped AS (
          SELECT late_months, COUNT(*) AS clients, SUM(defaulted) AS defaults,
                 ROUND(100.0 * AVG(defaulted), 2) AS default_pct
          FROM accounts GROUP BY late_months
        )
        SELECT *, DENSE_RANK() OVER (ORDER BY default_pct DESC) AS risk_rank
        FROM grouped ORDER BY late_months;

-- credit_limit_quartiles
WITH segments AS (
          SELECT NTILE(4) OVER (ORDER BY credit_limit, client_id) AS limit_quartile,
                 credit_limit, defaulted
          FROM accounts
        )
        SELECT limit_quartile, MIN(credit_limit) AS min_limit_ntd,
               MAX(credit_limit) AS max_limit_ntd, COUNT(*) AS clients,
               SUM(defaulted) AS defaults,
               ROUND(100.0 * AVG(defaulted), 2) AS default_pct
        FROM segments GROUP BY limit_quartile ORDER BY limit_quartile;