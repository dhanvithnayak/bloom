#version 460 core

out vec4 FragColor;
in vec2 TexCoords;

uniform sampler2D screenTexture;

vec3 ACESFilm(vec3 x) {
    const float a = 2.51;
    const float b = 0.03;
    const float c = 2.43;
    const float d = 0.59;
    const float e = 0.14;
    return clamp((x * (a * x + b)) / (x * (c * x + d) + e), 0.0, 1.0);
}

void main()
{
    // vec3 color = texture(screenTexture, TexCoords).rgb;
    // float exposure = 0.25;
    // color *= exposure;
    //
    // vec3 mapped = ACESFilm(color);
    //
    // FragColor = vec4(mapped, 1.0);

    FragColor = texture(screenTexture, TexCoords);
}
