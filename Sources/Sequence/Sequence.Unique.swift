extension Sequence {

    public struct Unique<Base: Swift::Sequence, Subject: Swift::Hashable> {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _subject: (Base.Element) -> Subject

        @inlinable
        public init(base: Base, subject: @escaping (Base.Element) -> Subject) {
            self._base = base
            self._subject = subject
        }
    }
}

extension Sequence.Unique where Subject == Base.Element {

    @inlinable
    public init(base: Base) {
        self.init(base: base, subject: { $0 })
    }
}

extension Sequence.Unique: Swift::Sequence {

    public typealias Element = Base.Element

    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(_base: _base.makeIterator(), _subject: _subject)
    }
}
