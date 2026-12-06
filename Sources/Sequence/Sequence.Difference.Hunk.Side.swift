public import Cardinal
public import Ordinal

extension Sequence.Difference.Hunk {

    public struct Side: Sendable, Hashable {

        public let start: Ordinal

        public let count: Cardinal

        public init(start: Ordinal, count: Cardinal) {
            self.start = start
            self.count = count
        }
    }
}

extension Sequence.Difference.Hunk.Side {

    /// A side whose start follows unified diff: an empty side starts at the line
    /// that precedes it, so an empty side at the top of the file starts at 0.
    static func unified(start: Ordinal, count: Cardinal) -> Self {
        Self(start: count == .zero ? start.predecessor.saturating() : start, count: count)
    }
}
