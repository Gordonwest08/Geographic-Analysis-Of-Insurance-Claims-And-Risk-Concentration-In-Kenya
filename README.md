# 🌍 Geographic Analysis of Insurance Claims and Risk Concentration in Kenya

## 📜 Overview
This project analyzes the **geographic distribution of insurance claims across Kenya** to uncover patterns in claim frequency, claim amounts, and regional risk hotspots.  
By combining **SQL-based analysis** with **interactive Power BI dashboards**, the study helps insurance companies make **data-driven decisions** in underwriting, pricing, and claims management.

---

## 🎯 Objectives

### Primary Objective
To analyze and visualize the geographic distribution of insurance claims in Kenya.

### Specific Objectives
1. Identify towns/regions with the highest number and amount of claims.  
2. Analyze seasonal claim trends (e.g., rainy vs. dry season).  
3. Compare claim reasons across different regions.  
4. Evaluate average claim severity by region and policy type.  
5. Develop interactive dashboards for geographic and temporal analysis.

---

## 📊 Dataset Description

The dataset contains simulated records of **policyholders**, **policies**, and **claims** from various Kenyan towns and regions.

| Table | Description | Rows | Key Columns |
|--------|--------------|-------|--------------|
| `policyholders` | Customer demographics | 1000+ | `policyholder_id`, `name`, `region`, `date_of_birth` |
| `policies` | Policy details | 1200+ | `policy_id`, `policyholder_id`, `start_date`, `end_date`, `premium_amount` |
| `claims` | Claim details | 2000+ | `claim_id`, `policy_id`, `claim_date`, `claim_amount`, `claim_status`, `claim_type` |

📅 **Date Range:** 2018 – 2025

---

## 🛠 Tools & Technologies

- 🐬 **MySQL 8** — Data storage and SQL analysis  
- 📊 **Power BI** — Dashboard creation and visualization  
- 📄 **Google Sheets** — Data exploration and documentation

---

## 📈 Methodology

1. **Data Preparation**  
   - Loaded datasets into MySQL  
   - Cleaned NULL values, corrected invalid dates, standardized region names  

2. **Exploratory Data Analysis (SQL)**  
   - Aggregated claims by region, month, and policy type  
   - Calculated claim severity and seasonal patterns  

3. **Geographic & Temporal Analysis**  
   - Summarized claims at the regional level  
   - Identified seasonal peaks and claim trends  

4. **Dashboard Development (Power BI)**  
   - Designed visuals including:  
     - 🗺️ Claims Heatmap by Region  
     - 📅 Monthly Claim Trends  
     - ⚙️ Claim Reasons Breakdown  
     - 💼 Policy Type vs. Claim Amount Comparison  

---

## 📌 Key Insights

- **Kisumu** led with **$148.4M** in claims (120 incidents), followed by **Mombasa** with **$147.2M** (121 claims) — showing **high regional concentration of risk**.  
- **Seasonal analysis** revealed variability — **April** (rainy month) saw **97 claims** averaging **$989,785**, while **July** peaked at **106 claims** averaging **$1.33M**, suggesting **weather-linked claim fluctuations**.  
- **Accidents** dominated across regions — **Eldoret (58)** and **Thika (62)**; **theft** was notable in **Nyeri (22)** and **Thika (21)**, highlighting location-specific risk factors.  
- **Life policies in Nairobi** showed the **highest severity** (avg. **$1.64M**), followed by **Malindi Life** (**$1.48M**), indicating urban and select rural areas carry **elevated claim costs**.  
- Dashboards confirmed **urban dominance** — **Mombasa** surpassed **Nairobi** in total claims (**$147.2M vs. $55.6M**), guiding strategic allocation of underwriting resources.

---

## 📷 Visuals

### Claims Heatmap by Region
*(Power BI visualization)*  
![Claims Heatmap](link_to_heatmap_image)

### Monthly Claim Trends
![Monthly Claim Trends](link_to_trends_image)

### Claim Reasons Breakdown
![Claim Reasons](link_to_claim_reasons_image)

### Policy Type vs. Claim Amount Comparison
![Policy Comparison](link_to_policy_comparison_image)

### High-Density Areas Focus
![High Density Map](link_to_high_density_image)

> 🔗 *If images fail to load, view full dashboards in Power BI links provided in the repository.*

---

## 💡 Recommendations

| Objective | Recommendation | Expected Impact |
|------------|----------------|-----------------|
| 1️⃣ | Focus **loss prevention** efforts in Kisumu and Mombasa through community partnerships | ↓ Claims by ~15% |
| 2️⃣ | Increase staffing/reserves for **peak months (July, April)**; apply predictive modeling | ↓ Processing delays by ~20% |
| 3️⃣ | Implement **anti-theft initiatives** in Nyeri and Thika (local security partnerships) | ↓ Theft claims by 10–20% |
| 4️⃣ | **Enhance underwriting** for high-severity Life policies in Nairobi (extra evaluations) | ↓ Average payout by ~10% |
| 5️⃣ | Strengthen **urban claim centers** in Mombasa and Nairobi; adjust premiums +5–10% | ↑ Profitability & efficiency |

---

## 🧭 Future Work
- Integrate **weather and geospatial APIs** for real-time risk monitoring  
- Extend analysis to **motor and health insurance lines**  
- Apply **machine learning** to predict future claim hotspots  
- Build a **web-based dashboard** for dynamic exploration

---

## 👨‍💻 Author
**Name:** *Gordon West*  
**Field:** Actuarial Science & Data Science  
---

## 📜 License
This project is licensed under the **MIT License** — feel free to use, modify, and distribute with attribution.

---

> 🧠 *“Where actuarial insight meets data-driven intelligence — for a smarter, risk-aware future.”*
