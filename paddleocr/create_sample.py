from PIL import Image, ImageDraw, ImageFont
import os

def create_sample_image():
    try:
        # Create a blank white image
        width, height = 400, 200
        image = Image.new('RGB', (width, height), 'white')
        draw = ImageDraw.Draw(image)
        
        # Draw some sample text
        try:
            # Try to use a default font
            font = ImageFont.load_default()
        except Exception as e:
            print(f"Error loading font: {e}")
            # If that fails, use the default font size
            font = ImageFont.load_default()
        
        text = "Sample OCR Text\n123456789"
        try:
            text_width, text_height = draw.textsize(text, font=font)
            position = ((width - text_width) // 2, (height - text_height) // 2)
            draw.text(position, text, fill='black', font=font)
        except Exception as e:
            print(f"Error drawing text: {e}")
            # Fallback: draw text at a fixed position
            draw.text((50, 50), text, fill='black')
        
        # Save the image
        image.save('sample.jpg')
        print("Sample image 'sample.jpg' created successfully!")
    except Exception as e:
        print(f"Error creating sample image: {e}")

if __name__ == "__main__":
    create_sample_image()