extension Sequence {

    public struct Concatenation<First: Swift::Sequence, Second: Swift::Sequence>
    where First.Element == Second.Element {
        @usableFromInline
        let _first: First

        @usableFromInline
        let _second: Second

        @inlinable
        public init(first: First, second: Second) {
            self._first = first
            self._second = second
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
        Int(clamping: UInt(Swift::max(0, _first.underestimatedCount)) + UInt(Swift::max(0, _second.underestimatedCount)))
    }
}

extension Sequence.Concatenation: Swift.Equatable where First: Swift.Equatable, Second: Swift.Equatable {}
extension Sequence.Concatenation: Swift.Hashable where First: Swift.Hashable, Second: Swift.Hashable {}
