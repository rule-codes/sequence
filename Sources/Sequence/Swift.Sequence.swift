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
}
