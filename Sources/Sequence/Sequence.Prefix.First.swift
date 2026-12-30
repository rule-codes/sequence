public import Cardinal

extension Sequence.Prefix {

    public struct First<
        Base: Sequenceable<Element> & ~Copyable & ~Escapable,
        Element: ~Copyable & ~Escapable
    >: ~Copyable, ~Escapable {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _count: Cardinal

        @_lifetime(copy _base)
        @inlinable
        package init(_base: consuming Base, _count: Cardinal) {
            self._base = _base
            self._count = _count
        }
    }
}

extension Sequence.Prefix.First: Swift::Copyable
where Base: Swift::Copyable & ~Escapable, Element: ~Swift::Copyable & ~Escapable {}

extension Sequence.Prefix.First: Swift::Escapable
where Base: Swift::Escapable & ~Copyable, Element: ~Copyable & ~Swift::Escapable {}

extension Sequence.Prefix.First: Sequenceable
where Base: ~Copyable & ~Escapable, Element: ~Copyable & ~Escapable {

    @_lifetime(copy self)
    @inlinable
    public consuming func makeIterator() -> Iterator {
        Iterator(_base: _base.makeIterator(), _remaining: _count)
    }
}

extension Sequence.Prefix.First: Swift.Sendable
where Base: Swift.Sendable & ~Copyable & ~Escapable, Element: Swift.Sendable & ~Copyable & ~Escapable {}
extension Sequence.Prefix.First: Swift.Equatable where Base: Swift.Equatable, Element: Swift.Equatable {}
extension Sequence.Prefix.First: Swift.Hashable where Base: Swift.Hashable, Element: Swift.Hashable {}
