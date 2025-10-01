#version 460 core

out vec4 FragColor;
in vec2 TexCoords;

uniform sampler2D screenTexture;

void main()
{
    // const float gamma = 1;
    // vec3 color = texture(screenTexture, TexCoords).rgb;
    // vec3 mapped = color / (color + vec3(1.0));
    // vec3 gammaCorrected = pow(mapped, vec3(1.0 / gamma));
    // FragColor = vec4(gammaCorrected, 1.0);
    
    FragColor = texture(screenTexture, TexCoords);
}
