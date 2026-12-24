extension Sequence.Split {

    @usableFromInline
    package enum Separation {
        case element(Base.Element, equals: (Base.Element, Base.Element) -> Bool)
        case predicate((Base.Element) -> Bool)
    }
}

extension Sequence.Split.Separation {

    @inlinable
    package func separates(_ element: Base.Element) -> Bool {
        switch self {
        case .element(let separator, let equals): equals(element, separator)
        case .predicate(let predicate): predicate(element)
        }
    }
}
