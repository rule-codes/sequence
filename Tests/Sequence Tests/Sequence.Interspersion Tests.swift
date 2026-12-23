import Sequence
import Sequence_Test_Support
import Testing

@Suite
struct `Sequence.Interspersion Tests` {
    static let cases: [[Int]] = [[], [1], [1, 2], [1, 2, 3, 4]]

    @Test(arguments: cases)
    func `a collection behaves as the array built eagerly`(base: [Int]) {
        let expected = Array(base.flatMap { [0, $0] }.dropFirst())
        `Sequence Tests`.expectRandomAccess(base.interspersed(with: 0), equals: expected)
    }

    @Test
    func `a single-pass base is passed once`() {
        let view = `Sequence Tests`.once([1, 2, 3]).interspersed(with: 0)
        #expect(Array(view) == [1, 0, 2, 0, 3])
    }
}
