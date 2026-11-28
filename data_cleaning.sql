-- =====================================================
-- Data Cleaning Project: World Layoffs
-- =====================================================

-- Initial Inspection
SELECT *
FROM layoffs;

SELECT *
FROM layoffs
WHERE company = 'Lemon';


-- =====================================================
-- 1. Remove Duplicates
-- =====================================================

CREATE TABLE layoffs_staging
LIKE layoffs;

INSERT layoffs_staging
SELECT *
FROM layoffs;

WITH duplicate_cte AS
(
    SELECT *,
        ROW_NUMBER()
        OVER(PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS rn_num
    FROM layoffs_staging
)
SELECT *
FROM duplicate_cte
WHERE rn_num > 1;

SELECT *
FROM layoffs_staging
WHERE company = 'Casper';

CREATE TABLE layoffs_staging2
SELECT *,
    ROW_NUMBER()
    OVER(PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS rn_num
FROM layoffs_staging;

SELECT *
FROM layoffs_staging2;

SELECT *
FROM layoffs_staging2
WHERE company = 'Casper';

DELETE
FROM layoffs_staging2
WHERE rn_num > 1;

SELECT *
FROM layoffs_staging2
WHERE rn_num > 1;


-- =====================================================
-- 2. Standardize Data
-- =====================================================

UPDATE layoffs_staging2
SET company = TRIM(company);

UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry lIKE 'Crypto%';

UPDATE layoffs_staging2
SET industry = 'Fin-Tech'
WHERE industry LIKE 'Finance';

UPDATE layoffs_staging2
SET country = 'United States'
WHERE country LIKE 'United States%';

UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;


-- =====================================================
-- 3. Handle Null & Blank Values
-- =====================================================

SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

SELECT industry
FROM layoffs_staging2
WHERE industry IS NULL OR industry = '';

UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
    ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL AND t2.industry IS NOT NULL;


-- =====================================================
-- 4. Remove Unnecessary Rows
-- =====================================================

DELETE
FROM layoffs_staging2
WHERE total_laid_off IS NULL AND percentage_laid_off IS NULL;