extension Swift::Sequence where Element: Swift::Hashable {

    @inlinable
    public func uniqued() -> Sequence.Unique<Self, Element> {
        Sequence.Unique(_base: self, _subject: { $0 })
    }
}
