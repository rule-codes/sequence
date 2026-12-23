extension Sequence {

    public struct Join<Base: Swift::Sequence, Separator: Swift::Sequence>
    where Base.Element: Swift::Sequence, Separator.Element == Base.Element.Element {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _separator: (Base.Element, Base.Element) -> Separator

        @inlinable
        package init(
            _base: Base,
            _separator: @escaping (Base.Element, Base.Element) -> Separator
        ) {
            self._base = _base
            self._separator = _separator
        }
    }
}

extension Sequence.Join: Swift::Sequence {

    public typealias Element = Separator.Element

    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(_base: _base.makeIterator(), _separator: _separator)
    }
}
