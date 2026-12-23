public import Cardinal

extension Swift::Collection {

    @inlinable
    public func repeated(_ count: Cardinal) -> Sequence.Repetition<Self> {
        Sequence.Repetition(_base: self, _count: Int(clamping: count))
    }
}
