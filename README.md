# Loan Default Risk Analysis (Berka Bank Data, 1993-1998)

I used PostgreSQL and Excel to find out which borrowers were more likely to default on their loans.

Data: 682 loans and about 1.06 million bank transactions from a Czech bank. Amounts are in Czech koruna (CZK).
Source: [The Berka dataset on Kaggle](https://www.kaggle.com/datasets/marceloventura/the-berka-dataset)

A bad loan means status B (finished, unpaid) or D (still running, in debt).
76 of the 682 loans are bad, a default rate of 11.14%.

## Dashboard

![Loan default dashboard](dashboard.png)

## Suggestions for lending rules

1. Lender could consider a manual check for applicants who had a negative balance or penalty interest before the loan. Their default rate is 90.32% compared to 7.37% without (only 31 borrowers).
2. Lender could consider reviewing loans where the monthly payment is 50% or more of the money coming in. Default rate is 39.39% compared to 8.39% for below 25% (only 33 borrowers).
3. Lender could consider asking for collateral on loans of CZK 300,000 and above. Default rate is 20.73% compared to 7.54% for loans under 100,000.

## Other things I found

- Before the loan, borrowers who later defaulted had about 15% lower average bank balance.
- Loan duration did not make much difference from 24 to 60 months.
- I could not see a clear link between default rate and region unemployment or average salary.
- There was no clear pattern with age group or sex. This is for description only and should not be used to decide loans.

## Limits

- These show a link, they don't prove the cause.
- Some groups are small, so a few loans can change the rate.
- Many loans are still running, especially from 1997 and 1998, so the default rates could change.
- The warning signs only found about 37% of bad loans, so they can't be the only check.

## Files

| File | What it is |
|---|---|
| `setup.sql` | Creates the tables |
| `berka_project_sql.sql` | Queries and findings for 10 questions |
| `berka.charts.xlsx` | Excel charts |
| `dashboard.png` | Picture of the charts |

## How to run

1. Download the CSV files from the Kaggle link.
2. Run `setup.sql` in PostgreSQL, then import each CSV (delimiter `;`, header on). The `order.csv` file goes into the `orders` table. For `district`, set the NULL string to `?`.
3. Run the queries in `berka_project_sql.sql`.

## Use of AI

Questions were AI generated. I wrote the queries with feedback and suggestions from AI.
