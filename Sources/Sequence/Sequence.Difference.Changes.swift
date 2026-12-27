public import Cardinal

extension Sequence.Difference {

    public struct Changes<Value> {
        @usableFromInline
        let _storage: [Change<Value>]

        @inlinable
        package init(_ storage: [Change<Value>]) {
            self._storage = storage
        }
    }
}

extension Sequence.Difference.Changes: Sequenceable {

    @inlinable
    public consuming func makeIterator() -> Iterator {
        Iterator(_storage)
    }
}

extension Sequence.Difference.Changes: Swift::Sendable where Value: Swift::Sendable {}

extension Sequence.Difference.Changes {

    @inlinable
    public func counts() -> (removed: Cardinal, inserted: Cardinal) {
        var removed: Cardinal = .zero
        var inserted: Cardinal = .zero
        for change in _storage {
            switch change {
            case .first: removed = removed.add.saturating(.one)
            case .second: inserted = inserted.add.saturating(.one)
            case .both: break
            }
        }
        return (removed, inserted)
    }
}

extension Sequence.Difference.Changes: Swift.Equatable where Value: Swift.Equatable {}
extension Sequence.Difference.Changes: Swift.Hashable where Value: Swift.Hashable {}
