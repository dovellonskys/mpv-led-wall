//!HOOK OUTPUT
//!BIND HOOKED
//!DESC LED WALL RGB - Individual RGB emitters

#define LED_PITCH 8.0
#define LED_RADIUS 0.15
#define LED_GLOW 0.10
#define LED_BRIGHTNESS 1.35

float ledDot(vec2 p, vec2 center)
{
    float d = length(p - center);
    float aa = fwidth(d) * 1.5;

    return 1.0 - smoothstep(
        LED_RADIUS - aa,
        LED_RADIUS + aa,
        d
    );
}

vec4 hook()
{
    vec2 pixel = HOOKED_pos * HOOKED_size;

    vec2 cell = floor(pixel / LED_PITCH);
    vec2 local = fract(pixel / LED_PITCH) - 0.5;

    vec2 center = (cell + 0.5) * LED_PITCH / HOOKED_size;
    vec3 source = HOOKED_tex(center).rgb;

    // Tre emettitori RGB disposti a triangolo
    float red   = ledDot(local, vec2(-0.22, -0.15));
    float green = ledDot(local, vec2( 0.22, -0.15));
    float blue  = ledDot(local, vec2( 0.00,  0.25));

    float glowR = exp(-dot(local-vec2(-0.22,-0.15),local-vec2(-0.22,-0.15))*90.0);
    float glowG = exp(-dot(local-vec2( 0.22,-0.15),local-vec2( 0.22,-0.15))*90.0);
    float glowB = exp(-dot(local-vec2( 0.00, 0.25),local-vec2( 0.00, 0.25))*90.0);

    vec3 result = vec3(
        source.r * (red   + glowR * LED_GLOW),
        source.g * (green + glowG * LED_GLOW),
        source.b * (blue  + glowB * LED_GLOW)
    ) * LED_BRIGHTNESS;

    return vec4(result, 1.0);
}
