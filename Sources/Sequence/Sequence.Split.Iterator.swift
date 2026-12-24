extension Sequence.Split {
    public struct Iterator {
        @usableFromInline
        var base: Base.Iterator

        @usableFromInline
        var remaining: Int

        @usableFromInline
        let omission: Sequence.Omission

        @usableFromInline
        let separates: (Base.Element) -> Bool

        @usableFromInline
        var finished: Bool

        @inlinable
        init(
            base: Base.Iterator,
            limit: Int,
            omission: Sequence.Omission,
            separates: @escaping (Base.Element) -> Bool
        ) {
            self.base = base
            self.remaining = limit
            self.omission = omission
            self.separates = separates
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
            guard remaining > .zero, separates(element) else {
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
