from faker import Faker
import pandas as pd
import random
from pathlib import Path

fake = Faker("en_IN")
random.seed(42)

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "Data"

areas = [
    "Andheri","Bandra","Powai","Borivali","Thane",
    "Dadar","Chembur","Ghatkopar","Vashi","Panvel",
    "Malad","Kandivali","Mulund","Kalyan","Dombivli"
]

restaurant_types = [
    "North Indian",
    "South Indian",
    "Chinese",
    "Italian",
    "Fast Food",
    "Cafe",
    "Desserts",
    "Biryani"
]

restaurants = []

for restaurant_id in range(1, 1001):
    restaurants.append([
        restaurant_id,
        fake.company(),
        random.choice(areas),
        random.choice(restaurant_types),
        round(random.uniform(3.0, 5.0), 1)
    ])

df = pd.DataFrame(
    restaurants,
    columns=[
        "restaurant_id",
        "restaurant_name",
        "area",
        "cuisine",
        "rating"
    ]
)

df.to_csv(DATA_DIR / "restaurants.csv", index=False)

print("restaurants.csv created")
print(df.shape)