extension Swift::Sequence {

    @inlinable
    public func concatenated<Other: Swift::Sequence>(
        with other: Other
    ) -> Sequence.Concatenation<Self, Other>
    where Other.Element == Element {
        Sequence.Concatenation(_first: self, _second: other)
    }

    @inlinable
    public func interspersed(with separator: Element) -> Sequence.Interspersion<Self> {
        Sequence.Interspersion(_base: self, _separator: separator)
    }

    @inlinable
    public func scanned<Output>(
        from initial: Output,
        by combine: @escaping (Output, Element) -> Output
    ) -> Sequence.Scan<Self, Output> {
        Sequence.Scan(_base: self, _initial: initial, _seed: { combine(initial, $0) }, _combine: combine)
    }

    @inlinable
    public func scanned(
        by combine: @escaping (Element, Element) -> Element
    ) -> Sequence.Scan<Self, Element> {
        Sequence.Scan(_base: self, _initial: nil, _seed: { $0 }, _combine: combine)
    }

    @inlinable
    public func uniqued<Subject: Swift::Hashable>(
        on subject: @escaping (Element) -> Subject
    ) -> Sequence.Unique<Self, Subject> {
        Sequence.Unique(_base: self, _subject: subject)
    }

    @inlinable
    public func unwrapped<Wrapped>() -> Swift::LazyMapSequence<
        Swift::LazyFilterSequence<Swift::LazyMapSequence<Self, Wrapped?>>,
        Wrapped
    > where Element == Wrapped? {
        lazy.compactMap { $0 }
    }

    @inlinable
    public func first<Output, Failure: Swift::Error>(
        unwrapping transform: (Element) throws(Failure) -> Output?
    ) throws(Failure) -> Output? {
        var iterator = makeIterator()
        while let element = iterator.next() {
            if let output = try transform(element) { return output }
        }
        return nil
    }
}
