import Sequence
import Sequence_Test_Support
import Testing

private struct Counted: Swift::BidirectionalCollection {
    final class Steps {
        var count = 0
    }

    let steps = Steps()

    var startIndex: Int { 0 }
    var endIndex: Int { 100 }
    subscript(position: Int) -> Int { position }

    func index(after i: Int) -> Int {
        steps.count += 1
        return i + 1
    }

    func index(before i: Int) -> Int {
        steps.count += 1
        return i - 1
    }
}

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

extension `Sequence.Repetition Tests` {
    @Test
    func `a move within one repetition walks only what lies between its ends`() {
        let base = Counted()
        let view = Sequence.Repetition(base: base, count: Cardinal(3 as UInt))
        let late = view.index(view.startIndex, offsetBy: 180)

        base.steps.count = 0
        let further = view.index(late, offsetBy: 1)
        #expect(base.steps.count == 1)

        base.steps.count = 0
        _ = view.index(further, offsetBy: -1)
        #expect(base.steps.count == 1)

        base.steps.count = 0
        _ = view.distance(from: late, to: further)
        #expect(base.steps.count == 1)

        base.steps.count = 0
        _ = view.index(late, offsetBy: 1, limitedBy: view.endIndex)
        #expect(base.steps.count == 1)

        base.steps.count = 0
        _ = view.index(late, offsetBy: 5, limitedBy: further)
        #expect(base.steps.count == 1)
    }

    @Test
    func `a move across one seam walks at most twice what lies between its ends`() {
        let base = Counted()
        let view = Sequence.Repetition(base: base, count: Cardinal(3 as UInt))
        let before = view.index(view.startIndex, offsetBy: 98)
        let after = view.index(view.startIndex, offsetBy: 103)

        base.steps.count = 0
        #expect(view.index(before, offsetBy: 5) == after)
        #expect(base.steps.count <= 10)

        base.steps.count = 0
        #expect(view.index(after, offsetBy: -5) == before)
        #expect(base.steps.count <= 10)

        base.steps.count = 0
        #expect(view.distance(from: before, to: after) == 5)
        #expect(base.steps.count == 5)

        base.steps.count = 0
        #expect(view.distance(from: after, to: before) == -5)
        #expect(base.steps.count == 5)
    }

    @Test(arguments: [1, 2, 3, 7])
    func `every move and distance lands where the array built eagerly does`(length: Int) throws {
        let elements = String("abcdefg".prefix(length))
        let view = Sequence.Repetition(base: elements, count: Cardinal(4 as UInt))
        var places = [view.startIndex]
        while let last = places.last, last != view.endIndex {
            places.append(view.index(after: last))
        }
        try #require(places.dropLast().count == 4 * length)

        for from in places.indices {
            for to in places.indices {
                #expect(view.index(places[from], offsetBy: to - from) == places[to])
                #expect(view.distance(from: places[from], to: places[to]) == to - from)
                for limit in places.indices {
                    let expected = Array(places.indices).index(from, offsetBy: to - from, limitedBy: limit)
                    #expect(
                        view.index(places[from], offsetBy: to - from, limitedBy: places[limit])
                            == expected.map { places[$0] }
                    )
                }
            }
        }
    }
}
