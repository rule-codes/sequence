public import Cardinal

extension Sequence {
    public struct Strided<Base: Swift::Sequence> {
        @usableFromInline
        let base: Base

        @usableFromInline
        let step: Int

        @inlinable
        public init?(base: Base, step: Cardinal) {
            guard step > .zero else { return nil }
            self.base = base
            self.step = Int(clamping: step)
        }
    }
}

extension Sequence.Strided: Swift::Sequence {
    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(base: base.makeIterator(), step: step)
    }
}

extension Sequence.Strided: Swift::Sendable where Base: Swift::Sendable {}
