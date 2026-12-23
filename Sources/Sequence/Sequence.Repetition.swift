extension Sequence {

    public struct Repetition<Base: Swift::Collection> {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _count: Int

        @inlinable
        package init(_base: Base, _count: Int) {
            self._base = _base
            self._count = _count
        }
    }
}

extension Sequence.Repetition: Swift::Sendable where Base: Swift::Sendable {}
