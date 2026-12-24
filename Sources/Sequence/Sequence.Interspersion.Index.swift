extension Sequence.Interspersion where Base: Swift::Collection {

    public struct Index: Swift::Comparable {
        @usableFromInline
        let _position: Base.Index

        @usableFromInline
        let _isSeparator: Bool

        @inlinable
        package init(_position: Base.Index, _isSeparator: Bool) {
            self._position = _position
            self._isSeparator = _isSeparator
        }
    }
}

extension Sequence.Interspersion.Index where Base: Swift::Collection {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs._position == rhs._position && lhs._isSeparator == rhs._isSeparator
    }

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        guard lhs._position == rhs._position else { return lhs._position < rhs._position }
        return lhs._isSeparator && !rhs._isSeparator
    }
}

extension Sequence.Interspersion.Index: Swift::Sendable
where Base: Swift::Collection, Base.Index: Swift::Sendable {}

extension Sequence.Interspersion.Index: Swift::Hashable
where Base: Swift::Collection, Base.Index: Swift::Hashable {}
