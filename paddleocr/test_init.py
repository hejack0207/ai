import sys
import signal

def timeout_handler(signum, frame):
    print("Timeout reached while initializing PaddleOCR. This is likely due to model downloading.")
    sys.exit(1)

# Set a 30-second timeout
signal.signal(signal.SIGALRM, timeout_handler)
signal.alarm(30)

try:
    from paddleocr import PaddleOCR
    print("Imported PaddleOCR successfully")
    
    # Initialize PaddleOCR (this may trigger model downloads)
    print("Initializing PaddleOCR (this may take a while as models are downloaded)...")
    ocr = PaddleOCR(lang='en')
    print("PaddleOCR initialized successfully!")
    
    # Cancel the timeout since we completed successfully
    signal.alarm(0)
except Exception as e:
    signal.alarm(0)
    print(f"Error: {e}")
    import traceback
    traceback.print_exc()