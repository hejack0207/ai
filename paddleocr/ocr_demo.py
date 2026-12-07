from paddleocr import PaddleOCR, draw_ocr
import cv2
import os

def main():
    try:
        print("Initializing PaddleOCR...")
        # Initialize PaddleOCR
        ocr = PaddleOCR(use_angle_cls=True, lang='en')
        print("PaddleOCR initialized successfully!")
        
        # Path to image (update this to your image path)
        img_path = 'sample.jpg'
        
        # Check if image exists
        if not os.path.exists(img_path):
            print(f"Image not found: {img_path}")
            print("Please provide an image file named 'sample.jpg' or update the img_path variable.")
            return
        
        print(f"Found image: {img_path}")
        
        # Perform OCR
        print("Performing OCR...")
        result = ocr.ocr(img_path, cls=True)
        print("OCR completed!")
        
        # Print results
        print("OCR Results:")
        for idx in range(len(result)):
            res = result[idx]
            for line in res:
                print(line)
                
    except Exception as e:
        print(f"Error during OCR process: {e}")
        import traceback
        traceback.print_exc()

if __name__ == "__main__":
    main()