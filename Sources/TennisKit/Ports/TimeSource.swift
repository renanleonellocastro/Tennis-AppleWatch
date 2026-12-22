import Foundation

/// The wall clock, handed in so tests can move it.
@MainActor
public protocol TimeSource: AnyObject {
    var now: Date { get }
}
