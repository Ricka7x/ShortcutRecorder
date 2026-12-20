import SwiftUI

/// Colours, sizing and typography for ``ShortcutRecorderView``.
///
/// The package knows nothing about an app's theme system. Build one of these from your
/// own theme tokens in a single place and apply it with `.shortcutRecorderStyle(_:)`.
public struct ShortcutRecorderStyle {
    /// Accent used for the recording ring and the recording text.
    public var accent: Color
    /// Fill of the recorder in its idle state.
    public var background: Color
    /// Fill of the recorder while the pointer is over it.
    public var hoverBackground: Color
    /// Hairline border in the idle state.
    public var border: Color
    /// Colour of the shortcut glyphs.
    public var text: Color
    /// Secondary text, used for the placeholder and the remove button.
    public var secondaryText: Color
    /// Colour of inline conflict messages and the error ring.
    public var error: Color
    public var cornerRadius: CGFloat
    public var height: CGFloat
    public var minWidth: CGFloat
    /// Space on each side of the text. The default leaves room for the remove button; a smaller value makes a
    /// compact recorder, where a long shortcut can sit under that button while the pointer is over it.
    public var horizontalPadding: CGFloat
    /// Placeholder, prompt and conflict text.
    public var font: Font
    /// The recorded shortcut itself.
    public var shortcutFont: Font
    /// For a compact recorder in a fixed space: a conflict message never makes the recorder wider than `minWidth`. A
    /// short label is shown, and the whole sentence is the tooltip. Off by default, where the recorder grows to fit.
    public var messagesFitWidth: Bool

    public init(
        accent: Color = .accentColor,
        background: Color = Color(nsColor: .controlBackgroundColor),
        hoverBackground: Color = Color(nsColor: .quaternaryLabelColor).opacity(0.5),
        border: Color = Color(nsColor: .separatorColor),
        text: Color = Color(nsColor: .labelColor),
        secondaryText: Color = Color(nsColor: .secondaryLabelColor),
        error: Color = Color(nsColor: .systemRed),
        cornerRadius: CGFloat = 8,
        height: CGFloat = 28,
        minWidth: CGFloat = 150,
        font: Font = .system(size: 12, weight: .medium),
        shortcutFont: Font = .system(size: 13, weight: .semibold),
        horizontalPadding: CGFloat = 26,
        messagesFitWidth: Bool = false
    ) {
        self.accent = accent
        self.background = background
        self.hoverBackground = hoverBackground
        self.border = border
        self.text = text
        self.secondaryText = secondaryText
        self.error = error
        self.cornerRadius = cornerRadius
        self.height = height
        self.minWidth = minWidth
        self.font = font
        self.shortcutFont = shortcutFont
        self.horizontalPadding = horizontalPadding
        self.messagesFitWidth = messagesFitWidth
    }

    /// Follows the system appearance and the user's system accent colour.
    public static let `default` = ShortcutRecorderStyle()
}

private struct ShortcutRecorderStyleKey: EnvironmentKey {
    static let defaultValue = ShortcutRecorderStyle.default
}

extension EnvironmentValues {
    var shortcutRecorderStyle: ShortcutRecorderStyle {
        get { self[ShortcutRecorderStyleKey.self] }
        set { self[ShortcutRecorderStyleKey.self] = newValue }
    }
}

extension View {
    /// Styles every ``ShortcutRecorderView`` in this view hierarchy.
    public func shortcutRecorderStyle(_ style: ShortcutRecorderStyle) -> some View {
        environment(\.shortcutRecorderStyle, style)
    }
}
