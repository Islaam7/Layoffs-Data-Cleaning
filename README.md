# SQL Data Cleaning Project — World Layoffs

A structured SQL data cleaning workflow built in **MySQL** to prepare raw layoff records (`layoffs`) for downstream analysis.

## Cleaning Steps Included
1. **Remove Duplicates**: Created staging tables (`layoffs_staging` and `layoffs_staging2`), generated row numbers using `ROW_NUMBER()` with `PARTITION BY` across key columns, and removed duplicate entries (`rn_num > 1`).
2. **Standardize Data**:
   - Trimmed leading/trailing whitespace from `company` names.
   - Standardized `industry` values (e.g., `Crypto%` -> `Crypto`, `Finance` -> `Fin-Tech`).
   - Standardized `country` names (e.g., `United States%` -> `United States`).
   - Converted `date` strings from `%m/%d/%Y` format using `STR_TO_DATE()` and updated the column type to `DATE`.
3. **Handle Null & Blank Values**: Converted empty strings (`''`) in `industry` to `NULL` and populated missing `industry` values using a self-join on `company` where non-null values exist.
4. **Remove Unnecessary Rows**: Deleted records where both `total_laid_off` and `percentage_laid_off` are `NULL`.

## File Structure
- `data_cleaning.sql`: Complete SQL script organized by cleaning phase.
- `.gitignore`: Ignores temporary and system files.
