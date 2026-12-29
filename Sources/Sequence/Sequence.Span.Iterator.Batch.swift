public import Cardinal
public import Carrier
public import Iterator
public import Ordinal

extension Sequence.Span.Iterator {

    @safe
    public struct Batch: ~Escapable, ~Copyable,
        __IteratorChunkProtocol
    {
        @usableFromInline
        let _span: Swift::Span<Element>

        @usableFromInline
        var _position: Ordinal

        @usableFromInline
        let _count: Cardinal

        @inlinable
        @_lifetime(copy span)
        public init(span: Swift::Span<Element>) {
            self._span = span
            self._position = .zero
            self._count = Cardinal(UInt(bitPattern: span.count))
        }
    }
}

extension Sequence.Span.Iterator.Batch {

    public typealias Failure = Never

    @inlinable
    public var isEmpty: Bool {
        _position >= _count
    }

    @inlinable
    public var remaining: Cardinal {
        _count.subtract.saturating(Cardinal(_position))
    }

    @inlinable
    @_lifetime(&self)
    public mutating func next(
        maximumCount: some Carrier.`Protocol`<Cardinal>
    ) -> Swift::Span<Element> {
        let take = min(maximumCount.underlying, remaining)
        guard take > .zero else { return Swift::Span<Element>() }

        let result =
            _span
            .extracting(droppingFirst: Cardinal(_position))
            .extracting(first: take)

        _position = _position.advance.saturating(by: take)
        return result
    }

    @inlinable
    @_lifetime(self: copy self)
    public mutating func skip(by maximumCount: Cardinal) -> Cardinal {
        let skip = min(maximumCount, remaining)
        _position = _position.advance.saturating(by: skip)
        return skip
    }
}

extension Sequence.Span.Iterator.Batch: Swift.Sendable where Element: Swift.Sendable {}
