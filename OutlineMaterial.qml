import QtQuick
import QtQuick3D

CustomMaterial {
    id: mat

    property real outlineWidth: 0.035
    property color outlineColor: "#160707"

    property real uOutlineWidth: outlineWidth
    property color uOutlineColor: outlineColor

    shadingMode: CustomMaterial.Shaded
    vertexShader: "shaders/outline.vert"
    fragmentShader: "shaders/outline.frag"
    cullMode: Material.FrontFaceCulling
}
