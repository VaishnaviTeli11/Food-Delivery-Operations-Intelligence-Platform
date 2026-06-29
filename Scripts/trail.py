# import pandas as pd

# files = [
#     ("customers.csv", "customer_id"),
#     ("restaurants.csv", "restaurant_id"),
#     ("menu_items.csv", "item_id"),
#     ("riders.csv", "rider_id"),
#     ("orders.csv", "order_id"),
#     ("order_items.csv", "order_item_id"),
#     ("payments.csv", "payment_id"),
#     ("deliveries.csv", "delivery_id"),
#     ("ratings.csv", "rating_id"),
#     ("support_tickets.csv", "ticket_id"),
# ]

# for file, pk in files:
#     df = pd.read_csv("Data/" + file)
#     print(file, "Duplicates:", df[pk].duplicated().sum())




import pandas as pd
import os

for file in os.listdir("Data"):
    if file.endswith(".csv"):
        df = pd.read_csv("Data/" + file)
        print("\n", file)
        print(df.isnull().sum())