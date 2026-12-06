extension Sequenceable where Self: Swift::Sequence, Iterator.Failure == Never {

    @inline(always)
    @inlinable
    public func forEach(_ body: (Element) -> Void) {
        var iterator = makeIterator()
        while let element = iterator.next() {
            body(element)
        }
    }
}
