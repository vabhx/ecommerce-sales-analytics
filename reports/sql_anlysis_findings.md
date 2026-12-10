# SQL Business Analysis — Findings Report

## 1. Overall Sales Performance

| Metric | Result |
|---|---:|
| Total Delivered Orders | 96,478 |
| Total GMV | R$13,221,498.11 |
| Total Freight Value | R$2,198,275.64 |
| Average Order Value | R$137.04 |

**Insight:** The dataset contains 96,478 delivered orders, generating approximately R$13.22 million in merchandise value.

## 2. Monthly Sales Performance

Monthly GMV was calculated using delivered orders.

**Key observations:**
- October 2016 recorded R$40,325.11 GMV.
- November 2017 recorded the highest monthly GMV in the returned results: R$987,765.37.
- January 2018 recorded R$924,645.00 GMV.
- August 2018 recorded R$838,576.64 GMV.

**Insight:** November 2017 was the strongest month by GMV in the analyzed results.

## 3. Top 10 Product Categories

| Category | GMV (R$) |
|---|---:|
| Health & Beauty | 1,233,131.72 |
| Watches & Gifts | 1,166,176.98 |
| Bed Bath & Table | 1,023,434.76 |
| Sports & Leisure | 954,852.55 |
| Computers & Accessories | 888,724.61 |
| Furniture Decor | 711,927.69 |
| Housewares | 615,628.69 |
| Cool Stuff | 610,204.10 |
| Auto | 578,966.65 |
| Toys | 471,286.48 |

**Insight:** Health & Beauty generated the highest GMV among the analyzed product categories.

## 4. Payment Method Analysis

| Payment Method | Total Payment Value (R$) |
|---|---:|
| Credit Card | 12,101,094.88 |
| Boleto | 2,769,932.58 |
| Voucher | 343,013.19 |
| Debit Card | 208,421.12 |

**Insight:** Credit cards accounted for the largest payment value in the dataset.

## 5. Geographic Sales Performance

| State | GMV (R$) |
|---|---:|
| SP | 5,067,633.16 |
| RJ | 1,759,651.13 |
| MG | 1,552,481.83 |
| RS | 728,897.47 |
| PR | 666,063.51 |
| SC | 507,012.13 |
| BA | 493,584.14 |
| DF | 296,498.41 |
| GO | 282,836.70 |
| ES | 268,643.45 |

**Insight:** São Paulo generated the highest GMV, followed by Rio de Janeiro and Minas Gerais.

## 6. Delivery Performance

| Metric | Result |
|---|---:|
| Delivered Orders with Valid Delivery Dates | 96,470 |
| Average Delivery Time | 12.50 Days |
| On-Time Orders | 88,644 |
| On-Time Delivery Percentage | 91.89% |

**Insight:** Approximately 91.89% of the orders included in the delivery calculation arrived on or before their estimated delivery dates.

**Observation:** Eight delivered orders were excluded because one or both delivery dates were missing.

## 7. Customer Retention Analysis

| Metric | Result |
|---|---:|
| Unique Customers | 93,358 |
| Repeat Customers | 2,801 |
| One-Time Customers | 90,557 |
| Repeat Customer Percentage | 3.00% |

**Insight:** Only 3% of unique customers made more than one delivered purchase during the observed period. This suggests a potential customer-retention opportunity.

## 8. Customer Review Analysis

| Review Score | Total Reviews | Percentage |
|---|---:|---:|
| 5 Stars | 57,328 | 57.78% |
| 4 Stars | 19,142 | 19.29% |
| 3 Stars | 8,179 | 8.24% |
| 2 Stars | 3,151 | 3.18% |
| 1 Star | 11,424 | 11.51% |

**Insight:** Five-star reviews represented the largest share of recorded ratings. However, 11.51% of reviews were one-star ratings, indicating an area worth investigating.

## 9. Further Investigation

The following questions require deeper analysis:

1. What factors contribute to the low repeat-purchase rate?
2. Which states experience the longest delivery times?
3. Do delayed deliveries correlate with lower review scores?
4. What is the cancellation rate?
5. Which sellers generate the highest GMV?
6. Why do delivered orders have missing delivery dates?
7. Why are there no delivered orders in September and October 2018 in the monthly results?

## 10. Conclusion

The initial SQL analysis identified Health & Beauty as the leading product category, São Paulo as the highest-GMV state, and credit cards as the dominant payment method by value.

Delivery performance was relatively strong, with 91.89% on-time delivery among eligible orders. Customer retention was comparatively low, with a 3% repeat-customer rate.

Further analysis is required to understand customer retention, delivery delays, seller performance, and customer satisfaction.

## 9. Advanced SQL Business Analysis

### 9.1 Monthly GMV Growth

The monthly GMV analysis compares each month with the previous month that recorded delivered sales.

Key observations:
- November 2017 recorded the highest GMV in the dataset: R$987,765.37.
- May 2018 recorded R$977,544.69.
- April 2018 recorded R$973,534.09.
- GMV declined by 26.50% in December 2017 compared with November 2017.
- GMV declined by 12.43% in June 2018 compared with May 2018.

**Note:** The current query uses the previous available sales month, not necessarily the previous calendar month. Months without delivered sales are skipped. Therefore, the calculated percentages should not be interpreted as strict calendar month-over-month growth.

### 9.2 Order Cancellation Rate

| Metric | Result |
|---|---:|
| Total orders | 99,441 |
| Canceled orders | 625 |
| Cancellation rate | 0.63% |

**Observation:** Canceled orders represented 0.63% of all orders in the dataset.

### 9.3 Delivery Performance by Customer State

Key observations:
- AL recorded the highest delayed-order percentage at 23.93%.
- MA followed at 19.67%.
- SE recorded 15.22%.
- SP, which had the largest order volume, recorded a delayed-order percentage of 5.89%.
- MG recorded 5.61%, while PR recorded 5.00%.

The average difference between actual and estimated delivery dates was negative across all states, indicating that orders were delivered earlier than estimated on average.

For example, SP recorded an average difference of -11.08 days, meaning deliveries occurred approximately 11.08 days before the estimated date.

### 9.4 Review Scores vs Delivery Performance

| Review Score | Reviewed Records | Average Delivery Days | Delayed Orders |
|---|---:|---:|---:|
| 5 | 57,059 | 10.63 | 3.00% |
| 4 | 18,987 | 12.25 | 5.02% |
| 3 | 7,961 | 14.20 | 10.99% |
| 2 | 2,941 | 16.61 | 20.61% |
| 1 | 9,405 | 21.25 | 37.79% |

**Key observations:**
- Five-star reviews had the shortest average delivery time.
- One-star reviews had the longest average delivery time.
- The delayed-order percentage increased as review scores decreased.
- 37.79% of the records associated with one-star reviews were delayed.

**Business insight:** Delivery performance appears strongly associated with customer satisfaction. Faster and more reliable delivery may contribute to better customer experiences.

Note: These are associations, not proof that delivery delays directly caused lower review scores.

### 9.5 Top 10 Sellers by GMV

| Rank | Seller ID (shortened) | Orders | Items Sold | GMV (R$) |
|---:|---|---:|---:|---:|
| 1 | 4869f7a5 | 1,124 | 1,148 | 226,987.93 |
| 2 | 53243585 | 348 | 400 | 217,940.44 |
| 3 | 4a3ca931 | 1,772 | 1,949 | 196,882.12 |
| 4 | fa1c13f2 | 578 | 579 | 190,917.14 |
| 5 | 7c67e144 | 973 | 1,355 | 186,570.05 |
| 6 | 7e93a43e | 319 | 322 | 165,981.49 |
| 7 | da8622b1 | 1,311 | 1,548 | 159,816.87 |
| 8 | 7a67c85e | 1,145 | 1,155 | 139,658.69 |
| 9 | 1025f0e2 | 910 | 1,420 | 138,208.56 |
| 10 | 955fee92 | 1,261 | 1,472 | 131,836.71 |

**Key observations:**
- The highest-GMV seller generated R$226,987.93.
- The second-ranked seller generated R$217,940.44 despite having considerably fewer orders.
- Seller performance varies in terms of order volume, items sold, and GMV.

### 9.6 Overall Advanced Analysis Summary

The advanced SQL analysis revealed several important business patterns:

1. Monthly sales performance fluctuated throughout the observation period.
2. The overall cancellation rate was relatively low at 0.63%.
3. Delivery performance varied significantly across customer states.
4. Lower review scores were associated with longer delivery times and higher delay percentages.
5. A small group of sellers generated substantial GMV.

These findings demonstrate the use of SQL aggregation, conditional expressions, date calculations, joins, common table expressions, and window functions to investigate business performance.

### 9.7 Monthly GMV Growth

Monthly GMV growth was calculated using calendar month-over-month comparisons. A complete monthly calendar was generated so months without delivered sales are included with a GMV of zero.

The analysis uses the previous calendar month's GMV as the comparison baseline. When the previous month's GMV is zero, the growth percentage is reported as NULL to avoid division by zero.

This provides a more accurate view of monthly sales movement and avoids misleading growth percentages caused by skipped months.
