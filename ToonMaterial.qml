import QtQuick
import QtQuick3D

CustomMaterial {
    property color base: "white"
    property color shadow: "transparent"
    property real threshold: 0.5
    property real softness: 0.02

    readonly property color derivedShadow: {
        const h = base.hslHue < 0 ? 0 : base.hslHue
        return Qt.hsla((h + 0.97) % 1,
                       Math.min(1, base.hslSaturation * 1.1 + 0.05),
                       base.hslLightness * 0.7, 1)
    }

    property color uBase: base
    property color uShadow: shadow.a > 0 ? shadow : derivedShadow
    property real uThreshold: threshold
    property real uSoftness: softness

    shadingMode: CustomMaterial.Shaded
    fragmentShader: "shaders/toon.frag"
    cullMode: CustomMaterial.NoCulling
}