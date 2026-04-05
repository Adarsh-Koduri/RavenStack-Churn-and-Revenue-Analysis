# Understanding SaaS Churn Through Feature Adoption & User Engagement

---

##  Overview

This project explores customer churn behavior in a SaaS environment using **Python, SQL, and Power BI**.

Rather than relying solely on traditional segmentation (such as region or subscription plan), the analysis focuses on **user behavior and feature engagement** to uncover underlying churn drivers.

---

##  Business Problem

Customer churn is a critical challenge for SaaS companies. While many analyses attempt to explain churn through high-level segmentation, such approaches often fail to capture the **true behavioral causes behind user drop-off**.

In this project, initial segmentation showed **minimal variation in churn across customer groups**, prompting a deeper investigation into engagement patterns and feature usage.

---

##  Analytical Approach

To better understand churn, the analysis shifts from descriptive to diagnostic by focusing on:

* User engagement and activity levels
* Feature adoption patterns
* Early lifecycle behavior
* Time-based trends

This approach reflects real-world scenarios where churn is not always immediately explainable through surface-level metrics.

---

##  Dataset Description

The dataset consists of three core tables:

* **Accounts**: Customer-level information and signup details
* **Subscriptions**: Plan details and churn indicators
* **Feature Usage**: Interaction data capturing user engagement

---

##  Tools & Technologies

* **Python (Pandas)** – Data cleaning and exploratory analysis
* **SQL** – Data transformation, joins, and analytical queries
* **Power BI** – Dashboard creation and visualization

---

##  Workflow

### 1. Data Preparation (Python)

* Standardized column formats
* Handled missing values
* Converted boolean fields into binary indicators (0/1)

---

### 2. Data Modeling (SQL)

* Joined multiple tables into a unified analytical dataset
* Validated relationships and ensured data consistency

---

### 3. Analysis (SQL)

* Churn rate calculations
* Engagement vs churn comparisons
* Feature-level impact analysis
* Time-based trend analysis

---

### 4. Visualization (Power BI)

* KPI dashboard (Churn Rate, Active Users, Engagement Metrics)
* Heatmaps for performance comparison
* Week-over-week trend analysis
* Behavioral insights visualization

---

##  Key Insights

* **Segmentation alone was not sufficient**
  Churn rates appeared consistent across regions and plans, indicating that surface-level grouping does not fully explain user behavior.

* **Engagement is a strong indicator of retention**
  Users with lower feature usage showed a higher likelihood of churn.

* **Early user behavior matters**
  Limited engagement during initial usage stages correlated with increased churn probability.

* **Feature adoption influences outcomes**
  Certain features were associated with improved retention when actively used.

---

##  Business Recommendations

* Improve onboarding to encourage early engagement
* Promote high-impact features to increase adoption
* Identify low-engagement users and implement retention strategies
* Shift focus from demographic segmentation to behavioral monitoring

---

##  Key Learnings

* Transitioning from descriptive to diagnostic analysis is critical
* Behavioral data provides stronger insights than static segmentation
* Clean data modeling significantly improves analytical accuracy
* End-to-end workflows (Python → SQL → BI) reflect real-world practices

---

##  Project Structure

/project
│
├── data/
├── notebooks/ (Python EDA)
├── sql/ (queries)
├── powerbi/ (dashboard)
└── README.md

---

##  Conclusion

This project demonstrates how churn analysis often requires moving beyond obvious patterns and into **deeper behavioral exploration**, reflecting the complexity typically seen in real-world SaaS environments.

---
