import Sequence
import Testing

@Suite
struct `Sequence.Scan Tests` {
    static let cases: [[Int]] = [[], [4], [1, 2, 3, 4], [5, -5, 0, 7, 7]]

    static func combine(_ result: Int, _ element: Int) -> Int { result &* 3 &+ element }

    @Test(arguments: cases)
    func `a seeded scan matches the array built eagerly`(base: [Int]) {
        var expected = [2]
        for element in base { expected.append(Self.combine(expected.last ?? 2, element)) }
        #expect(Array(base.scanned(from: 2, by: Self.combine)) == expected)
        #expect(Array(`Sequence Tests`.once(base).scanned(from: 2, by: Self.combine)) == expected)
    }

    @Test(arguments: cases)
    func `an unseeded scan matches the array built eagerly`(base: [Int]) {
        var expected: [Int] = []
        for element in base { expected.append(expected.last.map { Self.combine($0, element) } ?? element) }
        #expect(Array(base.scanned(by: Self.combine)) == expected)
        #expect(Array(`Sequence Tests`.once(base).scanned(by: Self.combine)) == expected)
    }

    @Test
    func `the result may have another type than the elements, and be optional`() {
        #expect(Array([1, 2].scanned(from: "") { $0 + String($1) }) == ["", "1", "12"])
        let start: Int? = nil
        #expect(Array([1, 2].scanned(from: start) { ($0 ?? 0) + $1 }) == [nil, 1, 3])
    }

    @Test
    func `an infinite base is read only as far as the results asked`() {
        var read = 0
        let base = AnySequence {
            AnyIterator<Int> {
                read += 1
                return read
            }
        }
        #expect(Array(base.scanned(from: 0, by: +).prefix(4)) == [0, 1, 3, 6])
        #expect(read == 3)
        read = 0
        #expect(Array(base.scanned(by: +).prefix(3)) == [1, 3, 6])
        #expect(read == 3)
    }
}
