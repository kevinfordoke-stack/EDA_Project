# Exploratory Data Analysis Project

select max(total_laid_off), max(percentage_laid_off)
from layoffs_staging2;

select *
from layoffs_staging2
where percentage_laid_off = 1
order by total_laid_off desc;

select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc;

select min(`date`), max(`date`)
from layoffs_staging2;

select country, sum(total_laid_off)
from layoffs_staging2
group by country
order by 2 desc;

select *
from layoffs_staging2;

select STAGE, sum(total_laid_off)
from layoffs_staging2
group by STAGE
order by 1 desc;

select company, sum(percentage_laid_off)
from layoffs_staging2
group by company
order by 1 desc;

select substring(`date`, 1,7) as `Month`, sum(total_laid_off)
from layoffs_staging2
group by  `Month`
having `month` is not null
order by 1 asc;

with rolling_total as
( 
select substring(`date`, 1,7) as `MONTH`, sum(total_laid_off) as total_off
from layoffs_staging2
group by  `MONTH`
having `MONTH` is not null
order by 1 asc
)

select `MONTH`, total_off,
sum(total_off) over(order by `MONTH`) as rolling_total
from Rolling_Total;

select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc;

select company, YEAR(`date`), sum(total_laid_off)
from layoffs_staging2
group by company, YEAR(`date`)
order by 3 desc;



from layoffs_staging2
group by company, YEAR(`date`)
order by 3 desc;

with company_year ( company, years, total_laid_off) as
(select company, YEAR(`date`), sum(total_laid_off)
from layoffs_staging2
group by company, YEAR(`date`)
), Company_Year_Rank as

(select *, 
dense_rank() over (partition by years order by total_laid_off desc) as ranking
from company_year
having years is not null)

select *
FROM Company_Year_Rank 
where ranking <= 5
;
