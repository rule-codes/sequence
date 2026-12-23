extension Sequence.Join.Index
where Base: Swift::Collection, Base.Element: Swift::Collection, Separator: Swift::Collection {

    @usableFromInline
    package enum Place {
        case separator(Separator, Separator.Index)
        case content(Base.Element.Index)
        case end
    }
}
