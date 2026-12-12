void MAIN()
{
    BASE_COLOR = vec4(1.0, 1.0, 1.0, 1.0);
    SPECULAR_AMOUNT = 0.0;
    ROUGHNESS = 1.0;
    METALNESS = 0.0;
}

void AMBIENT_LIGHT()
{
}

void DIRECTIONAL_LIGHT()
{
    float halfLambert = dot(normalize(NORMAL), TO_LIGHT_DIR) * 0.5 + 0.5;
    float litAmount = smoothstep(uThreshold - uSoftness, uThreshold + uSoftness, halfLambert);

    vec3 baseCol = vec3(uBase.x, uBase.y, uBase.z);
    vec3 shadowCol = vec3(uShadow.x, uShadow.y, uShadow.z);

    DIFFUSE += shadowCol * (1.0 - litAmount) + baseCol * litAmount;
}