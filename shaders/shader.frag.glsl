#version 460 core

struct Material
{
    sampler2D texture_diffuse1;
    sampler2D texture_specular1;
    float shininess;
};

in vec2 TexCoords;

out vec4 FragColor;

uniform Material material;

void main()
{
    vec3 color = vec3(texture(material.texture_diffuse1, TexCoords));
    FragColor = vec4(color, 1.0);
}
