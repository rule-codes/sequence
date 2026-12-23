extension Swift::Sequence where Element: Swift::Sequence {

    @inlinable
    public func joined(
        by element: Element.Element
    ) -> Sequence.Join<Self, Swift::CollectionOfOne<Element.Element>> {
        let separator = Swift::CollectionOfOne(element)
        return Sequence.Join(_base: self, _separator: { _, _ in separator })
    }

    @inlinable
    public func joined<Separator: Swift::Sequence>(
        by separator: Separator
    ) -> Sequence.Join<Self, Separator>
    where Separator.Element == Element.Element {
        Sequence.Join(_base: self, _separator: { _, _ in separator })
    }

    @inlinable
    public func joined<Separator: Swift::Sequence>(
        by separator: @escaping (Element, Element) -> Separator
    ) -> Sequence.Join<Self, Separator>
    where Separator.Element == Element.Element {
        Sequence.Join(_base: self, _separator: separator)
    }
}
