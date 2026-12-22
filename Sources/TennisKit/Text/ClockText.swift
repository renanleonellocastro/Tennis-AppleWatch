import Foundation

/// Seconds as a clock: `5:09`, or `1:05:09` past an hour.
public enum ClockText {
    public static func of(_ seconds: Int) -> String {
        let hours = seconds / 3_600
        let minutes = seconds / 60 % 60
        let rest = String(format: "%02d", seconds % 60)
        guard hours > 0 else { return "\(minutes):\(rest)" }
        return "\(hours):" + String(format: "%02d", minutes) + ":\(rest)"
    }
}
