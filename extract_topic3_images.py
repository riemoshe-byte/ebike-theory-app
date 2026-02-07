try:
    import fitz
except ImportError:
    print("PyMuPDF not installed, installing...")
    import subprocess
    subprocess.run(["pip", "install", "--break-system-packages", "PyMuPDF"], check=True)
    import fitz

pdf_path = "public/שאלות_חזרה_לבחינת_התאוריה-אחריות_משתמשים_בדרך_והחוק_במרחב_התעבורתי.pdf"
output_dir = "public"

pdf_document = fitz.open(pdf_path)

image_count = 0
for page_num in range(len(pdf_document)):
    page = pdf_document[page_num]
    images = page.get_images()

    for img_index, img in enumerate(images):
        xref = img[0]
        base_image = pdf_document.extract_image(xref)
        image_bytes = base_image["image"]
        image_ext = base_image["ext"]

        image_count += 1
        image_filename = f"{output_dir}/topic3_question_{image_count}.{image_ext}"

        with open(image_filename, "wb") as image_file:
            image_file.write(image_bytes)

        print(f"Extracted: {image_filename}")

print(f"\nTotal images extracted: {image_count}")
pdf_document.close()
