//!HOOK OUTPUT
//!BIND HOOKED
//!DESC LED WALL - RGB circular emitters

#define LED_PITCH 8.0
#define LED_RADIUS 0.39
#define LED_GLOW 0.16
#define LED_BRIGHTNESS 1.25

vec4 hook()
{
    vec2 pixel = HOOKED_pos * HOOKED_size;

    // Individua la cella LED
    vec2 cell = floor(pixel / LED_PITCH);
    vec2 local = fract(pixel / LED_PITCH) - 0.5;

    // Campiona il video al centro di ogni LED
    vec2 center = (cell + 0.5) * LED_PITCH / HOOKED_size;
    vec4 color = HOOKED_tex(center);

    // LED circolare
    float radius = length(local);
    float edge = fwidth(radius) * 1.5;

    float dotMask = 1.0 - smoothstep(
        LED_RADIUS - edge,
        LED_RADIUS + edge,
        radius
    );

    // Alone luminoso
    float glow = exp(-radius * radius * 13.0) * LED_GLOW;

    vec3 result = color.rgb * (dotMask * LED_BRIGHTNESS + glow);

    return vec4(result, color.a);
}
