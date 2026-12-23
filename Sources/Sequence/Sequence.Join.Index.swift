extension Sequence.Join
where Base: Swift::Collection, Base.Element: Swift::Collection, Separator: Swift::Collection {

    public struct Index: Swift::Comparable {
        @usableFromInline
        let _segment: Base.Index

        @usableFromInline
        let _place: Place

        @inlinable
        package init(_segment: Base.Index, _place: Place) {
            self._segment = _segment
            self._place = _place
        }
    }
}

extension Sequence.Join.Index
where Base: Swift::Collection, Base.Element: Swift::Collection, Separator: Swift::Collection {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        guard lhs._segment == rhs._segment else { return false }
        switch (lhs._place, rhs._place) {
        case (.separator(_, let left), .separator(_, let right)): return left == right
        case (.content(let left), .content(let right)): return left == right
        case (.end, .end): return true
        default: return false
        }
    }

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        guard lhs._segment == rhs._segment else { return lhs._segment < rhs._segment }
        switch (lhs._place, rhs._place) {
        case (.separator(_, let left), .separator(_, let right)): return left < right
        case (.content(let left), .content(let right)): return left < right
        case (.separator, .content): return true
        default: return false
        }
    }
}
