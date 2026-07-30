import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.dialects.mysql import LONGTEXT 

# 1. Read CSV file with UTF-8 Encoding
df = pd.read_csv(
    r"C:\Data Science\Projects\Amazon Sales Analysis\Amazon_Cleaned_data.csv",
    encoding="utf-8-sig",
)

# 2. Connect to MySQL database
engine = create_engine(
    "mysql+pymysql://root:%23Gayathri%4016@localhost:3306/Amazon_Sales?charset=utf8mb4"
)

# 3. Specify columns that contain large text
dtype_dict = {
    "about_product": LONGTEXT(),
    "review_title": LONGTEXT(),
    "review_content": LONGTEXT(),
}

# 4. Upload DataFrame to MySQL
df.to_sql(
    "amazon",
    con=engine,
    if_exists="replace",
    index=False,
    dtype=dtype_dict,
)

print("Data uploaded successfully!")