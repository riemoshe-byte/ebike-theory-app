import sys
import os
from pathlib import Path

try:
    import fitz  # PyMuPDF
    has_pymupdf = True
except ImportError:
    has_pymupdf = False

if has_pymupdf:
    pdf_path = "public/שאלות_חזרה_לבחינת_התאוריה-היבטים_של_תקשורת_בדרך_וסימנים_מעידים-compressed.pdf"
    output_dir = "public"

    os.makedirs(output_dir, exist_ok=True)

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
            image_filename = f"{output_dir}/question_{image_count}.{image_ext}"

            with open(image_filename, "wb") as image_file:
                image_file.write(image_bytes)

            print(f"Extracted: {image_filename}")

    print(f"\nTotal images extracted: {image_count}")
    pdf_document.close()
else:
    print("PyMuPDF not available, trying alternative method...")
    try:
        from PIL import Image
        import pypdf

        pdf_path = "public/שאלות_חזרה_לבחינת_התאוריה-היבטים_של_תקשורת_בדרך_וסימנים_מעידים-compressed.pdf"
        output_dir = "public"

        reader = pypdf.PdfReader(pdf_path)
        image_count = 0

        for page_num, page in enumerate(reader.pages):
            if '/XObject' in page['/Resources']:
                xObject = page['/Resources']['/XObject'].get_object()

                for obj in xObject:
                    if xObject[obj]['/Subtype'] == '/Image':
                        image_count += 1
                        size = (xObject[obj]['/Width'], xObject[obj]['/Height'])
                        data = xObject[obj].get_data()

                        if xObject[obj]['/ColorSpace'] == '/DeviceRGB':
                            mode = "RGB"
                        else:
                            mode = "P"

                        image_filename = f"{output_dir}/question_{image_count}.png"

                        img = Image.frombytes(mode, size, data)
                        img.save(image_filename)
                        print(f"Extracted: {image_filename}")

        print(f"\nTotal images extracted: {image_count}")

    except Exception as e:
        print(f"Error: {e}")
        print("Available packages check...")
