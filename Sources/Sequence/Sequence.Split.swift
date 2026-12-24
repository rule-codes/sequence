public import Cardinal

extension Sequence {
    public struct Split<Base: Swift::Sequence> {
        @usableFromInline
        let base: Base

        @usableFromInline
        let limit: Int

        @usableFromInline
        let omission: Sequence.Omission

        @usableFromInline
        let separates: (Base.Element) -> Bool

        @inlinable
        public init(
            base: Base,
            limit: Cardinal? = nil,
            omitting omission: Sequence.Omission = .nothing,
            where separates: @escaping (Base.Element) -> Bool
        ) {
            self.base = base
            self.limit = limit.map { Int(clamping: $0) } ?? .max
            self.omission = omission
            self.separates = separates
        }
    }
}

extension Sequence.Split where Base.Element: Swift::Equatable {
    @inlinable
    public init(
        base: Base,
        separator: Base.Element,
        limit: Cardinal? = nil,
        omitting omission: Sequence.Omission = .nothing
    ) {
        self.init(base: base, limit: limit, omitting: omission, where: { $0 == separator })
    }
}

extension Sequence.Split: Swift::Sequence {
    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(base: base.makeIterator(), limit: limit, omission: omission, separates: separates)
    }
}
