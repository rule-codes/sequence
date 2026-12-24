extension Sequence {

    public struct Join<Base: Swift::Sequence, Separator: Swift::Sequence>
    where Base.Element: Swift::Sequence, Separator.Element == Base.Element.Element {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _separator: (Base.Element, Base.Element) -> Separator

        @inlinable
        public init(
            base: Base,
            separator: @escaping (Base.Element, Base.Element) -> Separator
        ) {
            self._base = base
            self._separator = separator
        }

        @inlinable
        public init(base: Base, separator: Separator) {
            self.init(base: base, separator: { _, _ in separator })
        }
    }
}

extension Sequence.Join where Separator == Swift::CollectionOfOne<Base.Element.Element> {

    @inlinable
    public init(base: Base, separator: Base.Element.Element) {
        self.init(base: base, separator: Swift::CollectionOfOne(separator))
    }
}

extension Sequence.Join: Swift::Sequence {

    public typealias Element = Separator.Element

    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(_base: _base.makeIterator(), _separator: _separator)
    }
}
