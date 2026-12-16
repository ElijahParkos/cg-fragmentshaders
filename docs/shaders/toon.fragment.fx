#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    vec4 color = texture(image, model_uv);
    float red_final = round(color.x * 4.0) / 4.0;
    float green_final = round(color.y * 4.0) / 4.0;
    float blue_final = round(color.z * 4.0) / 4.0;
    FragColor = vec4(red_final, green_final, blue_final, color.w);
}
