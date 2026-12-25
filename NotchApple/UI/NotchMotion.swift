import SwiftUI

/// True for the moment the notch springs open or shut. Looping effects (liquid metal, the AI orb) hold still while it is
/// true, so the GPU and the main thread spend every frame on the open/close spring and it stays smooth on every Mac.
final class NotchMotion: ObservableObject {
    static let shared = NotchMotion()
    @Published private(set) var moving = false
    private var token = 0

    /// Call when the notch starts opening or closing; `duration` covers the spring settling.
    func began(duration: TimeInterval = 0.55) {
        token += 1
        let mine = token
        if !moving { moving = true }
        DispatchQueue.main.asyncAfter(deadline: .now() + duration) { [weak self] in
            guard let self, self.token == mine else { return }
            self.moving = false
        }
    }
}
