extension Sequenceable where Self: ~Copyable & ~Escapable, Element: Copyable {

    @_lifetime(copy self)
    @inlinable
    public consuming func filter(
        _ predicate: @escaping (Element) -> Bool
    ) -> Sequence.Filter<Self> {
        Sequence.Filter(_base: self, _predicate: predicate)
    }
}

extension Sequenceable where Self: ~Copyable & ~Escapable, Element: Copyable {

    @_lifetime(copy self)
    @inlinable
    public consuming func drop(
        while predicate: @escaping (Element) -> Bool
    ) -> Sequence.Drop.While<Self> {
        Sequence.Drop.While(_base: self, _predicate: predicate)
    }
}

extension Sequenceable where Self: ~Copyable & ~Escapable, Element: Copyable {

    @_lifetime(copy self)
    @inlinable
    public consuming func map<Output>(
        _ transform: @escaping (Element) -> Output
    ) -> Sequence.Map<Self>.Eager<Output> {
        Sequence.Map<Self>.eager(consume self, transform)
    }
}

extension Sequenceable where Self: ~Copyable & ~Escapable, Element: Copyable {

    @_lifetime(copy self)
    @inlinable
    public consuming func prefix(
        while predicate: @escaping (Element) -> Bool
    ) -> Sequence.Prefix.While<Self> {
        Sequence.Prefix.While(_base: self, _predicate: predicate)
    }
}

extension Sequenceable where Self: ~Copyable & ~Escapable, Element: Copyable {

    @_lifetime(copy self)
    @inlinable
    public consuming func compactMap<Output>(
        _ transform: @escaping (Element) -> Output?
    ) -> Sequence.Map<Self>.Compact<Output> {
        Sequence.Map<Self>.compact(consume self, transform)
    }
}

extension Sequenceable where Self: ~Copyable & ~Escapable, Element: Copyable {

    @_lifetime(copy self)
    @inlinable

    public consuming func flatMap<InnerSequence: Sequenceable>(
        _ transform: @escaping (Element) -> InnerSequence
    ) -> Sequence.Map<Self>.Flat<InnerSequence>
    where InnerSequence.Element: Copyable, InnerSequence.Iterator: Escapable {
        Sequence.Map<Self>.flat(consume self, transform)
    }
}
