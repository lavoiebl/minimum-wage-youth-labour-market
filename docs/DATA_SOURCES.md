# Data Sources

## 1. Labour Force Survey Public Use Microdata

**Provider:** Statistics Canada  
**Product:** Labour Force Survey Public Use Microdata File  
**Catalogue number:** 71M0001X  
**Project period:** January 2006 through December 2025  
**Source:** https://www150.statcan.gc.ca/n1/en/catalogue/71M0001X

The Labour Force Survey is a monthly household survey containing labour-market and demographic information. This project uses public-use microdata to construct province-month outcomes for youth aged 20–24 and prime-age adults aged 30–54.

The main outcomes are employment, labour-force participation, unemployment, average weekly hours, and average hourly wages. Survey weights are used when aggregating individual records.

### Age Limitation

The public-use files report age using grouped categories. Ages 18 and 19 cannot be isolated cleanly from age 17 using the relevant public-use grouping. The main youth group is therefore ages 20–24, not ages 18–24.

## 2. Historical Provincial Minimum Wages

**Provider:** Employment and Social Development Canada  
**Dataset:** Historical Minimum Wage Rates in Canada  
**Source:** https://open.canada.ca/data/en/dataset/390ee890-59bb-4f34-a37c-9732781ef8a0

The source identifies the jurisdiction, effective date, nominal hourly minimum wage, and notes associated with individual rate changes.

The project assigns each province-month the general minimum wage in effect on the 15th day of that month, approximating alignment with the timing of the LFS reference week. Minimum-wage values are merged with the LFS panel using province and survey month.

## 3. Monthly Provincial Consumer Price Index

**Provider:** Statistics Canada  
**Table:** 18-10-0004-01  
**Measure:** Monthly all-items CPI, not seasonally adjusted  
**Source:** https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1810000401

Monthly provincial CPI values are used to express nominal minimum wages and average hourly wages in constant 2025 provincial dollars.

For each province, the average of its twelve monthly CPI observations in 2025 is used as the reference price level:

```text
Real value in 2025 dollars
    = nominal value × (average provincial CPI in 2025 / CPI in observation month)
```

These adjustments measure changes in prices over time within each province. They should not be interpreted as comparisons of absolute price levels or purchasing power across provinces.

## Principal Transformations

1. Standardize variable names and documented category codes.
2. Apply LFS survey weights.
3. Aggregate individual observations to province-month-group cells.
4. Assign the applicable provincial minimum wage.
5. Convert monetary outcomes to 2025 provincial dollars.
6. Construct youth-minus-prime-age outcome gaps.
7. Validate row counts, keys, missing values, and panel coverage in R and SQL.

## Availability and Revisions

No raw source data are included in the repository. Official datasets may be revised or extended after publication. A later run may therefore retrieve a newer source file even when the analytical period remains 2006–2025. The final successful run should record its date and R session information.
