-- =====================================================================
-- PROJECT: Loan default risk (Berka Czech bank data, 1993-1998)
-- Questions were AI generated. I wrote the queries with feedback and suggestions from AI.
-- Bad loan = status B or D. Amounts are in Czech koruna (CZK).
-- =====================================================================
-- 
-- Suggestions for lending rules:
-- 1. Lender could consider a manual check for applicants who had a negative balance or penalty interest before the loan. Their default rate is 90.32% compared to 7.37% without warning (only 31 borrowers).
-- 2. Lender could consider reviewing loans where the monthly payment is 50% or more of the money coming in. Default rate is 39.39% compared to 8.39% for below 25%(only 33 borrowers).
-- 3. Lender could consider asking for collateral on loans of CZK 300,000 and above. Default rate is 20.73% compared to 7.54% for loans under 100,000.
--
-- Note: this shows a link, it doesn't prove the cause. Many loans are still
-- running so the default rates could change.
--================================================================================
-- Q1: Data quality. How many rows are in each table, are there duplicates
--     or blanks, what are the date ranges, and what do the codes mean?
-- Finding:
-- Account: date range from 1993-01-01 to 1997-12-29.
-- Loan: date range from 1993-07-05 to 1998-12-08.
-- Trans: date range from 1993-01-01 to 1998-12-31.
-- Total of 2 nulls found in berka.district table, unemployment_1995 & crimes_1995.
-- No duplicate IDs were found. 
-- Blank text: trans operation 183,114, k_symbol 535,314, bank 782,812, account 760,931; orders k_symbol 1,379. Rows kept.
-- loan.status: A finished paid, B finished unpaid,
--              C running OK, D running in debt. Bad loan = B or D.
-- trans.type:  PRIJEM money in, VYDAJ money out, VYBER cash withdrawal.

-- count rows for each table
SELECT COUNT(*)
FROM berka.account; -- 4500
SELECT COUNT(*)
FROM berka.card; -- 892
SELECT COUNT(*)
FROM berka.client; -- 5369
SELECT COUNT(*)
FROM berka.disp; -- 5369
SELECT COUNT(*)
FROM berka.district; --77
SELECT COUNT(*)
FROM berka.loan; --682
SELECT COUNT(*)
FROM berka.orders; --6471
SELECT COUNT(*)
FROM berka.trans; --1,056,320

-- check for duplicates
SELECT account_id,
       COUNT(*) as counts
  FROM berka.account
 GROUP BY account_id
 HAVING COUNT(*)>1;   -- no duplicates
-- card table 
SELECT card_id,
       COUNT(*)
  FROM berka.card
  GROUP BY card_id
  HAVING COUNT(*)>1; -- no duplicates
-- client_id
SELECT client_id,
       COUNT(*)
  FROM berka.client
 GROUP BY client_id
 HAVING COUNT(*)>1; -- no duplicates
-- disp_id
SELECT disp_id,
       COUNT(*)
  FROM berka.disp
 GROUP BY disp_id
 HAVING COUNT(*)>1; -- no duplicates
-- district_id
SELECT district_id,
       COUNT(*)
  FROM berka.district
  GROUP BY district_id
  HAVING COUNT(*)>1; -- no duplicates
-- loan_id
SELECT loan_id,
       COUNT(*)
  FROM berka.loan
  GROUP BY loan_id
  HAVING COUNT(*)>1; -- no duplicates
-- order_id
SELECT order_id,
       COUNT(*)
  FROM berka.orders
  GROUP BY order_id
  HAVING COUNT(*)>1; -- no duplicates
-- trans_id
SELECT trans_id,
       COUNT(*)
  FROM berka.trans
  GROUP BY trans_id
  HAVING COUNT(*)>1; -- no duplicates

-- check for first and last date
-- account
SELECT MIN(date)::date as first_date,
       MAX(date)::date AS last_date
  FROM berka.account; -- 1993-01-01 to 1997-12-29
-- loan -1993-07-05 to 1998-12-08
SELECT MIN(date)::date AS first_date,
       MAX(date)::date AS last_date
  FROM berka.loan;	   
-- trans  1993-01-01 to 1998-12-31
SELECT MIN(date)::date as first_date,
       MAX(date)::date AS last_date
  FROM berka.trans;	   
-- check for blank cells
-- account table
SELECT COUNT(*)- COUNT(account_id)AS null_accounts,    -- 0 null
       COUNT(*)- COUNT(district_id)AS null_districts,  -- 0 null
	   COUNT(*)- COUNT(frequency)AS null_frequency,    -- 0 null
	   COUNT(*)- COUNT(date)AS null_date               -- 0 null
FROM berka.account;
-- card table
SELECT COUNT(*)- COUNT(card_id)AS null_card,          -- 0 null
       COUNT(*)- COUNT(disp_id)AS null_disp,          -- 0 null
	   COUNT(*)- COUNT(type)AS null_type,             -- 0 null
	   COUNT(*)- COUNT(issued)AS null_issued          -- 0 null
FROM berka.card;	   
-- client table
SELECT COUNT(*)- COUNT(client_id)AS null_client,      -- 0 null
       COUNT(*)- COUNT(birth_number)AS null_birth,    -- 0 null
	   COUNT(*)- COUNT(district_id)AS null_distict    -- 0 null
FROM berka.client;
-- disp table
SELECT COUNT(*)- COUNT(disp_id)AS null_disp,          -- 0 null
       COUNT(*)- COUNT(client_id)AS null_client,      -- 0 null
	   COUNT(*)- COUNT(account_id)AS null_account,    -- 0 null
	   COUNT(*)- COUNT(type)AS null_type              -- 0 null
FROM berka.disp;
-- district table -- unemployment_1995 & crimes_1995 1 null -- 
SELECT COUNT(*) - COUNT(district_id)            AS district_id,
       COUNT(*) - COUNT(district_name)          AS district_name,
       COUNT(*) - COUNT(region)                 AS region,
       COUNT(*) - COUNT(inhabitants)            AS inhabitants,
       COUNT(*) - COUNT(towns_under_500)        AS towns_under_500,
       COUNT(*) - COUNT(towns_500_1999)         AS towns_500_1999,
       COUNT(*) - COUNT(towns_2000_9999)        AS towns_2000_9999,
       COUNT(*) - COUNT(towns_over_10000)       AS towns_over_10000,
       COUNT(*) - COUNT(cities)                 AS cities,
       COUNT(*) - COUNT(urban_ratio)            AS urban_ratio,
       COUNT(*) - COUNT(avg_salary)             AS avg_salary,
       COUNT(*) - COUNT(unemployment_1995)      AS unemployment_1995,    -- 1 null
       COUNT(*) - COUNT(unemployment_1996)      AS unemployment_1996,
       COUNT(*) - COUNT(entrepreneurs_per_1000) AS entrepreneurs_per_1000,
       COUNT(*) - COUNT(crimes_1995)            AS crimes_1995,        -- 1 null
       COUNT(*) - COUNT(crimes_1996)            AS crimes_1996
  FROM berka.district;
-- loan table -- 0 nulls
SELECT COUNT(*)- COUNT(loan_id)AS null_loan,
       COUNT(*)- COUNT(account_id)AS null_account,
	   COUNT(*)- COUNT(date)as null_date,
	   COUNT(*)- COUNT(amount)AS null_amount,
	   COUNT(*)- COUNT(duratioN)AS null_duration,
	   COUNT(*)- COUNT(payments)AS null_payments,
	   COUNT(*)- COUNT(status) AS null_status
	FROM berka.loan;	
-- orders table -- 0 nulls
SELECT  COUNT(*)- COUNT(order_id)AS null_order,
        COUNT(*)- COUNT(account_id)AS null_account,
		COUNT(*)- COUNT(bank_to)AS null_bank_to,
		COUNT(*)- COUNT(account_to)AS null_account_to,
		COUNT(*)- COUNT(amount)AS null_amount,
	    COUNT(*)- COUNT(k_symbol)AS null_k_symbol
	FROM berka.orders;
-- trans table -- 0 nulls
SELECT  COUNT(*)- COUNT(trans_id)AS null_trans_id,
        COUNT(*)- COUNT(account_id)AS null_acc_id,
		COUNT(*)- COUNT(date)AS null_date,
		COUNT(*)- COUNT(type)AS null_type,
		COUNT(*)- COUNT(operation)AS null_operation,
	    COUNT(*)- COUNT(amount)AS null_amount,
	    COUNT(*)- COUNT(balance)AS null_balance,
		COUNT(*)- COUNT(k_symbol)AS null_k_symbol,
		COUNT(*)- COUNT(bank)AS null_bank,
	    COUNT(*)- COUNT(account)AS null_account
	FROM berka.trans;
-- look for blank text	
SELECT COUNT(*) FILTER (WHERE TRIM(frequency) = '') AS frequency
  FROM berka.account;

SELECT COUNT(*) FILTER (WHERE TRIM(type) = '')   AS type,
       COUNT(*) FILTER (WHERE TRIM(issued) = '') AS issued
  FROM berka.card;

SELECT COUNT(*) FILTER (WHERE TRIM(birth_number) = '') AS birth_number
  FROM berka.client;

SELECT COUNT(*) FILTER (WHERE TRIM(type) = '') AS type
  FROM berka.disp;

SELECT COUNT(*) FILTER (WHERE TRIM(district_name) = '') AS district_name,
       COUNT(*) FILTER (WHERE TRIM(region) = '')        AS region
  FROM berka.district;

SELECT COUNT(*) FILTER (WHERE TRIM(date) = '')   AS date,
       COUNT(*) FILTER (WHERE TRIM(status) = '') AS status
  FROM berka.loan;

SELECT COUNT(*) FILTER (WHERE TRIM(bank_to) = '')    AS bank_to,
       COUNT(*) FILTER (WHERE TRIM(account_to) = '') AS account_to,
       COUNT(*) FILTER (WHERE TRIM(k_symbol) = '')   AS k_symbol
  FROM berka.orders;

SELECT COUNT(*) FILTER (WHERE TRIM(date) = '')      AS date,
       COUNT(*) FILTER (WHERE TRIM(type) = '')      AS type,
       COUNT(*) FILTER (WHERE TRIM(operation) = '') AS operation,
       COUNT(*) FILTER (WHERE TRIM(k_symbol) = '')  AS k_symbol,
       COUNT(*) FILTER (WHERE TRIM(bank) = '')      AS bank,
       COUNT(*) FILTER (WHERE TRIM(account) = '')   AS account
  FROM berka.trans;

-- Q2: How many loans, and how much money, is in each status? What is the
--     default rate by number of loans and by amount?
-- Finding:
-- 76 loans are bad with a default rate of 11.14% by number.
-- Bad loans amount is CZK 15,580,152, or 15.09% of all money lent.
-- Bad loans are larger on average, which requires further investigation.
-- As status D debts are still running, we can't conclude that 100% will be bad debts.

-- pct of loans and amounts per status
SELECT status,
       COUNT(*) AS loans,
	   ROUND(100*COUNT(*)::numeric/SUM(COUNT(*))OVER(),2) AS pct_of_loans,
	   SUM(amount)AS amount,
	   ROUND(100*SUM(amount)/SUM(SUM(AMOUNT))OVER(),2) as pct_of_amount
FROM berka.loan
GROUP BY status
ORDER BY status;

-- default rate by number and amount
SELECT COUNT(*)FILTER(WHERE status IN('B','D') )AS bad_loan,
       ROUND(COUNT(*)FILTER(WHERE status IN('B','D') )::numeric/
	   COUNT(*)*100,2) AS default_rate_by_count,
	   SUM(amount)FILTER(WHERE status IN ('B','D'))AS bad_loan_amt,
	   ROUND(SUM(amount)FILTER(WHERE status IN ('B','D'))::numeric/
	   SUM(amount)*100,2)AS default_rate_by_amount
FROM berka.loan;



-- Q3: How many loans were granted each year, and how does the default
--     rate differ by year granted?
-- Finding:
-- 1993 had only 20 loans granted, with 20% default rate, sample size is too small as each loan could move the default rate by 5%
-- 1994- 1997 had steady default rate range from 13.27% to 13.86%, small gap.
-- Loans granted rose from 20 in 1993 to 196 in 1997, then 158 in 1998.
-- Recent default rates are not final: 78% of 1997 loans and all 1998 loans are still running.


-- year, count(status), default rate
SELECT EXTRACT('year' FROM date::date)AS year,
       COUNT(status)AS grants,
	   COUNT(status)FILTER(WHERE status IN('B','D'))AS bad_loans,
	   ROUND(100.0*COUNT(status)FILTER(WHERE status IN('B','D'))/ COUNT(status),2) AS default_rate_pct,
	   ROUND(100.0*COUNT(status)/ SUM(COUNT(status))OVER(),2) AS pct_grants
FROM berka.loan
GROUP BY year
ORDER BY year;

-- check year 1998 if loan is finished due to low default rate
SELECT EXTRACT(YEAR FROM date::date) AS year, 
       status, 
	   COUNT(*)
  FROM berka.loan
 GROUP BY year, status
 ORDER BY year, status;

-- Q4: Do larger loans default more often? (group loan amounts into bands)
-- Finding:
-- As loan amount increases, the default rate increases.
-- Loans under 100k default at 7.54% while 300k and above default at 20.73%
-- Suggestion: A lender could consider asking for collateral for larger loans to reduce losses.

-- range of amount
SELECT MIN(amount), 
       MAX(amount), 
	   ROUND(AVG(amount)) AS avg_amount
	   FROM berka.loan;

-- amount_band, loans, bad_loans, default_rate_pct
SELECT CASE
       WHEN amount <100000 THEN 'under 100k'
	   WHEN amount <200000 THEN '100k to 200k'
	   WHEN amount <300000 THEN '200k to 300k'
	   ELSE '300k and above'
	   END AS amount_bands,
	   COUNT(loan_id)AS loans,
	   COUNT(loan_id)FILTER(WHERE status IN('B','D'))AS bad_loans,
	   ROUND(100.0*COUNT(loan_id)FILTER(WHERE status IN('B','D'))
	   /COUNT(loan_id),2)AS default_rate_pct
FROM berka.loan
GROUP BY amount_bands
ORDER BY MIN(amount);
	   

-- Q5: How does the default rate differ by loan duration and by monthly
--     payment size?
-- Finding:
-- The default rate is 8.4% for 12months duration, from 24 to 60 months, the default rate doesnt have big gaps, steady at 11.54% to 12.32%
-- Default rate rises with higher payment bands, 2k and below is 3.10% while 8k above(41 loans only) is 21.95%
-- Suggestion: Lender could consider stricter affordability checks to decrease the number of default from 6k monthly payments and above as the rate jumps from 11.30%(4k to 6k) to 19.83%(6k to 8k)

-- Q5a) duration, loans, bad_loans, default_rate_pct
SELECT duration,
       COUNT(loan_id)AS loans,
	   COUNT(loan_id)FILTER(WHERE status IN('B','D'))AS bad_loans,
	   ROUND(100*COUNT(loan_id)FILTER(WHERE status IN('B','D'))::numeric
	   /COUNT(loan_id),2)AS default_rate_pct
FROM berka.loan
GROUP BY duration
ORDER BY duration;

--5b) check payment spread -304-9910 4191 avg
SELECT MIN(payments), MAX(payments), ROUND(AVG(payments))AS avg FROM berka.loan;

-- how much is paid each month
SELECT CASE
       WHEN payments < 2000 THEN 'under 2k' 
	   WHEN payments < 4000 THEN '2k to 4k'
	   WHEN payments < 6000 THEN '4k to 6k'
	   WHEN payments < 8000 THEN '6k to 8k'
	   ELSE '8k above'
	   END AS payment_bands,
	   COUNT(loan_id)AS loans,
	   COUNT(loan_id)FILTER(WHERE status IN ('B','D'))AS bad_loans,
	   ROUND(COUNT(loan_id)FILTER(WHERE status IN ('B','D'))::numeric/
	   COUNT(loan_id)*100.0, 2)AS default_rate_pct
FROM berka.loan
GROUP BY payment_bands
ORDER BY payment_bands;


-- Q6: Which regions have the highest default rates, and do those districts
--     have higher unemployment or lower average salaries?
-- Finding:
-- West Bohemia has the highest default rate(15.79%), avg unemployment rate(2.65%).
-- North Bohemia has the lowest default rate(1.64%), avg unemployment(6.52%).
-- The data shows no clear link between unemployment rate and default rate or avg salary.
-- Each region has only 57 to 129 loans, so a few loans can change the ranking.


-- d.region, loans, bad_loans, default_rates, unemployment_1996, avg_salary

SELECT d.region,
       COUNT(l.loan_id)AS loans,
	   COUNT(l.loan_id)FILTER(WHERE l.status IN('B','D'))AS bad_loans,
	   ROUND(COUNT(l.loan_id)FILTER(WHERE l.status IN('B','D'))::numeric/
	   COUNT(l.loan_id)*100.0,2)AS default_rate_pct,
	   ROUND(AVG(d.unemployment_1996),2)AS avg_unemployment_rate,
	   ROUND(AVG(d.avg_salary),2) AS avg_salary
FROM berka.loan as l
JOIN berka.account as a
  ON a.account_id= l.account_id
JOIN berka.district as d
  ON d.district_id= a.district_id
GROUP BY region
ORDER BY default_rate_pct DESC;  



-- Q7: How does the default rate differ by the account owner's age group
--     and sex at the time of the loan?
-- Finding:
-- Women below 30 have the highest default rate(14.68%).
-- Men below 30 have the lowest default rate(7.61%).
-- While Men between 30 to 44 have higher default rate(11.30%) than women(8.06%)
-- Men 60 and above have default rate of 14.29%(on 21 loans only).
-- Overall there is no clear pattern with age group or sex to determine default rate.
-- These figures are descriptive only and should not be used to decide loans.

-- Male 1-12, female 51- 62
SELECT SUBSTRING(birth_number, 3, 2) AS month, COUNT(*)
  FROM berka.client
 GROUP BY month
 ORDER BY month;
-- age_group, sex, loans, bad_loans, default_rate

SELECT CASE 
       WHEN EXTRACT('year'FROM l.date::date)- 
	   (1900+ SUBSTRING(c.birth_number,1,2)::integer )<30
	   THEN 'below 30'
	   WHEN EXTRACT('year'FROM l.date::date)- 
	   (1900+ SUBSTRING(c.birth_number,1,2)::integer )<45
	   THEN '30 to 44'
	   WHEN EXTRACT('year'FROM l.date::date)- 
	   (1900+ SUBSTRING(c.birth_number,1,2)::integer )<60
	   THEN '45 to 59'
	   ELSE '60 and above'
	   END AS age_group,
	   CASE
	   WHEN SUBSTRING(birth_number,3,2)::integer> 50
	   THEN 'Female'
	   WHEN SUBSTRING(birth_number,3,2)::integer<50
	   THEN 'Male'
	   END AS sex,
	   COUNT(l.loan_id)AS loans,
	   COUNT(l.loan_id)FILTER(WHERE l.status IN('B','D'))AS bad_loans,
	   ROUND(COUNT(l.loan_id)FILTER(WHERE l.status IN('B','D'))::numeric
	   / COUNT(l.loan_id)*100.0,2)AS default_rate_pct
FROM berka.client as c
JOIN berka.disp as d
  ON d.client_id= c.client_id
JOIN  berka.loan as l
  ON l.account_id= d.account_id
WHERE d.type= 'OWNER'
GROUP BY age_group, sex
ORDER BY age_group, sex;   


-- Q8: Before the loan was granted, did borrowers who later defaulted keep
--     lower account balances?
-- Finding:
-- Before the loan, the avg bank balance of defaulters(CZK 37529.26) is about 15% lower than good borrowers(CZK 44368.99).
-- Suggestion: Lender could consider lowering the amount of loans for borrowers with lower avg bank balances.


-- group, loans, avg_balance_before_loan

WITH before_loan AS(
      SELECT l.loan_id,
	         l.status,
			 AVG(t.balance)AS avg_balance
	   FROM berka.loan as l
	   JOIN berka.trans as t
	     ON t.account_id= l.account_id
	  WHERE t.date::date <l.date::date
	GROUP BY loan_id, status)
SELECT CASE
       WHEN status IN('A','C')
	   THEN 'good_loans'
	   WHEN status IN('B','D')
	   THEN 'bad_loans'
	   END AS group_loan,
	   COUNT(loan_id)AS loans,
	   ROUND(AVG(avg_balance),2)AS avg_balance
FROM before_loan
GROUP BY group_loan;



-- Q9: Before the loan was granted, how many borrowers had a negative
--     balance or penalty interest, and did they default more often?
-- Finding:
-- Borrowers with negative balance or penalty interest before the loan have higher default rate(90.32%, 31 borrowers) against 7.37%(651 borrowers).
-- Sample size for borrowers who had warnings is small(31 borrowers).
-- The warning finds about 37% of bad loans so it can't be the only check.
-- Suggestion: Review warned applicants before approving, and combine this with payment size and average balance. 


-- had_warning, borrowers, bad_loans, default_rate_pct

WITH warning AS(
     SELECT l.loan_id,
	        l.status,
			COUNT(*) FILTER(WHERE t.balance<0 OR t.k_symbol='SANKC. UROK') AS warning_count
			
	FROM berka.trans as t
	JOIN berka.loan as l
	  ON l.account_id= t.account_id
	WHERE t.date< l.date
	GROUP BY l.loan_id,l.status)
	SELECT CASE
	       WHEN warning_count>0
		   THEN 'yes'
		   ELSE 'no'
		   END AS had_warning,
		   COUNT(*)AS borrowers,
		   COUNT(*)FILTER(WHERE status IN('B','D'))AS bad_loans,
		   ROUND(COUNT(*)FILTER(WHERE status IN('B','D'))::numeric/
		   COUNT(*)*100.0,2) AS pct_default_rate
	FROM warning
	GROUP BY had_warning;
-- UROK(interest), SANKC.UROK(penalty)
SELECT k_symbol, COUNT(*)
  FROM berka.trans
 GROUP BY k_symbol
 ORDER BY COUNT(*) DESC;

 

-- Q10: How big is the monthly loan payment compared with the money coming
--      into the account before the loan? Does a heavier burden mean more
--      defaults?
-- Finding:
-- The higher the monthly payment compared to money coming in, the higher the default rate.
-- Below 25%: 8.39%(572 borrowers), 25% to 49%: 19.48%(77 borrowers), 50% and above: 39.39%(33 borrowers only).
-- Suggestion: Lender could check historical money inflows and review loans where payment is 50% or more. 

WITH monthly AS(
     SELECT l.loan_id,
	        l.status,
			l.payments,
			DATE_TRUNC('month',t.date::date)AS month,
			SUM(t.amount)AS money_in
	 FROM berka.loan as l
	 JOIN berka.trans as t
	   ON t.account_id= l.account_id
	 WHERE t.date< l.date
	   AND t.type= 'PRIJEM'
	 GROUP BY loan_id,status,payments,month),
	 per_loan AS(
       SELECT loan_id,
               status,
	          AVG(money_in)AS avg_money_in,
	          payments/
	          AVG(money_in)*100 AS burden
       FROM monthly
       GROUP BY loan_id,status,payments)
SELECT CASE
       WHEN burden <25 THEN 'below 25%'
	   WHEN burden <50 THEN '25% to 49%'
	   ELSE '50% and above'
	   END AS burden_bands,
	   COUNT(loan_id)AS borrowers,
	   COUNT(loan_id)FILTER(WHERE status IN('B','D'))AS bad_loans,
	   ROUND(COUNT(loan_id)FILTER(WHERE status IN('B','D'))::numeric/
	   COUNT(loan_id)*100.0,2)AS default_rate_pct
FROM per_loan
GROUP BY burden_bands
ORDER BY MIN(burden);	   

----------------------------------------------------------------------------------