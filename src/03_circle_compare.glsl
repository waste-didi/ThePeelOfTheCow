void mainImage( out vec4 fragColor, in vec2 fragCoord )
{    
    float r = iResolution.y / 3.0;
    vec2 lc = vec2(iResolution.x * 0.25, iResolution.y * 0.5);
    vec2 rc = vec2(iResolution.x * 0.75, iResolution.y * 0.5);
    float left = step(r, length(fragCoord - lc));
    float right = smoothstep(r - 2.0, r, length(fragCoord - rc));
    float c = mix(left, right, step(0.5, fragCoord.x / iResolution.x));
    // Output to screen
    fragColor = vec4(c, c, c, 1.0);
}
