extension Sequence.Interspersion {

    public struct Iterator: Swift::IteratorProtocol {
        @usableFromInline
        var _base: Base.Iterator

        @usableFromInline
        let _separator: Base.Element

        @usableFromInline
        var _pending: Base.Element?

        @usableFromInline
        var _started: Bool

        @inlinable
        package init(_base: Base.Iterator, _separator: Base.Element) {
            self._base = _base
            self._separator = _separator
            self._pending = nil
            self._started = false
        }
    }
}

extension Sequence.Interspersion.Iterator {

    @inlinable
    public mutating func next() -> Base.Element? {
        if let element = _pending {
            _pending = nil
            return element
        }
        guard let element = _base.next() else { return nil }
        guard _started else {
            _started = true
            return element
        }
        _pending = element
        return _separator
    }
}
