extension Swift::Sequence {

    @inlinable
    public func first<Output, Failure: Swift::Error>(
        unwrapping transform: (Element) throws(Failure) -> Output?
    ) throws(Failure) -> Output? {
        var iterator = makeIterator()
        while let element = iterator.next() {
            if let output = try transform(element) { return output }
        }
        return nil
    }
}
