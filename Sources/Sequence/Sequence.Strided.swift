public import Cardinal

extension Sequence {
    public struct Strided<Base: Swift::Sequence> {
        @usableFromInline
        let base: Base

        @usableFromInline
        let gap: Int

        @inlinable
        public init?(base: Base, step: Cardinal) {
            guard step > .zero else { return nil }
            self.base = base
            self.gap = Int(clamping: step.subtract.saturating(.one))
        }
    }
}

extension Sequence.Strided: Swift::Sequence {
    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(base: base.makeIterator(), gap: gap)
    }
}

extension Sequence.Strided: Swift::Sendable where Base: Swift::Sendable {}
