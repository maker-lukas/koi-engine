import QtQuick
import QtQuick3D

Node {
    id: root
    objectName: "Root"

    property var joints: [bone, bone_001, bone_002, bone_003, bone_004, bone_005, bone_006, bone_007, bone_008, bone_009, bone_010, bone_011]
    property bool showOutline: true

    // Resources
    ToonMaterial {
        id: red_material
        objectName: "red"
        base: "#e70a25"
        shadow: "#9a001c"
        ambient: "#0a1414"
        rim: "#d6ecff"
        rimPower: 3.0
        rimStrength: 0.12
    }
    ToonMaterial {
        id: white_material
        objectName: "White"
        base: "#ffffff"
        shadow: "#b8c8e6"
        ambient: "#0a1414"
        rim: "#d6ecff"
        rimPower: 3.0
        rimStrength: 0.12
    }
    ToonMaterial {
        id: eyes_material
        objectName: "Eyes"
        base: "#424242"
        shadow: "#2b2b2b"
        ambient: "#0a1414"
    }
    ToonMaterial {
        id: silver_material
        objectName: "Silver"
        base: "#fcffdd"
        ambient: "#0a1414"
        rim: "#d6ecff"
        rimPower: 3.0
        rimStrength: 0.12
    }
    OutlineMaterial {
        id: outline_material
        objectName: "Outline"
        outlineWidth: 0.06
        outlineColor: "#160707"
    }
    Skin {
        id: skin
        joints: [
            bone,
            bone_001,
            bone_002,
            bone_003,
            bone_004,
            bone_005,
            bone_006,
            bone_007,
            bone_008,
            bone_009,
            bone_010,
            bone_011
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-6.73284e-10, 1, 2.81457e-07, 0, -1, -6.73284e-10, 3.25445e-17, 0, 1.895e-16, -2.81457e-07, 1, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73284e-10, 1, 2.81457e-07, 2.77556e-17, -1, -6.73284e-10, 3.25444e-17, -0.450852, 1.895e-16, -2.81457e-07, 1, -1.32349e-23, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73283e-10, 1, 2.81457e-07, 1.11022e-16, -1, -6.73283e-10, 3.25445e-17, -0.901704, 1.895e-16, -2.81457e-07, 1, -3.18927e-23, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73283e-10, 1, 2.81457e-07, 5.55112e-17, -1, -6.73283e-10, 3.25445e-17, -1.35256, 1.895e-16, -2.81457e-07, 1, -4.73317e-30, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73283e-10, 1, 2.81457e-07, -4.76039e-30, -1, -6.73283e-10, 3.25444e-17, -1.80341, 1.895e-16, -2.81457e-07, 1, -1.08458e-23, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73283e-10, 1, 2.81457e-07, 4.44089e-16, -1, -6.73283e-10, 3.25445e-17, -2.25426, 1.895e-16, -2.81457e-07, 1, -1.1792e-22, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73284e-10, 1, 2.81457e-07, -5.55112e-16, -1, -6.73284e-10, 3.25444e-17, -2.70511, 1.895e-16, -2.81457e-07, 1, 1.60013e-22, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73284e-10, 1, 2.81457e-07, -4.44089e-16, -1, -6.73284e-10, 3.25444e-17, -3.15596, 1.895e-16, -2.81457e-07, 1, 5.28447e-23, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73284e-10, 1, 2.81457e-07, -1.55431e-15, -1, -6.73284e-10, 3.25444e-17, -3.60681, 1.895e-16, -2.81457e-07, 1, 4.23422e-22, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73284e-10, 1, 2.81457e-07, -1.07109e-29, -1, -6.73284e-10, 3.25444e-17, -4.05767, 1.895e-16, -2.81457e-07, 1, -9.10135e-24, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73284e-10, 1, 2.81457e-07, -1.1901e-29, -1, -6.73284e-10, 3.25444e-17, -4.50852, 1.895e-16, -2.81457e-07, 1, -9.10135e-24, 0, 0, 0, 1),
            Qt.matrix4x4(-6.73283e-10, 1, 2.81457e-07, 2.66454e-15, -1, -6.73283e-10, 3.25444e-17, -4.95937, 1.895e-16, -2.81457e-07, 1, -7.26724e-22, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: armature
        objectName: "Armature"
        Model {
            id: koi_outline
            objectName: "KoiOutline"
            source: "meshes/koi_002_mesh.mesh"
            skin: skin
            visible: root.showOutline
            materials: [
                outline_material,
                outline_material,
                outline_material,
                outline_material
            ]
        }
        Model {
            id: koi_002
            objectName: "Koi.002"
            source: "meshes/koi_002_mesh.mesh"
            skin: skin
            materials: [
                red_material,
                white_material,
                eyes_material,
                silver_material
            ]
        }
        Node {
            id: bone
            objectName: "Bone"
            rotation: Qt.quaternion(0.707107, 9.951e-08, -9.951e-08, 0.707107)
            scale: Qt.vector3d(1, 1, 1)
            Node {
                id: bone_001
                objectName: "Bone.001"
                position: Qt.vector3d(0, 0.450852, 0)
                rotation: Qt.quaternion(1, -1.04517e-23, 0, -2.77556e-17)
                Node {
                    id: bone_002
                    objectName: "Bone.002"
                    position: Qt.vector3d(2.77556e-17, 0.450852, -5.4229e-24)
                    rotation: Qt.quaternion(1, -1.24356e-23, -2.84217e-14, -5.55112e-17)
                    Node {
                        id: bone_003
                        objectName: "Bone.003"
                        position: Qt.vector3d(1.32349e-23, 0.450852, 1.25902e-23)
                        rotation: Qt.quaternion(1, 1.70412e-23, 2.84217e-14, 2.77556e-17)
                        Node {
                            id: bone_004
                            objectName: "Bone.004"
                            position: Qt.vector3d(5.55112e-17, 0.450852, -6.06761e-24)
                            rotation: Qt.quaternion(1, -3.17183e-24, 0, 2.3006e-24)
                            Node {
                                id: bone_005
                                objectName: "Bone.005"
                                position: Qt.vector3d(-3.05262e-30, 0.450852, 5.32802e-24)
                                rotation: Qt.quaternion(1, -1.77283e-23, -2.84217e-14, -8.32667e-17)
                                Node {
                                    id: bone_006
                                    objectName: "Bone.006"
                                    position: Qt.vector3d(5.29396e-23, 0.450852, 2.99585e-23)
                                    rotation: Qt.quaternion(1, 5.145e-23, 0, 1.94289e-16)
                                    Node {
                                        id: bone_007
                                        objectName: "Bone.007"
                                        position: Qt.vector3d(1.11022e-16, 0.450852, -1.09407e-23)
                                        rotation: Qt.quaternion(1, -2.7356e-23, 0, -5.55112e-17)
                                        Node {
                                            id: bone_008
                                            objectName: "Bone.008"
                                            position: Qt.vector3d(-2.22045e-16, 0.450852, 8.16087e-23)
                                            rotation: Qt.quaternion(1, 5.60803e-23, 0, 1.66533e-16)
                                            Node {
                                                id: bone_009
                                                objectName: "Bone.009"
                                                position: Qt.vector3d(-1.05879e-22, 0.450852, 2.3891e-23)
                                                rotation: Qt.quaternion(1, -4.94939e-23, 0, -1.94289e-16)
                                                Node {
                                                    id: bone_010
                                                    objectName: "Bone.010"
                                                    position: Qt.vector3d(-2.56164e-30, 0.450852, 6.35957e-23)
                                                    rotation: Qt.quaternion(1, 3.44562e-24, 0, 2.3006e-24)
                                                    Node {
                                                        id: bone_011
                                                        objectName: "Bone.011"
                                                        position: Qt.vector3d(-2.56164e-30, 0.450852, 5.93673e-23)
                                                        rotation: Qt.quaternion(1, -6.44079e-23, 0, -2.498e-16)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // Animations:
}
