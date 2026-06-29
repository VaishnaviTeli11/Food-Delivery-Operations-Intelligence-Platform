import pandas as pd
import random

random.seed(42)

orders = pd.read_csv("Data/orders.csv")

rows = []

rating_id = 1

delivered_orders = orders[
    orders["order_status"] == "Delivered"
]

comments = [
    "Excellent food",
    "Very tasty",
    "Fast delivery",
    "Good packaging",
    "Worth the money",
    "Average experience",
    "Food was cold",
    "Late delivery",
    "Will order again",
    "Highly recommended"
]

for _, order in delivered_orders.iterrows():

    if random.random() < 0.75:

        rating = random.choices(
            [1,2,3,4,5],
            weights=[3,5,12,30,50]
        )[0]

        rows.append([
            rating_id,
            order["order_id"],
            rating,
            random.choice(comments)
        ])

        rating_id += 1

ratings = pd.DataFrame(
    rows,
    columns=[
        "rating_id",
        "order_id",
        "rating",
        "review"
    ]
)

ratings.to_csv("Data/ratings.csv", index=False)

print(ratings.head())
print(ratings.shape)
print("ratings.csv generated successfully")