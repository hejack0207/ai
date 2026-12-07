use image::{DynamicImage, GenericImageView, Rgb};
use std::collections::HashMap;

/// Represents a detected object with its position and confidence
#[derive(Debug, Clone)]
pub struct DetectedObject {
    pub label: String,
    pub x: u32,
    pub y: u32,
    pub width: u32,
    pub height: u32,
    #[allow(dead_code)]
    pub confidence: f32,
}

/// A simple object detector that can find objects in images
pub struct ObjectDetector {
    templates: HashMap<String, DynamicImage>,
}

impl ObjectDetector {
    /// Create a new object detector
    pub fn new() -> Self {
        ObjectDetector {
            templates: HashMap::new(),
        }
    }

    /// Add a template for object detection
    pub fn add_template(&mut self, label: String, template: DynamicImage) {
        self.templates.insert(label, template);
    }

    /// Detect objects in an image using template matching
    pub fn detect_objects(&self, image: &DynamicImage) -> Vec<DetectedObject> {
        let mut detected_objects = Vec::new();
        
        // This is a simplified implementation
        // In a real application, you would use more sophisticated algorithms
        // like sliding window template matching or feature-based detection
        
        for (label, template) in &self.templates {
            // Simple detection - just check if image is larger than template
            let (img_width, img_height) = image.dimensions();
            let (template_width, template_height) = template.dimensions();
            
            if img_width >= template_width && img_height >= template_height {
                // Create a simple detection at the center of the image
                let x = (img_width - template_width) / 2;
                let y = (img_height - template_height) / 2;
                
                detected_objects.push(DetectedObject {
                    label: label.clone(),
                    x,
                    y,
                    width: template_width,
                    height: template_height,
                    confidence: 0.8, // Fixed confidence for this example
                });
            }
        }
        
        detected_objects
    }
    
    /// Draw bounding boxes around detected objects
    pub fn draw_detections(&self, image: &DynamicImage, detections: &[DetectedObject]) -> DynamicImage {
        let mut img = image.to_rgb8();
        
        for detection in detections {
            // Draw a rectangle around the detected object
            self.draw_bounding_box(&mut img, detection);
        }
        
        DynamicImage::ImageRgb8(img)
    }
    
    /// Draw a bounding box around a detected object
    fn draw_bounding_box(&self, img: &mut image::RgbImage, detection: &DetectedObject) {
        let color = Rgb([255u8, 0u8, 0u8]); // Red color
        let x = detection.x;
        let y = detection.y;
        let width = detection.width;
        let height = detection.height;
        
        // Draw top and bottom lines
        for i in 0..width {
            if x + i < img.width() && y < img.height() {
                img.put_pixel(x + i, y, color);
            }
            if x + i < img.width() && y + height < img.height() {
                img.put_pixel(x + i, y + height, color);
            }
        }
        
        // Draw left and right lines
        for i in 0..height {
            if x < img.width() && y + i < img.height() {
                img.put_pixel(x, y + i, color);
            }
            if x + width < img.width() && y + i < img.height() {
                img.put_pixel(x + width, y + i, color);
            }
        }
    }
}