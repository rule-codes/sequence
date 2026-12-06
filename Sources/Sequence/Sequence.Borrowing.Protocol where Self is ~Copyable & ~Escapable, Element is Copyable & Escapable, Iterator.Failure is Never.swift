public import Cardinal
public import Iterator

extension Sequence.Borrowing.`Protocol`
where
    Self: ~Copyable & ~Escapable,
    Element: Copyable & Escapable,
    Iterator.Failure == Never
{

    @inlinable
    public borrowing func first<E: Swift::Error>(
        where predicate: (borrowing Element) throws(E) -> Bool
    ) throws(E) -> Element? {
        var iterator = makeIterator()
        while true {
            let span = iterator.next(maximumCount: Cardinal(UInt.max))
            if span.isEmpty { return nil }
            for index in span.indices {
                let element = span[index]
                if try predicate(element) { return element }
            }
        }
    }
}
