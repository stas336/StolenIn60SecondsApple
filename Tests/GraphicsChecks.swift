import CoreGraphics
import Foundation

@MainActor
enum GraphicsChecks {
    private enum Color: UInt32 {
        case black = 0x0000_00FF
        case white = 0xFFFF_FFFF
        case red = 0xFF00_00FF
        case green = 0x00FF_00FF
        case blue = 0x0000_FFFF
    }

    static func run(resources: URL) throws {
        try GameplayCheck.withStorage { _, storage in
            let game = Game(resources: resources, storage: storage)
            try checkClipAndReset(in: game)
            try checkSpritePlacement(in: game)
        }
        print("PASS: Rendering clip, graphics reset, and sprite placement")
    }

    private static func checkClipAndReset(in game: Game) throws {
        let surface = try game.surface(8, 6)
        let graphics = try game.graphics(for: surface)

        try game.setClip(graphics, x: 1, y: 0, width: 2, height: 2)
        try game.setColor(graphics, rgb: 0xFF0000)
        try game.fillRect(graphics, x: 0, y: 0, width: 8, height: 6)
        try game.setClip(graphics, x: 4, y: 2, width: 2, height: 2)
        try game.setColor(graphics, red: 0, green: 255, blue: 0)
        try game.fillRect(graphics, x: 0, y: 0, width: 8, height: 6)

        try game.setStrokeStyle(graphics, style: 1)
        let reset = try game.graphics(for: surface)
        try game.fillRect(reset, x: 7, y: 0, width: 1, height: 1)
        try game.drawLine(reset, fromX: 0, y: 5, toX: 7, y: 5)
        let bottomRow = (0..<8).map { (x: $0, y: 5, color: Color.black) }
        try expectPixels(in: snapshot(in: game, of: surface), [
            (0, 0, .white), (1, 0, .red), (2, 1, .red), (3, 1, .white),
            (3, 2, .white), (4, 2, .green), (5, 3, .green), (6, 3, .white),
            (7, 0, .black),
        ] + bottomRow, "Clip replacement and graphics reset")
    }

    private static func checkSpritePlacement(in game: Game) throws {
        // Distinct rows detect a flipped blit. An odd width checks how centering rounds.
        let sprite = try game.surface(3, 2)
        try game.setColor(sprite, rgb: 0xFF0000)
        try game.fillRect(sprite, x: 0, y: 0, width: 3, height: 1)
        try game.setColor(sprite, rgb: 0x0000FF)
        try game.fillRect(sprite, x: 0, y: 1, width: 3, height: 1)
        let immutableSprite = game.make("Image")
        try game.object(immutableSprite).image = snapshot(in: game, of: sprite)

        let target = try game.surface(7, 6)
        let rightBottom = 8 | 32
        let center = 1 | 2
        try game.setClip(target, x: 3, y: 2, width: 3, height: 2)
        try game.drawImage(target, image: sprite, x: 5, y: 4, anchor: rightBottom)
        try game.setClip(target, x: 0, y: 0, width: 7, height: 6)
        try game.drawImage(target, image: immutableSprite, x: 3, y: 1, anchor: center)
        try game.setColor(target, rgb: 0x00FF00)
        try game.fillRect(target, x: 0, y: 4, width: 1, height: 1)

        try expectPixels(in: snapshot(in: game, of: target), [
            (2, 2, .white), (3, 2, .red), (4, 3, .blue), (5, 2, .white), (3, 4, .white),
            (1, 0, .white), (2, 0, .red), (4, 1, .blue), (5, 1, .white),
            (0, 4, .green),
        ], "Sprite anchors, clipping, and drawing transform")
    }

    private static func snapshot(in game: Game, of surface: Int) throws -> CGImage {
        guard let image = try game.object(surface).context?.makeImage() else { throw Fault.resource }
        return image
    }

    private static func expectPixels(in image: CGImage, _ samples: [(x: Int, y: Int, color: Color)],
                                     _ description: String) throws {
        // Normalize to explicit RGBA byte order before sampling.
        let format = CGBitmapInfo.byteOrder32Big.rawValue | CGImageAlphaInfo.premultipliedLast.rawValue
        guard let context = CGContext(data: nil, width: image.width, height: image.height, bitsPerComponent: 8,
                                      bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: format),
              let data = context.data else { throw Fault.resource }
        context.setBlendMode(.copy)
        context.draw(image, in: CGRect(x: 0, y: 0, width: image.width, height: image.height))
        let pixels = Data(bytes: data, count: context.bytesPerRow * image.height)
        for (x, y, color) in samples {
            let offset = y * context.bytesPerRow + x * 4
            let actual = pixels[offset..<(offset + 4)].reduce(UInt32(0)) { ($0 << 8) | UInt32($1) }
            try GameplayCheck.expect(actual == color.rawValue,
                                     "\(description) at (\(x), \(y)): expected \(color), got \(String(format: "#%08X", actual))")
        }
    }
}
