import pandas as pd
from sqlalchemy import create_engine

engine = create_engine("mssql+pyodbc://@KAMAL_TENNETI/RetailDB"
    "?driver=ODBC+Driver+17+for+SQL+Server&trusted_connection=yes")
s = pd.read_sql("SELECT * FROM Sales", engine)
c = pd.read_sql("SELECT * FROM Cancellations", engine)

def clean(d, drop):
    keep = (d.CustomerID.fillna("").ne("")
            & d.StockCode.str.match(r"\d{5}")
            & ~d.Invoice.isin(drop))
    return d[keep].copy()

s = clean(s, ["581483", "541431"])
c = clean(c, ["C581484", "C541433"])
c["Revenue"] = c.Quantity * c.Price
both = pd.concat([s, c])
end = pd.Timestamp("2011-12-10")

# 1. Customers and spend
orders = s.groupby(["CustomerID", "Invoice"]).InvoiceDate.min().reset_index()
freq = orders.groupby("CustomerID").size()
spend = both.groupby("CustomerID").Revenue.sum().reindex(freq.index)
top = spend.nlargest(int(len(spend) * 0.1))

print(f"Customers: {len(freq)}")
print(f"Repeat customers: {(freq >= 2).mean():.1%}")
print(f"Average spend: {spend.mean():,.0f}")
print(f"Top 10% revenue share: {top.sum() / spend.sum():.1%}")

# 2. New vs returning
orders["Month"] = orders.InvoiceDate.dt.to_period("M")
first = orders.groupby("CustomerID").Month.transform("min")
orders["Type"] = (orders.Month == first).map({True: "New", False: "Returning"})
monthly = orders.groupby(["Month", "Type"]).CustomerID.nunique().unstack(fill_value=0)
print(monthly)

# 3. RFM segments
last = s.groupby("CustomerID").InvoiceDate.max()
r = pd.DataFrame({"Recency": (end - last).dt.days,
                  "Frequency": freq, "Monetary": spend})

def score(x, labels):
    return pd.qcut(x.rank(method="first"), 5, labels=labels).astype(int)

r["RS"] = score(r.Recency, [5, 4, 3, 2, 1])
r["FS"] = score(r.Frequency, [1, 2, 3, 4, 5])

def segment(x):
    if x.RS >= 4 and x.FS >= 4: return "Champions"
    if x.RS >= 3 and x.FS >= 3: return "Loyal"
    if x.RS >= 4: return "New or promising"
    if x.RS <= 2 and x.FS >= 3: return "At risk"
    if x.RS <= 2: return "Lost"
    return "Need attention"

r["Segment"] = r.apply(segment, axis=1)
g = r.groupby("Segment").agg(Customers=("Frequency", "size"),
                             Revenue=("Monetary", "sum"))
g["Share"] = (g.Revenue / g.Revenue.sum()).map("{:.1%}".format)

print("\nRFM SEGMENTS")
print(g.sort_values("Revenue", ascending=False).round(0))

r.to_csv("rfm_segments.csv")
monthly.to_csv("new_vs_returning.csv")