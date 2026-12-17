# Sales Analysis and Forecasting

## Project Goal
Analyze retail sales data with SQL and forecast future monthly sales using machine learning.

## Dataset
Superstore Sales dataset from Kaggle: https://www.kaggle.com/datasets/rohitsahoo/sales-forecasting

## Tools Used
- Python (pandas, matplotlib, seaborn, scikit-learn)
- SQL with DuckDB
- Prophet for time-series forecasting
- Git and GitHub

## Project Structure
- `data/`: raw and cleaned CSV files
- `sql/`: SQL queries
- `notebooks/`: cleaning, SQL analysis, EDA, forecasting
- `images/`: saved charts

## Steps
1. **Cleaning:** fixed column names, converted dates, removed duplicates
2. **SQL analysis:** monthly revenue, top products, profit by region and category, month-over-month growth
3. **Visualization:** charts of sales trends and profit
4. **Forecasting:** trained a Prophet model and tested it on the last 6 months

## Key Findings
- [Which months have the highest sales?]
- [Which category earns the most profit?]
- [Which region is weakest?]
- Forecast error: MAPE of [X]%

## Results

### Monthly Revenue
![Monthly Revenue](images/monthly_revenue.png)

Sales rise over time and peak in the last months of each year. January and February are consistently the weakest months, and the highest month is November 2017.

### Revenue and Profit by Category
![Category](images/category.png)

Technology earns the most revenue and profit. Furniture has high revenue but very low profit, so it is the weakest category for margin.

### Profit by Region
![Region Profit](images/region_profit.png)

West and East make most of the profit. South and Central are much lower.

### Top 10 Products
![Top Products](images/top_products.png)

The Canon imageCLASS 2200 Advanced Copier is the top product, with more than double the revenue of the second one.

## Forecasting

### Forecast vs Actual (last 6 months)
![Forecast vs Actual](images/forecast_vs_actual.png)

Prophet followed the general pattern, but it under-predicted the November 2017 peak. MAPE: [your number]%.

### 12-Month Forecast
![12-Month Forecast](images/forecast_12_months.png)

The model expects continued growth, with another peak at the end of the year.

### Trend and Seasonality
![Components](images/forecast_components.png)

The trend line shows steady growth since 2014.

## How to Run
1. Clone the repo
2. Create a virtual environment and install libraries:
   pip install pandas numpy matplotlib seaborn scikit-learn statsmodels prophet duckdb jupyter ipykernel
3. Run the notebooks in order (01 to 04)