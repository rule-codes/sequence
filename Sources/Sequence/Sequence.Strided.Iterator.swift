extension Sequence.Strided {
    public struct Iterator {
        @usableFromInline
        var base: Base.Iterator

        @usableFromInline
        let gap: Int

        @usableFromInline
        var skipped: Int

        @inlinable
        init(base: Base.Iterator, gap: Int) {
            self.base = base
            self.gap = gap
            self.skipped = .zero
        }
    }
}

extension Sequence.Strided.Iterator: Swift::IteratorProtocol {
    @inlinable
    public mutating func next() -> Base.Element? {
        for _ in stride(from: 0, to: skipped, by: 1) {
            guard base.next() != nil else { return nil }
        }
        skipped = gap
        return base.next()
    }
}

extension Sequence.Strided.Iterator: Swift::Sendable where Base.Iterator: Swift::Sendable {}
