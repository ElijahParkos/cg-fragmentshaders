#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform sampler2D ascii;

// Output
out vec4 FragColor;

void main() {
    // Start by pixelating the image into 16x16 pixels
    vec2 image_dimensions = vec2(textureSize(image, 0));
    vec2 specific_pixel = model_uv * image_dimensions; 
    vec2 snapped_pixel = floor(specific_pixel / 16.0) * 16.0; // get closest pixel that is a multiple of 16

    vec2 snapped_uv = snapped_pixel / image_dimensions; // turn it back into a range from 0.0 to 1.0

    // Calculate the index in the ascii texture based on the luminance
    vec4 original_color = texture(image, snapped_uv);
    float luminance = (0.299 * original_color.x) + (0.587 * original_color.y) + (0.114 * original_color.z);
    luminance = round(luminance * 6.0); // snap luminance to closest of 7 integer values (there are 7 ascii characters in the texture)

    // Find the pixel's uv coordinates in the ascii texture
    vec2 local_uv = (specific_pixel - snapped_pixel) / 16.0;
    local_uv.x = (local_uv.x / 7.0) + (luminance / 7.0);

    // Multiply the final color (either white or black) by the original pixel's color
    vec4 ascii_color = texture(ascii, local_uv);
    FragColor = original_color * ascii_color;
}
