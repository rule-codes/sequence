extension Sequence {

    public struct Interspersion<Base: Swift::Sequence> {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _separator: Base.Element

        @inlinable
        package init(_base: Base, _separator: Base.Element) {
            self._base = _base
            self._separator = _separator
        }
    }
}

extension Sequence.Interspersion: Swift::Sendable
where Base: Swift::Sendable, Base.Element: Swift::Sendable {}

extension Sequence.Interspersion: Swift::Sequence {

    public typealias Element = Base.Element

    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(_base: _base.makeIterator(), _separator: _separator)
    }
}
