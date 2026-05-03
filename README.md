# 📊 PhonePe Transaction Insights

## 🚀 Overview
This project analyzes large-scale PhonePe transaction data to uncover insights into digital payment trends, user behavior, and insurance adoption across India. The project involves building an end-to-end data pipeline including data extraction, transformation, storage, analysis, and visualization.

---

## 🧠 Problem Statement
Understanding transaction patterns, user engagement, and regional performance is critical for improving digital payment adoption and business growth. This project aims to analyze PhonePe data to identify trends, high-performing regions, and expansion opportunities.

---

## 🎯 Business Objectives
- Identify top-performing states based on transaction value and volume  
- Analyze year-wise transaction growth trends  
- Understand user engagement and device preferences  
- Evaluate insurance adoption across regions  
- Detect underperforming regions for business expansion  

---

## 🛠 Tech Stack
- **Python** (Pandas, NumPy)  
- **MySQL** (Data Storage & Querying)  
- **Streamlit** (Dashboard)  
- **Plotly** (Visualization)  
- **Git & GitHub** (Version Control)  

---

## 🔄 Project Workflow

1. **Data Extraction**
   - Extracted JSON data from PhonePe Pulse GitHub repository  
   - Converted into structured CSV format  

2. **Data Transformation**
   - Cleaned and processed datasets using Pandas  

3. **Data Storage**
   - Loaded data into MySQL database  

4. **Data Analysis**
   - Performed SQL queries to derive business insights  

5. **Visualization**
   - Built interactive dashboard using Streamlit  

---

## 📂 Project Structure
PhonePe_Transaction_Insights/
│
├── data/
│   ├── raw/
│   └── processed/
│       ├── aggregated_transaction.csv
│       ├── user_data.csv
│       └── insurance_data.csv
│
├── data_extraction/
├── sql_scripts/
├── dashboard/
├── notebooks/
├── docs/
├── README.md
└── requirements.txt