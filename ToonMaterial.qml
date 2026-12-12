import QtQuick
import QtQuick3D

CustomMaterial {
    id: mat

    property color base: "white"
    property color shadow: "transparent"
    property color ambient: "transparent"

    // Cel-shading terminator. Smaller softness = harder edge.
    property real threshold: 0.1
    property real softness: 0.01

    // Optional anime rim light. Transparent = off.
    property color rim: "transparent"
    property real rimPower: 3.0
    property real rimStrength: 0.2

    // Optional painted specular highlight. Transparent = off.
    property color specular: "transparent"
    property real specularPower: 24
    property real specularStrength: 0.4

    // Dark silhouette edge, drawn inside the surface like an ink line.
    // Transparent = derive a dark version of `base`.
    property color line: "transparent"
    property real linePower: 4.0
    property real lineStrength: 0.45

    // Optional base-color texture. Off = flat color, like the koi.
    property url baseColorSource: ""
    property bool useBaseColorMap: false
    property real textureDetail: 0.5

    // Optional radial veins, useful for a stylized lily pad.
    // veinRadius is a fraction of the model's local radius.
    property color vein: "transparent"
    property real veinCount: 10
    property real veinRadius: 0.45
    property real veinStrength: 0.35
    property real veinWidth: 0.06

    readonly property color derivedShadow: {
        const h = base.hslHue < 0 ? 0 : base.hslHue
        return Qt.hsla((h + 0.97) % 1,
                       Math.min(1, base.hslSaturation * 1.1 + 0.05),
                       base.hslLightness * 0.65, 1)
    }
    readonly property color derivedLine: Qt.rgba(base.r * 0.22,
                                                 base.g * 0.22,
                                                 base.b * 0.22, 1)

    property color uBase: base
    property color uShadow: shadow.a > 0 ? shadow : derivedShadow
    property color uAmbient: ambient
    property color uRim: rim
    property color uLine: line.a > 0 ? line : derivedLine
    property color uSpecular: specular
    property real uThreshold: threshold
    property real uSoftness: softness
    property real uRimPower: rimPower
    property real uRimStrength: rimStrength
    property real uSpecularPower: specularPower
    property real uSpecularStrength: specularStrength
    property real uLinePower: linePower
    property real uLineStrength: lineStrength
    property real uTextureDetail: textureDetail
    property color uVein: vein
    property real uVeinCount: veinCount
    property real uVeinRadius: veinRadius
    property real uVeinStrength: veinStrength
    property real uVeinWidth: veinWidth

    property TextureInput baseColorMap: TextureInput {
        enabled: mat.useBaseColorMap && mat.baseColorSource.toString() !== ""
        texture: Texture {
            source: mat.baseColorSource
            generateMipmaps: true
            mipFilter: Texture.Linear
        }
    }

    shadingMode: CustomMaterial.Shaded
    fragmentShader: "shaders/toon.frag"
    cullMode: CustomMaterial.NoCulling
}
