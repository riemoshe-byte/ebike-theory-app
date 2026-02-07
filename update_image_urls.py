import os
import json

image_files = []
for i in range(1, 170):
    jpeg_path = f"public/question_{i}.jpeg"
    png_path = f"public/question_{i}.png"

    if os.path.exists(jpeg_path):
        image_files.append(f"question_{i}.jpeg")
    elif os.path.exists(png_path):
        image_files.append(f"question_{i}.png")

print(f"Found {len(image_files)} images")
print("\nFirst 40 images:")
for i, img in enumerate(image_files[:40], 1):
    print(f"{i}: {img}")

sql_statements = []
for i, img in enumerate(image_files[:38], 1):
    sql_statements.append(f"UPDATE questions SET image_url = '{img}' WHERE order_index = {i};")

print("\n\nSQL Update statements (first 10):")
for stmt in sql_statements[:10]:
    print(stmt)

print("\n\nWrite to file? (showing all 38 statements)")
with open("update_images.sql", "w") as f:
    for stmt in sql_statements:
        f.write(stmt + "\n")
print("Written to update_images.sql")
