let
    Source = #table({"Offer", "Market", "Prospect count", "Contact count", "Reply count", "Bounce count", "Paid count", "Positive count", "Neutral count", "Rejected count", "Follow-up count", "Missing email count", "Eligibility unapproved count", "Missing duplicate check count", "Excluded count", "Evidence count"}, {
        {"Real Estate AI Launchpad", "United States", 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0, 0, 0},
        {"Property Marketing Pack", "Poland", 7, 2, 0, 0, 0, 0, 0, 0, 0, 1, 7, 0, 2, 2},
        {"Content repurposing", "United States", 16, 14, 2, 0, 0, 1, 1, 0, 3, 0, 15, 0, 0, 14},
        {"Content repurposing", "Mixed / unverified", 31, 26, 0, 2, 0, 0, 0, 0, 0, 1, 31, 1, 0, 26},
        {"Property Marketing Pack", "United States", 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0},
        {"Content repurposing", "United Kingdom", 24, 24, 2, 2, 0, 0, 1, 1, 0, 0, 23, 0, 0, 24},
        {"Property Marketing Pack", "Germany", 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1},
        {"Content repurposing", "Philippines", 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 2},
        {"Content repurposing", "Latvia", 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1},
        {"Content repurposing", "Finland", 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1},
        {"Content repurposing", "Canada", 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 2},
        {"Content repurposing", "Belgium", 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1},
        {"Content repurposing", "Netherlands", 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 2},
        {"Content repurposing", "United Arab Emirates", 21, 15, 2, 2, 0, 0, 2, 0, 0, 6, 21, 6, 0, 15},
        {"Content repurposing", "Oman", 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1},
        {"Property Marketing Pack", "United Arab Emirates", 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 3},
        {"Content repurposing", "Bahrain", 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1},
        {"Content repurposing", "Kuwait", 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1},
        {"Content repurposing", "Singapore", 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1},
        {"Content repurposing", "India", 6, 6, 0, 3, 0, 0, 0, 0, 0, 0, 6, 0, 0, 6},
        {"Content repurposing", "Hong Kong", 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1},
        {"Content repurposing", "Germany", 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1},
        {"Content repurposing", "Argentina", 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1}
    }),
    Typed = Table.TransformColumnTypes(Source, {{"Offer", type text}, {"Market", type text}, {"Prospect count", Int64.Type}, {"Contact count", Int64.Type}, {"Reply count", Int64.Type}, {"Bounce count", Int64.Type}, {"Paid count", Int64.Type}, {"Positive count", Int64.Type}, {"Neutral count", Int64.Type}, {"Rejected count", Int64.Type}, {"Follow-up count", Int64.Type}, {"Missing email count", Int64.Type}, {"Eligibility unapproved count", Int64.Type}, {"Missing duplicate check count", Int64.Type}, {"Excluded count", Int64.Type}, {"Evidence count", Int64.Type}})
in
    Typed
