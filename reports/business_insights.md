# Beauty Retail Intelligence | Business insights

## Executive Summary

The simulated Colombian beauty retailer generated COP 843,133,700 in net revenue and COP 341,945,700 in gross profit across 9,955 transactions from January 2024 to December 2025. Net revenue rose 10.87% in 2025. The largest opportunities to test are holiday stock planning, margin improvement on two high-revenue products, and promotion tests that track gross profit.

![Executive overview with headline KPIs and five charts](figures/executive_summary.png)

## Key Performance Indicators

| KPI | Result |
| --- | ---: |
| Transactions | 9,955 |
| Gross sales | COP 878,882,000 |
| Total discounts | COP 35,748,300 |
| Net revenue | COP 843,133,700 |
| Cost of goods sold | COP 501,188,000 |
| Gross profit | COP 341,945,700 |
| Gross profit margin | 40.56% |
| Average transaction value | COP 84,694.50 |
| Units sold | 14,078 |
| Unique customers | 2,197 |
| Repeat customer rate | 81.66% |
| December 2025 revenue growth vs. November 2025 | +11.12% |
| December 2025 revenue growth vs. December 2024 | +7.41% |
| 2025 revenue growth vs. 2024 | +10.87% |

Gross profit is net revenue less product costs. The margin divides total gross profit by total net revenue. Repeat customers made at least two purchases within the 24-month window.

## Key Findings

1. **December led in both years.** December 2025 was the highest-revenue month at COP 52,119,150. Annual net revenue rose from COP 399,841,850 to COP 443,291,850.
2. **The revenue and margin leaders differ.** Sun protection earned the most category revenue at COP 321,966,400. Facial care had the highest category margin at 46.29%. DermaBrisa led brand revenue at COP 300,223,050, and Nativa Clara led brand margin at 49.57%.
3. **Two high-revenue products had margins below the overall rate.** Champú de avena earned COP 63,882,000 at a 30.57% margin. Protector corporal SPF 50 earned COP 56,575,900 at a 24.92% margin. Both were above the product revenue median of COP 56,548,700 and below the overall margin of 40.56%.
4. **Deeper discounts coincided with lower gross margins.** Gross margin was 43.02% on undiscounted sales and 22.10% on sales discounted above 20%. Online transactions had a higher promotion share than store transactions, 33.90% versus 23.16%.
5. **Stores carried most revenue and repeat purchases were common.** Physical stores accounted for 62.11% of net revenue. Of 2,197 observed customers, 1,794 purchased at least twice and 403 purchased once. Bogotá represented 39.08% of net revenue, with unknown cities retained in the denominator.

[SQL results and reconciliation](../notebooks/03_sql_analysis.ipynb) · [Product-level analysis](../notebooks/02_exploratory_analysis.ipynb)

## Business Recommendations

| Action for the simulated retailer | Measure |
| --- | --- |
| Plan December stock and staffing using both years of monthly data. Start with sun protection, the largest category by revenue. | Forecast error, stockout rate, and gross profit |
| Review supplier terms, pricing, and promotion rules for Champú de avena and Protector corporal SPF 50. | Units sold, gross profit in COP, and gross margin by product |
| Use different revenue and margin goals when deciding how much shelf space to give sun protection and facial care. | Revenue and gross profit per shelf allocation, if shelf data become available |
| Test online discount levels with comparable groups before changing the promotion policy. | Conversion and incremental gross profit |
| Pilot a second-purchase campaign for eligible one-purchase customers. Use the same follow-up period for each group. | Second-purchase rate and gross profit per eligible customer |

## Dataset Limitations

The data are synthetic and reflect choices in the generator, including year-end peaks and customer purchase frequency. They cannot establish Colombian market demand or the causal effect of a promotion. Each transaction covers one product, so multi-product baskets are outside the model. The dataset contains product costs and lacks operating expenses, taxes, returns, promotion exposure, and inventory records. Gross profit describes product-level profitability. The data cannot estimate net profit or explain stockouts. An observed repeat purchase is different from retention measured by customer cohort.

## Next Steps

- Build a monthly stock and margin scorecard using the same KPI definitions and calendar.
- Define an online promotion test with a comparison group and a gross-profit target.
- Add basket, inventory, and operating expense data if the simulated business scope expands.
