import cv2
from paddleocr import PaddleOCR

# Initialize PaddleOCR
ocr = PaddleOCR(use_angle_cls=True, lang='en')

# Load image
img_path = 'sample.jpg'
result = ocr.ocr(img_path, cls=True)

# Print results
for idx, res in enumerate(result):
    print(f"Line {idx}:")
    for line in res:
        print(line)