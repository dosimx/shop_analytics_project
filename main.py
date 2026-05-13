import pandas as pd
from sqlalchemy import create_engine
import matplotlib.pyplot as plt
pd.set_option('display.float_format', '{:.2f}'.format)
db_url =  'postgresql+psycopg2://postgres:f0zlpkJ64MOGfMj@localhost:5432/shopkz_db'

engine = create_engine(db_url)

query = """
SELECT sale_date, total_amount
FROM Sales
"""

df = pd.read_sql(query, engine)

df['sale_date'] = pd.to_datetime(df['sale_date'])

df.set_index('sale_date', inplace=True)

daily_sales = df['total_amount'].resample('D').sum()
cumulative_sales = daily_sales.cumsum()
rolling_mean = daily_sales.rolling(7).mean()

print('Daily sales\n ')
print(daily_sales.tail(5))
print('Cumulative sales\n')
print(cumulative_sales)
print('Rolling mean \n')
print(rolling_mean.tail(7))
print("\n")

fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(14, 10))

# Верхний график
ax1.bar(
    daily_sales.index,
    daily_sales.values,
    label='Daily Revenue'
)

ax1.plot(
    rolling_mean.index,
    rolling_mean.values,
    label='7-day Rolling Mean'
)

ax1.set_title('Daily Revenue')
ax1.set_xlabel('Date')
ax1.set_ylabel('Revenue')
ax1.legend()

# Нижний график
ax2.plot(
    cumulative_sales.index,
    cumulative_sales.values,
    label='Cumulative Revenue'
)

ax2.fill_between(
    cumulative_sales.index,
    cumulative_sales.values,
    alpha=0.3
)

ax2.set_title('Cumulative Revenue')
ax2.set_xlabel('Date')
ax2.set_ylabel('Revenue')
ax2.legend()

# Красивое расположение
plt.tight_layout()

# Показ графиков
plt.show()