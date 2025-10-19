-- Data Cleaning Project

SELECT *
FROM teste_data.`layoffs (1)`;

CREATE TABLE teste -- fazer cópia por segurança, tendo em conta a possível necessidade de apagar DATA.
LIKE `layoffs (1)`;

INSERT teste
SELECT *
FROM `layoffs (1)`;

SELECT *
FROM teste_data.`layoffs (1)`;

SELECT *,   -- Criar uma nova coluna "ID" para unir duplicados.
ROW_NUMBER() OVER(
	PARTITION BY company, location,
            industry, total_laid_off, percentage_laid_off,`date`, stage,
            country, funds_raised_millions) AS ID
				FROM `layoffs (1)`;



WITH duplicate_cte AS -- Duplicar cte.
	(SELECT *,
ROW_NUMBER() OVER(
	PARTITION BY company, location,
            industry, total_laid_off, percentage_laid_off,`date`, stage,
            country, funds_raised_millions) AS ID
				FROM `layoffs (1)`
                )


SELECT *
FROM duplicate_cte
WHERE ID >= 1;

SELECT *
FROM `layoffs (1)`
WHERE company = 'Alice';


CREATE TABLE `teste1` ( -- Colocar a coluna ID como formato INT.
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `ID` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



SELECT *
FROM teste1;

INSERT INTO teste1
SELECT *,
ROW_NUMBER() OVER(
	PARTITION BY company, location,
            industry, total_laid_off, percentage_laid_off,`date`, stage,
            country, funds_raised_millions) AS ID
				FROM `layoffs (1)`;

SELECT *
FROM teste1
WHERE company = "Alice";

SELECT *
FROM teste1
WHERE ID > 1;

-- Done
-- Standardizzing data

SELECT DISTINCT(company)
FROM teste1;

SELECT company,TRIM(company) -- ver aspeto.
FROM teste1;

UPDATE teste1
SET company = TRIM(company); -- atualizar..

SELECT *
FROM teste1;

SELECT industry
FROM teste1;

SELECT DISTINCT industry
FROM teste1
ORDER BY 1;

SELECT *
FROM teste1
WHERE industry LIKE	'travel';

UPDATE teste1
SET industry = 'Travel'
WHERE industry LIKE 'Travel'; -- tudo ao que esta ligado ao mesmo "tópico" fica igual.

SELECT distinct country
FROM teste1
ORDER BY 1;

SELECT DISTINCT country, TRIM(TRAILING '.' FROM country)
FROM teste1
ORDER BY 1;

UPDATE teste1
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';

-- mudar o "tipo de coluna" de texto para "data" e formatar a data.

SELECT `date`,
STR_TO_DATE(`date`, '%m/%d/%Y')
FROM teste1;

UPDATE teste1
SET `date`= STR_TO_DATE(`date`, '%m/%d/%Y');

SELECT `date`
FROM teste1;

-- Formatado

ALTER TABLE teste1
MODIFY COLUMN `date`DATE;   -- Alteramops o tipo de DATA(date) neste caso de "texto" para "date".


-- Rrtirar os "Null" e espaços em branco/vazios

SELECT *
FROM teste1
WHERE total_laid_off IS NULL -- Verificar os "Null" (se tiver dois "Null" no mesmo ID, eliminar.
AND percentage_laid_off IS NULL;

UPDATE teste1
SET industry = NULL
WHERE industry = ''; -- Passamos aqui todos os espaços em branco('') em industry para Null.

SELECT *
FROM teste1
WHERE industry IS NULL -- 	Ver Null.
OR industry = ''; -- Ver espaços em branco.

SELECT *
FROM teste1
WHERE company = 'Airbnb';

SELECT *
FROM teste1
WHERE location = 'Providence';

UPDATE teste1 -- NUM CENÁRIO EM QUE EXISTA UMA OU MAI ROWs ISOLADAS PARA MUDAR!
SET industry = 'Unknown'
WHERE location = 'Providence';


SELECT t1.industry, t2.industry -- NUM CENÁRIO EM QUE EXISTA APENAS MAIS QUE UMA ROW IGUAL!
FROM teste1 t1 -- t1 = primeira table(industry).
JOIN teste1 t2 -- junta à segunda table.
	ON t1.company = t2.company
WHERE (t1.industry IS NULL OR t1.industry = '');


UPDATE teste1 t1
JOIN teste1 t2
	ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;


SELECT *
FROM teste1
WHERE company = 'Airbnb';

-- Apagar todos os cenários Null e extras

SELECT total_laid_off, percentage_laid_off
FROM teste1; -- Conferir.

DELETE
FROM teste1
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;  -- Eliminar pontos desnecessários após analise, nesta caso ambas as colunas estão Null portanto não percisamos das mesmas.

SELECT *
FROM teste1;

ALTER TABLE teste1 -- Apagar coluna "ID" utilizada para orientação de valores duplicados.
DROP COLUMN ID;

SELECT *
FROM teste; -- Ver o antes.

SELECT *
FROM teste1; -- Ver o depois.


-- END
