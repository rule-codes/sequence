extension Sequence.Strided {
    public struct Iterator {
        @usableFromInline
        var base: Base.Iterator

        @usableFromInline
        let step: Int

        @usableFromInline
        var skipped: Int

        @inlinable
        init(base: Base.Iterator, step: Int) {
            self.base = base
            self.step = step
            self.skipped = .zero
        }
    }
}

extension Sequence.Strided.Iterator: Swift::IteratorProtocol {
    @inlinable
    public mutating func next() -> Base.Element? {
        for _ in 0..<skipped {
            guard base.next() != nil else { return nil }
        }
        skipped = step - 1
        return base.next()
    }
}

extension Sequence.Strided.Iterator: Swift::Sendable where Base.Iterator: Swift::Sendable {}
