<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  
</head>
<body>

  <h1>Retail ETL + SQL Analysis Project</h1>

  <p>
    This project demonstrates a small ETL pipeline using a Kaggle retail dataset,
    cleaned in Jupyter Notebook through Anaconda, loaded into SQL, and analyzed
    using SQL queries.
  </p>

  <hr />

  <h2>Project Workflow</h2>
  <ol>
    <li>Access dataset using the Kaggle API</li>
    <li>Download and extract dataset in Jupyter Notebook</li>
    <li>Clean and transform the data with pandas</li>
    <li>Load the cleaned data into SQL using SQLAlchemy</li>
    <li>Perform SQL analysis on sales, regions, categories, and profit growth</li>
  </ol>

  <hr />

  <h2>Kaggle API Setup</h2>
  <ul>
    <li>Create a Kaggle API token from your Kaggle account</li>
    <li>Download the <code>kaggle.json</code> file</li>
    <li>Move the file into your home directory inside a <code>.kaggle</code> folder</li>
    <li>Get the dataset link you want to use from Kaggle</li>
  </ul>

  <p><strong>Dataset used:</strong> retail orders dataset from Kaggle</p>

  <hr />

  <h2>Environment</h2>
  <ul>
    <li>Anaconda</li>
    <li>Jupyter Notebook</li>
    <li>Python</li>
    <li>pandas</li>
    <li>SQLAlchemy</li>
    <li>SQL / SQLite or SQL Server</li>
  </ul>

  <hr />

  <h2>ETL Process</h2>

  <h3>1. Extract</h3>
  <ul>
    <li>Create a new notebook file for the ETL process</li>
    <li>Import Kaggle</li>
    <li>Download the dataset from Kaggle to the local system through the notebook</li>
    <li>Extract the zip file into the same location</li>
  </ul>

  <h3>2. Transform</h3>
  <ul>
    <li>Import pandas</li>
    <li>Read the CSV file into a dataframe</li>
    <li>Inspect the data and identify unique values in columns such as ship mode</li>
    <li>Replace values like <code>NA</code> or <code>unknown</code> with null values</li>
    <li>Fix column names</li>
    <li>Convert all column names to lowercase</li>
    <li>Replace spaces in column names with underscores</li>
    <li>Create a discount amount column using discount percent and list price</li>
    <li>Use the discount values to derive the sale price column</li>
    <li>Use those values to create a profit column</li>
    <li>Drop unnecessary columns</li>
    <li>Convert the date column from object type to date type</li>
  </ul>

  <h3>3. Load</h3>
  <ul>
    <li>Use pandas and SQLAlchemy to connect the notebook to SQL</li>
    <li>Install the appropriate ODBC driver if using SQL Server</li>
    <li>Create the table in SQL first</li>
    <li>Load the dataframe into SQL as a table</li>
    <li>Remove the dataframe index when loading, since only the order id is needed</li>
    <li>Append the data from the notebook into the existing SQL table</li>
  </ul>

  <hr />

  <h2>Data Cleaning Summary</h2>
  <ul>
    <li>Standardized column names</li>
    <li>Handled missing and unknown values</li>
    <li>Created calculated business columns</li>
    <li>Converted date fields into proper date format</li>
    <li>Prepared the dataset for SQL analytics</li>
  </ul>

  <hr />

  <h2>SQL Analysis Performed</h2>

  <h3>1. Top 10 Highest Revenue Generating Products</h3>
  <ul>
    <li>Summed total sales for each product</li>
    <li>Ordered sales in descending order</li>
    <li>Selected the top 10 products</li>
  </ul>

  <h3>2. Top 5 Selling Products in Each Region</h3>
  <ul>
    <li>Calculated total sales by region and product</li>
    <li>Used ranking to rank products inside each region</li>
    <li>Used partition by region so rank resets for every region</li>
    <li>Filtered to the top 5 products in each region</li>
  </ul>

  <h3>3. Month-to-Month Growth Comparison: 2022 vs 2023</h3>
  <ul>
    <li>Calculated sales by month and year</li>
    <li>Used a Common Table Expression (CTE) to organize monthly sales</li>
    <li>Used conditional logic so one column represented 2022 sales and another represented 2023 sales</li>
    <li>Aggregated results so each month had a single row</li>
    <li>Compared monthly growth between the two years</li>
  </ul>

  <h3>4. Highest Sales Month for Each Category</h3>
  <ul>
    <li>Formatted the date into year-month format</li>
    <li>Aggregated category sales by month</li>
    <li>Ranked category sales in descending order</li>
    <li>Selected the highest sales month for each category</li>
  </ul>

  <h3>5. Subcategory with Highest Profit Growth from 2022 to 2023</h3>
  <ul>
    <li>Grouped data by subcategory and year</li>
    <li>Compared yearly profit totals</li>
    <li>Calculated growth percentage between 2022 and 2023</li>
    <li>Filtered to find the subcategory with the highest growth</li>
  </ul>

  <hr />

  <h2>Key SQL Concepts Used</h2>
  <ul>
    <li>Aggregation functions such as <code>SUM()</code></li>
    <li>Common Table Expressions (CTEs)</li>
    <li>Window functions such as <code>RANK()</code></li>
    <li><code>PARTITION BY</code></li>
    <li>Date formatting and grouping</li>
    <li>Conditional aggregation using <code>CASE WHEN</code></li>
  </ul>

  <hr />

  <h2>Project Outcome</h2>
  <p>
    This project demonstrates the end-to-end process of extracting data from Kaggle,
    transforming it in Python, loading it into SQL, and performing practical business
    analysis using SQL queries. It highlights core data engineering and analytics skills
    including ETL design, data cleaning, table loading, ranking, CTE usage, and
    sales/profit trend analysis.
  </p>

</body>
</html>
