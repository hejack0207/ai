# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Vision Pattern Recognition is a Rust project for pattern recognition and object detection tasks. The codebase is organized as a learning/example framework with simplified implementations that can be extended for real computer vision applications.

## Build and Run Commands

```bash
# Build the project
cargo build

# Run the main example application
cargo run

# Run with release optimizations
cargo run --release

# Check code without building
cargo check

# Run tests (when implemented)
cargo test
```

## Architecture

### Module Structure

The project is split into two main pattern recognition modules:

**`src/pattern_recognition.rs`** - Basic 1D pattern recognizer
- `PatternRecognizer`: Stores templates as `Vec<f32>` and performs simple pattern matching
- Feature extraction returns statistical features (average, length)
- Recognition is a simplified placeholder that returns the first template

**`src/vision/`** - 2D image-based pattern recognition
- `pattern_recognition.rs`: `PatternRecognizer` using `ndarray::Array2<f32>` for image templates
- `object_detection.rs`: `ObjectDetector` for finding objects in images with `DetectedObject` results
- `image_processing.rs`: Conversion utilities between `image::DynamicImage` and `ndarray::Array2`
- `mod.rs`: Module exports

### Key Types

- `DynamicImage` from the `image` crate for image handling
- `Array2<f32>` from `ndarray` for 2D numerical data
- `DetectedObject` struct containing `label`, `x`, `y`, `width`, `height`, `confidence`

### Main Entry Point

`src/main.rs` demonstrates the full workflow:
1. Pattern recognizer initialization with template storage
2. Feature extraction from sample data
3. Pattern recognition
4. Object detector with template-based detection
5. Bounding box drawing on detected objects

### Dependencies

- `image = "0.24"` - Image loading/saving and pixel manipulation
- `ndarray = "0.15"` - N-dimensional array operations

### Notes for Extension

The README outlines areas for real-world extension:
- Actual image processing (edge detection, filters)
- Sophisticated pattern matching algorithms beyond simple placeholder returns
- Template loading from files
- Real image file processing
- Advanced feature extraction (edges, corners, descriptors)
- Sliding window template matching for detection
- Saving annotated images
