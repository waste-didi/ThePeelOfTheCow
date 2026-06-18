float sdBox(vec2 p, vec2 b)
{
    vec2 d = abs(p) - b;
    return min(max(d.x, d.y), 0.0) + length(max(d, 0.0));
}
float sdCircle(vec2 p, float r)
{
    return length(p) - r;
}
float unionOp(float f1, float f2)
{
    return min(f1, f2);
}
float intersectOp(float f1, float f2)
{
    return max(f1, f2);
}
float subtractOp(float f1, float f2)
{
    return max(f1, -f2); 
}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 a1 = vec2(iResolution.x / 6.0, iResolution.y / 2.0);
    vec2 a2 = vec2(iResolution.x / 2.0, iResolution.y / 2.0);
    vec2 a3 = vec2(iResolution.x * 5.0 / 6.0, iResolution.y / 2.0); 
    
    vec2 b = vec2(iResolution.x / 8.0, iResolution.y / 5.0);
    float r = iResolution.x / 7.0;
    
    float pulse = sin(iTime) * 0.5 + 0.5;
    float box1 = sdBox(fragCoord - a1, b * (1.0 - pulse));
    float circle1 = sdCircle(fragCoord - a1, r * pulse);
    float box2 = sdBox(fragCoord - a2, b * (1.0 - pulse));
    float circle2 = sdCircle(fragCoord - a2, r * pulse);
    float box3 = sdBox(fragCoord - a3, b * (1.0 - pulse));
    float circle3 = sdCircle(fragCoord - a3, r * pulse);

    float region = fragCoord.x / iResolution.x;
    float c;
    if (region < 0.33)
        c = smoothstep(0.0, 1.0, unionOp(box1, circle1));
    else if (region < 0.67)
        c = smoothstep(0.0, 1.0, intersectOp(box2, circle2));
    else
        c = smoothstep(0.0, 1.0, subtractOp(box3, circle3));
    // Output to screen
    fragColor = vec4(c, c, c, 1.0);
}
