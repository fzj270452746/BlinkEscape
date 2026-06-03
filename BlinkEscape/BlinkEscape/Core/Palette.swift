import UIKit
import SpriteKit

// Central color/font tokens — not a manager, just a namespace
//
// Design intent: deep navy background, vivid neon accents.
// Background is dark enough to make colors pop, but not pure black.
enum Palette {
    // UI layer
    static let bg        = UIColor(hex: "#0D1B2A")   // deep navy, not black
    static let surface   = UIColor(hex: "#162436")   // card/panel
    static let accent    = UIColor(hex: "#00D4FF")   // bright cyan
    static let accentDim = UIColor(hex: "#0A4A6E")
    static let wall      = UIColor(hex: "#1C3A5C")   // visible blue-steel wall
    static let wallPhase = UIColor(hex: "#2B5F8A")   // brighter phase wall
    static let player    = UIColor(hex: "#FFFFFF")
    static let exit      = UIColor(hex: "#00FFB3")   // bright teal-green
    static let danger    = UIColor(hex: "#FF3D5C")
    static let gold      = UIColor(hex: "#FFD94A")
    static let text      = UIColor(hex: "#E8F4FF")
    static let textDim   = UIColor(hex: "#6A8BAA")

    // SpriteKit layer — same values, UIColor == SKColor on iOS
    static let skBg      = UIColor(hex: "#0D1B2A")
    static let skAccent  = UIColor(hex: "#00D4FF")   // vivid cyan
    static let skWall    = UIColor(hex: "#1C3A5C")   // visible walls
    static let skPhase   = UIColor(hex: "#2B5F8A")   // phase walls brighter
    static let skPlayer  = UIColor(hex: "#FFFFFF")
    static let skExit    = UIColor(hex: "#00FFB3")   // bright teal exit
    static let skDanger  = UIColor(hex: "#FF3D5C")
    static let skLaser   = UIColor(hex: "#FF5F2E")   // vivid orange laser
    static let skGhost   = UIColor(hex: "#A78BFA")   // bright purple teleport
    static let skBridge  = UIColor(hex: "#38BDF8")   // sky blue ghost bridge

    // Difficulty level colors
    static let diffEasy    = UIColor(hex: "#4ADE80")
    static let diffMedium  = UIColor(hex: "#FACC15")
    static let diffHard    = UIColor(hex: "#FB923C")
    static let diffExtreme = UIColor(hex: "#F87171")
}

extension UIColor {
    convenience init(hex: String) {
        var s = hex.trimmingCharacters(in: .init(charactersIn: "#"))
        if s.count == 6 { s += "FF" }
        var val: UInt64 = 0
        Scanner(string: s).scanHexInt64(&val)
        self.init(
            red:   CGFloat((val >> 24) & 0xFF) / 255,
            green: CGFloat((val >> 16) & 0xFF) / 255,
            blue:  CGFloat((val >>  8) & 0xFF) / 255,
            alpha: CGFloat( val        & 0xFF) / 255
        )
    }
}

enum Fonts {
    static func mono(_ size: CGFloat, weight: UIFont.Weight = .regular) -> UIFont {
        UIFont.monospacedSystemFont(ofSize: size, weight: weight)
    }
}