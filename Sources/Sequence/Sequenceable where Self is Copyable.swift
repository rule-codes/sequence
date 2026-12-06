extension Sequenceable where Self: Copyable {

    @inlinable
    public var map: Sequence.Map<Self> {
        consuming get { Sequence.Map(_base: self) }
    }
}
