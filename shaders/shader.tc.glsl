#version 460 core

layout (vertices = 3) out;

in vec2 uvs[];

out vec2 uvsCoord[];

void main()
{
    uvsCoord[gl_InvocationID] = uvs[gl_InvocationID];
    gl_out[gl_InvocationID].gl_Position = gl_in[gl_InvocationID].gl_Position;

    gl_TessLevelInner[0] = 4.0;

    gl_TessLevelOuter[0] = 4.0;
    gl_TessLevelOuter[1] = 4.0;
    gl_TessLevelOuter[2] = 4.0;
}
