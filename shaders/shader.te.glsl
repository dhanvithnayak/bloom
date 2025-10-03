#version 460 core

layout (triangles, equal_spacing, ccw, point_mode) in;

in vec2 uvsCoord[];
out vec2 TexCoords;

void main()
{
    float u = gl_TessCoord.x;
    float v = gl_TessCoord.y;
    float w = gl_TessCoord.z;
    TexCoords = uvsCoord[0] * u + uvsCoord[1] * v + uvsCoord[2] * w;

    vec4 pos0 = gl_in[0].gl_Position;
    vec4 pos1 = gl_in[1].gl_Position;
    vec4 pos2 = gl_in[2].gl_Position;
    gl_Position = pos0 * u + pos1 * v + pos2 * w;
}
