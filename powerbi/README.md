# Power BI Desktop

Open AgentStack.pbip from this directory, keeping the report and semantic model folders intact. If visuals are empty, use Transform data → Close & Apply. The 23 anonymized offer/market aggregates are embedded in Power Query, so no external connection or credentials are required.

Expected all-offers values: 134 prospects; 107 contacts; 7 replies; 10 known bounces; 6.5% reply rate; 9.3% bounce rate. Select Real Estate AI Launchpad to verify eight prospects, zero contacts and blank rates.

The original report was opened in Power BI Desktop by the portfolio owner; the included project mirrors the requested clustered comparison and descending market sort as source edits. The revised source is schema-checked but should be reopened in Desktop to verify rendering.

If the PBIP format does not open, import ../data/outreach_aggregate.csv as a table named Outreach; use DAX_Measures.txt and Industrial_Theme.json to recreate the report.

Microsoft project documentation: https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-overview

Standard CY26SU02 base theme resource sourced from public technical scaffold: https://github.com/solid-data-public/powerbi-poc/tree/main/templates/pbir-base-theme . Custom theme, visuals and model created for this case study.
