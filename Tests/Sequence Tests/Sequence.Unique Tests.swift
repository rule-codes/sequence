import Sequence
import Testing

@Suite
struct `Sequence.Unique Tests` {
    static let cases: [[Int]] = [[], [1], [3, 1, 3, 2, 1, 4], [7, 7, 7], [1, 11, 2, 12, 21]]

    static func eagerly(_ base: [Int], on subject: (Int) -> Int) -> [Int] {
        var result: [Int] = []
        for element in base where !result.contains(where: { subject($0) == subject(element) }) {
            result.append(element)
        }
        return result
    }

    @Test(arguments: cases)
    func `equal elements keep the first, as the array built eagerly does`(base: [Int]) {
        let expected = Self.eagerly(base) { $0 }
        #expect(Array(Sequence.Unique(base: base)) == expected)
        #expect(Array(Sequence.Unique(base: `Sequence Tests`.once(base))) == expected)
    }

    @Test(arguments: cases)
    func `equal projections keep the first, as the array built eagerly does`(base: [Int]) {
        let expected = Self.eagerly(base) { $0 % 10 }
        #expect(Array(Sequence.Unique(base: base) { $0 % 10 }) == expected)
        #expect(Array(Sequence.Unique(base: `Sequence Tests`.once(base), subject: { $0 % 10 })) == expected)
    }

    @Test
    func `an ordered collection of its own kind is built from the view`() {
        #expect(String(Sequence.Unique(base: "mississippi")) == "misp")
    }

    @Test
    func `an infinite base is read only as far as the results asked`() {
        var read = 0
        let base = AnySequence {
            AnyIterator<Int> {
                read += 1
                return read / 2
            }
        }
        #expect(Array(Sequence.Unique(base: base).prefix(3)) == [0, 1, 2])
        #expect(read == 4)
    }
}
