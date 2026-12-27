public import Iterator

extension Sequence.Difference.Changes {

    public struct Iterator: Iterator::Iterator.`Protocol` {
        @usableFromInline
        let _storage: [Sequence.Difference.Change<Value>]

        @usableFromInline
        var _index: Int

        @inlinable
        package init(_ storage: [Sequence.Difference.Change<Value>]) {
            self._storage = storage
            self._index = 0
        }
    }
}

extension Sequence.Difference.Changes.Iterator {

    @inlinable
    public mutating func next() -> Sequence.Difference.Change<Value>? {
        guard _index < _storage.count else { return nil }
        defer { _index += 1 }
        return _storage[_index]
    }
}

extension Sequence.Difference.Changes.Iterator: Swift.Sendable where Value: Swift.Sendable {}
extension Sequence.Difference.Changes.Iterator: Swift.Equatable where Value: Swift.Equatable {}
extension Sequence.Difference.Changes.Iterator: Swift.Hashable where Value: Swift.Hashable {}
