import pandas as pd
import random

random.seed(42)

# -----------------------------
# Load Data
# -----------------------------

orders = pd.read_csv("Data/orders.csv")
menu = pd.read_csv("Data/menu_items.csv")

rows = []
order_item_id = 1

# -----------------------------
# Generate Order Items
# -----------------------------

for _, order in orders.iterrows():

    restaurant_menu = menu[
        menu["restaurant_id"] == order["restaurant_id"]
    ]

    # Skip if restaurant has no menu
    if restaurant_menu.empty:
        continue

    # Each order has 1–5 unique menu items
    num_items = random.randint(1, 5)

    selected_items = restaurant_menu.sample(
        n=min(num_items, len(restaurant_menu)),
        replace=False
    )

    for _, item in selected_items.iterrows():

        quantity = random.randint(1, 3)

        unit_price = item["price"]

        total_price = quantity * unit_price

        rows.append([
            order_item_id,
            order["order_id"],
            item["item_id"],      # <-- changed from menu_id
            quantity,
            unit_price,
            total_price
        ])

        order_item_id += 1

# -----------------------------
# Create DataFrame
# -----------------------------

order_items = pd.DataFrame(
    rows,
    columns=[
        "order_item_id",
        "order_id",
        "item_id",
        "quantity",
        "unit_price",
        "total_price"
    ]
)

# -----------------------------
# Save CSV
# -----------------------------

order_items.to_csv(
    "Data/order_items.csv",
    index=False
)

print(order_items.head())
print()
print("Shape:", order_items.shape)
print("order_items.csv generated successfully")