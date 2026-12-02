# SPSS-Clinical-Trial-Advanced-Analysis

Longitudinal clinical trial \& survival analysis in IBM SPSS (N = 300) evaluating treatment adherence reliability (Cronbach's Alpha), longitudinal HbA1c reduction (Repeated Measures ANOVA), and relapse-free survival (Kaplan-Meier \& Cox Proportional Hazards Regression).
# Longitudinal Clinical Trial \& Survival Analysis in IBM SPSS (N = 300)



\## Executive Summary

This project presents an end-to-end longitudinal biostatistical evaluation of a two-arm clinical trial ($N = 300$) comparing an \*\*Intensive Treatment Protocol\*\* against \*\*Standard Care\*\* in patients with elevated baseline $\\text{HbA1c}$. Using \*\*IBM SPSS Statistics\*\*, the analysis validates patient adherence instrument reliability, models longitudinal glycemic response across three clinical visits, and quantifies time-to-relapse risk over a 24-month follow-up period.



\### Key Clinical Findings

\* \*\*High Instrument Reliability:\*\* The 5-item Treatment Adherence \& Self-Efficacy scale demonstrated excellent internal consistency ($\\text{Cronbach's }\\alpha = 0.929$).

\* \*\*Superior Longitudinal Glycemic Control:\*\* $\\text{HbA1c}$ decreased significantly over time ($p < .001$, $\\text{Partial }\\eta^2 = 0.783$), with a pronounced interaction effect favoring the Intensive Protocol ($p < .001$, $\\text{Partial }\\eta^2 = 0.459$).

\* \*\*57.6% Reduction in Relapse Hazard:\*\* Patients receiving the Intensive Protocol experienced significantly longer relapse-free survival ($19.19$ vs. $14.18$ months; Log-Rank $p < .001$) and a \*\*57.6% lower hazard of clinical relapse\*\* ($\\text{HR} = 0.424$, $p < .001$) after adjusting for age and baseline $\\text{HbA1c}$.



\---



\## Dataset Structure (`Clinical\_Trial\_Advanced\_Data.sav`)

\* \*\*Sample Size:\*\* $N = 300$ patients (`PT\_001` to `PT\_300`), 14 variables, 0 missing values.

\* \*\*Demographics \& Study Arm:\*\* `Age` (years), `Gender` (`0 = Female`, `1 = Male`), `Treatment\_Group` (`1 = Standard Care`, `2 = Intensive Protocol`).

\* \*\*Adherence Scale (5-Point Likert):\*\* `Q1\_Med\_Adherence`, `Q2\_Diet\_Compliance`, `Q3\_Glucose\_Monitoring`, `Q4\_Symptom\_Awareness`, `Q5\_Followup\_Confidence`.

\* \*\*Longitudinal Biomarkers:\*\* `HbA1c\_Baseline`, `HbA1c\_Month1`, `HbA1c\_Month3` (%).

\* \*\*Time-to-Event Outcomes:\*\* `Followup\_Months` (1.0–24.0 months), `Relapse\_Event` (`1 = Relapse Occurred`, `0 = Censored`).



\---



\## Statistical Methodology \& Results



\### 1. Survey Reliability Analysis (`Cronbach's Alpha`)

\* \*\*Purpose:\*\* Assess internal consistency across the 5-item adherence and self-efficacy questionnaire prior to clinical modeling.

\* \*\*Result:\*\* \*\*$\\text{Cronbach's }\\alpha = 0.929$\*\* across 5 items ($N = 300$), confirming high psychometric reliability.



\---



\### 2. Longitudinal Glycemic Trajectory (`Repeated Measures ANOVA`)

\* \*\*Assumption Check:\*\* Mauchly's Test of Sphericity was violated ($W = 0.652, \\chi^2(2) = 127.198, p < .001$); therefore, \*\*Greenhouse-Geisser\*\* corrected degrees of freedom ($\\epsilon = 0.742$) were applied.

\* \*\*Within-Subjects \& Interaction Effects:\*\*



| Source (Greenhouse-Geisser) | Sum of Squares | $df$ | Mean Square | $F$ | $p$-value | Partial $\\eta^2$ |

| :--- | :---: | :---: | :---: | :---: | :---: | :---: |

| \*\*Time\*\* (`Baseline` $\\rightarrow$ `Month 1` $\\rightarrow$ `Month 3`) | 138.112 | 1.483 | 93.113 | 1077.747 | $< .001$ | 0.783 |

| \*\*Time $\\times$ Treatment\_Group\*\* | 32.358 | 1.483 | 21.659 | 252.505 | $< .001$ | 0.459 |

| \*\*Error (Time)\*\* | 38.188 | 442.015 | 0.086 | — | — | — |



\* \*\*Clinical Interpretation:\*\* While both groups showed reductions in $\\text{HbA1c}$, the Intensive Protocol produced a substantially steeper drop from Baseline ($\\approx 8.9\\%$) through Month 1 to Month 3 ($\\approx 7.5\\%$) compared to Standard Care.



\---



\### 3. Relapse-Free Survival (`Kaplan-Meier \& Log-Rank Test`)

\* \*\*Purpose:\*\* Compare time-to-relapse distributions between study arms while accounting for right-censored observations at 24 months.



| Treatment Arm | Mean Survival (Months) | SE | 95% Confidence Interval | Log-Rank $\\chi^2$ ($df=1$) | $p$-value |

| :--- | :---: | :---: | :---: | :---: | :---: |

| \*\*Standard Care\*\* | 14.181 | 0.764 | 12.685 – 15.678 | 21.084 | $< .001$ |

| \*\*Intensive Protocol\*\* | 19.193 | 0.572 | 18.072 – 20.314 | — | — |

| \*\*Overall Cohort\*\* | 16.871 | 0.490 | 15.910 – 17.832 | — | — |



\---



\### 4. Multivariable Hazard Modeling (`Cox Proportional Hazards Regression`)

\* \*\*Omnibus Model Fit:\*\* $\\chi^2(3) = 55.491, p < .001$.

\* \*\*Adjusted Hazard Ratios ($\\text{Exp}(B)$):\*\*



| Predictor Variable | $B$ | SE | Wald | $df$ | $p$-value | Hazard Ratio $\\text{Exp}(B)$ | 95% CI for $\\text{Exp}(B)$ |

| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |

| \*\*Treatment\_Group\*\* (`Intensive` vs. `Standard`) | -0.859 | 0.166 | 26.864 | 1 | $< .001$ | \*\*0.424\*\* | 0.306 – 0.586 |

| \*\*HbA1c\_Baseline\*\* (per 1% increase) | 0.282 | 0.090 | 9.816 | 1 | 0.002 | \*\*1.325\*\* | 1.111 – 1.581 |

| \*\*Age\*\* (per 1-year increase) | 0.034 | 0.007 | 24.626 | 1 | $< .001$ | \*\*1.035\*\* | 1.021 – 1.049 |



\* \*\*Clinical Interpretation:\*\* After controlling for baseline glycemic burden and patient age, assignment to the Intensive Protocol independently reduced the hazard of clinical relapse by \*\*57.6%\*\* ($\\text{HR} = 0.424, p < .001$). Conversely, each `1%` increase in baseline $\\text{HbA1c}$ increased relapse hazard by \*\*32.5%\*\*, and each additional year of age increased hazard by \*\*3.5%\*\*.



\---



\## Repository Files

\* `Clinical\_Trial\_Advanced\_SPSS\_Dataset.csv` — Raw clinical trial dataset ($N = 300$).

\* `Clinical\_Trial\_Advanced\_Data.sav` — Cleaned IBM SPSS dataset with defined value labels and measurement levels.

\* `Clinical\_Trial\_Advanced\_Syntax.sps` — Reproducible SPSS command syntax for Reliability, Repeated Measures GLM, Kaplan-Meier, and Cox Regression.

\* `Clinical\_Trial\_Advanced\_Output.spv` — Complete IBM SPSS statistical tables and survival plots.

