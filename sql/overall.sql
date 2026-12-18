SELECT
    SUM("Prospect count") AS prospects,
    SUM("Contact count") AS contacts,
    SUM("Reply count") AS replies,
    SUM("Bounce count") AS known_bounces,
    SUM("Paid count") AS paid,
    ROUND(100.0 * SUM("Reply count") / NULLIF(SUM("Contact count"), 0), 1) AS reply_pct,
    ROUND(100.0 * SUM("Bounce count") / NULLIF(SUM("Contact count"), 0), 1) AS bounce_pct
FROM outreach;
