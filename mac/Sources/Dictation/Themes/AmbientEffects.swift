import AppKit
import QuartzCore

/// The moving touches a theme can use. Each one is a few Core Animation layers or a particle
/// emitter, set up once; nothing in Nook redraws while they play.
enum AmbientEffect: Equatable {
    /// Soft wisps rising off a drink.
    case steam(NSColor)
    /// Square puffs rising in steps, for Pixel art.
    case pixelSteam(NSColor)
    /// A warm glow that breathes and wavers, like a candle or a torch.
    case flicker(NSColor)
    /// A slow glow that swells and settles, like the sun.
    case glow(NSColor)
    /// A band of light sweeping across now and then, like light catching metal.
    case glint(NSColor)
    /// A thin line running down, like an old screen.
    case scan(NSColor)
    /// Sparks fading in and out at their own pace; `pixel` makes them small squares.
    case twinkle(NSColor, count: Int, pixel: Bool)
    case snow
    case rain(NSColor)
    case petals
    /// Sparks rising and fading.
    case embers(NSColor)
    /// Motes drifting in the light.
    case dust(NSColor)
    /// Smoke rising from the bottom of its area, leaning with the wind.
    case smoke(NSColor)
    /// Now and then the whole area lights up, for a storm.
    case lightning
    /// A soft cloud drifting to and fro.
    case cloud(NSColor)
    /// Bats flapping across, for the Fantasy wallpaper.
    case bats
    /// A star streaking down now and then.
    case shootingStar
    /// A pair of lights gliding across, like a flying car.
    case flyingLights(NSColor, seconds: Double)
}

extension AmbientEffect {
    /// Drawn in place of the widget's own still art, so it stays up, still, between moments.
    var keepsStill: Bool {
        if case .steam = self { return true }
        return false
    }
}

enum AmbientEffects {
    /// `animate` false draws only what stands still between moments (see `keepsStill`).
    static func build(_ effect: AmbientEffect, in box: CALayer, scale: CGFloat, animate: Bool = true) {
        let s = box.bounds.size
        switch effect {
        case .steam(let c): wisps(c, s, animate: animate, box)
        case .pixelSteam(let c): pixelSteam(c, s, box)
        case .flicker(let c): box.addSublayer(glow(c, s, flicker: true))
        case .glow(let c): box.addSublayer(glow(c, s, flicker: false))
        case .glint(let c): box.addSublayer(glint(c, s))
        case .scan(let c): box.addSublayer(scan(c, s))
        case .twinkle(let c, let n, let px): twinkle(c, n, px, s, box)
        case .snow: box.addSublayer(snow(s))
        case .rain(let c): box.addSublayer(rain(c, s))
        case .petals: box.addSublayer(petals(s))
        case .embers(let c): box.addSublayer(embers(c, s))
        case .dust(let c): box.addSublayer(dust(c, s))
        case .smoke(let c): box.addSublayer(smoke(c, s))
        case .lightning: box.addSublayer(lightning(s))
        case .cloud(let c): box.addSublayer(cloud(c, s))
        case .bats: bats(s, box)
        case .shootingStar: box.addSublayer(shootingStar(s))
        case .flyingLights(let c, let t): box.addSublayer(flyingLights(c, t, s))
        }
    }

    // MARK: Particles

    private static func emitter(_ s: CGSize) -> CAEmitterLayer {
        let e = CAEmitterLayer()
        e.frame = CGRect(origin: .zero, size: s)
        e.renderMode = .unordered
        e.seed = UInt32.random(in: 1...UInt32.max)
        return e
    }

    /// Starts a falling emitter as if it had been running for `seconds`, so snow, rain and petals
    /// already fill the space when a moment begins instead of first trickling down from the top.
    private static func prewarmed(_ e: CAEmitterLayer, _ seconds: Float) -> CAEmitterLayer {
        e.beginTime = CACurrentMediaTime() - CFTimeInterval(seconds)
        return e
    }

    private static func cell(_ image: CGImage?, _ color: NSColor) -> CAEmitterCell {
        let c = CAEmitterCell()
        c.contents = image
        c.color = color.cgColor
        return c
    }

    private static func snow(_ s: CGSize) -> CALayer {
        let e = emitter(s)
        e.emitterShape = .line
        e.emitterPosition = CGPoint(x: s.width / 2, y: s.height + 4)
        e.emitterSize = CGSize(width: s.width * 1.1, height: 1)
        let c = cell(Texture.dot, NSColor.white.withAlphaComponent(0.85))
        let v = max(10, s.height / 6)
        c.velocity = v
        c.velocityRange = c.velocity * 0.35
        c.lifetime = Float(s.height / v * 1.25 + 0.5)
        c.birthRate = Float(max(1.5, s.width / 140))
        c.emissionLongitude = -.pi / 2
        c.emissionRange = 0.35
        c.scale = max(1.6, min(4, s.height / 40)) / 16
        c.scaleRange = c.scale * 0.5
        c.alphaRange = 0.3
        c.xAcceleration = 2
        e.emitterCells = [c]
        return prewarmed(e, c.lifetime)
    }

    private static func rain(_ color: NSColor, _ s: CGSize) -> CALayer {
        let e = emitter(s)
        e.emitterShape = .line
        e.emitterPosition = CGPoint(x: s.width * 0.55, y: s.height + 6)
        e.emitterSize = CGSize(width: s.width * 1.2, height: 1)
        let c = cell(Texture.streak, color.withAlphaComponent(0.75))
        let v = max(60, s.height * 1.1)
        c.velocity = v
        c.velocityRange = c.velocity * 0.2
        c.lifetime = Float(s.height / v * 1.1 + 0.1)
        c.birthRate = Float(max(4, s.width / 22))
        c.emissionLongitude = -.pi / 2 - 0.12
        // Long drops on the wallpaper, short ones on a widget.
        c.scale = max(0.35, min(1.6, s.height / 300))
        c.alphaRange = 0.3
        e.emitterCells = [c]
        return prewarmed(e, c.lifetime)
    }

    private static func petals(_ s: CGSize) -> CALayer {
        let e = emitter(s)
        e.emitterShape = .line
        e.emitterPosition = CGPoint(x: s.width * 0.6, y: s.height + 8)
        e.emitterSize = CGSize(width: s.width * 1.3, height: 1)
        let c = cell(Texture.petal, NSColor(red: 1, green: 0.74, blue: 0.84, alpha: 0.95))
        let v = max(10, s.height / 7)
        c.velocity = v
        c.velocityRange = c.velocity * 0.3
        c.lifetime = Float(s.height / v * 1.3 + 0.5)
        c.birthRate = Float(max(1.2, s.width / 200))
        c.emissionLongitude = -.pi / 2 - 0.45
        c.emissionRange = 0.3
        c.spin = 1.2
        c.spinRange = 2.4
        // About 8 points across in a widget, up to 16 on the wallpaper.
        c.scale = max(8, min(16, s.height / 55)) / 20
        c.scaleRange = c.scale * 0.3
        c.alphaRange = 0.15
        e.emitterCells = [c]
        return prewarmed(e, c.lifetime)
    }

    private static func embers(_ color: NSColor, _ s: CGSize) -> CALayer {
        let e = emitter(s)
        e.emitterShape = .line
        e.emitterPosition = CGPoint(x: s.width / 2, y: 0)
        e.emitterSize = CGSize(width: s.width, height: 1)
        let c = cell(Texture.dot, color)
        let v = max(8, s.height / 2.6)
        c.velocity = v
        c.velocityRange = c.velocity * 0.4
        c.lifetime = Float(s.height / v * 0.9)
        c.birthRate = Float(max(0.6, s.width / 220))
        c.emissionLongitude = .pi / 2
        c.emissionRange = 0.45
        c.scale = 2.2 / 16
        c.scaleRange = 0.06
        c.alphaSpeed = -1 / max(0.5, c.lifetime)
        c.xAcceleration = 3
        e.emitterCells = [c]
        return e
    }

    private static func dust(_ color: NSColor, _ s: CGSize) -> CALayer {
        let e = emitter(s)
        e.emitterShape = .rectangle
        e.emitterMode = .volume
        e.emitterPosition = CGPoint(x: s.width / 2, y: s.height / 2)
        e.emitterSize = s
        let c = cell(Texture.dot, color.withAlphaComponent(0.55))
        c.birthRate = Float(min(10, max(0.5, s.width * s.height / 9000)))
        c.lifetime = 7
        c.velocity = 4
        c.velocityRange = 3
        c.emissionRange = .pi * 2
        c.yAcceleration = 0.6
        c.scale = 1.6 / 16
        c.scaleRange = 0.04
        c.alphaSpeed = -0.08
        e.emitterCells = [c]
        return prewarmed(e, 4)
    }

    private static func smoke(_ color: NSColor, _ s: CGSize) -> CALayer {
        let e = emitter(s)
        e.emitterPosition = CGPoint(x: s.width / 2, y: 0)
        e.emitterShape = .point
        let c = cell(Texture.puff, color.withAlphaComponent(0.28))
        c.birthRate = 2.5
        c.lifetime = 4
        c.velocity = s.height / 4
        c.velocityRange = c.velocity * 0.3
        c.emissionLongitude = .pi / 2
        c.emissionRange = 0.2
        c.xAcceleration = s.height / 14
        c.scale = s.width * 0.35 / 64
        c.scaleSpeed = c.scale * 0.35
        c.alphaSpeed = -0.07
        e.emitterCells = [c]
        return e
    }

}

// MARK: Layers

extension AmbientEffects {

    /// 30 a second; `NOOK_AMBIENT_FPS` lets the build machine try others.
    static let frameRate: CAFrameRateRange = {
        let fps = Float(ProcessInfo.processInfo.environment["NOOK_AMBIENT_FPS"] ?? "") ?? 30
        return CAFrameRateRange(minimum: min(15, fps), maximum: fps, preferred: fps)
    }()

    /// `begin` spreads repeating layers out so they never move in step.
    private static func forever(_ a: CAAnimation, begin: CFTimeInterval = 0) -> CAAnimation {
        a.repeatCount = .infinity
        a.isRemovedOnCompletion = false
        a.beginTime = CACurrentMediaTime() + begin
        a.fillMode = .both
        // Slow touches look the same at 30 frames a second and cost half of 60 (or a quarter of 120).
        a.preferredFrameRateRange = frameRate
        return a
    }

    private static func keyframes(_ path: String, _ values: [Any], _ duration: CFTimeInterval,
                                  times: [NSNumber]? = nil, discrete: Bool = false) -> CAKeyframeAnimation {
        let k = CAKeyframeAnimation(keyPath: path)
        k.values = values
        k.keyTimes = times
        k.duration = duration
        k.calculationMode = discrete ? .discrete : .linear
        return k
    }

    /// Moves that play once at the start of every `seconds`, then wait.
    private static func every(_ seconds: CFTimeInterval, _ moves: [CAAnimation]) -> CAAnimationGroup {
        let g = CAAnimationGroup()
        g.animations = moves
        g.duration = seconds
        return g
    }

    private static func glow(_ color: NSColor, _ s: CGSize, flicker: Bool) -> CALayer {
        let g = CAGradientLayer()
        g.type = .radial
        g.frame = CGRect(origin: .zero, size: s)
        g.colors = [color.withAlphaComponent(0.55).cgColor, color.withAlphaComponent(0.18).cgColor,
                    color.withAlphaComponent(0).cgColor]
        g.locations = [0, 0.45, 1]
        g.startPoint = CGPoint(x: 0.5, y: 0.5)
        g.endPoint = CGPoint(x: 1, y: 1)
        if flicker {
            // A flame's flicker: quick, uneven, and easy to see across the room.
            g.colors = [color.withAlphaComponent(0.8).cgColor, color.withAlphaComponent(0.3).cgColor,
                        color.withAlphaComponent(0).cgColor]
            let o = keyframes("opacity", [0.6, 1, 0.45, 0.95, 0.55, 1, 0.4, 0.85, 0.6], 1.3)
            let k = keyframes("transform.scale", [0.92, 1.14, 0.9, 1.1, 0.95, 1.16, 0.92], 1.7)
            let x = keyframes("position.x", [0, 1.5, -1, 2, -1.5, 0.5, 0].map { s.width / 2 + s.width * 0.02 * $0 }, 2.3)
            g.add(forever(o, begin: Double.random(in: 0...1)), forKey: "o")
            g.add(forever(k), forKey: "k")
            g.add(forever(x), forKey: "x")
        } else {
            // The sun: a slow, plain swell, big enough to notice on a small tile.
            g.colors = [color.withAlphaComponent(0.8).cgColor, color.withAlphaComponent(0.28).cgColor,
                        color.withAlphaComponent(0).cgColor]
            let o = keyframes("opacity", [0.35, 1, 0.35], 3.6)
            let k = keyframes("transform.scale", [0.82, 1.16, 0.82], 3.6)
            o.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
            k.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
            g.add(forever(o), forKey: "o")
            g.add(forever(k), forKey: "k")
        }
        return g
    }

    /// The cup's three wisps, drawn as `Steam` draws them, swaying and breathing as they rise.
    private static func wisps(_ color: NSColor, _ s: CGSize, animate: Bool, _ box: CALayer) {
        let w = s.width, h = s.height
        let holder = CALayer()
        holder.frame = CGRect(origin: .zero, size: s)
        // Solid at the cup, clear at the top, like the drawn steam.
        let fade = CAGradientLayer()
        fade.frame = holder.bounds
        fade.colors = [NSColor.black.cgColor, NSColor.black.withAlphaComponent(0).cgColor]
        fade.startPoint = CGPoint(x: 0.5, y: 0)
        fade.endPoint = CGPoint(x: 0.5, y: 1)
        holder.mask = fade
        for i in 0..<3 {
            let x = w * (0.15 + 0.35 * CGFloat(i))
            func wisp(_ sway: CGFloat, _ drift: CGFloat) -> CGPath {
                let p = CGMutablePath()
                p.move(to: CGPoint(x: x, y: 0))
                // Sway by the wisp's height, not the cup's width, so a small tile still shows it.
                let a = max(w * 0.12, h * 0.3)
                p.addCurve(to: CGPoint(x: x + drift * a * 4, y: h),
                           control1: CGPoint(x: x - a * sway, y: h * 0.38),
                           control2: CGPoint(x: x + a * sway, y: h * 0.62))
                return p
            }
            let l = CAShapeLayer()
            l.frame = holder.bounds
            l.path = wisp(1, 0)
            l.fillColor = nil
            l.strokeColor = color.cgColor
            // About as thick as the drawn wisps.
            l.lineWidth = max(1, h * 0.085)
            l.lineCap = .round
            if animate {
                let shapes = [wisp(1, 0), wisp(-1.2, 0.14), wisp(1.3, -0.12), wisp(-0.6, 0.08), wisp(1, 0)]
                let sway = keyframes("path", shapes, 2.6 + Double(i) * 0.45)
                sway.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
                let breathe = keyframes("opacity", [1, 0.55, 0.95, 0.6, 1], 2.1 + Double(i) * 0.35)
                l.add(forever(sway, begin: Double(i) * 0.6), forKey: "w")
                l.add(forever(breathe, begin: Double(i) * 0.4), forKey: "o")
            }
            holder.addSublayer(l)
        }
        box.addSublayer(holder)
    }

    private static func glint(_ color: NSColor, _ s: CGSize) -> CALayer {
        let band = CAGradientLayer()
        let bw = max(8, s.width * 0.35)
        band.bounds = CGRect(x: 0, y: 0, width: bw, height: s.height * 2.2)
        band.position = CGPoint(x: -bw, y: s.height / 2)
        band.startPoint = CGPoint(x: 0, y: 0.5)
        band.endPoint = CGPoint(x: 1, y: 0.5)
        band.colors = [color.withAlphaComponent(0).cgColor, color.withAlphaComponent(0.5).cgColor,
                       color.withAlphaComponent(0).cgColor]
        band.setAffineTransform(CGAffineTransform(rotationAngle: 0.35))
        let move = CABasicAnimation(keyPath: "position.x")
        move.fromValue = -bw
        move.toValue = s.width + bw
        move.duration = 1.2
        move.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        band.add(forever(every(4.5, [move]), begin: Double.random(in: 0.3...2)), forKey: "g")
        return band
    }

    private static func scan(_ color: NSColor, _ s: CGSize) -> CALayer {
        let line = CAGradientLayer()
        let lh = max(2, s.height * 0.12)
        line.bounds = CGRect(x: 0, y: 0, width: s.width, height: lh)
        line.position = CGPoint(x: s.width / 2, y: -lh)
        line.colors = [color.withAlphaComponent(0).cgColor, color.withAlphaComponent(0.35).cgColor,
                       color.withAlphaComponent(0).cgColor]
        let move = CABasicAnimation(keyPath: "position.y")
        move.fromValue = s.height + lh
        move.toValue = -lh
        move.duration = 1.8
        line.add(forever(every(3.5, [move]), begin: Double.random(in: 0...2)), forKey: "s")
        return line
    }

    private static func twinkle(_ color: NSColor, _ n: Int, _ pixel: Bool, _ s: CGSize, _ box: CALayer) {
        var rng = Seeded(Int(s.width * 7 + s.height * 13) + n)
        for _ in 0..<n {
            let d: CGFloat = pixel ? max(2, (s.height / 60).rounded()) : CGFloat(rng.next(2.5, 5))
            let l = CALayer()
            l.bounds = CGRect(x: 0, y: 0, width: d, height: d)
            l.position = CGPoint(x: CGFloat(rng.next(0.04, 0.96)) * s.width, y: CGFloat(rng.next(0.04, 0.96)) * s.height)
            l.backgroundColor = color.cgColor
            if !pixel {
                l.cornerRadius = d / 2
                l.shadowColor = color.cgColor
                l.shadowOpacity = 0.9
                l.shadowRadius = d * 0.8
                l.shadowOffset = .zero
            }
            l.opacity = 0
            let o = pixel
                ? keyframes("opacity", [0, 0.6, 1, 0.6, 0], rng.next(2.2, 4.5), times: [0, 0.2, 0.4, 0.6, 0.8], discrete: true)
                : keyframes("opacity", [0, 1, 0], rng.next(2.2, 4.5))
            l.add(forever(o, begin: rng.next(0, 4)), forKey: "t")
            box.addSublayer(l)
        }
    }

    private static func pixelSteam(_ color: NSColor, _ s: CGSize, _ box: CALayer) {
        let px = max(2, (min(s.width, s.height) / 8).rounded())
        for i in 0..<3 {
            let l = CALayer()
            l.bounds = CGRect(x: 0, y: 0, width: px, height: px)
            l.backgroundColor = color.cgColor
            l.opacity = 0
            l.magnificationFilter = .nearest
            let x0 = s.width * (0.3 + 0.2 * CGFloat(i))
            let steps = 5
            let points = (0..<steps).map { j -> NSValue in
                let dx = (j % 2 == 0 ? 0 : px) * (i % 2 == 0 ? 1 : -1)
                return NSValue(point: CGPoint(x: x0 + dx, y: px + CGFloat(j) * (s.height - 2 * px) / CGFloat(steps - 1)))
            }
            let move = keyframes("position", points, 2, discrete: true)
            let fade = keyframes("opacity", [0.7, 0.6, 0.45, 0.3, 0.12], 2, discrete: true)
            let g = every(2.4, [move, fade])
            l.add(forever(g, begin: Double(i) * 0.8), forKey: "p")
            box.addSublayer(l)
        }
    }

    private static func lightning(_ s: CGSize) -> CALayer {
        let l = CALayer()
        l.frame = CGRect(origin: .zero, size: s)
        l.backgroundColor = NSColor(white: 1, alpha: 0.7).cgColor
        l.opacity = 0
        let o = keyframes("opacity", [0, 0, 0.55, 0.08, 0.4, 0], 6,
                          times: [0, 0.8, 0.81, 0.83, 0.85, 0.9])
        l.add(forever(o, begin: Double.random(in: 0...3)), forKey: "f")
        return l
    }

    private static func cloud(_ color: NSColor, _ s: CGSize) -> CALayer {
        let l = CALayer()
        l.bounds = CGRect(x: 0, y: 0, width: s.width * 0.7, height: s.height * 0.4)
        l.position = CGPoint(x: s.width / 2, y: s.height * 0.55)
        l.contents = Texture.puff
        l.contentsGravity = .resize
        l.opacity = Float(color.alphaComponent)
        let move = CABasicAnimation(keyPath: "position.x")
        move.fromValue = s.width * 0.4
        move.toValue = s.width * 0.6
        move.duration = 5
        move.autoreverses = true
        move.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        l.add(forever(move), forKey: "c")
        return l
    }

    private static func shootingStar(_ s: CGSize) -> CALayer {
        let l = CAGradientLayer()
        let len = max(30, s.width * 0.12)
        l.bounds = CGRect(x: 0, y: 0, width: len, height: max(1.5, len / 40))
        l.startPoint = CGPoint(x: 0, y: 0.5)
        l.endPoint = CGPoint(x: 1, y: 0.5)
        l.colors = [NSColor(white: 1, alpha: 0).cgColor, NSColor(white: 1, alpha: 0.95).cgColor]
        l.setAffineTransform(CGAffineTransform(rotationAngle: .pi + 0.45))
        l.opacity = 0
        let from = CGPoint(x: s.width * 0.85, y: s.height * 0.95)
        let to = CGPoint(x: s.width * 0.35, y: s.height * 0.25)
        let move = CABasicAnimation(keyPath: "position")
        move.fromValue = NSValue(point: from)
        move.toValue = NSValue(point: to)
        move.duration = 0.9
        move.timingFunction = CAMediaTimingFunction(name: .easeIn)
        let fade = keyframes("opacity", [0, 1, 1, 0], 0.9, times: [0, 0.15, 0.7, 1])
        l.add(forever(every(13, [move, fade]), begin: Double.random(in: 0.5...3)), forKey: "s")
        return l
    }

    private static func flyingLights(_ color: NSColor, _ seconds: Double, _ s: CGSize) -> CALayer {
        let car = CALayer()
        let d = max(2, s.height * 0.08)
        car.bounds = CGRect(x: 0, y: 0, width: d * 5, height: d)
        for (i, c) in [color, NSColor(red: 1, green: 0.3, blue: 0.4, alpha: 1)].enumerated() {
            let dot = CALayer()
            dot.frame = CGRect(x: CGFloat(i) * d * 4, y: 0, width: d, height: d)
            dot.cornerRadius = d / 2
            dot.backgroundColor = c.cgColor
            dot.shadowColor = c.cgColor
            dot.shadowOpacity = 1
            dot.shadowRadius = d * 1.5
            dot.shadowOffset = .zero
            car.addSublayer(dot)
        }
        car.position = CGPoint(x: -d * 6, y: s.height / 2)
        let path = CGMutablePath()
        path.move(to: CGPoint(x: -d * 6, y: s.height * 0.4))
        path.addCurve(to: CGPoint(x: s.width + d * 6, y: s.height * 0.6),
                      control1: CGPoint(x: s.width * 0.35, y: s.height * 0.9),
                      control2: CGPoint(x: s.width * 0.65, y: s.height * 0.1))
        let move = CAKeyframeAnimation(keyPath: "position")
        move.path = path
        move.duration = seconds
        car.add(forever(every(seconds * 1.6, [move]), begin: Double.random(in: 0...min(seconds, 2))), forKey: "m")
        return car
    }

    private static func bats(_ s: CGSize, _ box: CALayer) {
        guard let up = Texture.bat(up: true), let down = Texture.bat(up: false) else { return }
        for i in 0..<3 {
            let l = CALayer()
            let w = max(14, s.width * 0.035) * [1, 0.75, 0.6][i]
            l.bounds = CGRect(x: 0, y: 0, width: w, height: w / 2)
            l.contents = up
            l.contentsGravity = .resizeAspect
            l.position = CGPoint(x: -w * 2, y: s.height / 2)
            let flap = keyframes("contents", [up, down], 0.28 + Double(i) * 0.05, discrete: true)
            l.add(forever(flap), forKey: "f")
            let path = CGMutablePath()
            let y0 = s.height * [0.55, 0.75, 0.35][i]
            path.move(to: CGPoint(x: -w * 2, y: y0))
            let hops = 4
            for h in 1...hops {
                let x = (s.width + w * 4) * CGFloat(h) / CGFloat(hops) - w * 2
                let y = y0 + (h % 2 == 0 ? -1 : 1) * s.height * 0.12
                path.addQuadCurve(to: CGPoint(x: x, y: y), control: CGPoint(x: x - s.width / CGFloat(hops * 2), y: y0))
            }
            let move = CAKeyframeAnimation(keyPath: "position")
            move.path = path
            move.duration = 5 + Double(i)
            l.add(forever(every(move.duration + 6, [move]), begin: Double(i) * 1.2 + 0.3), forKey: "m")
            box.addSublayer(l)
        }
    }
}

/// The small pictures the particles are made of, drawn once in code.
enum Texture {
    static let dot = draw(16, 16) { ctx, r in
        guard let g = fade(0.35) else { return }
        ctx.drawRadialGradient(g, startCenter: CGPoint(x: r.midX, y: r.midY), startRadius: 0,
                               endCenter: CGPoint(x: r.midX, y: r.midY), endRadius: r.width / 2, options: [])
    }

    static let puff = draw(64, 64) { ctx, r in
        guard let g = fade(0, peak: 0.9) else { return }
        ctx.drawRadialGradient(g, startCenter: CGPoint(x: r.midX, y: r.midY), startRadius: 0,
                               endCenter: CGPoint(x: r.midX, y: r.midY), endRadius: r.width / 2, options: [])
    }

    /// Bright at the bottom, fading toward the top.
    static let streak = draw(3, 26) { ctx, r in
        guard let g = fade(0) else { return }
        ctx.drawLinearGradient(g, start: CGPoint(x: r.midX, y: r.minY), end: CGPoint(x: r.midX, y: r.maxY), options: [])
    }

    /// White fading to clear, solid up to `from`.
    private static func fade(_ from: CGFloat, peak: CGFloat = 1) -> CGGradient? {
        CGGradient(colorsSpace: nil, colors: [NSColor(white: 1, alpha: peak).cgColor, NSColor(white: 1, alpha: 0).cgColor] as CFArray,
                   locations: [from, 1])
    }

    static let petal = draw(20, 12) { ctx, r in
        ctx.setFillColor(NSColor.white.cgColor)
        ctx.fillEllipse(in: r.insetBy(dx: 1, dy: 1.5))
        ctx.setFillColor(NSColor(red: 0.95, green: 0.6, blue: 0.72, alpha: 0.6).cgColor)
        ctx.fillEllipse(in: CGRect(x: r.minX + 2, y: r.midY - 1.5, width: r.width * 0.35, height: 3))
    }

    static func bat(up: Bool) -> CGImage? {
        draw(40, 20) { ctx, r in
            ctx.setFillColor(NSColor(red: 0.08, green: 0.06, blue: 0.12, alpha: 1).cgColor)
            ctx.fillEllipse(in: CGRect(x: r.midX - 3, y: r.midY - 4, width: 6, height: 8))
            let tip: CGFloat = up ? r.maxY - 1 : r.minY + 2
            for side: CGFloat in [-1, 1] {
                let p = CGMutablePath()
                p.move(to: CGPoint(x: r.midX + side * 2, y: r.midY + 2))
                p.addLine(to: CGPoint(x: r.midX + side * 19, y: tip))
                p.addQuadCurve(to: CGPoint(x: r.midX + side * 12, y: up ? r.midY : r.midY - 2),
                               control: CGPoint(x: r.midX + side * 16, y: up ? r.midY + 1 : r.midY - 3))
                p.addQuadCurve(to: CGPoint(x: r.midX + side * 2, y: r.midY - 2),
                               control: CGPoint(x: r.midX + side * 7, y: up ? r.midY + 2 : r.midY))
                p.closeSubpath()
                ctx.addPath(p)
                ctx.fillPath()
            }
        }
    }

    private static func draw(_ w: Int, _ h: Int, _ paint: (CGContext, CGRect) -> Void) -> CGImage? {
        guard let ctx = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0,
                                  space: CGColorSpaceCreateDeviceRGB(),
                                  bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return nil }
        paint(ctx, CGRect(x: 0, y: 0, width: w, height: h))
        return ctx.makeImage()
    }
}

/// The same scatter every time for the same size, so sparks don't jump about on a rebuild.
private struct Seeded {
    private var state: UInt64
    init(_ seed: Int) { state = UInt64(truncatingIfNeeded: seed) &* 6_364_136_223_846_793_005 &+ 1 }
    mutating func next(_ lo: Double, _ hi: Double) -> Double {
        state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
        return lo + (hi - lo) * Double(state >> 11) / Double(1 << 53)
    }
}
