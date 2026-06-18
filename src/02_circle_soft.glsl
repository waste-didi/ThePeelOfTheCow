void mainImage( out vec4 fragColor, in vec2 fragCoord )
{    
    float r = iResolution.y / 3.0;
    vec2 center = iResolution.xy / 2.0;
    float c = smoothstep(r - 2.0, r, length(fragCoord - center));
    // Output to screen
    fragColor = vec4(c, c, c, 1.0);
}
