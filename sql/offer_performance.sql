-- SQLite; load data/outreach_aggregate.csv into outreach first.
-- Use SUM of counts, never an average of market-level percentages.
SELECT
    "Offer" AS offer,
    SUM("Prospect count") AS prospects,
    SUM("Contact count") AS contacts,
    SUM("Reply count") AS replies,
    SUM("Bounce count") AS known_bounces,
    ROUND(100.0 * SUM("Contact count") / NULLIF(SUM("Prospect count"), 0), 1) AS contact_pct,
    ROUND(100.0 * SUM("Reply count") / NULLIF(SUM("Contact count"), 0), 1) AS reply_pct,
    ROUND(100.0 * SUM("Bounce count") / NULLIF(SUM("Contact count"), 0), 1) AS bounce_pct
FROM outreach
GROUP BY "Offer"
ORDER BY contacts DESC, offer;
