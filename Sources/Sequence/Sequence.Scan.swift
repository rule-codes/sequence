extension Sequence {

    public struct Scan<Base: Swift::Sequence, Output> {
        @usableFromInline
        let _base: Base

        @usableFromInline
        let _start: Start

        @usableFromInline
        let _step: (inout Output, Base.Element) -> Void

        @inlinable
        public init(
            base: Base,
            initial: Output,
            step: @escaping (inout Output, Base.Element) -> Void
        ) {
            self._base = base
            self._start = .value(initial)
            self._step = step
        }
    }
}

extension Sequence.Scan where Output == Base.Element {

    @inlinable
    public init(base: Base, step: @escaping (inout Output, Base.Element) -> Void) {
        self._base = base
        self._start = .element { $0 }
        self._step = step
    }
}

extension Sequence.Scan: Swift::Sequence {

    public typealias Element = Output

    @inlinable
    public func makeIterator() -> Iterator {
        Iterator(_base: _base.makeIterator(), _start: _start, _step: _step)
    }
}
