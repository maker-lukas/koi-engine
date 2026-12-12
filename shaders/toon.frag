SHARED_VARS {
    float textureDetail;
};

void MAIN()
{
    vec3 baseCol = uBase.rgb;
    SHARED.textureDetail = 1.0;

    if (useBaseColorMap) {
        vec3 tex = texture(baseColorMap, UV0).rgb;
        float luma = dot(tex, vec3(0.299, 0.587, 0.114));
        SHARED.textureDetail = clamp(mix(1.0, luma * 1.9, uTextureDetail), 0.0, 1.4);
        baseCol *= SHARED.textureDetail;
    }

    if (uVein.a > 0.0) {
        vec2 d = VAR_WORLD_POSITION.xz - MODEL_MATRIX[3].xz;
        float modelScale = length(MODEL_MATRIX[0].xyz);
        float r = length(d) / max(modelScale * uVeinRadius, 0.0001);
        float a = atan(d.y, d.x);

        // Thin radial lines, faded at the stem and the outer rim.
        float spoke = abs(fract(a * uVeinCount / 6.2831853 + 0.5) - 0.5) * 2.0;
        float line = 1.0 - smoothstep(0.0, uVeinWidth, spoke);
        line *= smoothstep(0.05, 0.12, r) * (1.0 - smoothstep(0.7, 1.0, r));

        baseCol = mix(baseCol, uVein.rgb, clamp(line * uVeinStrength, 0.0, 1.0));
    }

    BASE_COLOR = vec4(baseCol, 1.0);
    SPECULAR_AMOUNT = 0.0;
    ROUGHNESS = 1.0;
    METALNESS = 0.0;
}

void AMBIENT_LIGHT()
{
}

void DIRECTIONAL_LIGHT()
{
    vec3 n = normalize(NORMAL);
    vec3 v = normalize(VIEW_VECTOR);

    float ndl = dot(n, TO_LIGHT_DIR);
    float litAmount = smoothstep(uThreshold - uSoftness,
                                 uThreshold + uSoftness, ndl);

    vec3 color = mix(uShadow.rgb * SHARED.textureDetail, BASE_COLOR.rgb, litAmount);
    color += uAmbient.rgb * BASE_COLOR.rgb;

    float edge = pow(1.0 - max(dot(n, v), 0.0), uLinePower);
    color = mix(color, uLine.rgb, clamp(edge * uLineStrength, 0.0, 1.0));

    if (uRim.a > 0.0)
        color += uRim.rgb * pow(1.0 - max(dot(n, v), 0.0), uRimPower)
                 * uRimStrength * litAmount;

    if (uSpecular.a > 0.0) {
        vec3 h = normalize(TO_LIGHT_DIR + v);
        float spec = pow(max(dot(n, h), 0.0), uSpecularPower);
        color += uSpecular.rgb * spec * uSpecularStrength * litAmount;
    }

    DIFFUSE += color;
}
