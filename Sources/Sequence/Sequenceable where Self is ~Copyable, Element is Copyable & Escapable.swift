extension Sequenceable where Self: ~Copyable, Element: Copyable & Escapable {

    @inlinable
    public consuming func collect() throws(Iterator.Failure) -> [Element] {
        var iterator = self.makeIterator()
        var result: [Element] = []
        while let element = try iterator.next() {
            result.append(element)
        }
        return result
    }
}
