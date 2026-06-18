# Session 01 — Drawing a Circle
**Platform:** Shadertoy · **Language:** GLSL · **Topic:** 2D Foundations

---

## Exercises

### Exercise 1 — Hard circle
```glsl
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{    
    float r = iResolution.y / 3.0;
    vec2 center = iResolution.xy / 2.0;
    float c = step(length(fragCoord - center), r);
    fragColor = vec4(c, c, c, 1.0);
}
```
Circle center in screen space, hard binary edge.

---

### Exercise 2 — Soft edge (anti-aliasing)
```glsl
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{    
    float r = iResolution.y / 3.0;
    vec2 center = iResolution.xy / 2.0;
    float c = smoothstep(r - 2.0, r, length(fragCoord - center));
    fragColor = vec4(c, c, c, 1.0);
}
```
S-curve transition over 2px → smooth edge.

---

### Exercise 3 — Side-by-side comparison
```glsl
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{    
    float r = iResolution.y / 3.0;
    vec2 lc = vec2(iResolution.x * 0.25, iResolution.y * 0.5);
    vec2 rc = vec2(iResolution.x * 0.75, iResolution.y * 0.5);
    float left = step(r, length(fragCoord - lc));
    float right = smoothstep(r - 2.0, r, length(fragCoord - rc));
    float c = mix(left, right, step(0.5, fragCoord.x / iResolution.x));
    fragColor = vec4(c, c, c, 1.0);
}
```
Two circles, two centers. Left: hard edge (`step`). Right: soft edge (`smoothstep`). Screen-space split with `mix`.

---

## Concepts learned

| Function | What it does |
|----------|-------------|
| `length(v)` | Distance from a point to the origin — core of every SDF |
| `step(edge, x)` | Hard threshold: x < edge → 0, x ≥ edge → 1 |
| `smoothstep(e0, e1, x)` | S-curve interpolation between two edges — the AA standard. Requires e0 < e1 |
| `mix(a, b, t)` | Linear interpolation a→b by weight t. t=0 → a, t=1 → b |

## Key insight
GPU runs all pixels in parallel — `if/else` causes warp divergence and hurts performance. Replace branching logic with math: `step`, `mix`, multiply by a mask.

---

## Up next
**SDF (Signed Distance Field)** — the foundation of all 2D shapes in shader.
