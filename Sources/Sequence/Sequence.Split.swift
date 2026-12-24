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
        let separation: Separation

        @inlinable
        public init(
            base: Base,
            limit: Cardinal? = nil,
            omitting omission: Sequence.Omission = .nothing,
            where separates: @escaping (Base.Element) -> Bool
        ) {
            self.init(base: base, limit: limit, omitting: omission, separation: .predicate(separates))
        }

        @inlinable
        package init(base: Base, limit: Cardinal?, omitting omission: Sequence.Omission, separation: Separation) {
            self.base = base
            self.limit = limit.map { Int(clamping: $0) } ?? .max
            self.omission = omission
            self.separation = separation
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
        self.init(base: base, limit: limit, omitting: omission, separation: .element(separator) { $0 == $1 })
    }
}

extension Sequence.Split: Swift::Sequence {
    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(base: base.makeIterator(), limit: limit, omission: omission, separation: separation)
    }
}
