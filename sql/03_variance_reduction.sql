-- The aim of this file is to provide necessary aggregated values of regression analysis and CUPED adjustment.

CREATE OR REPLACE VIEW criteo AS
SELECT * FROM read_parquet('data/processed/criteo_v2_1.parquet');

SELECT
    treatment,
    count(*) AS n,
    covar_samp(f0, f2)  AS cov_f0_f2,
    covar_samp(f0, f7)  AS cov_f0_f7,
    covar_samp(f0, f10) AS cov_f0_f10,
    covar_samp(f2, f7)  AS cov_f2_f7,
    covar_samp(f2, f10) AS cov_f2_f10,
    covar_samp(f7, f10) AS cov_f7_f10,
    covar_samp(f0,  visit) AS cov_f0_visit,
    covar_samp(f2,  visit) AS cov_f2_visit,
    covar_samp(f7,  visit) AS cov_f7_visit,
    covar_samp(f10, visit) AS cov_f10_visit,
    covar_samp(f0,  conversion) AS cov_f0_conversion,
    covar_samp(f2,  conversion) AS cov_f2_conversion,
    covar_samp(f7,  conversion) AS cov_f7_conversion,
    covar_samp(f10, conversion) AS cov_f10_conversion
FROM criteo
GROUP BY treatment
ORDER BY treatment;