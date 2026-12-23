extension Sequence.Concatenation {

    public struct Iterator: Swift::IteratorProtocol {
        @usableFromInline
        var _first: First.Iterator?

        @usableFromInline
        let _second: Second

        @usableFromInline
        var _rest: Second.Iterator?

        @inlinable
        package init(_first: First.Iterator, _second: Second) {
            self._first = _first
            self._second = _second
            self._rest = nil
        }
    }
}

extension Sequence.Concatenation.Iterator {

    @inlinable
    public mutating func next() -> First.Element? {
        if _first != nil {
            if let element = _first?.next() { return element }
            _first = nil
            _rest = _second.makeIterator()
        }
        return _rest?.next()
    }
}
