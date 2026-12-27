import Sequence
import Sequence_Test_Support
import Testing

@Suite
struct `Sequence.Join Tests` {
    static let cases: [[[Int]]] = [
        [], [[]], [[], []], [[1]], [[1, 2], [3]], [[], [1], []], [[1], [], [], [2, 3]],
        [[1, 2, 3, 4], [5]],
    ]

    static func eagerly(_ base: [[Int]], _ separator: ([Int], [Int]) -> [Int]) -> [Int] {
        var result: [Int] = []
        for (position, segment) in base.enumerated() {
            if position > 0 {
                result += separator(base[position - 1], segment)
            }
            result += segment
        }
        return result
    }

    @Test(arguments: cases)
    func `an element separator matches the array built eagerly`(base: [[Int]]) {
        let expected = Self.eagerly(base) { _, _ in [0] }
        `Sequence Tests`.expectBidirectional(Sequence.Join(base: base, separator: 0), equals: expected)
    }

    @Test(arguments: cases, [[], [0], [8, 9], [7, 8, 9]])
    func `a sequence separator matches the array built eagerly`(
        base: [[Int]],
        separator: [Int]
    ) {
        let expected = Self.eagerly(base) { _, _ in separator }
        `Sequence Tests`.expectBidirectional(Sequence.Join(base: base, separator: separator), equals: expected)
    }

    @Test(arguments: cases)
    func `a computed separator sees both neighbours`(base: [[Int]]) {
        let separator = { (left: [Int], right: [Int]) in
            Array(repeating: 10 * left.count + right.count, count: left.count % 2)
        }
        let expected = Self.eagerly(base, separator)
        `Sequence Tests`.expectBidirectional(Sequence.Join(base: base, separator: separator), equals: expected)
    }

    @Test
    func `single-pass bases are each passed once`() {
        let segments = [
            `Sequence Tests`.once([1, 2]),
            `Sequence Tests`.once([3]),
        ]
        let view = Sequence.Join(base: `Sequence Tests`.once(segments), separator: 0)
        #expect(Array(view) == [1, 2, 0, 3])
    }
}

extension `Sequence.Join Tests` {
    @Test(arguments: [[], [""], ["", "ab", "", "c"]] as [[String]], ["", "-", ", "])
    func `bidirectional segments are walked in both directions`(base: [String], separator: String) {
        let view = Sequence.Join(base: base, separator: separator)
        `Sequence Tests`.expectBidirectional(view, equals: Array(base.joined(separator: separator)))
    }

    @Test
    func `segments that only move forward are measured and moved over`() {
        let base = [Set([1]), [], Set([2])]
        `Sequence Tests`.expectForward(Sequence.Join(base: base, separator: Set([0])), equals: [1, 0, 0, 2])
    }
}

extension `Sequence.Join Tests` {
    @Test
    func `the end holds no element`() async {
        await #expect(processExitsWith: .failure) {
            let view = Sequence.Join(base: [[1], [2]], separator: 0)
            _ = view[view.endIndex]
        }
    }

    @Test
    func `no position follows the end`() async {
        await #expect(processExitsWith: .failure) {
            let view = Sequence.Join(base: [[1], [2]], separator: 0)
            _ = view.index(after: view.endIndex)
        }
    }

    @Test
    func `no move goes past the end`() async {
        await #expect(processExitsWith: .failure) {
            let view = Sequence.Join(base: [[1], [2]], separator: 0)
            _ = view.index(view.startIndex, offsetBy: 4)
        }
    }

    @Test
    func `no position precedes the first element`() async {
        await #expect(processExitsWith: .failure) {
            let view = Sequence.Join(base: [[], [1]], separator: [Int]())
            _ = view.index(before: view.startIndex)
        }
    }
}
