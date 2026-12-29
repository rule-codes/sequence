extension Sequence.Join {

    @usableFromInline
    enum Separation {
        case fixed(Separator)
        case between((Base.Element, Base.Element) -> Separator)
    }
}

extension Sequence.Join.Separation {

    @inlinable
    func callAsFunction(_ previous: Base.Element, _ following: Base.Element) -> Separator {
        switch self {
        case .fixed(let separator): separator
        case .between(let separator): separator(previous, following)
        }
    }
}
