# PaddleOCR Setup

This is a basic setup for using PaddleOCR to perform optical character recognition on images.

## Installation

1. Install the required dependencies:
   ```
   pip install -r requirements.txt
   ```

2. Download a sample image and name it `sample.jpg` in this directory, or update the `img_path` variable in `ocr_demo.py` to point to your image.

## First-time Setup

When you run PaddleOCR for the first time, it will automatically download the required models. This process can take several minutes depending on your internet connection. Please be patient during this initial setup.

## Usage

Run the OCR demo:
```
python ocr_demo.py
```

Or use the PaddleOCR CLI directly:
```
paddleocr ocr -i ./sample.jpg --lang en
```

## Device Usage (CPU vs GPU)

By default, PaddleOCR will automatically use GPU if available. The demo script will show which device is being used.

- **GPU mode**: Faster processing but requires CUDA-compatible GPU
- **CPU mode**: Slower but works on any system

To check your device status, run:
```
python check_gpu.py
```

## Troubleshooting

If you encounter any errors during launch:

1. **First-time model download**: If you see timeouts or long delays, this is normal as PaddleOCR downloads models on first run. Wait a few minutes and try again.

2. **Missing dependencies**: Make sure all dependencies are installed correctly:
   ```
   pip install -r requirements.txt
   ```

3. **Image issues**: Check that your image file exists and is in a supported format (JPG, PNG, etc.)

4. **Memory issues**: PaddleOCR requires significant memory. If you're running on a system with limited RAM, try using the CPU mode:
   ```
   export CPU_NUM_THREADS=1
   ```

5. **Model path issues**: If models fail to download automatically, you can manually download them and set the paths in the PaddleOCR initialization:
   ```python
   ocr = PaddleOCR(
       det_model_dir='/path/to/det/model',
       rec_model_dir='/path/to/rec/model',
       cls_model_dir='/path/to/cls/model'
   )
   ```