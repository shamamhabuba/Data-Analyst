# Workplace Equality Assessment

## Project Overview

This project examines workplace equality scores across different factories and job roles using Microsoft Excel.

The objective is to identify potential equality gaps, understand how scores vary across organizational levels, and highlight areas that may require further investigation.

## Business Objectives

- Assess equality scores across multiple factory locations.
- Compare equality classifications across different job roles.
- Identify roles and factories with potentially significant equality gaps.
- Highlight areas requiring further investigation.
- Support evidence-based organizational decision-making.

## Dataset Overview

The dataset contains 37 records and four key columns:

| Column | Description |
|---|---|
| Factory | Factory location |
| Job Role | Employee organizational role |
| Equality Score | Recorded equality score |
| Equality Class | Classification based on the equality score |

**Factories included:**
- Daikibo Berlin
- Daikibo Factory Meiyo
- Daikibo Factory Seiko
- Daikibo Shenzhen

## Tools & Techniques

**Tool:** Microsoft Excel

**Techniques:**
- Data organization and analysis
- IF formulas
- ABS function
- Conditional classification
- Equality score categorization
- Comparative analysis

## Equality Classification Logic

The dataset uses the absolute equality score to classify results:

| Absolute Score | Classification |
|---|---|
| 0–10 | Fair |
| 11–20 | Unfair |
| Above 20 | Highly Discriminative |

Excel formula:

`=IF(ABS(C2)<=10,"Fair",IF(ABS(C2)<=20,"Unfair","Highly Discriminative"))`

## Initial Findings

Based on the 37 records:

- 19 records are classified as Fair.
- 11 records are classified as Unfair.
- 7 records are classified as Highly Discriminative.

The initial results indicate differences in equality scores across factories and job roles.

## Business Questions

1. Which factories show the most concerning equality scores?
2. Which job roles have the highest concentration of unfavorable classifications?
3. Are equality gaps concentrated in management positions?
4. Which factories should be prioritized for further investigation?
5. What additional information is needed before recommending organizational changes?

## Business Value

This analysis demonstrates how Excel can transform structured organizational data into meaningful business information.

It provides a starting point for identifying potential workplace equality concerns and supporting further investigation.

## Limitations

- The dataset contains only 37 records.
- The underlying methodology and direction of the equality score are not provided.
- The classifications should not be treated as proof of discrimination.
- Further investigation and additional employee-level context are required before making organizational decisions.

## Project Status

Completed – Excel Data Analysis

## Future Improvements

- Build an interactive Excel dashboard.
- Compare equality classifications by factory.
- Analyze equality scores by job role.
- Develop visual comparisons and business recommendations.
- Explore the findings further using SQL and Power BI.
