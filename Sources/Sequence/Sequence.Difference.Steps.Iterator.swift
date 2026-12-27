public import Iterator

extension Sequence.Difference.Steps {

    public struct Iterator: Iterator::Iterator.`Protocol` {
        @usableFromInline
        let _storage: [Sequence.Difference.Step]

        @usableFromInline
        var _index: Int

        @inlinable
        package init(_ storage: [Sequence.Difference.Step]) {
            self._storage = storage
            self._index = 0
        }
    }
}

extension Sequence.Difference.Steps.Iterator {

    @inlinable
    public mutating func next() -> Sequence.Difference.Step? {
        guard _index < _storage.count else { return nil }
        defer { _index += 1 }
        return _storage[_index]
    }
}

extension Sequence.Difference.Steps.Iterator: Swift.Sendable {}
extension Sequence.Difference.Steps.Iterator: Swift.Equatable {}
extension Sequence.Difference.Steps.Iterator: Swift.Hashable {}
