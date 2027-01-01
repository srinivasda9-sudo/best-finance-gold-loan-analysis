# Best Finance | Gold loan analysis

I started with a question from my finance background. If a branch keeps giving out more gold loans, is it earning enough interest to cover its expenses? I used sample gold-loan data from 2021 to 2025, checked the figures in Databricks SQL and built Power BI pages for the CFO, branch managers and collections team.

## What I found on the CFO page

Over the full period, the business collected ₹195.21 crore in interest and recorded ₹260.40 crore in expenses. That left a gap of ₹65.19 crore. I kept disbursement separate from income. Disbursement shows how much we lent, while interest collections tell us how much cash came back as interest.

![Executive and CFO dashboard](cfo-dashboard.png)

This screenshot is from filter testing. South is selected, but the figures displayed match the company totals. I use those figures for the company-level comparison.

## Comparing branches

I looked at loans per employee alongside disbursement to compare branches with different staffing levels. While checking Coimbatore for 2024, I noticed the cards updated but the scorecard repeated the same disbursement for unrelated branches. I changed the matrix rows to use region and branch from the same branch table. When I selected Narsingi, the corrected matrix showed a single branch under South.

[Branch dashboard during testing](branch-dashboard.png) · [Corrected Narsingi scorecard](corrected-branch-scorecard.png)

I also checked eight company-level measures against SQL. The results included ₹494.09 crore of outstanding principal, a 6.34% renewal rate and 300 loans per listed employee. [Loan KPI check](sql-check-loans.png) · [Renewal and staffing check](sql-check-renewals.png)

## Collections and overdue risk

I tracked how much interest we recovered and how often customers paid on time. Collection efficiency was 95.41%, while 73.10% of due schedules were paid in full by their due dates. A customer who pays late can still improve the first figure. For follow-up, I'd start by grouping overdue loans by days past due.

[My KPI definitions](project-notes.md) · [SQL examples](analysis.sql)

The images are saved views of the CFO and branch pages. The collections page is described above. I included [the two original Power BI project files](best-finance-power-bi-project-files.zip). Each file points to a separate report folder. The report folders and their local models still need to be added before the dashboards can be opened from this download.
