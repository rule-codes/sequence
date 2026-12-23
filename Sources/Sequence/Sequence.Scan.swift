extension Sequence {

    public struct Scan<Base: Swift::Sequence, Output> {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _initial: Output?

        @usableFromInline
        let _seed: (Base.Element) -> Output

        @usableFromInline
        let _combine: (Output, Base.Element) -> Output

        @inlinable
        package init(
            _base: Base,
            _initial: Output?,
            _seed: @escaping (Base.Element) -> Output,
            _combine: @escaping (Output, Base.Element) -> Output
        ) {
            self._base = _base
            self._initial = _initial
            self._seed = _seed
            self._combine = _combine
        }
    }
}

extension Sequence.Scan: Swift::Sequence {

    public typealias Element = Output

    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(_base: _base.makeIterator(), _initial: _initial, _seed: _seed, _combine: _combine)
    }
}
