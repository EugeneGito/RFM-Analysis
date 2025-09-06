# RFM Customer Segmentation Analysis
![Dashboard](/Images/customer_segmentation.png)


## Project Overview

This project applies **RFM (Recency, Frequency, Monetary)** analysis to segment customers and uncover actionable insights for **targeted marketing and customer retention**. Leveraging **SQL, Excel, and Power BI**, we analyzed purchasing behaviors, identified distinct customer groups, and developed an interactive dashboard to support data-driven decision-making

The dataset used contains customer transactions, and the analysis aims to answer:

* How are customers segmented based on RFM scores?
* Which customer groups drive the most revenue?
* What strategies can be applied to retain, engage, and grow these customer segments?

---

## Tools & Technologies

* **SQL** - Data cleaning, transformation, and RFM scoring.
* **Excel** - Initial exploration and validation of RFM calculations.
* **Power BI** - Interactive dashboard creation.
* **GitHub** - Version control and portfolio showcase.

---

##  Dashboard Highlights

The Power BI dashboard includes:

1. **Key Metrics**

   * Total Customers Analyzed
   * % of Champions
   * % of At Risk Customers
   * Total Monetary Value

2. **Customer Segmentation**

   * Distribution of customers by segment (Champions, Loyal, Big Spenders, At Risk, Need Attention, New Customers).
   * Color-coded bar charts for easy interpretation.

3. **Revenue Contribution by Segment**

   * Donut chart showing which segments contribute the most revenue.


5. **Strategic Recommendations**

   * **Champions** - Reward loyalty with exclusive offers.
   * **At Risk** - Re-engage with personalized discounts.
   * **Need Attention** - Strengthen retention efforts.
   * **Big Spenders** - Upsell premium products/services.
   * **New Customers** - Provide onboarding and loyalty incentives.


---

## Key Insights from the Analysis

| Segment         | Count | % Customers | Avg Monetary Value |
| --------------- | ----- | ----------- | ------------------ |
| At Risk         | 1,943 | 33.1%       | 422.3              |
| Champions       | 1,090 | 18.6%       | 10,441.79          |
| Need Attention  | 1,070 | 18.3%       | 530.3              |
| Big Spenders    | 1,019 | 17.4%       | 3,501.94           |
| Loyal Customers | 480   | 8.2%        | 1,771.29           |
| New Customers   | 261   | 4.5%        | 523.89             |

**Key takeaway**: While Champions represent only 18.6% of customers, they contribute the largest share of revenue. However, 33% of customers are At Risk, signaling a major opportunity for re-engagement campaigns.

---

## Business Recommendations

* Focus retention efforts on **At Risk** customers to prevent churn.
* Build loyalty programs to keep **Champions** engaged.
* Upsell and cross-sell to **Big Spenders**.
* Provide onboarding and personalized experiences for **New Customers**.

---

## Skills Showcased & Demonstrated


- **Data Wrangling & Cleaning (SQL)**

Identified and handled incomplete data by filtering out records with null CustomerID values.

Ensured data integrity by excluding cancelled orders using WHERE Invoice NOT LIKE 'C%'.

Performed type conversion using CAST to ensure accurate monetary calculations.

- **Advanced SQL Analytics**

Utilized Common Table Expressions (CTEs) to break down a complex analysis into logical, readable steps (most_recent_purchase, rfm_base, score).

Implemented window functions (NTILE(5) OVER (...)) to calculate percentile-based RFM scores for cohort analysis.

Implemented window functions (NTILE(5) OVER (...)) to calculate percentile-based RFM scores for cohort analysis.

Mastered conditional logic with a CASE statement to translate quantitative scores into actionable customer segments ('Champion', 'At Risk', etc.).

Applied date functions (DATEDIFF, MAX, DATE_ADD) to calculate key business metrics like customer recency.

Used advanced joins (CROSS JOIN) to compare individual customer behavior against a global benchmark.

- **Data Modeling & Storytelling**

Designed and built an end to end RFM (Recency, Frequency, Monetary) model from scratch to segment the customer base.

Transformed raw transactional data into a strategic analysis framework that directly informs marketing strategy.

Synthesized complex quantitative results into clear, actionable business recommendations for different stakeholder groups (e.g., marketing, leadership).

- **Business Acumen & Strategy**

Moved beyond reporting to deliver prescriptive insights, recommending specific strategies for each customer segment.

quantified the value of different customer groups, identifying that Champions drive significantly higher revenue despite being a smaller segment.

identified a significant growth opportunity by pinpointing that 33% of the customer base is 'At Risk', suggesting a targeted win-back campaign.

### Conclusion & Business Impact

This project transcended simple data reporting by delivering a strategic framework for customer relationship management. By applying the RFM model, we moved from asking "what happened?" to "what should we do next?".

The analysis successfully segmented thousands of customers into distinct, actionable groups, each with a clear strategy:

Protect revenue by rewarding high value Champions.

Grow revenue by increasing the spend of Loyal Customers and Big Spenders.

Recover revenue by launching a win back campaign for the large At Risk segment.

The resulting Power BI dashboard serves as a dynamic tool for the marketing team, enabling them to move from mass communication to targeted, personalized campaigns based on actual customer behavior. This data-driven approach directly addresses goals like improving customer retention, increasing customer lifetime value (CLV), and optimizing marketing spend ROI.

This end to end project from data extraction and cleaning in SQL to insight visualization in Power BI demonstrates the powerful role of data analytics in turning raw information into a competitive business advantage.