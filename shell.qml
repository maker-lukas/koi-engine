import QtQuick
import QtQuick3D
import QtQuick3D.Helpers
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

            Rectangle {
                anchors.fill: parent
                color: "#0e4a66"
            }

            View3D {
                id: view

                anchors.fill: parent
                environment: SceneEnvironment {
                    backgroundMode: SceneEnvironment.Transparent
                    antialiasingMode: SceneEnvironment.MSAA
                    antialiasingQuality: SceneEnvironment.VeryHigh
                }
                PerspectiveCamera {
                    id: cam
                    position: Qt.vector3d(0, 773, 207)
                    eulerRotation.x: -75
                }
                DirectionalLight { eulerRotation.x: -50 }

                readonly property real unitsPerPx: 924 / height

                Model {
                    y: -160
                    eulerRotation.x: -90
                    geometry: GridGeometry {
                        horizontalLines: 41
                        verticalLines: 41
                        horizontalStep: 100
                        verticalStep: 100
                    }
                    materials: [
                        DefaultMaterial {
                            lighting: DefaultMaterial.NoLighting
                            diffuseColor: "#1e6f8d"
                        }
                    ]
                }

                ToonMaterial {
                    id: lilyPadMaterial

                    base: "#5c8f3f"
                    shadow: "#24421d"
                    ambient: "#0a1414"

                    useBaseColorMap: true
                    baseColorSource: "lily/maps/textureData.jpg"
                    textureDetail: 0.7

                    vein: "#2d4a1e"
                    veinCount: 11
                    veinRadius: 0.45
                    veinStrength: 0.4
                    veinWidth: 0.055

                    rim: "#b9e39a"
                    rimPower: 3.0
                    rimStrength: 0.12

                    lineStrength: 0.75
                    linePower: 3.5
                }

                DefaultMaterial {
                    id: lilyOutlineMaterial
                    lighting: DefaultMaterial.NoLighting
                    diffuseColor: "#1b3a17"
                    cullMode: Material.NoCulling
                }

                // Upper-left cluster
                LilyPad {
                    mesh: "lily/meshes/mesh_0_004_mesh.mesh"
                    position: Qt.vector3d(-642.7, 120, -259.1)
                    padScale: 158
                    yaw: 15
                    padMaterial: lilyPadMaterial
                    outlineMaterial: lilyOutlineMaterial
                }
                LilyPad {
                    mesh: "lily/meshes/mesh_0_003_mesh.mesh"
                    position: Qt.vector3d(-542.3, 120, -325.2)
                    padScale: 90
                    yaw: 125
                    padMaterial: lilyPadMaterial
                    outlineMaterial: lilyOutlineMaterial
                }
                LilyPad {
                    mesh: "lily/meshes/mesh_0_004_mesh.mesh"
                    position: Qt.vector3d(-638.2, 120, -101.7)
                    padScale: 80
                    yaw: 250
                    padMaterial: lilyPadMaterial
                    outlineMaterial: lilyOutlineMaterial
                }
                // Upper-right cluster
                LilyPad {
                    mesh: "lily/meshes/mesh_0_003_mesh.mesh"
                    position: Qt.vector3d(642.7, 120, -259.1)
                    padScale: 148
                    yaw: 75
                    padMaterial: lilyPadMaterial
                    outlineMaterial: lilyOutlineMaterial
                }
                LilyPad {
                    mesh: "lily/meshes/mesh_0_004_mesh.mesh"
                    position: Qt.vector3d(665.0, 120, -118.3)
                    padScale: 90
                    yaw: 200
                    padMaterial: lilyPadMaterial
                    outlineMaterial: lilyOutlineMaterial
                }
                // Lower-left cluster
                LilyPad {
                    mesh: "lily/meshes/mesh_0_004_mesh.mesh"
                    position: Qt.vector3d(-525.5, 120, 270.1)
                    padScale: 148
                    yaw: 110
                    padMaterial: lilyPadMaterial
                    outlineMaterial: lilyOutlineMaterial
                }
                LilyPad {
                    mesh: "lily/meshes/mesh_0_003_mesh.mesh"
                    position: Qt.vector3d(-426.8, 120, 342.0)
                    padScale: 88
                    yaw: 235
                    padMaterial: lilyPadMaterial
                    outlineMaterial: lilyOutlineMaterial
                }
                LilyPad {
                    mesh: "lily/meshes/mesh_0_004_mesh.mesh"
                    position: Qt.vector3d(-618.6, 120, 160.1)
                    padScale: 80
                    yaw: 20
                    padMaterial: lilyPadMaterial
                    outlineMaterial: lilyOutlineMaterial
                }
                // Lower-right cluster
                LilyPad {
                    mesh: "lily/meshes/mesh_0_003_mesh.mesh"
                    position: Qt.vector3d(525.5, 120, 270.1)
                    padScale: 152
                    yaw: 160
                    padMaterial: lilyPadMaterial
                    outlineMaterial: lilyOutlineMaterial
                }
                LilyPad {
                    mesh: "lily/meshes/mesh_0_004_mesh.mesh"
                    position: Qt.vector3d(623.8, 120, 166.9)
                    padScale: 85
                    yaw: 290
                    padMaterial: lilyPadMaterial
                    outlineMaterial: lilyOutlineMaterial
                }

                Koi3D {
                    id: koi3d
                    spine: koi.pose
                    camera: cam
                    viewSize: Qt.size(view.width, view.height)
                    bodyLen: koi.bodyLen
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
