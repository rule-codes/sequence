extension Sequence {

    public struct Unique<Base: Swift::Sequence, Subject: Swift::Hashable> {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _subject: (Base.Element) -> Subject

        @inlinable
        package init(_base: Base, _subject: @escaping (Base.Element) -> Subject) {
            self._base = _base
            self._subject = _subject
        }
    }
}

extension Sequence.Unique: Swift::Sequence {

    public typealias Element = Base.Element

    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(_base: _base.makeIterator(), _subject: _subject)
    }
}
