void MAIN()
{
    // Inverted hull: push the duplicate out along its normals. The engine
    // still applies the model's skinning afterwards, so the outline follows
    // the fish pose.
    VERTEX += normalize(NORMAL) * uOutlineWidth;
}
