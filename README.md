# Agent Stack Co. — Outreach Analytics

**George Williams Mugabi** · Business analytics portfolio · 5–9 December 2026

This case study evaluates a real outbound prospecting sprint across three service offers. It separates how widely an offer was contacted from how the contacted audience responded, so decisions are based on comparable evidence.

## Results

| Prospects | Contacted | Replies | Reply rate | Known bounce rate | Paid |
| --: | --: | --: | --: | --: | --: |
| 134 | 107 | 7 | 6.5% | 9.3% | 0 |

| Offer | Prospects | Contacts | Replies | Reply rate | Known bounces |
| :-- | --: | --: | --: | --: | --: |
| Content repurposing | 114 | 101 | 7 | 6.9% | 9 |
| Property Marketing Pack | 12 | 6 | 0 | 0.0% | 1 |
| Real Estate AI Launchpad | 8 | 0 | 0 | N/A | 0 |

Content repurposing received almost all outreach and all observed replies. The Property Marketing Pack's six contacts are too few to support a strong comparison, and the Launchpad had no recorded contacts at all. Its reply rate is undefined, not zero. The next sprint should improve contact-data checks and test offers with more comparable volumes before drawing a conclusion about demand.

Seven replies comprised one positive, five neutral/question and one rejection. No paid conversions were recorded during this snapshot.

## Explore the project

- **[Interactive dashboard](index.html)** — download the HTML document and open it locally; all filters and charts use the included aggregate data.
- **[Power BI project](powerbi/AgentStack.pbip)** — clone/download the entire repository and open in Power BI Desktop for offer and market filtering, KPI cards and cross-filtered views.
- **[Colab / Python notebook](notebooks/outreach_analysis.ipynb)** — reproduce data validation, SQL queries, visual summaries and interpretation. [Open in Google Colab](https://colab.research.google.com/github/NEMZ11/agent-stack-outreach-analytics/blob/main/notebooks/outreach_analysis.ipynb).
- **[SQL queries](sql/)** — grouped and overall KPIs using SQLite.
- **[Public data](data/outreach_aggregate.csv)** — 23 offer/market groups, not prospect-level records.
- **[Privacy-preserving preparation script](src/prepare_aggregate.py)** — normalize labels, check duplicates and aggregate the private tracker; the original tracker is intentionally not included.

## Method

1. Inspect and trim the raw tracker values; normalize offer names and market aliases. Assign ambiguous or missing geography to “Mixed / unverified” rather than guessing.
2. Check normalized nonblank email addresses for duplicates. In the source snapshot, 125 nonblank addresses are unique and nine are missing. No duplicate-email rows needed removal. Do not treat blank emails as duplicates.
3. Derive event flags from nonblank recorded dates and count reply outcomes. Group by offer and market, keeping only aggregate counts; drop identity, email, company, URLs, send references and notes.
4. Calculate rates from summed counts in SQLite and Power BI DAX. Check totals across the notebook, dashboard and report.
5. Produce a one-page Power BI report with an embedded static import and interactive offer/market slicers.

## Metric definitions and limitations

- **Prospect:** a tracker record retained after duplicate checking; not a verified unique physical person.
- **Contact:** a retained record with a first-sent date. This is recorded outreach, not independently confirmed delivery.
- **Reply rate:** records with reply dates / contacts. **Known bounce rate:** records with bounce dates / contacts. Zero contacts returns an undefined rate, not 0%.
- **Contact rate:** contacts / prospects. Non-bounced contacts are not proof that messages reached an inbox. A confirmed delivery rate cannot be calculated from this tracker.
- This is a fixed five-day operational snapshot, not an experiment or a live Gmail audit. Timing, eligibility, small samples and follow-up can affect comparisons. The public dataset is aggregated to protect individual prospect information.

## Reproduce

Download or clone this repository. Open the notebook from the project directory (or upload to a private Colab notebook and follow its instructions). To build the report, preserve the `powerbi/AgentStack.Report` and `powerbi/AgentStack.SemanticModel` directories; select **Refresh** or **Transform data → Close & Apply** if the data model is initially blank. The Power Query source is embedded and requires no credentials. Check the headline totals against the table above.

Tools: Python, Google Colab, SQLite, Power Query, DAX, Power BI Desktop, HTML/CSS/JavaScript.  
AI-assisted implementation; based on the owner's genuine sprint data.
