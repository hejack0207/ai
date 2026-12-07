mod vision;
mod pattern_recognition;

use pattern_recognition::PatternRecognizer;
use vision::object_detection::ObjectDetector;
use image::{DynamicImage, ImageBuffer, Rgb};

fn main() {
    println!("Vision Pattern Recognition System");
    
    // Initialize the pattern recognizer
    let mut recognizer = PatternRecognizer::new();
    
    // Example: Add a template (in a real application, you would load actual templates)
    // For now, we'll create a simple template as an example
    let template = vec![1.0, 0.0, 1.0, 0.0, 1.0];
    recognizer.add_template("sample_pattern".to_string(), template);
    
    println!("Pattern recognizer initialized with a sample template");
    
    // Example: Extract features from some sample data
    let sample_data = vec![0.5, 0.8, 0.2, 0.9, 0.1];
    let features = recognizer.extract_features(&sample_data);
    println!("Extracted features: {:?}", features);
    
    // Example: Recognize a pattern
    let input_data = vec![1.0, 0.0, 1.0, 0.0, 1.0];
    match recognizer.recognize(&input_data) {
        Some(pattern) => println!("Recognized pattern: {}", pattern),
        None => println!("No pattern recognized"),
    }
    
    // Object detection example
    println!("\nObject detection example:");
    
    // Create a simple object detector
    let mut detector = ObjectDetector::new();
    
    // Create a simple template image for detection
    let template_img = create_sample_template();
    detector.add_template("sample_object".to_string(), template_img);
    
    // Create a sample image to detect objects in
    let sample_img = create_sample_image();
    
    // Detect objects
    let detections = detector.detect_objects(&sample_img);
    println!("Detected {} objects", detections.len());
    
    for detection in &detections {
        println!("Found object '{}' at ({}, {}) with size {}x{}", 
                 detection.label, detection.x, detection.y, detection.width, detection.height);
    }
    
    // Draw bounding boxes around detected objects
    let _annotated_image = detector.draw_detections(&sample_img, &detections);
    println!("Annotated image created with {} bounding boxes", detections.len());
    
    println!("\nSystem ready for pattern recognition and object detection tasks!");
}

/// Create a sample template image for object detection
fn create_sample_template() -> DynamicImage {
    // Create a 50x50 red square as a sample template
    let mut img = ImageBuffer::new(50, 50);
    for (_, _, pixel) in img.enumerate_pixels_mut() {
        *pixel = Rgb([255u8, 0u8, 0u8]); // Red color
    }
    DynamicImage::ImageRgb8(img)
}

/// Create a sample image for object detection
fn create_sample_image() -> DynamicImage {
    // Create a 200x200 image with a blue background
    let mut img = ImageBuffer::new(200, 200);
    for (_, _, pixel) in img.enumerate_pixels_mut() {
        *pixel = Rgb([0u8, 0u8, 255u8]); // Blue color
    }
    DynamicImage::ImageRgb8(img)
}