import Foundation
import CoreGraphics
import CoreText
import ImageIO

extension GameResources {
    func image(_ sprite: Sprite) throws -> CGImage {
        guard let source = CGImageSourceCreateWithURL(imageURL(sprite) as CFURL, nil),
              let image = CGImageSourceCreateImageAtIndex(source, 0, nil)
        else { throw Fault.resource }
        return image
    }
}

extension Game {
    private static let textFont = CTFontCreateWithName("Menlo" as CFString, 13, nil)

    func surface(_ width: Int, _ height: Int) throws -> Int {
        guard (1...8192).contains(width), (1...8192).contains(height),
              let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8,
                                      bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(),
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
        else { throw Fault.resource }
        // The game uses a top-left origin. Flip raster images back when drawing.
        context.translateBy(x: 0, y: CGFloat(height))
        context.scaleBy(x: 1, y: -1)
        context.interpolationQuality = .none
        context.setShouldAntialias(false)
        context.setLineCap(.square)
        context.setFillColor(red: 1, green: 1, blue: 1, alpha: 1)
        context.fill(CGRect(x: 0, y: 0, width: width, height: height))
        let surface = make("Image")
        try object(surface).context = context
        resetGraphics(context)
        return surface
    }

    func graphics(for surface: Int) throws -> Int {
        resetGraphics(try graphicsContext(for: surface))
        return surface
    }

    private func graphicsContext(for surface: Int) throws -> CGContext {
        guard let context = try object(surface).context else { throw Fault.resource }
        return context
    }

    private func resetGraphics(_ context: CGContext) {
        context.resetClip()
        context.setFillColor(red: 0, green: 0, blue: 0, alpha: 1)
        context.setStrokeColor(red: 0, green: 0, blue: 0, alpha: 1)
        context.setLineDash(phase: 0, lengths: [])
    }

    func loadSprite(_ asset: GameResources.Sprite) throws -> Int {
        let image = try resources.image(asset)
        let sprite = make("Image")
        try object(sprite).image = image
        return sprite
    }

    private func anchored(_ x: Int, _ y: Int, _ width: Int, _ height: Int, _ flags: Int) -> CGRect {
        var left = x, top = y
        if flags & 1 != 0 { left -= width / 2 }
        if flags & 2 != 0 { top -= height / 2 }
        if flags & 8 != 0 { left -= width }
        if flags & 32 != 0 { top -= height }
        return CGRect(x: left, y: top, width: width, height: height)
    }

    func setColor(_ surface: Int, rgb: Int) throws {
        let context = try graphicsContext(for: surface)
        let red = CGFloat((rgb >> 16) & 255) / 255
        let green = CGFloat((rgb >> 8) & 255) / 255
        let blue = CGFloat(rgb & 255) / 255
        context.setFillColor(red: red, green: green, blue: blue, alpha: 1)
        context.setStrokeColor(red: red, green: green, blue: blue, alpha: 1)
    }

    func setColor(_ surface: Int, red: Int, green: Int, blue: Int) throws {
        try setColor(surface, rgb: (red << 16) | (green << 8) | blue)
    }

    func setStrokeStyle(_ surface: Int, style: Int) throws {
        try graphicsContext(for: surface).setLineDash(phase: 0, lengths: style == 0 ? [] : [1, 2])
    }

    func drawImage(_ surface: Int, image sprite: Int, x: Int, y: Int, anchor: Int) throws {
        let context = try graphicsContext(for: surface)
        let source = try object(sprite)
        let rect = anchored(x, y, source.width, source.height, anchor)
        guard context.boundingBoxOfClipPath.intersects(rect) else { return }
        guard let image = source.image ?? source.context?.makeImage() else { throw Fault.resource }
        context.saveGState()
        context.translateBy(x: rect.minX, y: rect.maxY)
        context.scaleBy(x: 1, y: -1)
        context.draw(image, in: CGRect(origin: .zero, size: rect.size))
        context.restoreGState()
    }

    func drawSubstring(_ surface: Int, text textHandle: Int, start: Int, count: Int,
                       x: Int, y: Int, anchor: Int) throws {
        let context = try graphicsContext(for: surface)
        let content = try substring(text(textHandle) as NSString, start, count)
        let rect = anchored(x, y, content.utf16.count * Self.characterWidth, Self.fontHeight, anchor)
        let attributed = NSAttributedString(string: content, attributes: [
            NSAttributedString.Key(kCTFontAttributeName as String): Self.textFont,
            NSAttributedString.Key(kCTForegroundColorFromContextAttributeName as String): true
        ])
        context.saveGState()
        context.textMatrix = CGAffineTransform(scaleX: 1, y: -1)
        context.textPosition = CGPoint(x: rect.minX, y: rect.minY + 13)
        CTLineDraw(CTLineCreateWithAttributedString(attributed), context)
        context.restoreGState()
    }

    func drawLine(_ surface: Int, fromX startX: Int, y startY: Int, toX endX: Int, y endY: Int) throws {
        let context = try graphicsContext(for: surface)
        context.move(to: CGPoint(x: CGFloat(startX) + 0.5, y: CGFloat(startY) + 0.5))
        context.addLine(to: CGPoint(x: CGFloat(endX) + 0.5, y: CGFloat(endY) + 0.5))
        context.strokePath()
    }

    func setClip(_ surface: Int, x: Int, y: Int, width: Int, height: Int) throws {
        let context = try graphicsContext(for: surface)
        context.resetClip()
        context.clip(to: drawingRect(x, y, width, height))
    }

    func fillRect(_ surface: Int, x: Int, y: Int, width: Int, height: Int) throws {
        try graphicsContext(for: surface).fill(drawingRect(x, y, width, height))
    }

    func drawRect(_ surface: Int, x: Int, y: Int, width: Int, height: Int) throws {
        try graphicsContext(for: surface).stroke(drawingRect(x, y, width, height).offsetBy(dx: 0.5, dy: 0.5))
    }

    func fillArc(_ surface: Int, x: Int, y: Int, width: Int, height: Int, startAngle: Int, sweep: Int) throws {
        let context = try graphicsContext(for: surface)
        let rect = drawingRect(x, y, width, height)
        guard !rect.isEmpty else { return }
        context.saveGState()
        context.translateBy(x: rect.midX, y: rect.midY)
        context.scaleBy(x: rect.width / 2, y: -rect.height / 2)
        context.move(to: .zero)
        context.addArc(center: .zero, radius: 1, startAngle: CGFloat(startAngle) * .pi / 180,
                       endAngle: CGFloat(startAngle + sweep) * .pi / 180, clockwise: sweep < 0)
        context.fillPath()
        context.restoreGState()
    }

    private func drawingRect(_ x: Int, _ y: Int, _ width: Int, _ height: Int) -> CGRect {
        CGRect(x: x, y: y, width: max(0, width), height: max(0, height))
    }
}
