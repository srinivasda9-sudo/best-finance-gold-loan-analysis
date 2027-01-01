# How I calculated the numbers

Each transaction table answers a different question. One loan can have several payments, so I total loans and payments separately before comparing them. Otherwise the loan amount can be counted more than once.

| Question | My calculation |
| --- | --- |
| How much did we lend? | I summed loan amounts by disbursement date and counted distinct loan IDs. To display crore, I divided rupees by 10,000,000. |
| Did interest cover expenses? | I subtracted recorded expenses from collected interest. Dividing that difference by collected interest gave the margin shown on the CFO page. |
| How busy was each branch? | I counted loans and listed employees separately by branch, then divided the first count by the second. |
| How much principal was outstanding? | I used the reporting-date loan snapshot. Adding balances from several snapshot dates would count the same exposure repeatedly. |
| How often did eligible loans renew? | I matched matured loans to their renewal records and counted each original loan once. |
| Were borrowers paying on time? | I checked whether the payments received by each schedule's due date covered the full interest due. A partial payment by the due date can leave that schedule late. |

I checked the company-level totals in SQL. For a branch-specific decision, I'd also check the selected branch and date range before quoting its figures.
