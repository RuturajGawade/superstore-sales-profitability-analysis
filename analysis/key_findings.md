# Executive Summary

## Superstore Sales & Profitability Analysis

This project analyses 9,994 retail transaction records from the Sample Superstore dataset using PostgreSQL and Microsoft Power BI. The objective was to evaluate sales performance, identify profitability patterns and uncover areas requiring business attention.

### Overall Business Performance

- **Total Sales:** $2.30 Million
- **Total Profit:** $286.40 Thousand
- **Total Orders:** Approximately 5,000
- **Total Customers:** 793
- **Overall Profit Margin:** 12.47%

### Key Business Discoveries

**1. Regional Performance**

The West region leads in both sales ($725,457.93) and profit ($108,418.79), with the highest regional profit margin of 14.94%. Central has the lowest regional margin at 7.92%.

**2. Product Category Performance**

Technology generates the highest sales ($836,154.10) and profit ($145,455.66). Furniture has the weakest category profitability, with a margin of only 2.49%.

**3. Sub-category Profitability**

Paper has the highest profit margin at 43.39%, while Tables records the largest sub-category loss of $17,725.59.

**4. Monthly Sales Trends**

November records the highest monthly sales at $352,461.09, while December generates the highest monthly profit at $43,369.23.

**5. Yearly Business Growth**

Sales increased from $484,247.56 in 2014 to $733,215.19 in 2017. Profit also increased over this period, reaching $93,439.77 in 2017.

**6. Customer Segment Analysis**

Consumer customers contribute the highest sales and total profit. However, Home Office has the highest profit margin at 14.03%.

**7. Customer-Level Profitability**

Sean Miller ranks first among the top 10 customers by sales but records a loss of $1,980.75, demonstrating that high customer revenue does not always translate into profitability.

**8. Discount Impact**

Transactions with discounts of 30% or more show negative aggregate profit across every observed discount level in the dataset. This highlights the importance of evaluating discount policies alongside profitability.

**9. Loss-Making Products**

The product-level analysis identified 306 products with negative aggregate profit. Machines and Tables are notable areas requiring further investigation.

### Overall Recommendations

- Investigate low-profit regions, particularly Central.
- Review Furniture and loss-making sub-categories.
- Evaluate high-discount transactions and their impact on margins.
- Examine loss-making products at the transaction level.
- Study successful regional and category performance to identify practices that could improve profitability elsewhere.

### Conclusion

The analysis demonstrates that sales volume alone is not a sufficient measure of business performance. Product mix, discounting, customer behaviour and regional differences all contribute to profitability.

Combining PostgreSQL analysis with interactive Power BI visualisations provides a more comprehensive view of retail performance and supports data-informed business decisions.

---

**Tools Used:** PostgreSQL, Microsoft Power BI, Power Query, DAX and Microsoft Excel.

# Business Insights – Superstore Sales Analysis

## 1. Regional Sales and Profitability

| Region | Total Sales | Total Profit | Profit Margin |
|---|---:|---:|---:|
| West | $725,457.93 | $108,418.79 | 14.94% |
| East | $678,781.36 | $91,522.84 | 13.48% |
| Central | $501,239.88 | $39,706.45 | 7.92% |
| South | $391,721.90 | $46,749.71 | 11.93% |

## Key Findings

1. **West leads in performance:** Generated the highest sales ($725,457.93) and profit ($108,418.79), with a 14.94% profit margin.
2. **East is the second-best performer:** Generated $678,781.36 in sales and maintained a 13.48% profit margin.
3. **Central has the weakest profitability:** Despite generating over $501K in sales, it recorded the lowest profit margin of 7.92%.
4. **South outperforms Central in profitability:** Although South generated lower sales, its 11.93% profit margin was considerably higher.

## Business Recommendation

Investigate the factors affecting Central's profitability, particularly product mix, discounting and operating costs. Study the sales and profitability strategies in West and East to identify practices that could be applied to weaker-performing regions.

---

*Analysis performed using PostgreSQL on the Sample Superstore dataset.*

## 2. Category-wise Sales and Profitability

| Category | Total Sales | Total Quantity | Total Profit | Profit Margin |
|---|---:|---:|---:|---:|
| Technology | $836,154.10 | 6,939 | $145,455.66 | 17.40% |
| Furniture | $741,999.98 | 8,028 | $18,451.25 | 2.49% |
| Office Supplies | $719,046.99 | 22,906 | $122,490.88 | 17.04% |

### Key Findings

1. **Technology leads in profitability:** It generated the highest sales and profit, with a profit margin of 17.40%.
2. **Furniture has weak profitability:** Despite generating over $741K in sales, its profit was only $18.45K, resulting in a 2.49% margin.
3. **Office Supplies leads in quantity sold:** It recorded 22,906 units sold and maintained a healthy 17.04% profit margin.
4. **Sales volume does not guarantee profitability:** Furniture generated more sales than Office Supplies but significantly less profit.

### Business Recommendation

Investigate Furniture's discounting practices, product-level profitability and cost structure to identify the reasons behind its low margin. Technology and Office Supplies provide useful benchmarks for evaluating category performance.

## 3. Sub-category Profitability Analysis

### Top-performing sub-categories

| Sub-category | Total Sales | Total Profit | Profit Margin |
|---|---:|---:|---:|
| Copiers | $149,528.01 | $55,617.90 | 37.20% |
| Phones | $330,007.10 | $44,516.25 | 13.49% |
| Accessories | $167,380.31 | $41,936.78 | 25.05% |
| Paper | $78,479.24 | $34,053.34 | 43.39% |
| Binders | $203,412.77 | $30,221.64 | 14.86% |

### Loss-making sub-categories

| Sub-category | Total Sales | Total Profit | Profit Margin |
|---|---:|---:|---:|
| Tables | $206,965.68 | -$17,725.59 | -8.56% |
| Bookcases | $114,880.05 | -$3,472.56 | -3.02% |
| Supplies | $46,673.52 | -$1,188.99 | -2.55% |

### Key Findings

1. **Paper has the highest profit margin:** Its margin is 43.39%, making it the most profitable sub-category by percentage.
2. **Copiers generate the highest total profit:** They contribute $55,617.90 in profit.
3. **Tables are the biggest loss-maker:** Despite generating $206,965.68 in sales, Tables recorded a loss of $17,725.59.
4. **Three sub-categories operate at a loss:** Tables, Bookcases and Supplies have negative total profits.
5. **High sales do not guarantee profitability:** Tables demonstrate how substantial revenue can coexist with negative profitability.

### Business Recommendations

- Investigate discounting, pricing and cost structures in the Tables sub-category.
- Examine Bookcases and Supplies for product-level losses.
- Study the pricing and sales strategies of high-margin categories such as Paper and Copiers.
- Evaluate product-level performance before making decisions about discounting or inventory.

## 4. Monthly Sales and Profit Trends

| Month | Total Sales | Total Profit |
|---|---:|---:|
| January | $94,924.87 | $9,134.48 |
| February | $59,751.26 | $10,294.62 |
| March | $205,005.51 | $28,594.64 |
| April | $137,762.16 | $11,587.57 |
| May | $155,028.83 | $22,411.36 |
| June | $152,718.72 | $21,285.87 |
| July | $147,238.11 | $13,832.75 |
| August | $159,043.99 | $21,777.07 |
| September | $307,649.96 | $36,857.50 |
| October | $200,323.03 | $31,784.20 |
| November | $352,461.09 | $35,468.50 |
| December | $325,293.54 | $43,369.23 |

### Key Findings

1. **November recorded the highest sales:** $352,461.09.
2. **December generated the highest profit:** $43,369.23.
3. **February recorded the lowest sales:** $59,751.26.
4. **September showed strong performance:** Sales reached $307,649.96, with $36,857.50 in profit.
5. **Sales and profit peaks differ:** November led in sales, whereas December led in profit.

### Business Recommendations

- Investigate the factors contributing to stronger sales in September, November and December.
- Examine February's lower sales to identify potential opportunities for improving demand.
- Study December's profitability to understand what contributed to its higher profit despite lower sales than November.

*Note: These results aggregate the same calendar month across all years in the dataset. They show overall monthly patterns, not year-specific growth or seasonality.*

## 5. Yearly Sales and Profitability Performance

| Year | Total Sales | Total Profit | Total Orders |
|---|---:|---:|---:|
| 2014 | $484,247.56 | $49,544.06 | 969 |
| 2015 | $470,532.46 | $61,618.69 | 1,038 |
| 2016 | $609,205.86 | $81,795.27 | 1,315 |
| 2017 | $733,215.19 | $93,439.77 | 1,687 |

### Year-over-Year Growth

| Year | Sales Growth | Profit Growth | Order Growth |
|---|---:|---:|---:|
| 2015 | -2.83% | +24.37% | +7.12% |
| 2016 | +29.47% | +32.75% | +26.59% |
| 2017 | +20.36% | +14.24% | +28.29% |

### Key Findings

1. **2017 recorded the highest performance:** Sales reached $733,215.19, profit reached $93,439.77 and orders reached 1,687.
2. **2015 showed an interesting profitability improvement:** Sales declined by 2.83%, while profit increased by 24.37%.
3. **2016 experienced strong growth:** Sales increased by 29.47% and profit by 32.75%.
4. **2017 order growth outpaced profit growth:** Orders increased by 28.29%, while profit increased by 14.24%.

### Business Recommendations

- Investigate the factors behind the profit improvement in 2015 despite declining sales.
- Examine the strong sales and profit growth in 2016.
- Investigate whether changes in product mix, discounts or average order value contributed to the slower profit growth in 2017.
- Monitor order growth alongside profitability to ensure increasing sales volume translates into sustainable profits.

## 6. Customer Segment Analysis

| Segment | Customers | Orders | Total Sales | Total Profit | Profit Margin |
|---|---:|---:|---:|---:|---:|
| Consumer | 409 | 2,586 | $1,161,401.34 | $134,119.33 | 11.55% |
| Corporate | 236 | 1,514 | $706,146.44 | $91,979.45 | 13.03% |
| Home Office | 148 | 909 | $429,653.29 | $60,299.01 | 14.03% |

### Key Findings

1. **Consumer is the largest customer segment:** It contributes approximately 50.5% of overall sales and generates the highest total profit.
2. **Corporate ranks second:** It generates $706,146.44 in sales and $91,979.45 in profit.
3. **Home Office has the highest profit margin:** Despite having the lowest sales, it achieves a 14.03% margin.
4. **All three segments are profitable:** Each segment contributes positively to overall business profit.
5. **Revenue leadership and margin leadership differ:** Consumer leads in total profit, while Home Office leads in profit margin.

### Business Recommendations

- Maintain the Consumer segment's strong sales performance.
- Investigate the factors behind Home Office's higher profit margin.
- Explore opportunities to improve Consumer profitability without compromising its sales volume.
- Compare purchasing patterns and product preferences across customer segments.

*Profit margin is calculated as total segment profit divided by total segment sales.*

## 7. Top 10 Customers by Sales

| Customer | Total Sales | Total Profit | Orders |
|---|---:|---:|---:|
| Sean Miller | $25,043.07 | -$1,980.75 | 5 |
| Tamara Chand | $19,052.22 | $8,981.32 | 5 |
| Raymond Buch | $15,117.35 | $6,976.09 | 6 |
| Tom Ashbrook | $14,595.62 | $4,703.80 | 4 |
| Adrian Barton | $14,473.57 | $5,444.81 | 10 |
| Ken Lonsdale | $14,175.23 | $806.84 | 12 |
| Sanjit Chand | $14,142.34 | $5,757.42 | 9 |
| Hunter Lopez | $12,873.30 | $5,622.43 | 6 |
| Sanjit Engle | $12,209.44 | $2,650.67 | 11 |
| Christopher Conant | $12,129.08 | $2,177.05 | 5 |

### Key Findings

1. **Sean Miller has the highest sales:** $25,043.07, but also records a loss of $1,980.75.
2. **Tamara Chand generates the highest profit:** $8,981.32 among the top 10 customers by sales.
3. **Ken Lonsdale has the highest order count:** 12 orders, but generates only $806.84 in profit.
4. **High sales do not guarantee profitability:** Customer-level sales and profit should be evaluated together.

### Business Recommendations

- Investigate the transactions, discounts and product mix associated with Sean Miller's losses.
- Examine the purchasing patterns of highly profitable customers such as Tamara Chand.
- Evaluate profitability per order, rather than relying only on customer sales volume.

## 8. Discount Impact on Profitability

| Discount | Records | Total Sales | Total Profit | Average Profit |
|---:|---:|---:|---:|---:|
| 0% | 4,798 | $1,087,908.47 | $320,987.88 | $66.90 |
| 10% | 94 | $54,369.30 | $9,029.21 | $96.06 |
| 15% | 52 | $27,558.59 | $1,418.98 | $27.29 |
| 20% | 3,657 | $764,594.28 | $90,338.16 | $24.70 |
| 30% | 227 | $103,226.76 | -$10,369.34 | -$45.68 |
| 32% | 27 | $14,493.45 | -$2,391.16 | -$88.56 |
| 40% | 206 | $116,417.83 | -$23,057.08 | -$111.93 |
| 45% | 11 | $5,484.98 | -$2,493.12 | -$226.65 |
| 50% | 66 | $58,918.65 | -$20,506.51 | -$310.70 |
| 60% | 138 | $6,644.68 | -$5,944.64 | -$43.08 |
| 70% | 418 | $40,620.40 | -$40,075.46 | -$95.87 |
| 80% | 300 | $16,963.68 | -$30,539.13 | -$101.80 |

### Key Findings

1. **No-discount records generate the highest total profit:** $320,987.88.
2. **20% discount records remain profitable:** They generate $90,338.16 in total profit.
3. **Negative profitability appears at 30% discount:** All observed discount levels from 30% to 80% have negative aggregate profit.
4. **50% discount has the lowest average profit:** -$310.70.
5. **70% discount produces the largest aggregate loss:** -$40,075.46.

### Business Recommendations

- Review high-discount transactions, particularly those with discounts of 30% or more.
- Evaluate product-level profitability before applying substantial discounts.
- Investigate whether discount policies can be adjusted to protect profit margins.
- Compare discount performance across product categories and regions before changing pricing policies.

*These findings show an association between discount levels and profitability, not proof that discounts alone cause losses.*

## 9. Loss-Making Product Analysis

The analysis identified 306 products with negative aggregate profit.

### Top Loss-Making Products

| Product | Sub-category | Total Sales | Total Profit |
|---|---|---:|---:|
| Cubify CubeX 3D Printer Double Head Print | Machines | $11,099.96 | -$8,879.97 |
| Lexmark MX611dhe Monochrome Laser Printer | Machines | $16,829.90 | -$4,589.97 |
| Cubify CubeX 3D Printer Triple Head Print | Machines | $7,999.98 | -$3,839.99 |
| Chromcraft Bull-Nose Wood Oval Conference Tables | Tables | $9,917.64 | -$2,876.11 |
| Bush Advantage Collection Racetrack Conference Table | Tables | $9,544.72 | -$1,934.40 |

### Key Findings

1. **Machines have the largest aggregate losses:** 24 loss-making products generated a combined loss of $25,405.40.
2. **Tables are another major concern:** 43 loss-making products generated a combined loss of $21,492.60.
3. **The Cubify CubeX 3D Printer Double Head Print is the biggest individual loss-maker:** It recorded a loss of $8,879.97.
4. **High sales do not guarantee positive profit:** The Cisco TelePresence System EX90 generated $22,638.48 in sales but recorded a loss of $1,811.08.
5. **Loss-making products exist across multiple sub-categories:** This highlights the importance of product-level profitability analysis.

### Business Recommendations

- Investigate pricing, discounting and cost structures for loss-making Machines and Tables products.
- Review high-revenue products that consistently generate negative profit.
- Examine product-level transactions to identify the factors contributing to losses.
- Consider revising pricing or discount strategies based on product profitability.

*Products are classified as loss-making when their aggregate profit across all recorded transactions is negative.*

