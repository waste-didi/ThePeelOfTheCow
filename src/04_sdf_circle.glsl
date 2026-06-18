float sdCircle(vec2 p, float r)
{
    return length(p) - r;
}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 center = iResolution.xy / 2.0;
    float c = smoothstep(0.0, 2.0, sdCircle(fragCoord - center, 30.0));
    // Output to screen
    fragColor = vec4(c, c, c, 1.0);
}
