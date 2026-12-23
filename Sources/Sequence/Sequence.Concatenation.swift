extension Sequence {

    public struct Concatenation<First: Swift::Sequence, Second: Swift::Sequence>
    where First.Element == Second.Element {
        @usableFromInline
        let _first: First

        @usableFromInline
        let _second: Second

        @inlinable
        package init(_first: First, _second: Second) {
            self._first = _first
            self._second = _second
        }
    }
}

extension Sequence.Concatenation: Swift::Sendable
where First: Swift::Sendable, Second: Swift::Sendable {}

extension Sequence.Concatenation: Swift::Sequence {

    public typealias Element = First.Element

    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(_first: _first.makeIterator(), _second: _second)
    }

    @inlinable
    public var underestimatedCount: Int {
        _first.underestimatedCount + _second.underestimatedCount
    }
}
