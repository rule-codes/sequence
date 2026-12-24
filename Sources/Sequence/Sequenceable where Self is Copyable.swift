extension Sequenceable where Self: Copyable {

    @_disfavoredOverload
    @inlinable
    public var map: Sequence.Map<Self> {
        consuming get { Sequence.Map(_base: self) }
    }
}
