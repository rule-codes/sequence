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

    static func unified(start: Ordinal, count: Cardinal) -> Self {
        Self(start: count == .zero ? start.predecessor.saturating() : start, count: count)
    }
}
