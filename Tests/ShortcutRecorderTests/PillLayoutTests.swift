import AppKit
import SwiftUI
import XCTest
@testable import ShortcutRecorder

@MainActor
final class PillLayoutTests: XCTestCase {
    private func size(of pill: ShortcutRecorderPill, style: ShortcutRecorderStyle = .default) -> CGSize {
        NSHostingView(rootView: pill.shortcutRecorderStyle(style)).fittingSize
    }

    func testEveryStateRespectsTheMinimumSize() {
        let style = ShortcutRecorderStyle.default
        let pills: [ShortcutRecorderPill] = [
            .init(shortcutText: nil, isRecording: false),
            .init(shortcutText: "⇧⌘B", isRecording: false),
            .init(shortcutText: "⇧⌘B", isRecording: false, isHovering: true),
            .init(shortcutText: "⇧⌘B", isRecording: true),
            .init(shortcutText: nil, isRecording: true, liveModifiers: "⇧⌘"),
            .init(shortcutText: nil, isRecording: true, feedback: .error("Used by “Quit”")),
        ]
        for pill in pills {
            let fitted = size(of: pill)
            XCTAssertGreaterThanOrEqual(fitted.width, style.minWidth)
            XCTAssertGreaterThanOrEqual(fitted.height, style.height)
        }
    }

    func testHoveringAFilledShortcutDoesNotChangeItsSize() {
        let idle = size(of: .init(shortcutText: "⇧⌘B", isRecording: false))
        let hovered = size(of: .init(shortcutText: "⇧⌘B", isRecording: false, isHovering: true))
        XCTAssertEqual(idle, hovered, "The remove button must not shift the layout")
    }

    func testStyleOverridesAreApplied() {
        var style = ShortcutRecorderStyle.default
        style.minWidth = 220
        style.height = 36
        let fitted = size(of: .init(shortcutText: nil, isRecording: false), style: style)
        XCTAssertGreaterThanOrEqual(fitted.width, 220)
        XCTAssertGreaterThanOrEqual(fitted.height, 36)
    }

    func testSmallPaddingKeepsACompactRecorderTheSameSizeInEveryNormalState() {
        var style = ShortcutRecorderStyle(horizontalPadding: 8)
        style.minWidth = 112
        style.font = .system(size: 11, weight: .medium)
        let pills: [ShortcutRecorderPill] = [
            .init(shortcutText: nil, isRecording: false),
            .init(shortcutText: nil, isRecording: true),
            .init(shortcutText: "⌃⌥⇧⌘B", isRecording: false),
            .init(shortcutText: nil, isRecording: true, liveModifiers: "⌃⌥⇧⌘"),
        ]
        for pill in pills {
            XCTAssertEqual(size(of: pill, style: style).width, 112, accuracy: 0.5)
        }
    }

    func testDefaultPaddingIsUnchanged() {
        XCTAssertEqual(ShortcutRecorderStyle.default.horizontalPadding, 26)
    }

    func testLongConflictMessageGrowsInsteadOfClipping() {
        let short = size(of: .init(shortcutText: nil, isRecording: true))
        let long = size(of: .init(shortcutText: nil, isRecording: true, feedback: .error("Used by “A Very Long Menu Item Title”")))
        XCTAssertGreaterThan(long.width, short.width)
    }

    func testACompactRecorderKeepsOneWidthWhateverItSays() {
        var style = ShortcutRecorderStyle(horizontalPadding: 8, messagesFitWidth: true)
        style.minWidth = 112
        style.font = .system(size: 11, weight: .medium)
        let messages: [ShortcutRecordingController.Feedback] = [
            .error("Add ⌘, ⌥ or ⌃"), .error("Used by “A Very Long Menu Item Title”"), .error("Not allowed on this macOS"),
            .warning("Reserved by macOS. Press again to use it"),
        ]
        for feedback in messages {
            let pill = ShortcutRecorderPill(shortcutText: nil, isRecording: true, feedback: feedback)
            XCTAssertEqual(size(of: pill, style: style).width, 112, accuracy: 0.5, "\(feedback)")
        }
    }

    func testMessagesStillGrowTheRecorderUnlessAsked() {
        XCTAssertFalse(ShortcutRecorderStyle.default.messagesFitWidth)
    }
}
