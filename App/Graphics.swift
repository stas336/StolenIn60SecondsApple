import Foundation
import CoreGraphics
import CoreText
import ImageIO

extension Game {
    func surface(_ width: Int, _ height: Int) throws -> Int {
        guard (1...8192).contains(width), (1...8192).contains(height),
              let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8,
                                      bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(),
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
        else { throw Fault.resource }
        // MIDP's origin is the upper left. Flip raster images back when drawing.
        context.translateBy(x: 0, y: CGFloat(height))
        context.scaleBy(x: 1, y: -1)
        context.interpolationQuality = .none
        context.setShouldAntialias(false)
        context.setLineCap(.square)
        context.setFillColor(red: 1, green: 1, blue: 1, alpha: 1)
        context.fill(CGRect(x: 0, y: 0, width: width, height: height))
        let id = make("Image")
        try object(id).context = context
        try resetGraphics(id)
        return id
    }

    func resetGraphics(_ ref: Int) throws {
        guard let context = try object(ref).context else { throw Fault.resource }
        context.resetClip()
        context.setFillColor(red: 0, green: 0, blue: 0, alpha: 1)
        context.setStrokeColor(red: 0, green: 0, blue: 0, alpha: 1)
        context.setLineDash(phase: 0, lengths: [])
    }

    func png(named name: String) throws -> Int {
        guard let source = try CGImageSourceCreateWithData(resource(named: name) as CFData, nil),
              let image = CGImageSourceCreateImageAtIndex(source, 0, nil)
        else { throw Fault.resource }
        let id = make("Image")
        try object(id).image = image
        return id
    }

    private func anchored(_ x: Int, _ y: Int, _ width: Int, _ height: Int, _ flags: Int) -> CGRect {
        var left = x, top = y
        if flags & 1 != 0 { left -= width / 2 }
        if flags & 2 != 0 { top -= height / 2 }
        if flags & 8 != 0 { left -= width }
        if flags & 32 != 0 { top -= height }
        return CGRect(x: left, y: top, width: width, height: height)
    }

    func draw(_ ref: Int, _ method: String, _ a: [Int]) throws {
        guard let c = try object(ref).context else { throw Fault.resource }
        switch method {
        case "setColor":
            let rgb = a.count == 1 ? a[0] : (a[0] << 16) | (a[1] << 8) | a[2]
            let red = CGFloat((rgb >> 16) & 255) / 255
            let green = CGFloat((rgb >> 8) & 255) / 255
            let blue = CGFloat(rgb & 255) / 255
            c.setFillColor(red: red, green: green, blue: blue, alpha: 1)
            c.setStrokeColor(red: red, green: green, blue: blue, alpha: 1)
        case "setStrokeStyle": c.setLineDash(phase: 0, lengths: a[0] == 0 ? [] : [1, 2])
        case "drawImage":
            let source = try object(a[0])
            let rect = anchored(a[1], a[2], source.width, source.height, a[3])
            guard c.boundingBoxOfClipPath.intersects(rect) else { return }
            guard let image = source.image ?? source.context?.makeImage() else { throw Fault.resource }
            c.saveGState()
            c.translateBy(x: rect.minX, y: rect.maxY)
            c.scaleBy(x: 1, y: -1)
            c.draw(image, in: CGRect(origin: .zero, size: rect.size))
            c.restoreGState()
        case "drawSubstring":
            let s = try substring(text(a[0]) as NSString, a[1], a[2])
            let rect = anchored(a[3], a[4], s.utf16.count * 8, 16, a[5])
            let font = CTFontCreateWithName("Menlo" as CFString, 13, nil)
            let attributed = NSAttributedString(string: s, attributes: [
                NSAttributedString.Key(kCTFontAttributeName as String): font,
                NSAttributedString.Key(kCTForegroundColorFromContextAttributeName as String): true
            ])
            c.saveGState()
            c.textMatrix = CGAffineTransform(scaleX: 1, y: -1)
            c.textPosition = CGPoint(x: rect.minX, y: rect.minY + 13)
            CTLineDraw(CTLineCreateWithAttributedString(attributed), c)
            c.restoreGState()
        case "drawLine":
            c.move(to: CGPoint(x: CGFloat(a[0]) + 0.5, y: CGFloat(a[1]) + 0.5))
            c.addLine(to: CGPoint(x: CGFloat(a[2]) + 0.5, y: CGFloat(a[3]) + 0.5))
            c.strokePath()
        default:
            let rect = CGRect(x: a[0], y: a[1], width: max(0, a[2]), height: max(0, a[3]))
            switch method {
            case "setClip":
                c.resetClip()
                c.clip(to: rect)
            case "fillRect": c.fill(rect)
            case "drawRect": c.stroke(rect.offsetBy(dx: 0.5, dy: 0.5))
            case "fillArc" where !rect.isEmpty:
                c.saveGState()
                c.translateBy(x: rect.midX, y: rect.midY)
                c.scaleBy(x: rect.width / 2, y: -rect.height / 2)
                c.move(to: .zero)
                c.addArc(center: .zero, radius: 1, startAngle: CGFloat(a[4]) * .pi / 180,
                         endAngle: CGFloat(a[4] + a[5]) * .pi / 180, clockwise: a[5] < 0)
                c.fillPath()
                c.restoreGState()
            default: break
            }
        }
    }
}
