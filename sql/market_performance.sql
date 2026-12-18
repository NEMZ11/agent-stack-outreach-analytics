SELECT
    "Market" AS market,
    SUM("Prospect count") AS prospects,
    SUM("Contact count") AS contacts,
    SUM("Reply count") AS replies,
    SUM("Bounce count") AS known_bounces,
    ROUND(100.0 * SUM("Reply count") / NULLIF(SUM("Contact count"), 0), 1) AS reply_pct
FROM outreach
GROUP BY "Market"
ORDER BY contacts DESC, market;
