import pandas as pd
import random

random.seed(42)

orders = pd.read_csv("Data/orders.csv")

ticket_types = [
    "Late Delivery",
    "Wrong Item",
    "Refund",
    "Payment Issue",
    "Poor Packaging",
    "Food Quality",
    "Missing Item"
]

ticket_status = [
    "Open",
    "Closed",
    "Resolved"
]

rows = []

ticket_id = 1

for _, order in orders.iterrows():

    probability = 0.05

    if order["order_status"] == "Cancelled":
        probability = 0.30

    elif order["order_status"] == "Returned":
        probability = 0.50

    if random.random() < probability:

        rows.append([
            ticket_id,
            order["order_id"],
            random.choice(ticket_types),
            random.choice(ticket_status)
        ])

        ticket_id += 1

tickets = pd.DataFrame(
    rows,
    columns=[
        "ticket_id",
        "order_id",
        "issue_type",
        "ticket_status"
    ]
)

tickets.to_csv(
    "Data/support_tickets.csv",
    index=False
)

print(tickets.head())
print(tickets.shape)
print("support_tickets.csv generated successfully")