Customer Shopping Behavior Analysis (Python • SQL • Power BI)

An end-to-end retail analytics project analyzing 3,900 customer transactions across 18 demographic, product, and behavioral attributes to uncover revenue drivers, customer segmentation patterns, and subscription opportunities.

📌 Project Overview & Business Objective

Retail teams often struggle to separate discount-driven volume from sustainable customer loyalty. This project transforms raw transactional logs into actionable merchandising and retention strategies by answering key business questions around:
• Revenue concentration across gender, age groups, and product categories
• Subscription ROI and repeat buyer conversion gaps
• Promotional effectiveness and discount-dependent SKUs
• Product satisfaction vs. sales volume for targeted marketing

🛠️ Tech Stack & Architecture

1. Python (Pandas, NumPy, SQLAlchemy, mysql-connector): Data auditing, missing value imputation, feature engineering, schema standardization, and automated database ingestion.
2. SQL (MySQL / PostgreSQL): Business querying using aggregations, subqueries, CTEs (WITH), CASE segmentation, and window functions (ROW_NUMBER()).
3. Power BI: Interactive executive dashboard featuring KPI cards, demographic/category slicers, and distribution visuals.
4. Presentation Deck: Executive storytelling summarizing core findings and strategic recommendations.

🔄 Data Pipeline & Engineering Workflow

• Data Integrity & Imputation: Audited 3,900 rows and 18 columns; imputed 37 missing review_rating values using category-specific medians to prevent skewing satisfaction metrics.
• Schema Standardization: Converted all column names to snake_case and renamed purchase_amount_(usd) to purchase_amount for clean SQL compatibility.
• Feature Engineering:
	• Binned age into 4 equal quartile cohorts (Young Adult, Adult, Middle-Aged, Senior) using pd.qcut().
	• Mapped categorical purchase intervals (Weekly, Fortnightly, Quarterly, etc.) into numeric purchase_frequency_days.
• Redundancy Audit: Verified 100% parity between discount_applied and promo_code_used across all records to eliminate duplicate features.
• Database Load: Automated table creation (customer_table) directly into a relational SQL database via SQLAlchemy.

📊 Key Business Insights


Analytical Dimension	Key Finding	Strategic Implication
Overall KPIs
	3,900 orders averaging $59.76 per ticket and 3.75 / 5.0 review rating.	Healthy baseline basket size and positive customer sentiment.
Gender Revenue Split
	Male customers generate 67.7% ($157,890) of total revenue vs. 32.3% ($75,191) from female customers.	Strong core male buyer base; opportunity for targeted female catalog expansion.
Category Dominance
	Clothing (~$100K) and Accessories (~$75K) drive over 75% of total catalog revenue.	Prioritize inventory depth and seasonal campaigns in apparel and accessories.
Subscription Paradox
	Only 27% (1,053) of customers subscribe, and subscribers spend virtually the same ($59.49) as non-subscribers ($59.87). Furthermore, 2,518 repeat buyers (>5 orders) remain unsubscribed.	Current subscription perks do not lift average order value; overhaul subscriber benefits to convert loyal repeat buyers.
Customer Retention Base
	79.9% (3,116 customers) belong to the Loyal segment (>10 previous purchases), compared to 701 Returning and 83 New customers.	High lifetime retention, but top-of-funnel acquisition (New customers) requires growth investment.
Age Group Distribution
	Young Adults lead ($62,143), followed closely by Middle-Aged ($59,197), Adult ($55,978), and Senior ($55,763)—all within a ~10% spread.	Broad cross-generational appeal; avoid overly narrow age-restricted ad targeting.
Discount Dependency
	Hat (50.0%), Sneakers (49.66%), and Coat (49.07%) rely heavily on discounts, yet 839 discount users still spent above the $59.76 store average.	Discounts successfully upsell larger baskets, though margin protection is needed on top-discounted SKUs.
Top Products
	Gloves (3.86★) and Sandals (3.84★, 160 orders) lead satisfaction, while Jewelry (171) and Blouse (171) lead order volume.	Feature high-rated, high-volume items like Sandals and Blouses in hero acquisition campaigns.


🚀 Strategic Business Recommendations

1. Revamp Subscription Value Proposition: Introduce exclusive subscriber-only perks (e.g., member pricing, early drops, or loyalty cashback) aimed at converting the 2,518 unsubscribed repeat buyers.
2. Optimize Promotional Guardrails: Shift away from blanket discounting on high-dependency items (Hats, Sneakers) toward minimum-spend thresholds that replicate the 839 high-spending discount users.
3. Expand Top-of-Funnel Acquisition: While 79.9% of the base is loyal, only 2.1% (83 customers) are first-time buyers—launch referral incentives and lookalike campaigns featuring top-rated items (Gloves, Sandals) and top sellers (Jewelry, Blouses).
4. Leverage Express Shipping Upsells: Express shipping users average $60.48 per order vs. $58.46 for Standard shipping—offer free express shipping thresholds just above $60 to lift average order value.
