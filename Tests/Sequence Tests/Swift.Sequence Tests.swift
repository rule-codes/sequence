import Sequence
import Testing

@Suite
struct `Swift.Sequence Tests` {
    enum Failure: Swift::Error, Equatable { case refused }

    static let cases: [[Int?]] = [[], [nil], [nil, nil], [1], [nil, 2, nil, 3, nil], [4, 5]]

    @Test(arguments: cases)
    func `unwrapped values match the array built eagerly`(base: [Int?]) {
        var expected: [Int] = []
        for case let value? in base { expected.append(value) }
        `Sequence Tests`.expectBidirectional(base.unwrapped(), equals: expected)
        #expect(Array(`Sequence Tests`.once(base).unwrapped()) == expected)
    }

    @Test(arguments: cases)
    func `the first result that is not nil matches the array built eagerly`(base: [Int?]) {
        let transform = { (element: Int?) in element.map { $0 * 10 } }
        var expected: [Int] = []
        for element in base { if let result = transform(element) { expected.append(result) } }
        #expect(base.first(unwrapping: transform) == expected.first)
        #expect(`Sequence Tests`.once(base).first(unwrapping: transform) == expected.first)
    }

    @Test
    func `an infinite base is read only as far as the result asked`() {
        var read = 0
        let base = AnySequence {
            AnyIterator<Int> {
                read += 1
                return read
            }
        }
        #expect(base.first(unwrapping: { $0 > 4 ? $0 : nil }) == 5)
        #expect(read == 5)
        read = 0
        let optionals = AnySequence {
            AnyIterator<Int?> {
                read += 1
                return .some(read.isMultiple(of: 2) ? read : nil)
            }
        }
        #expect(Array(optionals.unwrapped().prefix(2)) == [2, 4])
        #expect(read == 4)
    }

    @Test
    func `a transformation's failure is thrown with its type`() {
        #expect(throws: Failure.refused) {
            try [1, 2].first(unwrapping: { (_: Int) throws(Failure) -> Int? in throw .refused })
        }
    }
}
