import QtQuick

Item {
    id: koi

    property int segments: 12
    property real scale: 1.3
    property real segLen: 18 * scale
    property real maxRadius: 12 * scale
    readonly property var widthProfile:
        [0.55, 0.85, 1.0, 1.0, 0.92, 0.8, 0.65, 0.5, 0.4, 0.3, 0.22, 0.15]

    property real speed: 100
    property real yawAmount: 0
    property real margin: 100
    property real topMargin: margin

    property real strouhal: 0.3
    property real waveScale: 1.0
    property real bodyFlow: 0.35
    property real recoil: 0.8

    property real turnDamp: 0.7
    property real turnLean: 0.3

    readonly property real bodyLen: (segments - 1) * segLen
    readonly property real swimFreq: 2 * Math.PI * strouhal * speed / (0.2 * bodyLen)
    readonly property real waveLag: 2 * Math.PI / (segments - 1)

    property real time: 0
    property real phase: 0
    property real bend: 0
    property real hx: 0
    property real hy: 0
    property real heading: 0
    property var spine: []

    function init() {
        hx = width / 2
        hy = height / 2
        const s = []
        for (let i = 0; i < segments; i++)
            s.push({ x: hx - i * segLen, y: hy })
        spine = s
    }

    function step(dt) {
        if (width <= 0 || height <= 0) return
        if (spine.length === 0) init()

        time += dt
        phase += swimFreq * dt

        let turn = Math.sin(time * 0.7) * 0.8 + Math.sin(time * 1.9 + 2.0) * 0.4

        const m = margin
        const mt = topMargin
        let ax = 0, ay = 0
        if (hx < m) ax += (m - hx) / m
        if (hx > width - m) ax -= (hx - (width - m)) / m
        if (hy < mt) ay += (mt - hy) / mt
        if (hy > height - m) ay -= (hy - (height - m)) / m
        if (ax !== 0 || ay !== 0) {
            const want = Math.atan2(ay, ax)
            const d = Math.atan2(Math.sin(want - heading), Math.cos(want - heading))
            turn += d * 3 * Math.min(1, Math.hypot(ax, ay))
        }

        const target = Math.max(-1, Math.min(1, turn / 1.2))
        bend += (target - bend) * Math.min(1, dt * 3)

        heading += turn * dt
        const yaw = Math.sin(phase) * yawAmount
        hx += Math.cos(heading + yaw) * speed * dt
        hy += Math.sin(heading + yaw) * speed * dt

        const s = spine
        s[0] = { x: hx, y: hy }
        for (let i = 1; i < s.length; i++) {
            const dx = s[i].x - s[i - 1].x
            const dy = s[i].y - s[i - 1].y
            const len = Math.hypot(dx, dy) || 1
            s[i] = { x: s[i - 1].x + dx / len * segLen,
                     y: s[i - 1].y + dy / len * segLen }
        }
        spine = s.slice()   // new array -> emits spineChanged for bindings
        canvas.requestPaint()
    }

    function envelope(x) {
        const fish = 0.02 - 0.0825 * x + 0.1625 * x * x
        const even = 0.04 + 0.06 * x
        return fish * (1 - bodyFlow) + even * bodyFlow
    }

    Canvas {
        id: canvas
        anchors.fill: parent

        onPaint: {
            const ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)
            const s = koi.spine
            const n = s.length
            if (n < 3) return

            const env = []
            const offs = []
            for (let i = 0; i < n; i++) {
                const x = i / (n - 1)
                env.push(koi.envelope(x) * koi.bodyLen * koi.waveScale)
                offs.push(Math.sin(koi.phase - i * koi.waveLag) * env[i])
            }

            let wsum = 0, msum = 0
            for (let i = 0; i < n; i++) {
                const w = koi.widthProfile[i] * koi.widthProfile[i]
                wsum += w
                msum += w * offs[i]
            }
            const mean = msum / wsum
            for (let i = 0; i < n; i++) offs[i] -= koi.recoil * mean

            const b = koi.bend
            const sgn = b >= 0 ? 1 : -1
            for (let i = 0; i < n; i++) {
                if (offs[i] * sgn < 0)
                    offs[i] *= (1 - koi.turnDamp * Math.abs(b))
                offs[i] += b * koi.turnLean * env[i]
            }

            const pts = []
            for (let i = 0; i < n; i++) {
                const a = s[Math.max(i - 1, 0)]
                const c = s[Math.min(i + 1, n - 1)]
                const tx = a.x - c.x, ty = a.y - c.y
                const tl = Math.hypot(tx, ty) || 1
                const nx = -ty / tl, ny = tx / tl
                pts.push({ x: s[i].x + nx * offs[i], y: s[i].y + ny * offs[i] })
            }

            ctx.strokeStyle = "#ffffff55"
            ctx.beginPath()
            ctx.moveTo(pts[0].x, pts[0].y)
            for (let i = 1; i < n; i++) ctx.lineTo(pts[i].x, pts[i].y)
            ctx.stroke()

            for (let i = 0; i < n; i++) {
                ctx.fillStyle = i === 0 ? "#ff8a3d" : "#ff6a1a"
                ctx.beginPath()
                ctx.arc(pts[i].x, pts[i].y,
                        koi.maxRadius * koi.widthProfile[i], 0, Math.PI * 2)
                ctx.fill()
            }
        }
    }
}
