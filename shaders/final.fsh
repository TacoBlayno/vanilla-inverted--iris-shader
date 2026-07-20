#version 330 compatibility

uniform sampler2D colortex0;

#define invertX // [<true> <false>]
#define invertY // [<true> <false>]
#define invertR // [<true> <false>]
#define invertG // [<true> <false>]
#define invertB // [<true> <false>]

in vec2 uv;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

void main() {
  vec2 nuv;
  #ifdef invertX
    nuv.x = 1.0 - uv.x;
  #else
    nuv.x = uv.x;
  #endif
  #ifdef invertY
    nuv.y = 1.0 - uv.y;
  #else
    nuv.y = uv.y;
  #endif

  color = texture(colortex0, nuv);
  #ifdef invertR
    color.r = 1.0 - color.r;
  #endif
  #ifdef invertG
    color.g = 1.0 - color.g;
  #endif
  #ifdef invertB
    color.b = 1.0 - color.b;
  #endif

  //color = texture(colortex0, vec2(1.0 - uv.x, 1.0 - uv.y));
  //color = vec4(1.0 - color.r, 1.0 - color.g, 1.0 - color.b, color.a);
}