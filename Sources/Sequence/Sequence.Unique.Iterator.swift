extension Sequence.Unique {

    public struct Iterator: Swift::IteratorProtocol {
        @usableFromInline
        var _base: Base.Iterator

        @usableFromInline
        let _subject: (Base.Element) -> Subject

        @usableFromInline
        var _seen: Swift::Set<Subject>

        @inlinable
        package init(_base: Base.Iterator, _subject: @escaping (Base.Element) -> Subject) {
            self._base = _base
            self._subject = _subject
            self._seen = []
        }
    }
}

extension Sequence.Unique.Iterator {

    @inlinable
    public mutating func next() -> Base.Element? {
        while let element = _base.next() {
            if _seen.insert(_subject(element)).inserted { return element }
        }
        return nil
    }
}
