SELECT * 
FROM teste1;

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM teste1; -- total_laid_off 12000. Percentage_laid_off 1(100%).

SELECT *
FROM teste1
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC; -- Britishvolt maior numero de funcionarios em laid_off em 100%.

SELECT *
FROM teste1
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC; -- Britishvolt maior numero de fundos devido ao laid_off.

SELECT company, SUM(total_laid_off)
FROM teste1
GROUP BY company
ORDER BY 2 DESC; -- Por empresa.

-- Start date

SELECT MIN(`date`), MAX(`date`)
FROM teste1; -- 2022-12-06 até 2023-03-06.

SELECT industry, SUM(total_laid_off)
FROM teste1
GROUP BY industry
ORDER BY 2 DESC; -- Em que setor se sentiu um impacto maior? R: (Outros), Consumo e Retail.

SELECT country, SUM(total_laid_off)
FROM teste1
GROUP BY country
ORDER BY 2 DESC; -- País mais afetado foi os Estados Unidos em larga escala.

SELECT YEAR(`date`), SUM(total_laid_off)
FROM teste1
GROUP BY YEAR(`date`)
ORDER BY 2 DESC;  -- 2023 Foi onde teve maior impacto.


SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off)
FROM teste1
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC; -- Total de layoff por ano e mês.