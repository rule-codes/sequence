extension Sequence.Scan {

    public struct Iterator: Swift::IteratorProtocol {
        @usableFromInline
        var _base: Base.Iterator

        @usableFromInline
        var _start: Start?

        @usableFromInline
        let _step: (inout Output, Base.Element) -> Void

        @usableFromInline
        var _result: Output?

        @inlinable
        package init(
            _base: Base.Iterator,
            _start: Start,
            _step: @escaping (inout Output, Base.Element) -> Void
        ) {
            self._base = _base
            self._start = _start
            self._step = _step
            self._result = nil
        }
    }
}

extension Sequence.Scan.Iterator {

    @inlinable
    public mutating func next() -> Output? {
        switch _start.take() {
        case .value(let initial):
            _result = .some(initial)

        case .element(let seed):
            _result = _base.next().map(seed)

        case nil:
            guard var result = _result.take(), let element = _base.next() else { return nil }
            _step(&result, element)
            _result = .some(result)
        }
        return _result
    }
}
