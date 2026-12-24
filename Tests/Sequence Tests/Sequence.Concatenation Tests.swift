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
        let view = Sequence.Concatenation(first: first, second: second)
        `Sequence Tests`.expectRandomAccess(view, equals: first + second)
    }

    @Test(arguments: cases)
    func `each position is its own key`(first: [Int], second: [Int]) {
        let view = Sequence.Concatenation(first: first, second: second)
        `Sequence Tests`.expectHashable(view)
    }

    @Test
    func `collections of different types join`() {
        let view = Sequence.Concatenation(first: "ab", second: ["c", "d"] as [Character])
        `Sequence Tests`.expectBidirectional(view, equals: ["a", "b", "c", "d"])
    }

    @Test
    func `single-pass bases are each passed once`() {
        let view = Sequence.Concatenation(
            first: `Sequence Tests`.once([1, 2]),
            second: `Sequence Tests`.once([3])
        )
        #expect(Array(view) == [1, 2, 3])
    }
}
