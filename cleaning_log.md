# Cleaning log

| Issue | Action | Reason | Rows affected |
|---|---|---|---|
| Duplicate records: identical on all 28 columns except ID | Dropped the extra copies, kept the first | Brief says one row per customer; identical dates, spend and campaign flags cannot be coincidence, and keeping them would count the same customer twice | 182 |
| Dt_Customer stored as text | Converted to datetime | Needed for tenure and for the age reference year | 2058 |
| Education label '2n Cycle' | Renamed to 'Master' | 2n Cycle is the European name for a Master-level degree; keeping it separate splits one group | 188 |
| Marital_Status 'Alone' | Renamed to 'Single' | Same meaning as Single | 3 |
| Marital_Status 'Absurd' / 'YOLO' | Set to 'Unknown' | Not valid statuses; row kept because its campaign data is valid | 4 |
| Impossible Year_Birth (age over 100 in 2014): [1893, 1899, 1900] | Set to missing (NaN) | Not plausible; row kept, customer goes in Unknown age band | 3 |
| Missing Income | Left as missing, not imputed | Imputing would invent income values and distort income segments; they form an Unknown income group | 24 |
| Income placeholder 666,666 (next highest is about 162k) | Set to missing (NaN) | Looks like a placeholder, not a real income | 1 |
