PDF OCR Script using PaddleOCR

This script can process PDF files and perform OCR on each page.
It works with both CPU and GPU versions of PaddleOCR.

import os
import sys
import fitz  # PyMuPDF
import numpy as np
from PIL import Image
from paddleocr import PaddleOCR

def check_device():
    """Check and display device information."""
    try:
        import paddle
        print("Device Information:")
        print("-" * 30)
        
        # Check if GPU is available
        gpu_available = paddle.is_compiled_with_cuda()
        print(f"GPU support compiled: {gpu_available}")
        
        if gpu_available:
            gpu_count = paddle.device.cuda.device_count()
            print(f"Number of GPUs available: {gpu_count}")
            
            if gpu_count > 0:
                current_device = paddle.device.get_device()
                print(f"Current device: {current_device}")
                return "gpu"
        
        print("Using CPU mode")
        return "cpu"
    except ImportError:
        print("PaddlePaddle not installed - using CPU mode")
        return "cpu"

def pdf_to_images(pdf_path, output_dir="temp_images"):
    """Convert PDF pages to images."""
    print(f"Converting PDF to images: {pdf_path}")
    
    # Create output directory if it doesn't exist
    if not os.path.exists(output_dir):
        os.makedirs(output_dir)
    
    # Open PDF
    pdf_document = fitz.open(pdf_path)
    image_paths = []
    
    # Convert each page to image
    for page_num in range(len(pdf_document)):
        page = pdf_document[page_num]
        
        # Get page as image
        mat = fitz.Matrix(2.0, 2.0)  # 2x zoom for better quality
        pix = page.get_pixmap(matrix=mat)
        
        # Save image
        image_path = os.path.join(output_dir, f"page_{page_num + 1}.png")
        pix.save(image_path)
        image_paths.append(image_path)
        
        print(f"  Saved page {page_num + 1} as {image_path}")
    
    pdf_document.close()
    print(f"Converted {len(image_paths)} pages to images")
    return image_paths

def perform_ocr_on_images(image_paths, use_gpu=None):
    """Perform OCR on a list of images."""
    print("Initializing PaddleOCR...")
    
    # Check device if not specified
    if use_gpu is None:
        device = check_device()
        use_gpu = (device == "gpu")
    else:
        device = "gpu" if use_gpu else "cpu"
    
    print(f"Using device: {device}")
    
    # Initialize PaddleOCR
    ocr = PaddleOCR(
        use_angle_cls=True,
        lang='en',
        use_gpu=use_gpu
    )
    
    print("PaddleOCR initialized successfully!")
    
    # Process each image
    results = []
    for i, image_path in enumerate(image_paths):
        print(f"Processing page {i + 1}/{len(image_paths)}: {image_path}")
        
        # Perform OCR
        result = ocr.ocr(image_path, cls=True)
        results.append(result)
        
        print(f"  Completed OCR for page {i + 1}")
    
    return results

def display_results(results):
    """Display the OCR results in a readable format."""
    print("\nOCR Results:")
    print("=" * 50)
    
    for page_num, page_result in enumerate(results):
        if not page_result or len(page_result) == 0:
            print(f"Page {page_num + 1}: No text detected")
            continue
            
        print(f"Page {page_num + 1}:")
        # Handle case where result is a list of lists
        for res in page_result:
            if res is None:
                continue
                
            for line in res:
                # Each line contains [coordinates, [text, confidence]]
                if len(line) >= 2 and len(line[1]) >= 2:
                    text = line[1][0]
                    confidence = line[1][1]
                    print(f"  Text: {text} (Confidence: {confidence:.2f})")
                else:
                    print(f"  Unexpected format: {line}")

def save_results_to_file(results, output_path):
    """Save OCR results to a text file."""
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write("OCR Results\n")
        f.write("=" * 50 + "\n\n")
        
        for page_num, page_result in enumerate(results):
            if not page_result or len(page_result) == 0:
                f.write(f"Page {page_num + 1}: No text detected\n\n")
                continue
                
            f.write(f"Page {page_num + 1}:\n")
            # Handle case where result is a list of lists
            for res in page_result:
                if res is None:
                    continue
                    
                for line in res:
                    # Each line contains [coordinates, [text, confidence]]
                    if len(line) >= 2 and len(line[1]) >= 2:
                        text = line[1][0]
                        confidence = line[1][1]
                        f.write(f"  Text: {text} (Confidence: {confidence:.2f})\n")
                    else:
                        f.write(f"  Unexpected format: {line}\n")
            f.write("\n")
    
    print(f"Results saved to: {output_path}")

def cleanup_temp_images(image_paths):
    """Remove temporary image files."""
    for image_path in image_paths:
        if os.path.exists(image_path):
            os.remove(image_path)
            print(f"Removed temporary file: {image_path}")

def main():
    if len(sys.argv) < 2:
        print("Usage: python pdf_ocr.py <pdf_file> [output_file]")
        print("Example: python pdf_ocr.py document.pdf output.txt")
        return
    
    pdf_path = sys.argv[1]
    output_path = sys.argv[2] if len(sys.argv) > 2 else "ocr_results.txt"
    
    # Check if PDF exists
    if not os.path.exists(pdf_path):
        print(f"Error: PDF file not found at {pdf_path}")
        return
    
    print(f"PDF OCR with PaddleOCR")
    print("=" * 50)
    
    try:
        # Convert PDF to images
        image_paths = pdf_to_images(pdf_path)
        
        # Perform OCR
        results = perform_ocr_on_images(image_paths)
        
        # Display results
        display_results(results)
        
        # Save results to file
        save_results_to_file(results, output_path)
        
        # Cleanup temporary images
        cleanup_temp_images(image_paths)
        
        print("\nPDF OCR completed successfully!")
        
    except Exception as e:
        print(f"Error during PDF OCR process: {e}")
        import traceback
        traceback.print_exc()


if __name__ == "__main__":
    main()