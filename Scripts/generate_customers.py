from faker import Faker
import pandas as pd
import random
from pathlib import Path

fake = Faker("en_IN")
random.seed(42)

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "Data"
DATA_DIR.mkdir(exist_ok=True)

cities = [
    "Mumbai", "Thane", "Navi Mumbai", "Kalyan", "Dombivli",
    "Mira Road", "Borivali", "Andheri", "Powai", "Panvel"
]

customers = []

for customer_id in range(1, 50001):
    customers.append([
        customer_id,
        fake.name(),
        fake.phone_number(),
        fake.email(),
        random.choice(cities),
        fake.date_between(start_date="-5y", end_date="today")
    ])

df = pd.DataFrame(
    customers,
    columns=[
        "customer_id",
        "customer_name",
        "phone",
        "email",
        "city",
        "signup_date"
    ]
)

df.to_csv(DATA_DIR / "customers.csv", index=False)

print("customers.csv created")
print(df.shape)