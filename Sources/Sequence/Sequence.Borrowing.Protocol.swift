public import Cardinal
public import Either
public import Iterator

extension Sequence.Borrowing {

    public protocol `Protocol`<Element>: ~Copyable, ~Escapable {

        associatedtype Element: ~Copyable

        associatedtype Iterator: __IteratorChunkProtocol & ~Copyable & ~Escapable
        where Iterator.Element == Element

        @_lifetime(borrow self)
        borrowing func makeIterator() -> Iterator
    }
}

extension Sequence.Borrowing.`Protocol`
where Self: ~Copyable & ~Escapable {

    @inlinable
    public borrowing func contains<E: Swift::Error>(
        where predicate: (borrowing Element) throws(E) -> Bool
    ) throws(Either<E, Iterator.Failure>) -> Bool {
        var iterator = makeIterator()
        while true {
            let span: Swift::Span<Element>
            do throws(Iterator.Failure) {
                span = try iterator.next(maximumCount: Cardinal(UInt.max))
            } catch {
                throw Either.right(error)
            }
            if span.isEmpty { return false }
            for index in span.indices {
                do throws(E) {
                    if try predicate(span[index]) { return true }
                } catch {
                    throw Either.left(error)
                }
            }
        }
    }
}

extension Sequence.Borrowing.`Protocol`
where Self: ~Copyable & ~Escapable {

    @inlinable
    public borrowing func forEach<E: Swift::Error>(
        _ body: (borrowing Element) throws(E) -> Void
    ) throws(Either<E, Iterator.Failure>) {
        var iterator = makeIterator()
        while true {
            let span: Swift::Span<Element>
            do throws(Iterator.Failure) {
                span = try iterator.next(maximumCount: Cardinal(UInt.max))
            } catch {
                throw Either.right(error)
            }
            if span.isEmpty { return }
            for index in span.indices {
                do throws(E) {
                    try body(span[index])
                } catch {
                    throw Either.left(error)
                }
            }
        }
    }
}

extension Sequence.Borrowing.`Protocol`
where Self: ~Copyable & ~Escapable {

    @inlinable
    public borrowing func reduce<Result: ~Copyable, E: Swift::Error>(
        into initial: consuming Result,
        _ accumulate: (inout Result, borrowing Element) throws(E) -> Void
    ) throws(Either<E, Iterator.Failure>) -> Result {
        var result = initial
        var iterator = makeIterator()
        while true {
            let span: Swift::Span<Element>
            do throws(Iterator.Failure) {
                span = try iterator.next(maximumCount: Cardinal(UInt.max))
            } catch {
                throw Either.right(error)
            }
            if span.isEmpty { return result }
            for index in span.indices {
                do throws(E) {
                    try accumulate(&result, span[index])
                } catch {
                    throw Either.left(error)
                }
            }
        }
    }
}
