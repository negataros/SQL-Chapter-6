-- Question 1:
-- Find which county had the most months with unemployment rates above the state average:

-- i. Write a query to calculate the state average unemployment rate.
select
	round(avg(value), 2) as avg_unemployment_rate
from unemployment;

-- ii. Use this query in the WHERE clause of an outer query to filter for months above the average.
select
	county,
	count(period_name) as months
from unemployment
where value > (select
					round(avg(value), 2)
			   from unemployment)
group by county
order by months desc;

-- iii. Use Select to count the number of months each county was above the average. Which country had the most?
select
	county,
	count(period_name) as months
from unemployment
where value > (select
					round(avg(value), 2)
			   from unemployment)
group by county, value
order by months desc
limit 1;




-- Question 2:
-- Find the average number of jobs created for each county based on projects involving the largest capital investment by each company:

-- i. Write a query to find each company’s largest capital investment, returning the company name along with the relevant capital investment amount for each.
select
	company,
	max(capital_investment) as max_invest
from ecd
-- where capital_investment is not null
group by company;

-- ii. Use this query in the FROM clause of an outer query, alias it, and join it with the original table.
--     (Use Select * in the outer query to make sure your join worked properly)
select
	*
from (select
		  company,
		  max(capital_investment) as max_invest
	  from ecd
	  group by company) as max_cap_invest
inner join ecd
on (ecd.company = max_cap_invest.company) and (ecd.capital_investment = max_cap_invest.max_invest);

-- iii. Adjust the SELECT clause to calculate the average number of jobs created by county.
-- select
-- 	county,
-- 	round(avg(new_jobs), 2) as avg_new_jobs
-- from (select
-- 		  company,
-- 		  sum(capital_investment)
-- 	  from ecd
-- 	  where capital_investment is not null
-- 	  group by company, capital_investment)
-- inner join ecd as ecd2
-- using(company)
-- group by county
-- order by avg_new_jobs desc;

select
	county,
	round(avg(new_jobs), 2) as total_jobs
from (select
		  company,
		  max(capital_investment) as max_invest
	  from ecd
	  group by company) as max_cap_invest
inner join ecd
on (ecd.company = max_cap_invest.company) and (ecd.capital_investment = max_cap_invest.max_invest)
group by county
order by total_jobs desc;