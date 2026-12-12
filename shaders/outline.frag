void MAIN()
{
    BASE_COLOR = uOutlineColor;
    SPECULAR_AMOUNT = 0.0;
    ROUGHNESS = 1.0;
    METALNESS = 0.0;
}

void AMBIENT_LIGHT()
{
}

void DIRECTIONAL_LIGHT()
{
}

void SPECULAR_LIGHT()
{
}

void POST_PROCESS()
{
    COLOR_SUM = uOutlineColor;
}
