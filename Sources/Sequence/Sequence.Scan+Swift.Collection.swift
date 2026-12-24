extension Sequence.Scan: Swift::Collection where Base: Swift::Collection {

    @inlinable
    public var startIndex: Index {
        switch _start {
        case .value(let initial):
            return Index(_next: _base.startIndex, _result: .some(initial))

        case .element(let seed):
            guard !_base.isEmpty else { return endIndex }
            let first = _base.startIndex
            return Index(_next: _base.index(after: first), _result: .some(seed(_base[first])))
        }
    }

    @inlinable
    public var endIndex: Index {
        Index(_next: _base.endIndex, _result: nil)
    }

    @inlinable
    public subscript(position: Index) -> Output {
        guard let result = position._result else { preconditionFailure("index out of range") }
        return result
    }

    @inlinable
    public func index(after position: Index) -> Index {
        var position = position
        formIndex(after: &position)
        return position
    }

    @inlinable
    public func formIndex(after position: inout Index) {
        guard var result = position._result.take() else { preconditionFailure("index out of range") }
        guard position._next != _base.endIndex else { return }
        _step(&result, _base[position._next])
        position._result = .some(result)
        _base.formIndex(after: &position._next)
    }

    @inlinable
    public func distance(from start: Index, to end: Index) -> Int {
        _base.distance(from: start._next, to: end._next)
            + (end._isEnd ? 1 : 0) - (start._isEnd ? 1 : 0)
    }
}
