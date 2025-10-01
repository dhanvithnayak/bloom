#version 460 core

out vec4 FragColor;
in vec2 TexCoords;

uniform sampler2D screenTexture;

// ACES Filmic Tone Mapping
vec3 ACESFilm(vec3 x) {
    const float a = 2.51;
    const float b = 0.03;
    const float c = 2.43;
    const float d = 0.59;
    const float e = 0.14;
    return clamp((x * (a * x + b)) / (x * (c * x + d) + e), 0.0, 1.0);
}

vec3 Uncharted2Tonemap(vec3 x) {
    float A = 0.15;
    float B = 0.50;
    float C = 0.10;
    float D = 0.20;
    float E = 0.02;
    float F = 0.30;
    return ((x*(A*x+C*B)+D*E)/(x*(A*x+B)+D*F)) - E/F;
}

void main()
{
    vec3 color = pow(texture(screenTexture, TexCoords).rgb, vec3(2.2));

    vec3 mapped = ACESFilm(color);
    mapped = pow(mapped, vec3(1.0 / 1.8));

    // vec3 mapped = Uncharted2Tonemap(color * 2.0);
    // mapped = pow(mapped, Uncharted2Tonemap(vec3(11.2)));

    FragColor = vec4(mapped, 1.0);
}
