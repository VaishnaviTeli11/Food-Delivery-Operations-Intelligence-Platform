import pandas as pd
import random

random.seed(42)

orders = pd.read_csv("Data/orders.csv")

payment_methods = [
    "UPI",
    "Credit Card",
    "Debit Card",
    "Cash",
    "Wallet",
    "Net Banking"
]

payment_status_weights = {
    "Delivered": ["Successful"],
    "Cancelled": ["Refunded"],
    "Returned": ["Refunded"],
    "Preparing": ["Pending"],
    "Out for Delivery": ["Pending"]
}

rows = []

payment_id = 1

for _, order in orders.iterrows():

    order_status = order["order_status"]

    if order_status in payment_status_weights:
        payment_status = random.choice(payment_status_weights[order_status])
    else:
        payment_status = "Successful"

    rows.append([
        payment_id,
        order["order_id"],
        random.choice(payment_methods),
        round(order["total_amount"], 2),
        payment_status
    ])

    payment_id += 1

payments = pd.DataFrame(
    rows,
    columns=[
        "payment_id",
        "order_id",
        "payment_method",
        "amount",
        "payment_status"
    ]
)

payments.to_csv("Data/payments.csv", index=False)

print(payments.head())
print(payments.shape)
print("payments.csv generated successfully")