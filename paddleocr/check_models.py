#!/usr/bin/env python3
"""
Check if PaddleOCR models have been downloaded.
"""

import os
import sys

def check_models():
    """Check if PaddleOCR models exist."""
    # Common locations for PaddleOCR models
    model_paths = [
        os.path.expanduser("~/.paddleocr"),
        os.path.expanduser("~/.paddlehub"),
        "/tmp/.paddleocr",
    ]
    
    found_models = False
    
    for base_path in model_paths:
        if os.path.exists(base_path):
            print(f"Found PaddleOCR directory: {base_path}")
            
            # Look for model files
            for root, dirs, files in os.walk(base_path):
                for file in files:
                    if file.endswith(('.pdparams', '.pdmodel', '.pdiparams')):
                        print(f"  Found model file: {os.path.join(root, file)}")
                        found_models = True
        else:
            print(f"Directory not found: {base_path}")
    
    if found_models:
        print("\nModels appear to be downloaded.")
        return True
    else:
        print("\nNo models found. They will be downloaded on first run.")
        return False

def check_paddleocr_import():
    """Check if PaddleOCR can be imported."""
    try:
        import paddleocr
        print("✓ PaddleOCR can be imported successfully")
        return True
    except ImportError as e:
        print(f"✗ Failed to import PaddleOCR: {e}")
        return False

def main():
    print("PaddleOCR Model Check")
    print("=" * 30)
    
    # Check import
    import_ok = check_paddleocr_import()
    
    # Check models
    models_ok = check_models()
    
    print("\nSummary:")
    print("=" * 30)
    if import_ok:
        print("✓ PaddleOCR is installed correctly")
    else:
        print("✗ PaddleOCR installation issues detected")
        
    if models_ok:
        print("✓ PaddleOCR models are downloaded")
        print("  You should be able to run OCR without delays")
    else:
        print("⚠ PaddleOCR models not found")
        print("  First run will take several minutes to download models")
    
    return import_ok

if __name__ == "__main__":
    success = main()
    sys.exit(0 if success else 1)