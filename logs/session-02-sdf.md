# Session 02 — SDF and Boolean Operations
**Platform:** Shadertoy · **Language:** GLSL · **Topic:** Signed Distance Fields

---

## Exercises

### Exercise 1 — sdCircle as a real SDF
```glsl
float sdCircle(vec2 p, float r)
{
    return length(p) - r;
}
```
Returns signed distance, not a 0/1 mask. First attempt used `step` inside the SDF function — corrected to return pure distance. Negative inside, 0 on boundary, positive outside.

---

### Exercise 2 — sdBox, derived from first principles
```glsl
float sdBox(vec2 p, vec2 b)
{
    vec2 d = abs(p) - b;
    return min(max(d.x, d.y), 0.0) + length(max(d, 0.0));
}
```
Worked through several wrong versions before deriving the correct formula independently:
1. `step`-based version — returns 0/1, not a distance
2. Manhattan-distance addition (`d.x + d.y`) — wrong for corners, should be pythagorean
3. Single-axis `max(d.x, d.y)` — correct for interior, wrong for corner exterior (drops one axis)

**Key insight:** at a corner exterior, the nearest point on the box is a *vertex*, so both axes contribute via `length()` (pythagorean distance). At an edge exterior, the nearest point is on that edge, so only one axis contributes — the other is clamped to 0 via `max(d, 0.0)`. Interior distance is the *least negative* (closest-to-zero) of the two axes, via `min(max(d.x, d.y), 0.0)`.

---

### Exercise 3 — boolean operations, side by side
```glsl
float unionOp(float f1, float f2)     { return min(f1, f2); }
float intersectOp(float f1, float f2) { return max(f1, f2); }
float subtractOp(float f1, float f2)  { return max(f1, -f2); }
```
Three screen regions (left/mid/right), each showing a circle and box combined with a different boolean op. Animated with `iTime` — box and circle sizes pulse inversely via `sin(iTime)*0.5+0.5`, making the boolean interactions visible as the shapes grow/shrink and overlap differently over time.

Region split done with `if`/`else if` on `fragCoord.x / iResolution.x` — large screen-space branching is fine, unlike branching near a shape edge.

---

## Concepts learned

| Concept | Detail |
|---------|--------|
| SDF vs `step` | `step` collapses to 0/1, losing distance info. SDF returns the continuous signed distance — negative inside, positive outside. |
| Box SDF corner vs edge | Corner exterior needs `length()` (pythagorean) since the nearest point is a vertex. Edge exterior needs only one axis — the other is clamped to 0. |
| Component-wise functions | `abs()`, `max()` on `vec2` operate per-component. `length()` is the exception — collapses to one float. |
| Boolean ops | union = `min`, intersect = `max`, subtract = `max(f1, -f2)`. Union is an exact SDF; intersect/subtract are approximate (sign is correct, magnitude isn't always exact distance). |
| `iTime` | Built-in seconds-elapsed uniform. `sin(iTime)*0.5+0.5` gives a smooth 0–1 oscillation for animating size, position, or color. |
| `if` for region splits | Branching is costly near shape boundaries (per-pixel divergence) but fine for large screen-space regions where neighboring pixels mostly agree. |

---

## Up next
Animation with sin/cos, then noise (Perlin / FBM) — building toward organic texture and the sketch effect.
