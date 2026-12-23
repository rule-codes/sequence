extension Sequence.Join {

    public struct Iterator: Swift::IteratorProtocol {
        @usableFromInline
        var _base: Base.Iterator

        @usableFromInline
        let _separator: (Base.Element, Base.Element) -> Separator

        @usableFromInline
        var _segment: Base.Element?

        @usableFromInline
        var _gap: Separator.Iterator?

        @usableFromInline
        var _content: Base.Element.Iterator?

        @inlinable
        package init(
            _base: Base.Iterator,
            _separator: @escaping (Base.Element, Base.Element) -> Separator
        ) {
            self._base = _base
            self._separator = _separator
            self._segment = nil
            self._gap = nil
            self._content = nil
        }
    }
}

extension Sequence.Join.Iterator {

    @inlinable
    public mutating func next() -> Separator.Element? {
        while true {
            if _gap != nil {
                if let element = _gap?.next() { return element }
                _gap = nil
                _content = _segment?.makeIterator()
            }
            if let element = _content?.next() { return element }
            _content = nil
            guard let following = _base.next() else { return nil }
            if let previous = _segment {
                _gap = _separator(previous, following).makeIterator()
            } else {
                _content = following.makeIterator()
            }
            _segment = following
        }
    }
}
