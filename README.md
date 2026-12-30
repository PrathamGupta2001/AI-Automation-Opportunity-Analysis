# 📊 AI Automation Opportunity Analysis

🚀 Python, SQL and Power BI project analysing 1,188 business tasks across eight departments to find which tasks can be fully automated, which need a human to review the AI's work, and how much money and time automation can save.

![Dashboard](Dashboard.png)

---

## 🎯 Problem

Companies want to automate work with AI, but automating the wrong tasks wastes money and creates risk. Some work is repetitive and safe to hand over completely, some work needs a person to check what the AI produced, and some work should stay with people because it needs judgement and trust. This project classifies every task into one of these three groups and calculates the saving, so automation is applied where it actually pays off.

---

## 📌 Key Metrics

- 💬 Total tasks analysed: 1,188
- ✅ Fully automatable tasks: 35%
- 🟠 AI + Human tasks: 40%
- ❌ Human only tasks: 25%
- 💸 Total money saved: 10.87M
- ⏱️ Total hours saved: 14.74K

---

## 📁 Dataset

- 📄 1,188 business tasks from eight departments
- 🏷️ Fields include Department, Task Category, Decision, Money Saved and Hours Saved
- 🧩 Three decision types: Fully Automatable, AI + Human and Human Only
- 📂 Source files: `work_tasks_dataset.csv` and `cleaned_work_tasks.csv`

---

## 🛠️ Tools Used

- 🐍 Python (Pandas) for data cleaning and preparing the analysis-ready dataset
- 🗄️ SQL for validation checks and analysis queries
- 📊 Power BI for the dashboard, KPI cards and DAX measures
- 📝 DAX for Total Tasks, Automation %, Money Saved and Hours Saved measures

---

## 🔍 What I Did

- 🧹 Cleaned the raw task data in Python and fixed data types and missing values
- ✔️ Validated the cleaned data and wrote analysis queries in SQL
- 📐 Calculated the share of fully automatable, AI + Human and human only tasks
- 🆚 Compared money saved across all eight departments
- 🗂️ Compared money saved across all task categories
- 💰 Measured total money and hours saved from automation
- 🖥️ Built an interactive Power BI dashboard with department and decision slicers

---

## 📌 Key Findings

- 📈 Only 35% of tasks can be fully automated. The largest group is AI + Human at 40%, so the biggest opportunity is AI working with a human reviewer, not full automation
- 🚨 Finance saves 5.0M of the 10.87M total, which is almost half of all the saving. Customer Support is second at 2.2M
- 💸 Data Entry is the biggest task category at 4.31M saved, followed by Reporting at 2.86M. Together they are most of the total saving
- ✅ Repetitive, rule-based work such as data entry and reporting is where automation pays off most
- ⚠️ Approval and Complaint Handling show zero saving. These tasks need judgement and trust, so automation should not be applied there

---

## 💡 Recommendations

- 👤 Start automation in Finance, since it holds almost half of the total saving
- 🛡️ Automate Data Entry and Reporting first, as they give the highest saving with the lowest risk
- 🔍 Keep a human reviewer on the 40% of tasks marked AI + Human instead of removing people completely
- 🤖 Keep Approval and Complaint Handling fully manual, since the saving there is zero and the risk is high
- 📊 Track actual saving after automation and compare it with the 10.87M estimate

---

## 📁 Files in This Repository

- 📄 `work_tasks_dataset.csv` - raw dataset
- 🐍 `Data_Cleaning_and_Analysis.ipynb` - Python notebook used for data cleaning
- ✨ `cleaned_work_tasks.csv` - cleaned, analysis-ready data
- 🗄️ `SQL_Analysis_Queries.sql` - SQL queries used for analysis
- 📊 `AI_Automation_Opportunity_Analysis.pbix` - Power BI dashboard file
- 🖼️ `Dashboard.png` - dashboard screenshot

---

## 🌟 Skills Demonstrated

Python • Pandas • SQL • Power BI • DAX measures • Data cleaning • KPI reporting • Automation analysis • Cost saving analysis • Business recommendations

---

## ⚠️ Limitation

The saving figures are estimates based on the task data provided, not measured results after automation was actually implemented. Real saving will depend on implementation cost, error rates and how much human review is still needed. With post-automation data, estimated saving could be compared against actual saving.

---

⭐ If you found this project useful, feel free to explore the notebook, queries and dashboard file.
