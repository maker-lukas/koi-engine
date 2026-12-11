import QtQuick
import QtQuick3D

Node {
    id: root

    property var spine: []
    property size area: Qt.size(1920, 1080)
    property real unitsPerPx: 1
    property real segLen: 18

    property real restAngle: Math.PI
    property vector3d bendAxis: Qt.vector3d(1, 0, 0)
    property real bendSign: -1

    property var rest: []
    property real modelLen: 1

    KoiRig { id: rig }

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
        const j = rig.joints
        const n = j.length
        if (n < 2 || spine.length < n || rest.length < n) return

        const k = (n - 1) * segLen * unitsPerPx / modelLen
        scale = Qt.vector3d(k, k, k)
        position = Qt.vector3d((spine[0].x - area.width / 2) * unitsPerPx, 0,
                               (spine[0].y - area.height / 2) * unitsPerPx)

        let prev = 0
        for (let i = 0; i < n; i++) {
            const a = spine[Math.min(i, n - 2)], b = spine[Math.min(i + 1, n - 1)]
            const d = Math.atan2(b.y - a.y, b.x - a.x)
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