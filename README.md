# Shader Learning

Learning GLSL / shader programming on Shadertoy, starting from 2D fundamentals before moving on to 3D effects like toon shading and sketch/pencil rendering.

Each `.glsl` file is the body of a Shadertoy shader — paste into a new shader at [shadertoy.com](https://www.shadertoy.com) to run it. Each session has a corresponding log in `logs/` with explanations, dead ends, and key takeaways.

## Sessions

### Session 01 — Drawing a circle
Basics: `length`, `step`, `smoothstep`, `mix`. Hard edges vs anti-aliased edges.
- Log: [logs/session-01-circle.md](logs/session-01-circle.md)
- Code: [01_circle_hard.glsl](src/01_circle_hard.glsl) · [02_circle_soft.glsl](src/02_circle_soft.glsl) · [03_circle_compare.glsl](src/03_circle_compare.glsl)

### Session 02 — SDF and boolean operations
Signed distance fields, derived `sdCircle` and `sdBox` from first principles, boolean ops (union/intersect/subtract), animating with `iTime`.
- Log: [logs/session-02-sdf.md](logs/session-02-sdf.md)
- Code: [04_sdf_circle.glsl](src/04_sdf_circle.glsl) · [05_sdbox.glsl](src/05_sdbox.glsl) · [06_boolean_ops.glsl](src/06_boolean_ops.glsl)

## Up next
Animation with sin/cos, noise (Perlin / FBM), then on to 3D: toon shaders, sketch/pencil effects.

## Reference
- [Shadertoy](https://www.shadertoy.com)
- [Inigo Quilez's SDF articles](https://iquilezles.org/articles/distfunctions2d/) — the canonical source for 2D distance functions
