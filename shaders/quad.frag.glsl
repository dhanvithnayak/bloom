#version 460 core

out vec4 FragColor;
in vec2 TexCoords;

uniform sampler2D screenTexture;
uniform sampler2D bloomTexture;
uniform float bloomStrength = 0.04f;

// vec3 ACESFilm(vec3 x) {
//     const float a = 2.51;
//     const float b = 0.03;
//     const float c = 2.43;
//     const float d = 0.59;
//     const float e = 0.14;
//     return clamp((x * (a * x + b)) / (x * (c * x + d) + e), 0.0, 1.0);
// }

void main()
{
    vec3 screenColor = texture(screenTexture, TexCoords).rgb;
    vec3 bloomColor = texture(bloomTexture, TexCoords).rgb;
    vec3 color = mix(screenColor, bloomColor, bloomStrength);

    float exposure = 1.0;

    // vec3 mapped = ACESFilm(color);
    // mapped *= exposure;
    vec3 mapped = vec3(1.0) - exp(-color * exposure);

    FragColor = vec4(mapped, 1.0);

    // FragColor = texture(screenTexture, TexCoords);
}
