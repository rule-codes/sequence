extension Sequence.Split {
    public struct Iterator {
        @usableFromInline
        var base: Base.Iterator

        @usableFromInline
        var remaining: Int

        @usableFromInline
        let omission: Sequence.Omission

        @usableFromInline
        let separation: Separation

        @usableFromInline
        var finished: Bool

        @inlinable
        init(
            base: Base.Iterator,
            limit: Int,
            omission: Sequence.Omission,
            separation: Separation
        ) {
            self.base = base
            self.remaining = limit
            self.omission = omission
            self.separation = separation
            self.finished = false
        }
    }
}

extension Sequence.Split.Iterator: Swift::IteratorProtocol {
    @inlinable
    public mutating func next() -> [Base.Element]? {
        guard !finished else { return nil }
        var piece: [Base.Element] = []
        while let element = base.next() {
            guard remaining > .zero, separation.separates(element) else {
                piece.append(element)
                continue
            }
            guard omission == .empty, piece.isEmpty else {
                remaining -= 1
                return piece
            }
        }
        finished = true
        return omission == .empty && piece.isEmpty ? nil : piece
    }
}
