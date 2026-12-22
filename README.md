# Working poverty and refugees in five Middle Eastern host countries

MATLAB replication of Tables 1–3 and a separate AR(1) sensitivity analysis for Alwrekiat, Mihi-Ramirez and Melchor-Ferrer (2023), [Working Poverty and Quality of Employment](https://doi.org/10.5755/j01.ee.34.3.33316), *Engineering Economics* 34(3), 351–365.

## Run the analysis

Download and extract [v1.0.0](https://github.com/emelchor/working-poverty-refugees/releases/tag/v1.0.0). In MATLAB, select the extracted directory as the current folder and run

```matlab
reproduce
```

Tested in MATLAB R2024b with Java enabled. No additional toolbox or Stata installation is required. The first run downloads [dataset.xlsx](https://doi.org/10.5281/zenodo.7436115) from Zenodo. For offline use place that workbook in the current folder. The script checks SHA-256, verifies country and year order, writes six CSV files in the current directory and compares the two main files against archived results in `reference/`. Rerunning replaces the generated files. The reference files remain unchanged.

## What the replication establishes

| Published table | Matches at printed precision |
|---|---:|
| 1 · Pearson correlations | 20 of 20 |
| 2 · Panel diagnostics | 9 of 12 |
| 3 · Coefficients, test statistics and within R² | 57 of 59 |

The 91 comparisons exclude p-values, stars and observation counts. [comparacion.csv](reference/comparacion.csv) records the table, model, statistic, printed value, calculation, decimals and match flag. All 24 baseline coefficients agree with the archived Stata regression output within 0.0000005. Five printed values differ from the calculations. See [methods and discrepancies](METHODS.md).

[sensitivity.csv](reference/sensitivity.csv) reports three additional specifications. In model 1 the baseline refugee coefficient is −0.02499 (z = −4.69). With an AR(1) disturbance and random intercept it is −0.01921 (approximate p = 0.163). The evidence for this association depends on specification. The sensitivity estimates are independent reconstructions. They cannot establish which commands generated the published table.

## Data and reuse

The [source record](https://doi.org/10.5281/zenodo.7436115) credits A. Mihi-Ramirez (2022), *dataset on Refugees and labour market at Middle East countries*, Zenodo, CC BY 4.0. Please cite that record, the paper and this software separately. The workbook is downloaded unchanged. No private research files or third-party code are bundled.

Elías Melchor-Ferrer, Universidad de Granada. [MIT for MATLAB code](LICENSE-code.txt) and [CC BY 4.0 for original documentation and results](LICENSE-materials.md).
