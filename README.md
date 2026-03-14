# 🦠 COVID-19 Data Analyzer

A complete Python + SQL data analysis project that explores COVID-19 trends across countries using **Pandas**, **Matplotlib**, and **SQLite**. Built as a portfolio project for BTech Computer Science students.

---

## 📸 Sample Output

| Confirmed Cases Trend | Death Rate by Country |
|---|---|
| ![Trend](outputs/01_confirmed_trend.png) | ![Death Rate](outputs/02_death_rate_bar.png) |

| Recovery vs Deaths | Global Share |
|---|---|
| ![Recovery](outputs/03_recovered_vs_deaths.png) | ![Pie](outputs/05_global_share_pie.png) |

---

## 📁 Project Structure

```
covid-data-analyzer/
│
├── data/
│   ├── covid_data.csv        # Dataset (5 countries, 2020–2022)
│   └── covid.db              # SQLite database (auto-generated)
│
├── outputs/                  # All charts saved here (auto-generated)
│   ├── 01_confirmed_trend.png
│   ├── 02_death_rate_bar.png
│   ├── 03_recovered_vs_deaths.png
│   ├── 04_india_active_area.png
│   ├── 05_global_share_pie.png
│   ├── 06_usa_monthly_new_cases.png
│   └── summary_report.txt
│
├── analyzer.py               # Main script — full pipeline
├── db_setup.py               # Standalone DB initializer
├── covid_queries.sql         # SQL query reference sheet
├── requirements.txt          # Python dependencies
└── README.md
```

---

## 🚀 Getting Started

### 1. Clone the Repository
```bash
git clone https://github.com/yourusername/covid-data-analyzer.git
cd covid-data-analyzer
```

### 2. Install Dependencies
```bash
pip install -r requirements.txt
```

### 3. (Optional) Set Up Database Separately
```bash
python db_setup.py
```

### 4. Run the Full Analysis
```bash
python analyzer.py
```

All charts will be saved to the `/outputs` folder and a summary report will be printed to the terminal.

---

## 📊 Features

### Data Pipeline
- Loads and cleans CSV data using **Pandas**
- Handles missing values, type conversion, and date parsing
- Stores cleaned data in **SQLite** with indexed columns

### SQL Analytics
- Top 5 countries by confirmed cases
- Death rate and recovery rate per country
- Monthly new case trends
- Peak active cases with dates
- Global aggregated statistics

### Visualizations (6 Charts)
| # | Chart | Description |
|---|---|---|
| 1 | Confirmed Trend | Line chart — cumulative cases over time |
| 2 | Death Rate Bar | Horizontal bar — % death rate by country |
| 3 | Recovery vs Deaths | Grouped bar — recovered vs deaths comparison |
| 4 | India Active Area | Area chart — India's active case wave |
| 5 | Global Share Pie | Pie chart — each country's % of global cases |
| 6 | USA Monthly Cases | Bar chart — new monthly cases in USA |

### Summary Report
Auto-generates a `summary_report.txt` with:
- Country-wise confirmed, death, and recovery stats
- Highest death rate country
- Best recovery rate country

---

## 🧰 Tech Stack

| Tool | Purpose |
|---|---|
| Python 3.8+ | Core language |
| Pandas | Data loading, cleaning, transformation |
| Matplotlib | Data visualization |
| NumPy | Numerical operations |
| SQLite3 | Lightweight local database |
| SQL | Analytics queries |

---

## 📂 Dataset

The dataset (`data/covid_data.csv`) contains monthly COVID-19 snapshots for **5 countries** (USA, India, Brazil, UK, Germany) from **January 2020 to December 2022**.

**Columns:**
| Column | Description |
|---|---|
| Date | Snapshot date (YYYY-MM-DD) |
| Country | Country name |
| Confirmed | Cumulative confirmed cases |
| Deaths | Cumulative deaths |
| Recovered | Cumulative recoveries |
| Active | Active cases at snapshot |

> For a larger real-world dataset, use the [Johns Hopkins COVID-19 Dataset](https://github.com/CSSEGISandData/COVID-19) on GitHub.

---

## 💡 Extending the Project

Here are ideas to make this project even more impressive:

- [ ] Add a **Flask web dashboard** to view charts in browser
- [ ] Pull **live data from an API** (e.g., disease.sh or COVID API)
- [ ] Add **vaccination data** as a separate table and correlate with death rates
- [ ] Implement **7-day rolling average** for smoother trend lines
- [ ] Add **state/district level** data for India
- [ ] Export charts to a **PDF report** using `reportlab`
- [ ] Add a **CLI menu** to let users choose what to analyze

---

## 📝 How to Mention on Resume

```
COVID-19 Data Analyzer | Python, Pandas, Matplotlib, SQLite, SQL       [GitHub Link]
• Built an end-to-end data pipeline to clean, store, and analyze COVID-19 data 
  for 5 countries across 2020–2022
• Wrote SQL queries to derive death rates, recovery rates, and monthly trends 
  using SQLite with indexed tables
• Generated 6 insightful visualizations (line, bar, area, pie charts) 
  using Matplotlib and exported an auto-generated summary report
```

---

## 🤝 Contributing

Pull requests are welcome! If you have ideas for new analysis or better visualizations, feel free to fork and submit a PR.

---

## 📄 License

MIT License — free to use, modify, and distribute.

---

## 👨‍💻 Author

**Your Name**  
BTech Computer Science | [LinkedIn](https://linkedin.com/in/yourprofile) | [GitHub](https://github.com/yourusername)
