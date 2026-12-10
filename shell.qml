import QtQuick
import Quickshell
import Quickshell.Wayland

ShellRoot {
    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: root

            required property var modelData
            screen: modelData

            anchors {
                top: true
                bottom: true
                left: true
                right: true
            }

            color: "transparent"
            exclusionMode: ExclusionMode.Ignore
            focusable: false

            WlrLayershell.layer: WlrLayer.Background
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
            WlrLayershell.namespace: "koi"

            ShaderEffect {
                id: effect
                anchors.fill: parent

                property color color: "#0b1f2a"

                property real time: 0
                property vector2d resolution: Qt.vector2d(width, height)

                FrameAnimation {
                    running: true
                    onTriggered: effect.time += frameTime
                }

                fragmentShader: Qt.resolvedUrl("shaders/pond.frag.qsb")
            }

            Koi {
                id: koi
                anchors.fill: parent
            }

            FrameAnimation {
                running: true
                onTriggered: koi.step(frameTime)
            }
        }
    }
}