import QtQuick
import QtQuick3D

Node {
    id: root
    objectName: "Root"

    property var joints: [bone, bone_001, bone_002, bone_003, bone_004, bone_005, bone_006, bone_007, bone_008, bone_009, bone_010, bone_011]

    // Resources
    PrincipledMaterial {
        id: defaultMaterial_material
        objectName: "DefaultMaterial"
        metalness: 1
        roughness: 1
        alphaMode: PrincipledMaterial.Opaque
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
            Qt.matrix4x4(-1.77913e-09, 1, 5.1877e-07, -8.7507e-11, -1, 1.1743e-07, 6.21404e-14, -0.0491853, 9.22958e-16, -5.18769e-07, 1, 4.5396e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.1877e-07, -8.75065e-11, -1, 1.1743e-07, 6.21404e-14, -1.13812, 9.22958e-16, -5.18769e-07, 1, 4.53958e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.18769e-07, -8.75074e-11, -1, 1.1743e-07, 6.21404e-14, -2.22706, 9.22958e-16, -5.18769e-07, 1, 4.53962e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.18769e-07, -8.75056e-11, -1, 1.1743e-07, 6.21404e-14, -3.31599, 9.22958e-16, -5.18769e-07, 1, 4.5395e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.18769e-07, -8.75105e-11, -1, 1.1743e-07, 6.21404e-14, -4.40493, 9.22958e-16, -5.18769e-07, 1, 4.53974e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.18769e-07, -8.75096e-11, -1, 1.1743e-07, 6.21404e-14, -5.49387, 9.22958e-16, -5.18769e-07, 1, 4.5397e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.18769e-07, -8.75114e-11, -1, 1.1743e-07, 6.21404e-14, -6.5828, 9.22958e-16, -5.18769e-07, 1, 4.53974e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.18769e-07, -8.75105e-11, -1, 1.1743e-07, 6.21404e-14, -7.67174, 9.22958e-16, -5.18769e-07, 1, 4.53974e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.18769e-07, -8.75229e-11, -1, 1.1743e-07, 6.21404e-14, -8.76068, 9.22959e-16, -5.18769e-07, 1, 4.54042e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.18769e-07, -8.74927e-11, -1, 1.1743e-07, 6.21404e-14, -9.84961, 9.22957e-16, -5.18769e-07, 1, 4.53888e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.18769e-07, -8.75105e-11, -1, 1.1743e-07, 6.21404e-14, -10.9385, 9.22959e-16, -5.18769e-07, 1, 4.53994e-17, 0, 0, 0, 1),
            Qt.matrix4x4(-1.77913e-09, 1, 5.18769e-07, -8.75105e-11, -1, 1.1743e-07, 6.21404e-14, -12.0275, 9.22958e-16, -5.18769e-07, 1, 4.53962e-17, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: armature
        objectName: "Armature"
        Model {
            id: cube
            objectName: "Cube"
            source: "meshes/cube_002_mesh.mesh"
            skin: skin
            materials: [
                defaultMaterial_material
            ]
        }
        Node {
            id: bone
            objectName: "Bone"
            position: Qt.vector3d(-0.0491853, 0, 0)
            rotation: Qt.quaternion(0.707107, 1.83413e-07, -1.83413e-07, 0.707107)
            scale: Qt.vector3d(1, 1, 1)
            Node {
                id: bone_001
                objectName: "Bone.001"
                position: Qt.vector3d(1.11022e-16, 1.08894, -3.30872e-23)
                rotation: Qt.quaternion(1, 2.85831e-23, -2.64698e-23, -1.11014e-16)
                Node {
                    id: bone_002
                    objectName: "Bone.002"
                    position: Qt.vector3d(-2.77556e-17, 1.08894, 5.17089e-23)
                    rotation: Qt.quaternion(1, 1.30187e-22, 2.84217e-14, 1.1103e-16)
                    Node {
                        id: bone_003
                        objectName: "Bone.003"
                        position: Qt.vector3d(-2.77556e-17, 1.08894, -5.74789e-23)
                        rotation: Qt.quaternion(1, -7.51341e-23, -2.64698e-23, -1.11014e-16)
                        Node {
                            id: bone_004
                            objectName: "Bone.004"
                            position: Qt.vector3d(1.30451e-15, 1.08894, -5.91414e-22)
                            rotation: Qt.quaternion(1, 2.07483e-22, -2.64698e-23, 1.94297e-16)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bone_005
                                objectName: "Bone.005"
                                position: Qt.vector3d(-3.46945e-17, 1.08894, -3.42029e-22)
                                rotation: Qt.quaternion(1, 1.82214e-21, -2.84217e-14, -1.77635e-15)
                                Node {
                                    id: bone_006
                                    objectName: "Bone.006"
                                    position: Qt.vector3d(8.46545e-16, 1.08894, -8.20563e-22)
                                    rotation: Qt.quaternion(1, 1.28074e-22, -2.64698e-23, 8.06005e-21)
                                    Node {
                                        id: bone_007
                                        objectName: "Bone.007"
                                        position: Qt.vector3d(-4.16334e-17, 1.08894, -8.02789e-22)
                                        rotation: Qt.quaternion(1, 1.28074e-22, -2.64698e-23, 8.06005e-21)
                                        Node {
                                            id: bone_008
                                            objectName: "Bone.008"
                                            position: Qt.vector3d(-4.16334e-17, 1.08894, -8.2141e-22)
                                            rotation: Qt.quaternion(1, 5.07995e-22, -2.64698e-23, 3.60831e-16)
                                            Node {
                                                id: bone_009
                                                objectName: "Bone.009"
                                                position: Qt.vector3d(-4.16334e-17, 1.08894, 5.10132e-23)
                                                rotation: Qt.quaternion(1, -4.901e-22, -2.64698e-23, -7.77148e-16)
                                                Node {
                                                    id: bone_010
                                                    objectName: "Bone.010"
                                                    position: Qt.vector3d(-4.16334e-17, 1.08894, 1.68514e-21)
                                                    rotation: Qt.quaternion(1, 4.41387e-22, -2.64698e-23, 4.16342e-16)
                                                    Node {
                                                        id: bone_011
                                                        objectName: "Bone.011"
                                                        position: Qt.vector3d(-4.16334e-17, 1.08894, -1.07972e-21)
                                                        rotation: Qt.quaternion(1, 4.86644e-23, -2.64698e-23, 8.06005e-21)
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
