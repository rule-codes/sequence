import Sequence
import Sequence_Test_Support
import Testing

@Suite
struct `Sequence.Repetition Tests` {
    static let cases: [(base: [Int], count: UInt)] = [
        ([], 0), ([], 3), ([1, 2], 0), ([1], 4), ([1, 2, 3], 1), ([1, 2, 3], 3),
    ]

    @Test(arguments: cases)
    func `a collection behaves as the array built eagerly`(base: [Int], count: UInt) {
        let expected = Array(Array(repeating: base, count: Int(count)).joined())
        `Sequence Tests`.expectRandomAccess(Sequence.Repetition(base: base, count: Cardinal(count)), equals: expected)
    }

    @Test(arguments: cases)
    func `each position is its own key`(base: [Int], count: UInt) {
        `Sequence Tests`.expectHashable(Sequence.Repetition(base: base, count: Cardinal(count)))
    }

    @Test
    func `a bidirectional base is walked in both directions`() {
        let view = Sequence.Repetition(base: "ab", count: Cardinal(2 as UInt))
        `Sequence Tests`.expectBidirectional(view, equals: ["a", "b", "a", "b"])
    }
}
