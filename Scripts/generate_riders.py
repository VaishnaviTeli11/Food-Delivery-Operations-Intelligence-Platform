from faker import Faker
import pandas as pd
import random
from pathlib import Path

fake = Faker("en_IN")
random.seed(42)

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "Data"

vehicle_types = [
    "Bike",
    "Scooter",
    "Cycle"
]

riders = []

for rider_id in range(1, 5001):
    riders.append([
        rider_id,
        fake.name(),
        random.choice(vehicle_types),
        round(random.uniform(4.0, 5.0), 1),
        random.randint(100, 5000)
    ])

df = pd.DataFrame(
    riders,
    columns=[
        "rider_id",
        "rider_name",
        "vehicle_type",
        "rating",
        "completed_deliveries"
    ]
)

df.to_csv(DATA_DIR / "riders.csv", index=False)

print("riders.csv created")
print(df.shape)