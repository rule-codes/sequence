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
        `Sequence Tests`.expectRandomAccess(base.repeated(Cardinal(count)), equals: expected)
    }

    @Test
    func `a bidirectional base is walked in both directions`() {
        let view = "ab".repeated(Cardinal(2 as UInt))
        `Sequence Tests`.expectBidirectional(view, equals: ["a", "b", "a", "b"])
    }
}
