import Foundation

/// The steps after the match: the summary, the tags of the save, the link.
enum FinalStep: Equatable {
    case summary
    case tags
    case shared(URL?)
}
