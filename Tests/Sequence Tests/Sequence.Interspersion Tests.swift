import Sequence
import Sequence_Test_Support
import Testing

@Suite
struct `Sequence.Interspersion Tests` {
    static let cases: [[Int]] = [[], [1], [1, 2], [1, 2, 3, 4]]

    @Test(arguments: cases)
    func `a collection behaves as the array built eagerly`(base: [Int]) {
        let expected = Array(base.flatMap { [0, $0] }.dropFirst())
        `Sequence Tests`.expectRandomAccess(Sequence.Interspersion(base: base, separator: 0), equals: expected)
    }

    @Test(arguments: cases)
    func `each position is its own key`(base: [Int]) {
        `Sequence Tests`.expectHashable(Sequence.Interspersion(base: base, separator: 0))
    }

    @Test
    func `a single-pass base is passed once`() {
        let view = Sequence.Interspersion(base: `Sequence Tests`.once([1, 2, 3]), separator: 0)
        #expect(Array(view) == [1, 0, 2, 0, 3])
    }
}

extension `Sequence.Interspersion Tests` {
    @Test(arguments: ["", "a", "ab", "abcd"])
    func `a bidirectional base is walked in both directions`(base: String) {
        let expected = Array(base.flatMap { ["-", $0] as [Character] }.dropFirst())
        `Sequence Tests`.expectBidirectional(Sequence.Interspersion(base: base, separator: "-"), equals: expected)
    }
}

extension `Sequence.Interspersion Tests` {
    @Test
    func `no position precedes the first element`() async {
        await #expect(processExitsWith: .failure) {
            let view = Sequence.Interspersion(base: [1, 2], separator: 0)
            _ = view.index(before: view.startIndex)
        }
    }
}
