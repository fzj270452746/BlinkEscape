import UIKit

// Centralized haptic feedback — call from any thread, fires on main.
enum HapticEngine {
    static func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle = .medium) {
        DispatchQueue.main.async {
            UIImpactFeedbackGenerator(style: style).impactOccurred()
        }
    }

    static func notification(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        DispatchQueue.main.async {
            UINotificationFeedbackGenerator().notificationOccurred(type)
        }
    }

    // Game events
    static func move()    { impact(.light) }
    static func collect() { impact(.medium) }
    static func blink()   { impact(.soft) }
    static func death()   { notification(.error) }
    static func win()     { notification(.success) }
    static func bump()    { impact(.rigid) }
}
