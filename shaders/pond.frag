#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float time;
    vec2 resolution;
    vec4 color;
};

void main() {
    vec2 uv = qt_TexCoord0;
    uv.x *= resolution.x / resolution.y;

    float wave = sin(uv.x * 6.0 + time * 0.4) * 0.5
               + sin(uv.y * 8.0 - time * 0.3) * 0.5;

    vec3 deep  = color.rgb;
    vec3 light = color.rgb + vec3(0.04, 0.12, 0.14);
    vec3 c = mix(deep, light, 0.35 + 0.15 * wave + 0.3 * uv.y);

    fragColor = vec4(c, 1.0) * qt_Opacity;
}