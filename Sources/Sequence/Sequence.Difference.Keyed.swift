public import Ordinal

extension Sequence.Difference {

    public struct Keyed: Sendable, Hashable {

        public let placements: [Sequence.Difference.Keyed.Placement]

        public let removed: [Ordinal]

        public init(placements: [Sequence.Difference.Keyed.Placement], removed: [Ordinal]) {
            self.placements = placements
            self.removed = removed
        }
    }
}

extension Sequence.Difference.Keyed {

    @inlinable
    public init<Key: Hashable>(
        old: [Key?],
        new: [Key?],
        compatible: (Ordinal, Ordinal) -> Bool = { _, _ in true }
    ) {
        var keyed: [Key: [Int]] = [:]
        keyed.reserveCapacity(old.count)
        var unkeyed: [Int] = []
        for index in old.indices.reversed() {
            if let key = old[index] {
                keyed[key, default: []].append(index)
            } else {
                unkeyed.append(index)
            }
        }
        unkeyed.reverse()
        var used = [Bool](repeating: false, count: old.count)
        var sources = [Int?](repeating: nil, count: new.count)
        var cursor = 0
        for index in new.indices {
            let candidate: Int?
            if let key = new[index] {
                candidate = keyed[key]?.popLast()
            } else if cursor < unkeyed.count {
                candidate = unkeyed[cursor]
                cursor += 1
            } else {
                candidate = nil
            }
            if let candidate, compatible(Ordinal(UInt(bitPattern: candidate)), Ordinal(UInt(bitPattern: index))) {
                sources[index] = candidate
                used[candidate] = true
            }
        }
        let stable = Sequence.Increasing.longest(sources)
        var removed: [Ordinal] = []
        for (index, isUsed) in used.enumerated() where !isUsed {
            removed.append(Ordinal(UInt(bitPattern: index)))
        }
        self.init(
            placements: zip(sources, stable).map { source, isStable in
                guard let source else { return .inserted }
                return isStable ? .kept(Ordinal(UInt(bitPattern: source))) : .moved(Ordinal(UInt(bitPattern: source)))
            },
            removed: removed
        )
    }
}
