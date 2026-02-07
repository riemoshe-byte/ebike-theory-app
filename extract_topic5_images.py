import fitz  # PyMuPDF
import os

pdf_path = "public/שאלות_חזרה_לבחינת_התאוריה-הדרך_והסביבה.pdf"
output_dir = "public"

# Pages with images that we need
# Page numbers are 0-indexed in PyMuPDF
image_pages = {
    7: "topic5_q4.png",   # Question 5.4 image on page 8
    11: "topic5_q6.png",  # Question 5.6 image on page 12
    13: "topic5_q7.png",  # Question 5.7 image on page 14
    15: "topic5_q8.png",  # Question 5.8 image on page 16
    21: "topic5_q11.png", # Question 5.11 image on page 22
    25: "topic5_q13.png"  # Question 5.13 image on page 26
}

doc = fitz.open(pdf_path)

for page_num, filename in image_pages.items():
    page = doc[page_num]

    # Get images from page
    image_list = page.get_images()

    if image_list:
        # Get the first (usually main) image
        xref = image_list[0][0]
        base_image = doc.extract_image(xref)
        image_bytes = base_image["image"]

        # Save image
        output_path = os.path.join(output_dir, filename)
        with open(output_path, "wb") as f:
            f.write(image_bytes)
        print(f"Extracted: {filename}")
    else:
        # If no embedded images, render the page as image
        pix = page.get_pixmap(dpi=150)
        output_path = os.path.join(output_dir, filename)
        pix.save(output_path)
        print(f"Rendered: {filename}")

doc.close()
print("Done extracting images!")
