extension Sequence.Repetition {

    public struct Index: Swift::Comparable {
        @usableFromInline
        let _repetition: Int

        @usableFromInline
        let _position: Base.Index

        @inlinable
        package init(_repetition: Int, _position: Base.Index) {
            self._repetition = _repetition
            self._position = _position
        }
    }
}

extension Sequence.Repetition.Index {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs._repetition == rhs._repetition && lhs._position == rhs._position
    }

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        (lhs._repetition, lhs._position) < (rhs._repetition, rhs._position)
    }
}

extension Sequence.Repetition.Index: Swift::Sendable where Base.Index: Swift::Sendable {}

extension Sequence.Repetition.Index: Swift::Hashable where Base.Index: Swift::Hashable {}
