import pandas as pd
import random

random.seed(42)

orders = pd.read_csv("Data/orders.csv")
riders = pd.read_csv("Data/riders.csv")

rows = []

delivery_id = 1

completed_status = [
    "Delivered",
    "Cancelled",
    "Returned"
]

for _, order in orders.iterrows():

    if order["order_status"] not in completed_status:
        continue

    rider = riders.sample(1).iloc[0]

    delivery_time = random.randint(18, 70)

    if order["order_status"] == "Cancelled":
        delivery_status = "Cancelled"
        delivery_time = None

    elif order["order_status"] == "Returned":
        delivery_status = "Returned"

    else:
        delivery_status = "Delivered"

    rows.append([
        delivery_id,
        order["order_id"],
        rider["rider_id"],
        delivery_status,
        delivery_time
    ])

    delivery_id += 1

deliveries = pd.DataFrame(
    rows,
    columns=[
        "delivery_id",
        "order_id",
        "driver_id",
        "delivery_status",
        "delivery_time_minutes"
    ]
)

deliveries.to_csv("Data/deliveries.csv", index=False)

print(deliveries.head())
print(deliveries.shape)
print("deliveries.csv generated successfully")