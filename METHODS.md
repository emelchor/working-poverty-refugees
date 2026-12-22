# Methods and output guide

## Panel and variables

The workbook contains 155 country-years, 1991–2021, in five blocks of 31 rows for Egypt, Iraq, Jordan, Lebanon and Türkiye. Rows 3–157 are read as supplied, without imputation, rescaling or log transformation.

| Excel column | Variable used |
|---|---|
| A, B | Year and country |
| O | Unemployment rate |
| Q, P, E | Labour force, own-account workers and refugees as percentages of population |
| W | Net official development assistance, percentage as supplied |
| S, T, U, V | Employment shares of total population by income class, models 1–4 |

Income classes follow Table 3 in ascending order, below USD 1.90, 1.90–3.20, 3.20–5.50 and 5.50–13 per day. Outcome columns are taken directly from the workbook.

## Reconstruction of Tables 1–3

The script uses Pearson correlations, pooled least squares for model 1 (the archived random-effects output has zero random-intercept variance), and country fixed effects with sum-to-zero contrasts for models 2–4. Standard errors are conventional. Within R² is the squared correlation of demeaned outcomes and demeaned fitted values.

For this five-country panel the between regression has fewer groups than parameters. Hausman uses the fixed versus pooled slope difference and the difference of conventional covariance matrices without a common variance rescaling. This reconstructs the printed statistics. The alternative common-variance calculation in an earlier output differs. Treat the Hausman values with caution given the small number of countries and the covariance assumptions. The other diagnostics use a one-sided LM test, modified groupwise Wald and a first-difference Wooldridge regression with country-clustered errors testing a lag coefficient of −0.5.

| Table | Model | Statistic | Printed | Recalculated |
|---|---:|---|---:|---:|
| 2 | 3 | Wald | 12.860 | 12.862409 |
| 2 | 4 | Wald | 45.460 | 45.463656 |
| 2 | 3 | Wooldridge | 25.34 | 25.134412 |
| 3 | 1 | Intercept | 1.142 | 1.141493 |
| 3 | 1 | Unemployment | −0.217 | −0.021677 |

Both Wald statistics agree at two decimals. The archived unemployment estimate is −0.0216767 with a standard error of 0.0219117 and z = −0.99. The printed magnitude differs by about a factor of ten. No printed value has been silently replaced.

## Sensitivity to serial correlation

Page 358 discusses serial correction and Prais–Winsten estimation. The numerical pattern on page 359 agrees most closely with the standard panel regressions. None of the three variants below reproduces the full coefficient vector of any model. The variants implement explicit assumptions in MATLAB and were not run in Stata.

* PW fits a common intercept. PW_country adds country contrasts. Both average the five lag-one residual regression slopes from the initial least-squares fit. The Prais–Winsten transformation retains each first observation with weight sqrt(1−ρ²). The sandwich variance allows different innovation variances by country and assumes independence across countries.
* RE_AR1 uses one-step autocorrelation from within residuals, scaled by 31/30. After the same transformation, it estimates within slopes and variance components by moments, bounds the random-intercept variance below by zero and applies GLS. See the [Stata panel-corrected errors manual](https://www.stata.com/manuals/xtxtpcse.pdf) and [AR(1) panel manual](https://www.stata.com/manuals/xtxtregar.pdf) for methodological context.

The same three alternatives are fitted to each outcome. Pnormal uses two-sided standard normal tails with estimated covariance parameters treated as fixed. Inference is approximate with five countries. The sign and significance of the refugee association depend on the assumed country effects and serial structure. These are associations, without a causal interpretation.

## Output layout

In sensitivity.csv, Rho is the common AR(1) parameter, Baseline is the reconstructed coefficient, Estimate is the alternative coefficient, SE is its standard error and Z is their ratio. MatchesPrint compares the alternative coefficient against Table 3 at three decimals. The automated test compares numeric outputs with the archived reference using tolerance 1e-7 × (1 + absolute reference value).

The auxiliary files correlaciones.csv, coeficientes.csv and estadisticos.csv each contain three horizontal blocks in published order (print, recalculation, difference). In pruebas.csv columns are models 1–4 and rows are Hausman, LM or Wald, Wooldridge, within R², global Wald or F, and country F. NaN marks an inapplicable test.
