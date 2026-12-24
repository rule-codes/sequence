extension Sequence.Scan {

    @usableFromInline
    package enum Start {
        case value(Output)
        case element((Base.Element) -> Output)
    }
}
