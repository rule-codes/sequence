public import Cardinal
public import Iterator
public import Ordinal

extension Sequence.Difference.Changes {

    public struct Iterator: Iterator::Iterator.`Protocol` {
        @usableFromInline
        var _storage: [Sequence.Difference.Change<Value>]

        @usableFromInline
        var _index: Ordinal

        @usableFromInline
        let _count: Cardinal

        @inlinable
        package init(_ storage: [Sequence.Difference.Change<Value>]) {
            self._storage = storage
            self._index = .zero
            self._count = Cardinal(UInt(storage.count))
        }
    }
}

extension Sequence.Difference.Changes.Iterator {

    @inlinable
    public mutating func next() -> Sequence.Difference.Change<Value>? {
        guard _index < _count else { return nil }
        defer { _index = _index.successor.saturating() }
        return _storage[_index]
    }
}

extension Sequence.Difference.Changes.Iterator: Swift.Sendable where Value: Swift.Sendable {}
extension Sequence.Difference.Changes.Iterator: Swift.Equatable where Value: Swift.Equatable {}
extension Sequence.Difference.Changes.Iterator: Swift.Hashable where Value: Swift.Hashable {}
