# international-student-mental-health-sql
Exploratory SQL (PostgreSQL) and Python analysis examining how length of stay impacts depression, acculturative stress, and social connectedness among international students in Japan.

# Analyzing International Students' Mental Health (PostgreSQL & Python)

![Mental Health Trends by Length of Stay](mental_health_trends.png)

## Project Overview
Does going to university in a different country affect mental health? In 2018, a Japanese international university surveyed its student body (N = 286) to evaluate whether international students face higher mental health risks and whether **social connectedness** and **acculturative stress** predict **depression**.

This project uses **PostgreSQL** to aggregate diagnostic survey scores by length of stay and **Python (`pandas`, `matplotlib`)** to visualize trends across statistically reliable student cohorts.

---

## Key Findings
* **Psychological Strain Compounds Over Time:** Across statistically reliable cohorts (Years 1–4, representing **96.5%** of the 201 international students surveyed), longer stays do not lead to smoother adaptation.
* **Acculturative Stress Rises Consistently (+20.5%):** Average ASISS scores climb every year from **72.80** in Year 1 to **87.71** in Year 4, driven by upper-year academic pressure, thesis demands, and post-graduation career transitions.
* **Social Connectedness Erodes (-11.0%):** Average SCS scores remain stable around ~37–38 through Year 3 before dropping sharply to **33.93** in Year 4 as peer networks graduate.
* **Depression Peaks in Year 3 (+21.5%):** Mean PHQ-9 scores increase from **7.48** in Year 1 to **9.09** in Year 3—approaching the clinical threshold for moderate depression (10.0)—and remain elevated at **8.57** in Year 4.

---

## Summary Data (Reliable Cohorts: Years 1–4)

| Length of Stay | Sample Size (n) | Avg. Depression (PHQ-9) | Avg. Social Connectedness (SCS) | Avg. Acculturative Stress (ASISS) |
| :--- | :---: | :---: | :---: | :---: |
| **Year 1** | 95 | 7.48 | 38.11 | 72.80 |
| **Year 2** | 39 | 8.28 | 37.08 | 77.67 |
| **Year 3** | 46 | 9.09 | 37.13 | 78.00 |
| **Year 4** | 14 | 8.57 | 33.93 | 87.71 |

*(Note: Cohorts from Years 5–10 contain only 1 to 3 students each [n = 7 total] and are excluded from trend visualizations to prevent small-sample outlier distortion.)*

---

## SQL Query (`analysis.sql`)

```sql
SELECT stay, 
       COUNT(*) AS count_int,
       ROUND(AVG(todep), 2) AS average_phq, 
       ROUND(AVG(tosc), 2) AS average_scs,
       ROUND(AVG(toas), 2) AS average_as
FROM students 
WHERE inter_dom = 'Inter'
GROUP BY stay
ORDER BY stay DESC;
