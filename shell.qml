import QtQuick
import QtQuick3D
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

            View3D {
                id: view
                anchors.fill: parent
                environment: SceneEnvironment { backgroundMode: SceneEnvironment.Transparent }

                PerspectiveCamera {
                    position: Qt.vector3d(0, 773, 207)      // high up, slightly south
                    eulerRotation.x: -75                    // almost top-down; lower = more side view
                }
                DirectionalLight { eulerRotation.x: -50 }

                readonly property real unitsPerPx: 924 / height     // rough pixel -> 3D units

                Koi3D {
                    spine: koi.spine
                    area: Qt.size(root.width, root.height)
                    unitsPerPx: view.unitsPerPx
                    segLen: koi.segLen
                }
            }

            Koi {
                id: koi
                anchors.fill: parent
                margin: 100
                topMargin: margin + 30
                visible: false
            }

            FrameAnimation {
                running: true
                onTriggered: koi.step(frameTime)
            }
        }
    }
}