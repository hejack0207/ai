#!/usr/bin/env python3
"""
Check GPU availability for PaddleOCR
"""

def check_gpu_availability():
    """Check if GPU is available for PaddlePaddle/PaddleOCR."""
    try:
        import paddle
        print("PaddlePaddle version:", paddle.__version__)
        
        # Check if GPU is available
        gpu_available = paddle.is_compiled_with_cuda()
        print(f"GPU support compiled: {gpu_available}")
        
        if gpu_available:
            gpu_count = paddle.device.cuda.device_count()
            print(f"Number of GPUs available: {gpu_count}")
            
            if gpu_count > 0:
                current_device = paddle.device.get_device()
                print(f"Current device: {current_device}")
                return True
        
        print("Using CPU mode")
        return False
        
    except ImportError:
        print("PaddlePaddle not installed")
        return False
    except Exception as e:
        print(f"Error checking GPU: {e}")
        return False

def main():
    print("PaddleOCR GPU Check")
    print("=" * 30)
    has_gpu = check_gpu_availability()
    
    print("\nRecommendation:")
    print("=" * 30)
    if has_gpu:
        print("✓ GPU is available and will be used by PaddleOCR by default")
        print("  You can explicitly specify GPU usage with device='gpu' parameter")
    else:
        print("⚠ GPU not available - PaddleOCR will use CPU")
        print("  This will be slower but should work correctly")

if __name__ == "__main__":
    main()