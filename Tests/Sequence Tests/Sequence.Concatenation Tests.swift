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

extension `Sequence.Concatenation Tests` {
    struct Estimated: Swift::Sequence, IteratorProtocol {
        let underestimatedCount: Int

        mutating func next() -> Int? { nil }
    }

    @Test(arguments: [
        (2, 3, 5), (0, 0, 0), (-1, 4, 4), (.min, .min, 0), (.max, 1, .max), (.max, .max, .max), (.max - 1, 1, .max),
    ])
    func `the estimate is the sum of both, and no more than the largest integer`(
        first: Int,
        second: Int,
        expected: Int
    ) {
        let view = Sequence.Concatenation(
            first: Estimated(underestimatedCount: first),
            second: Estimated(underestimatedCount: second)
        )
        #expect(view.underestimatedCount == expected)
    }
}
