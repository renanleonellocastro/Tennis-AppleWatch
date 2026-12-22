import TennisCore

/// The text key of each choice of the setup and of the tags.
public enum OptionText {
    public static func of(_ format: MatchFormat) -> TextKey {
        [.formatBestOfThree, .formatMatchTieBreak, .formatOneSet, .formatProSet, .formatTieBreakOnly][format.rawValue]
    }

    public static func of(_ detail: DetailLevel) -> TextKey {
        detail == .simple ? .detailSimple : .detailDetailed
    }

    public static func of(_ player: Player) -> TextKey {
        player == .me ? .playerMe : .playerOpponent
    }

    public static func of(_ surface: Surface) -> TextKey {
        [.tagNotSet, .surfaceClay, .surfaceHard, .surfaceGrass][surface.rawValue]
    }

    public static func of(_ kind: MatchKind) -> TextKey {
        [.tagNotSet, .kindMatch, .kindFriendly][kind.rawValue]
    }

    public static func of(_ ending: Ending) -> TextKey {
        [.endingTitle, .endingWinner, .endingAce, .endingNet, .endingOut][ending.rawValue]
    }

    public static func of(_ side: OutSide) -> TextKey {
        [.endingOut, .outLong, .outWideLeft, .outWideRight, .outOwnSide][side.rawValue]
    }

    public static func of(_ pressure: PressureLabel.Kind) -> TextKey {
        switch pressure {
        case .breakPoint: return .breakPoint
        case .setPoint: return .setPoint
        case .matchPoint: return .matchPoint
        }
    }

    public static func of(_ notice: MatchNotice) -> TextKey {
        switch notice {
        case .game: return .noticeGame
        case .set: return .noticeSet
        case .changeEnds: return .noticeChangeEnds
        }
    }
}
