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

