use image::{DynamicImage, ImageBuffer, Luma};
use ndarray::Array2;

#[allow(dead_code)]
pub fn load_image(path: &str) -> Result<DynamicImage, image::ImageError> {
    image::open(path)
}

#[allow(dead_code)]
pub fn image_to_array(img: &DynamicImage) -> Array2<f32> {
    let gray_img = img.to_luma8();
    let (width, height) = gray_img.dimensions();
    
    let mut array = Array2::<f32>::zeros((height as usize, width as usize));
    
    for (x, y, pixel) in gray_img.enumerate_pixels() {
        array[[y as usize, x as usize]] = pixel[0] as f32;
    }
    
    array
}

#[allow(dead_code)]
pub fn array_to_image(array: &Array2<f32>) -> ImageBuffer<Luma<u8>, Vec<u8>> {
    let (height, width) = array.dim();
    let mut img = ImageBuffer::new(width as u32, height as u32);
    
    for (y, row) in array.outer_iter().enumerate() {
        for (x, pixel) in row.iter().enumerate() {
            img.put_pixel(x as u32, y as u32, Luma([*pixel as u8]));
        }
    }
    
    img
}

#[allow(dead_code)]
pub fn resize_image(img: &DynamicImage, width: u32, height: u32) -> DynamicImage {
    img.resize_exact(width, height, image::imageops::FilterType::Lanczos3)
}