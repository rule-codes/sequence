extension Sequence.Scan {

    public struct Iterator: Swift::IteratorProtocol {
        @usableFromInline
        var _base: Base.Iterator

        @usableFromInline
        var _initial: Output?

        @usableFromInline
        let _seed: (Base.Element) -> Output

        @usableFromInline
        let _combine: (Output, Base.Element) -> Output

        @usableFromInline
        var _previous: Output?

        @inlinable
        package init(
            _base: Base.Iterator,
            _initial: Output?,
            _seed: @escaping (Base.Element) -> Output,
            _combine: @escaping (Output, Base.Element) -> Output
        ) {
            self._base = _base
            self._initial = _initial
            self._seed = _seed
            self._combine = _combine
            self._previous = nil
        }
    }
}

extension Sequence.Scan.Iterator {

    @inlinable
    public mutating func next() -> Output? {
        if let initial = _initial {
            _initial = nil
            _previous = initial
            return initial
        }
        guard let element = _base.next() else { return nil }
        let result =
            if let previous = _previous {
                _combine(previous, element)
            } else {
                _seed(element)
            }
        _previous = result
        return result
    }
}
