extension Sequence {

    public struct Interspersion<Base: Swift::Sequence> {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _separator: Base.Element

        @inlinable
        public init(base: Base, separator: Base.Element) {
            self._base = base
            self._separator = separator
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
