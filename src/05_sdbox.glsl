float sdBox(vec2 p, vec2 b)
{
    vec2 d = abs(p) - b;
    return min(max(d.x, d.y), 0.0) + length(max(d, 0.0));
}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 center = iResolution.xy / 2.0;
    float c = smoothstep(0.0, 1.0, sdBox(fragCoord - center, vec2(iResolution.x / 4.0, 30.0)));
    // Output to screen
    fragColor = vec4(c, c, c, 1.0);
}
