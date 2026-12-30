public import Cardinal

extension Sequence {

    public struct Repetition<Base: Swift::Collection> {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _count: Int

        @inlinable
        public init(base: Base, count: Cardinal) {
            self._base = base
            self._count = Int(clamping: count)
        }
    }
}

extension Sequence.Repetition: Swift::Sendable where Base: Swift::Sendable {}

extension Sequence.Repetition: Swift.Equatable where Base: Swift.Equatable {}
extension Sequence.Repetition: Swift.Hashable where Base: Swift.Hashable {}
