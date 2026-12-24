extension Sequence.Concatenation where First: Swift::Collection, Second: Swift::Collection {

    public enum Index: Swift::Comparable {
        case first(First.Index)
        case second(Second.Index)
    }
}

extension Sequence.Concatenation.Index
where First: Swift::Collection, Second: Swift::Collection {

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case (.first(let left), .first(let right)): left < right
        case (.second(let left), .second(let right)): left < right
        case (.first, .second): true
        case (.second, .first): false
        }
    }
}

extension Sequence.Concatenation.Index: Swift::Sendable
where
    First: Swift::Collection,
    Second: Swift::Collection,
    First.Index: Swift::Sendable,
    Second.Index: Swift::Sendable
{}

extension Sequence.Concatenation.Index: Swift::Hashable
where
    First: Swift::Collection,
    Second: Swift::Collection,
    First.Index: Swift::Hashable,
    Second.Index: Swift::Hashable
{}
