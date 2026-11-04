import SwiftUI

extension View {
    /// Liquid Glass behind content in `shape` (iOS 26+). No-op when off or unsupported.
    @ViewBuilder
    func toolboxGlass<S: Shape>(_ on: Bool, in shape: S) -> some View {
        if on, #available(iOS 26.0, *) {
            self.glassEffect(.regular.interactive(), in: shape)
        } else {
            self
        }
    }
}
