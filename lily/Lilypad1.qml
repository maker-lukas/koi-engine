import QtQuick
import QtQuick3D

Node {
    id: root
    objectName: "Root"

    // Resources
    property url textureData: "maps/textureData.jpg"
    property url textureData7: "maps/textureData7.jpg"
    property url textureData9: "maps/textureData9.jpg"
    property url textureData11: "maps/textureData11.jpg"
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: root.textureData
    }
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: root.textureData7
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: root.textureData9
    }
    Texture {
        id: _3_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: root.textureData11
    }
    PrincipledMaterial {
        id: material_0_001_material
        objectName: "Material_0.001"
        baseColorMap: _0_texture
        metalnessMap: _1_texture
        roughnessMap: _1_texture
        metalness: 1
        roughness: 1
        normalMap: _2_texture
        emissiveMap: _3_texture
        emissiveFactor: Qt.vector3d(1, 1, 1)
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }

    // Nodes:
    Model {
        id: mesh_0_003
        objectName: "Mesh_0.003"
        source: "meshes/mesh_0_004_mesh.mesh"
        materials: [
            material_0_001_material
        ]
    }

    // Animations:
}
