import pandas as pd
import random
from pathlib import Path

random.seed(42)

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "Data"

restaurants = pd.read_csv(DATA_DIR / "restaurants.csv")

menu_by_cuisine = {

    "North Indian":[
        "Butter Chicken","Paneer Butter Masala","Dal Makhani",
        "Chicken Tikka","Naan","Butter Naan","Tandoori Roti",
        "Jeera Rice","Chicken Curry","Veg Thali",
        "Chicken Thali","Paneer Tikka","Seekh Kebab",
        "Mutton Curry","Gulab Jamun"
    ],

    "South Indian":[
        "Masala Dosa","Plain Dosa","Idli",
        "Vada","Uttapam","Rava Dosa",
        "Filter Coffee","Sambar Rice","Curd Rice",
        "Pongal","Medu Vada","Mini Tiffin"
    ],

    "Chinese":[
        "Veg Noodles","Chicken Noodles","Fried Rice",
        "Chicken Fried Rice","Manchurian","Spring Roll",
        "Hakka Noodles","Schezwan Rice","Chilli Chicken",
        "Veg Manchurian","Soup","Momos"
    ],

    "Italian":[
        "Margherita Pizza","Farmhouse Pizza","White Sauce Pasta",
        "Red Sauce Pasta","Garlic Bread","Lasagna",
        "Risotto","Bruschetta","Cold Coffee","Cheesecake"
    ],

    "Fast Food":[
        "Veg Burger","Chicken Burger","French Fries",
        "Loaded Fries","Wrap","Hot Dog",
        "Sandwich","Cold Drink","Chicken Wings",
        "Nuggets","Pizza Puff","Brownie"
    ],

    "Cafe":[
        "Cappuccino","Latte","Espresso",
        "Cold Coffee","Mocha","Brownie",
        "Cheesecake","Garlic Bread","Pasta",
        "Club Sandwich","Veg Sandwich","Tea"
    ],

    "Desserts":[
        "Ice Cream","Brownie","Cheesecake",
        "Gulab Jamun","Rasmalai","Pastry",
        "Falooda","Kulfi","Chocolate Cake",
        "Donut","Muffin","Milkshake"
    ],

    "Biryani":[
        "Chicken Biryani","Veg Biryani","Mutton Biryani",
        "Egg Biryani","Hyderabadi Biryani","Raita",
        "Chicken Kebab","Double Ka Meetha",
        "Soft Drink","Firni"
    ]

}

rows = []

item_id = 1

for _, restaurant in restaurants.iterrows():

    cuisine = restaurant["cuisine"]

    items = menu_by_cuisine[cuisine]

    for item in items:

        rows.append([
            item_id,
            restaurant["restaurant_id"],
            item,
            round(random.uniform(80,650),2),
            random.choice(["Veg","Non-Veg"]),
            random.choice([1,1,1,1,0])
        ])

        item_id += 1

menu = pd.DataFrame(rows,columns=[
    "item_id",
    "restaurant_id",
    "item_name",
    "price",
    "food_type",
    "is_available"
])

menu.to_csv(DATA_DIR/"menu_items.csv",index=False)

print(menu.shape)
print("Menu generated successfully")