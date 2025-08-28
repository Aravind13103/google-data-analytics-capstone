# 📊 Google Ads Data Analysis Project

## ✅ Project Overview
This project analyzes **Google Ads campaign performance** using:
- **SQL** for data cleaning & integrity checks
- **Google Sheets** for calculated metrics & pivot tables
- **Looker Studio** for dashboard visualization

The goal is to derive **actionable insights** for optimizing ad campaigns.

---

## 🗂 Dataset Information
- **File Name:** `google_ads_Data.csv`
- **Rows:** 2,600
- **Columns:**
  - `ad_id` – Unique Ad Identifier
  - `campaign_name` – Campaign Title
  - `clicks`, `impressions`, `cost_num`, `leads`, `conversions`
  - `conversion_rate`, `sale_amount`
  - `ad_date`, `location_clean`, `device`, `keyword`

---

## 🔍 Project Workflow
### **1️⃣ Data Cleaning & SQL Integrity Checks**
✔ Removed duplicates & NULL values  
✔ Standardized campaign names  
✔ Validated data types  
✔ Ensured referential integrity  

---

### **2️⃣ Feature Engineering (Google Sheets)**
Added calculated columns:
- `Month` → `=TEXT(ad_date,"MMM-YYYY")`
- `CTR (Click-Through Rate)` → `=(clicks/impressions)*100`
- `CPC (Cost Per Click)` → `=IF(clicks=0,0,cost_num/clicks)`
- `CPA (Cost Per Acquisition)` → `=IF(conversions=0,0,cost_num/conversions)`
- `Revenue Per Conversion` → `=IF(conversions=0,0,sale_amount/conversions)`
- `ROI` → `=IF(cost_num=0,0,sale_amount/cost_num)`

---

### **3️⃣ Aggregations via Pivot Tables**
Created Pivot Tables for:
- **Campaign-level Performance**
- **Device Performance**
- **Location-wise Analysis**
- **Monthly Trends**

**Pivot Metrics:**
- SUM: `clicks`, `impressions`, `cost_num`, `conversions`, `sale_amount`
- AVERAGE: `CTR`, `CPC`, `CPA`, `ROI`

---

### **4️⃣ Dashboard Creation**
**Tool:** [Looker Studio](https://lookerstudio.google.com/)  
**Visualizations:**
- 📌 **Scorecards:** CTR, CPC, CPA, ROI
- 📈 **Time Series:** Spend & Conversions over Time
- 🥧 **Pie Chart:** Device Share

---

### **5️⃣ Insights & Recommendations**
✔ **Campaign Data Analytics Course**: High CTR but low conversions → Optimize landing pages  
✔ **Mobile Devices**: Lower CPC & higher conversions → Increase mobile budget  
✔ **Low ROI Locations**: Reduce spend or test new ads  

---

## ✅ Deliverables
- 📂 **Clean Dataset** with calculated metrics  
- 📊 **Pivot Tables** (Campaign, Device, Location, Month)  
- 🌐 **Looker Studio Dashboard** (interactive)  
- 📝 **Report** summarizing KPIs, insights, and recommendations  

---

### 🔗 Project Resources
- **Google Sheet (Cleaned Data)**: [![View Sheet](https://img.shields.io/badge/Google%20Sheet-View-green?style=for-the-badge&logo=google-sheets)](https://docs.google.com/spreadsheets/d/1oHjkaVxN5c1uJXwd8wxFAVnY8evV6NBPRQtY2V7FdDk/edit?usp=sharing)
- **Looker Studio Dashboard**: [![Dashboard](https://img.shields.io/badge/Looker%20Studio-View-blue?style=for-the-badge&logo=google)](https://lookerstudio.google.com/s/jt4QfUZFD3U)

---

## 📌 Key KPIs & Formulas
| KPI        | Formula                                |
|-----------|---------------------------------------|
| **CTR (%)**   | `(Clicks / Impressions) * 100`       |
| **CPC**       | `Cost / Clicks`                      |
| **CPA**       | `Cost / Conversions`                 |
| **ROI**       | `Revenue / Cost`                     |

---

## ✅ Tech Stack
- **SQL** → Data Cleaning & Integrity Checks  
- **Google Sheets** → Calculated Metrics & Pivot Analysis  
- **Looker Studio** → Interactive Dashboard  

---

✨ **This project demonstrates end-to-end data analytics skills: Data Cleaning → KPI Calculation → Visualization → Insights.**
