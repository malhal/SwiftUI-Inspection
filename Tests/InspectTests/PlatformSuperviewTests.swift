import XCTest
import SwiftUI
@testable import Inspect

#if os(macOS)
import AppKit
private typealias PlatformScrollView = NSScrollView
private typealias PlatformTableView = NSTableView
#else
import UIKit
private typealias PlatformScrollView = UIScrollView
private typealias PlatformTableView = UITableView
#endif

private extension EnvironmentValues {
    @Entry var testValue = "default"
}

private struct EnvironmentReader: View {
    @Environment(\.testValue) private var testValue
    let action: (String) -> Void

    var body: some View {
        Color.clear
            .onAppear {
                action(testValue)
            }
    }
}

@MainActor
final class PlatformSuperviewTests: XCTestCase {
    #if os(macOS)
    private var window: NSWindow?

    private func present<V: View>(_ view: V) {
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 400, height: 400),
            styleMask: [.titled],
            backing: .buffered,
            defer: false
        )
        window.isReleasedWhenClosed = false
        window.contentView = NSHostingView(rootView: view)
        window.makeKeyAndOrderFront(nil)
        self.window = window
    }

    override func tearDown() async throws {
        window?.close()
        window = nil
    }
    #else
    private var window: UIWindow?

    private func present<V: View>(_ view: V) {
        let window: UIWindow
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            window = UIWindow(windowScene: scene)
        } else {
            window = UIWindow(frame: CGRect(x: 0, y: 0, width: 400, height: 800))
        }
        window.rootViewController = UIHostingController(rootView: view)
        window.makeKeyAndVisible()
        self.window = window
    }

    override func tearDown() async throws {
        window?.isHidden = true
        window = nil
    }
    #endif

    func testFindsScrollView() throws {
        let expectation = XCTestExpectation()

        present(
            ScrollView {
                PlatformSuperview(of: PlatformScrollView.self) { scrollView in
                    Color.clear
                        .onAppear {
                            XCTAssertNotNil(scrollView.window)
                            expectation.fulfill()
                        }
                }
                .frame(height: 100)
            }
        )

        wait(for: [expectation], timeout: 1)
    }

    // The content is inside the found view, so a PlatformSuperview in the content finds the same view.
    func testContentIsInsideSuperview() throws {
        let expectation = XCTestExpectation()

        present(
            ScrollView {
                PlatformSuperview(of: PlatformScrollView.self) { outer in
                    PlatformSuperview(of: PlatformScrollView.self) { inner in
                        Color.clear
                            .onAppear {
                                XCTAssertIdentical(inner, outer)
                                expectation.fulfill()
                            }
                    }
                }
                .frame(height: 100)
            }
        )

        wait(for: [expectation], timeout: 1)
    }

    func testNoMatchingSuperview() throws {
        let expectation = XCTestExpectation()
        expectation.isInverted = true

        present(
            PlatformSuperview(of: PlatformTableView.self) { _ in
                Color.clear
                    .onAppear {
                        expectation.fulfill()
                    }
            }
        )

        wait(for: [expectation], timeout: 0.5)
    }

    func testEnvironmentReachesContent() throws {
        let expectation = XCTestExpectation()

        present(
            ScrollView {
                PlatformSuperview(of: PlatformScrollView.self) { _ in
                    EnvironmentReader { value in
                        XCTAssertEqual(value, "outside")
                        expectation.fulfill()
                    }
                }
                .frame(height: 100)
            }
            .environment(\.testValue, "outside")
        )

        wait(for: [expectation], timeout: 1)
    }
}
