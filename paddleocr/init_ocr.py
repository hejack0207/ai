import sys
import time
from paddleocr import PaddleOCR

def main():
    print("Initializing PaddleOCR...")
    print("This may take a while as models are downloaded for the first time...")
    print("Please be patient...\n")
    
    # Show a simple progress indicator
    def progress_indicator():
        chars = "/-\\|"
        for i in range(20):  # Show progress for 20 seconds
            sys.stdout.write(f'\rDownloading models {chars[i % len(chars)]}')
            sys.stdout.flush()
            time.sleep(1)
        print("\nModel download should be complete!")
    
    try:
        # Initialize PaddleOCR (this will trigger model downloads on first run)
        ocr = PaddleOCR(use_angle_cls=True, lang='en')
        print("PaddleOCR initialized successfully!")
        
    except Exception as e:
        print(f"Error initializing PaddleOCR: {e}")
        print("This is expected on first run if models are still downloading.")
        return False
    
    return True

if __name__ == "__main__":
    success = main()
    if success:
        print("PaddleOCR is ready to use!")
    else:
        print("Please try again in a few minutes once models are downloaded.")