"""Private tracker -> public offer/market aggregates.

Usage: python src/prepare_aggregate.py /private/path/tracker.csv data/outreach_aggregate.csv
Run on a trusted local machine or a private Colab session. Never commit the raw tracker.
"""
import argparse
import csv
from collections import defaultdict
from pathlib import Path

OFFERS = {
    "Content repurposing": "Content repurposing",
    "Property Marketing Pack (199 PLN)": "Property Marketing Pack",
    "Real Estate AI Launchpad ($27)": "Real Estate AI Launchpad",
}
COUNTRIES = {
    "USA": "United States", "UK": "United Kingdom", "UAE": "United Arab Emirates",
    **{x: x for x in ("India", "Poland", "Germany", "Canada", "Philippines",
                       "Latvia", "Finland", "Belgium", "Netherlands", "Oman",
                       "Bahrain", "Kuwait", "Singapore", "Hong Kong", "Argentina")},
}
EVENTS = {
    "Contact count": "First sent date", "Reply count": "Reply date",
    "Bounce count": "Bounce date", "Paid count": "Paid date",
    "Follow-up count": "Follow-up date", "Evidence count": "Gmail sent ID / evidence",
}
OUTCOMES = {"Positive count": "Positive", "Neutral count": "Neutral / question",
            "Rejected count": "Rejected"}
FIELDS = ["Offer", "Market", "Prospect count", "Contact count", "Reply count",
          "Bounce count", "Paid count", "Positive count", "Neutral count",
          "Rejected count", "Follow-up count", "Missing email count",
          "Eligibility unapproved count", "Missing duplicate check count",
          "Excluded count", "Evidence count"]

def aggregate(source):
    with open(source, encoding="utf-8-sig", newline="") as file:
        rows = [{k: (v or "").strip() for k, v in row.items()}
                for row in csv.DictReader(file)]
    groups = defaultdict(lambda: {k: 0 for k in FIELDS[2:]})
    seen = {}
    duplicates = 0
    blank_emails = 0
    for row in rows:
        email = row["Business email"].casefold()
        if email:
            if email in seen:
                # A conflicting duplicate needs manual review rather than silently
                # losing contact events or choosing the wrong offer.
                if seen[email] != {**row, "Business email": email}:
                    raise ValueError("Conflicting duplicate email: review the private tracker.")
                duplicates += 1
                continue
            seen[email] = {**row, "Business email": email}
        else:
            blank_emails += 1  # blank addresses are not evidence of duplicate identities
        offer = OFFERS[row["Offer"]]
        market = COUNTRIES.get(row["Country"], "Mixed / unverified")
        group = groups[(offer, market)]
        group["Prospect count"] += 1
        for metric, field in EVENTS.items():
            group[metric] += bool(row[field])
        for metric, value in OUTCOMES.items():
            group[metric] += row["Response outcome"] == value
        group["Missing email count"] += not email
        group["Eligibility unapproved count"] += row["Channel eligibility"] != "Eligible / approved"
        group["Missing duplicate check count"] += not row["Duplicate check"]
        group["Excluded count"] += "exclude from 100" in row["Next action / notes"].lower()
    result = [{"Offer": offer, "Market": market, **counts}
              for (offer, market), counts in groups.items()]
    return result, {"source_rows": len(rows), "exact_duplicate_emails_removed": duplicates,
                    "missing_emails": blank_emails, "aggregate_rows": len(result)}

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    groups, audit = aggregate(args.source)
    args.destination.parent.mkdir(parents=True, exist_ok=True)
    with args.destination.open("w", encoding="utf-8-sig", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(groups)
    print(audit)

if __name__ == "__main__":
    main()
