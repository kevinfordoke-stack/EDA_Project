-- Exploratory Data Analysis Project

-- 1. Understand the range of layoffs data
select max(total_laid_off), max(percentage_laid_off)
from layoffs_staging2;

-- 2. Companies with 100% layoffs, sorted by total impact
select *
from layoffs_staging2
where percentage_laid_off = 1
order by total_laid_off desc;

-- 3. Total layoffs by company
select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc;

-- 4. Date range of the dataset
select min(`date`), max(`date`)
from layoffs_staging2;

-- 5. Total layoffs by country
select country, sum(total_laid_off)
from layoffs_staging2
group by country
order by 2 desc;

-- 6. Layoffs by company stage
select STAGE, sum(total_laid_off)
from layoffs_staging2
group by STAGE
order by 1 desc;

-- 7. Monthly layoff trends
select substring(`date`, 1,7) as `Month`, sum(total_laid_off)
from layoffs_staging2
where total_laid_off is not null
group by `Month`
order by 1 asc;

-- 8. Rolling total of monthly layoffs
with rolling_total as
( 
select substring(`date`, 1,7) as `MONTH`, sum(total_laid_off) as total_off
from layoffs_staging2
where total_laid_off is not null
group by `MONTH`
order by 1 asc
)
select `MONTH`, total_off,
sum(total_off) over(order by `MONTH`) as rolling_total
from rolling_total;

-- 9. Total layoffs by company and year
select company, YEAR(`date`), sum(total_laid_off)
from layoffs_staging2
where total_laid_off is not null
group by company, YEAR(`date`)
order by 3 desc;

-- 10. Top 5 companies by year for layoffs
with company_year (company, years, total_laid_off) as
(
    select company, YEAR(`date`), sum(total_laid_off)
    from layoffs_staging2
    where total_laid_off is not null
    group by company, YEAR(`date`)
),
company_year_rank as
(
    select *, 
           dense_rank() over (partition by years order by total_laid_off desc) as ranking
    from company_year
    where years is not null
)
select *
from company_year_rank 
where ranking <= 5;
