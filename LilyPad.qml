import QtQuick
import QtQuick3D

Node {
    id: root

    property url mesh: ""
    property real padScale: 160
    property real yaw: 0
    property Material padMaterial
    property Material outlineMaterial

    // Slightly larger copy, rendered from below, gives the pad an ink rim.
    Model {
        source: root.mesh
        y: -1.5
        eulerRotation.y: root.yaw
        scale: Qt.vector3d(root.padScale * 1.05,
                           root.padScale * 1.05,
                           root.padScale * 1.05)
        materials: [ root.outlineMaterial ]
    }

    Model {
        source: root.mesh
        eulerRotation.y: root.yaw
        scale: Qt.vector3d(root.padScale, root.padScale, root.padScale)
        materials: [ root.padMaterial ]
    }
}
