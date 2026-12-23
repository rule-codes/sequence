import Sequence
import Sequence_Test_Support
import Testing

@Suite
struct `Sequence.Concatenation Tests` {
    static let cases: [(first: [Int], second: [Int])] = [
        ([], []), ([], [1, 2]), ([1, 2], []), ([1], [2]), ([1, 2, 3], [4, 5]),
    ]

    @Test(arguments: cases)
    func `a collection behaves as the array built eagerly`(first: [Int], second: [Int]) {
        let view = first.concatenated(with: second)
        `Sequence Tests`.expectRandomAccess(view, equals: first + second)
    }

    @Test
    func `collections of different types join`() {
        let view = "ab".concatenated(with: ["c", "d"] as [Character])
        `Sequence Tests`.expectBidirectional(view, equals: ["a", "b", "c", "d"])
    }

    @Test
    func `single-pass bases are each passed once`() {
        let view = `Sequence Tests`.once([1, 2])
            .concatenated(with: `Sequence Tests`.once([3]))
        #expect(Array(view) == [1, 2, 3])
    }
}
