import pandas as pd
import random
from datetime import datetime, timedelta

random.seed(42)

# -----------------------------
# Load Master Data
# -----------------------------

customers = pd.read_csv("Data/customers.csv")
restaurants = pd.read_csv("Data/restaurants.csv")
riders = pd.read_csv("Data/riders.csv")

customer_ids = customers["customer_id"].tolist()
restaurant_ids = restaurants["restaurant_id"].tolist()
rider_ids = riders["rider_id"].tolist()

NUM_ORDERS = 100000

# -----------------------------
# Status Distribution
# -----------------------------

order_statuses = [
    "Delivered",
    "Cancelled",
    "Preparing",
    "Out for Delivery"
]

status_weights = [
    0.90,
    0.04,
    0.03,
    0.03
]

# -----------------------------
# Payment Distribution
# -----------------------------

payment_methods = [
    "UPI",
    "Card",
    "Cash",
    "Wallet"
]

payment_weights = [
    0.50,
    0.25,
    0.20,
    0.05
]

# -----------------------------
# Order Time Generator
# -----------------------------

def generate_datetime():

    start = datetime(2025,1,1)

    day = random.randint(0,364)

    date = start + timedelta(days=day)

    peak = random.random()

    # Lunch Peak
    if peak < 0.35:
        hour = random.randint(12,14)

    # Dinner Peak
    elif peak < 0.75:
        hour = random.randint(19,22)

    # Breakfast
    elif peak < 0.85:
        hour = random.randint(8,10)

    # Remaining Hours
    else:
        hour = random.randint(0,23)

    minute = random.randint(0,59)

    second = random.randint(0,59)

    return datetime(
        date.year,
        date.month,
        date.day,
        hour,
        minute,
        second
    )

# -----------------------------
# Bill Generator
# -----------------------------

def generate_bill():

    subtotal = random.randint(180,1500)

    delivery_fee = random.choice([
        0,
        25,
        35,
        45,
        60
    ])

    platform_fee = round(subtotal * 0.05)

    if random.random() < 0.30:
        discount = random.randint(20,200)
    else:
        discount = 0

    taxable = subtotal + delivery_fee + platform_fee - discount

    gst = round(taxable * 0.05)

    total = taxable + gst

    return (
        subtotal,
        delivery_fee,
        platform_fee,
        discount,
        gst,
        total
    )

# -----------------------------
# Delivery Time Generator
# -----------------------------

def delivery_time(status):

    eta = random.randint(20,55)

    if status == "Delivered":

        actual = eta + random.randint(-5,20)

        actual = max(actual,15)

    else:

        actual = None

    return eta, actual

rows = []

for order_id in range(1, NUM_ORDERS + 1):

    customer_id = random.choice(customer_ids)

    restaurant_id = random.choice(restaurant_ids)

    rider_id = random.choice(rider_ids)

    order_datetime = generate_datetime()

    status = random.choices(
        order_statuses,
        weights=status_weights
    )[0]

    payment = random.choices(
        payment_methods,
        weights=payment_weights
    )[0]

    subtotal,\
    delivery_fee,\
    platform_fee,\
    discount,\
    gst,\
    total = generate_bill()

    eta,\
    actual = delivery_time(status)

    rows.append([

        order_id,

        customer_id,

        restaurant_id,

        rider_id,

        order_datetime,

        status,

        payment,

        subtotal,

        delivery_fee,

        platform_fee,

        discount,

        gst,

        total,

        eta,

        actual

    ])

orders = pd.DataFrame(

rows,

columns=[

"order_id",

"customer_id",

"restaurant_id",

"rider_id",

"order_datetime",

"order_status",

"payment_method",

"subtotal",

"delivery_fee",

"platform_fee",

"discount",

"gst",

"total_amount",

"estimated_delivery_minutes",

"actual_delivery_minutes"

]

)

orders.to_csv(
    "Data/orders.csv",
    index=False
)

print()

print(orders.head())

print()

print("Orders Generated Successfully")

print(orders.shape)

