PRDA-01 Profit Analysis

This project analyzes how R&D, Administration, and Marketing spending influence the profit of 50 startups across New York, California, and Florida. It includes SQL-based data exploration, ROI analysis, regression modeling for profit prediction, and Power BI dashboards for insight generation.

📂 Project Overview

The objective is to understand how different spending categories impact a startup’s profitability and to generate predictions for new input features using regression analysis.
The project covers end-to-end workflow: data extraction → analysis → modeling → visualization → insights.

📊 Key Features

SQL scripts for data extraction, KPI computation, and ROI analysis.

Regression model to estimate profit based on spending patterns.

Power BI dashboard with ROI, spend distribution, and correlation insights.

State-wise performance comparison for 50 startups.

Actionable recommendations for budget optimization.

🛠 Tech Stack

SQL – Data extraction, cleaning, and KPI computations

Python – Regression modeling (Linear Regression)

Power BI / Tableau – Interactive dashboards

CSV Dataset – 50 startup records

📈 Dashboard Preview

Screenshot 1 – Startup Performance & Spend Summary
(Insert image here)
![Startup Performance & Spend Summary]<img width="1314" height="735" alt="image" src="https://github.com/user-attachments/assets/cc78cc2a-9575-4fdf-b29f-63a6974935a0" />



Screenshot 2 – Regression Analysis: Impact of Spend on Profit
(Insert image here)
![Regression Analysis: Impact of Spend on Profit]<img width="1338" height="741" alt="image" src="https://github.com/user-attachments/assets/e5077ccd-09de-45be-a40c-276069cb1654" />

📘 Regression Model

Target Variable: Profit

Features: R&D Spend, Administration, Marketing Spend

Best predictor: R&D Spend (strongest correlation)

Model used: Multiple Linear Regression

Output: Predicts profit for new spending inputs

📑 SQL Highlights

Total and average spend analysis

State-wise profit and ROI computation

Individual startup ROI

Best performing state identification

Spend category breakdown (R&D, Admin, Marketing)

📥 How to Use

Import the dataset into a SQL environment.

Run the SQL queries in /sql/Profit_analysis.sql.

Use the dataset in Python for regression modeling.

Open the Power BI file to explore dashboards.

📦 Results & Insights

R&D spending shows the strongest positive impact on profit.

Administration spending has minimal impact.

Marketing spend shows moderate correlation with profit.

New York emerges as the top-performing state by profit.

ROI patterns show significant variation across states.

📬 Contact

For any queries, feel free to raise an issue in the repository or reach out.
