import QtQuick
import QtQuick3D

Node {
    id: root

    property var spine: []
    property var camera
    property size viewSize: Qt.size(1920, 1080)
    property real bodyLen: 200

    property real restAngle: Math.PI
    property vector3d bendAxis: Qt.vector3d(1, 0, 0)
    property real bendSign: -1

    property var rest: []
    property real modelLen: 1

    KoiRig { id: rig }

    function ground(px, py) {
        const a = camera.eulerRotation.x * Math.PI / 180
        const sa = Math.sin(a), ca = Math.cos(a)
        const th = Math.tan(camera.fieldOfView * Math.PI / 360)
        const u = (px / viewSize.width * 2 - 1) * th * viewSize.width / viewSize.height
        const v = (1 - py / viewSize.height * 2) * th
        const dy = Math.min(sa + v * ca, -1e-4)
        const t = -camera.position.y / dy
        return Qt.vector3d(camera.position.x + u * t, 0,
                           camera.position.z + (-ca + v * sa) * t)
    }

    function unitsPerPixel(p) {
        const o = ground(p.x, p.y)
        const gx = ground(p.x + 1, p.y)
        const gy = ground(p.x, p.y + 1)
        return (Math.hypot(gx.x - o.x, gx.z - o.z) + Math.hypot(gy.x - o.x, gy.z - o.z)) / 2
    }

    function qmul(a, b) {
        return Qt.quaternion(
            a.scalar*b.scalar - a.x*b.x - a.y*b.y - a.z*b.z,
            a.scalar*b.x + a.x*b.scalar + a.y*b.z - a.z*b.y,
            a.scalar*b.y - a.x*b.z + a.y*b.scalar + a.z*b.x,
            a.scalar*b.z + a.x*b.y - a.y*b.x + a.z*b.scalar)
    }
    function qaxis(v, angle) {
        const h = angle / 2, s = Math.sin(h)
        return Qt.quaternion(Math.cos(h), v.x * s, v.y * s, v.z * s)
    }
    function wrap(a) { return Math.atan2(Math.sin(a), Math.cos(a)) }

    Component.onCompleted: {
        const j = rig.joints
        rest = j.map(q => Qt.quaternion(q.rotation.scalar, q.rotation.x, q.rotation.y, q.rotation.z))
        let len = 0
        for (let i = 1; i < j.length; i++) len += j[i].position.length()
        modelLen = len
    }

    onSpineChanged: {
        if (!camera) return

        const j = rig.joints
        const n = j.length
        if (n < 2 || spine.length < n || rest.length < n) return

        const w = spine.map(p => ground(p.x, p.y))

        const k = unitsPerPixel(spine[Math.floor(n / 2)]) * bodyLen / modelLen
        scale = Qt.vector3d(k, k, k)
        position = w[0]

        let prev = 0
        for (let i = 0; i < n; i++) {
            const a = w[Math.min(i, n - 2)], b = w[Math.min(i + 1, n - 1)]
            const d = Math.atan2(b.z - a.z, b.x - a.x)
            if (i === 0) {
                eulerRotation.y = (restAngle - d) * 180 / Math.PI
                j[0].rotation = rest[0]
            } else {
                j[i].rotation = qmul(rest[i], qaxis(bendAxis, bendSign * wrap(d - prev)))
            }
            prev = d
        }
    }
}