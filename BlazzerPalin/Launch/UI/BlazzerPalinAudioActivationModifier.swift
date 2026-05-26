import SwiftUI

#if canImport(UIKit)
import UIKit

private struct BlazzerPalinAudioActivationModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .onAppear {
                BlazzerPalinBrowserRuntime.activateGameAudio()
            }
            .onReceive(NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)) { _ in
                BlazzerPalinBrowserRuntime.activateGameAudio()
            }
    }
}

extension View {
    func blazzerPalinKeepsAudioAlive() -> some View {
        modifier(BlazzerPalinAudioActivationModifier())
    }
}
#endif
