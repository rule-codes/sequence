import Sequence
import Testing

@Suite
struct `Sequence.Scan Tests` {
    static let cases: [[Int]] = [[], [4], [1, 2, 3, 4], [5, -5, 0, 7, 7]]

    static func step(_ result: inout Int, _ element: Int) { result = result &* 3 &+ element }

    static func seeded(_ base: [Int]) -> [Int] {
        var expected = [2]
        for element in base { expected.append((expected.last ?? 2) &* 3 &+ element) }
        return expected
    }

    static func unseeded(_ base: [Int]) -> [Int] {
        var expected: [Int] = []
        for element in base { expected.append(expected.last.map { $0 &* 3 &+ element } ?? element) }
        return expected
    }

    @Test(arguments: cases)
    func `a seeded scan matches the array built eagerly`(base: [Int]) {
        let view = Sequence.Scan(base: base, initial: 2, step: Self.step)
        `Sequence Tests`.expectForward(view, equals: Self.seeded(base))
        `Sequence Tests`.expectHashable(view)
        let once = Sequence.Scan(base: `Sequence Tests`.once(base), initial: 2, step: Self.step)
        #expect(Array(once) == Self.seeded(base))
    }

    @Test(arguments: cases)
    func `an unseeded scan matches the array built eagerly`(base: [Int]) {
        let view = Sequence.Scan(base: base, step: Self.step)
        `Sequence Tests`.expectForward(view, equals: Self.unseeded(base))
        `Sequence Tests`.expectHashable(view)
        let once = Sequence.Scan(base: `Sequence Tests`.once(base), step: Self.step)
        #expect(Array(once) == Self.unseeded(base))
    }

    @Test
    func `the result may have another type than the elements, and be optional`() {
        let text = Sequence.Scan(base: [1, 2], initial: "") { $0 += String($1) }
        `Sequence Tests`.expectForward(text, equals: ["", "1", "12"])
        let start: Int? = nil
        let optional = Sequence.Scan(base: [1, 2], initial: start) { $0 = ($0 ?? 0) + $1 }
        `Sequence Tests`.expectForward(optional, equals: [nil, 1, 3])
    }

    @Test
    func `reading a position does not fold again`() {
        var steps = 0
        let view = Sequence.Scan(base: [1, 2, 3], initial: 0) {
            steps += 1
            $0 += $1
        }
        let last = view.index(view.startIndex, offsetBy: 3)
        #expect(steps == 3)
        #expect(view[last] == 6)
        #expect(view[last] == 6)
        #expect(steps == 3)
    }

    @Test
    func `a scan is walked by its indices`() {
        let view = Sequence.Scan(base: [1, 2, 3], initial: 0, step: +=)
        var walked: [Int] = []
        var index = view.startIndex
        while index != view.endIndex {
            walked.append(view[index])
            index = view.index(after: index)
        }
        #expect(walked == [0, 1, 3, 6])
    }

    @Test
    func `the running value is changed in place`() {
        final class Storage {}
        var copies = 0
        let view = Sequence.Scan(base: [1, 2, 3], initial: Storage()) { storage, _ in
            if !isKnownUniquelyReferenced(&storage) {
                copies += 1
                storage = Storage()
            }
        }
        var iterator = view.makeIterator()
        while iterator.next() != nil {}
        #expect(copies == 1)
        copies = 0
        var index = view.startIndex
        while index != view.endIndex { view.formIndex(after: &index) }
        #expect(copies == 1)
    }

    @Test
    func `an infinite base is read only as far as the results asked`() {
        var read = 0
        let base = AnySequence {
            AnyIterator<Int> {
                read += 1
                return read
            }
        }
        #expect(Array(Sequence.Scan(base: base, initial: 0, step: +=).prefix(4)) == [0, 1, 3, 6])
        #expect(read == 3)
        read = 0
        #expect(Array(Sequence.Scan(base: base, step: +=).prefix(3)) == [1, 3, 6])
        #expect(read == 3)
    }
}

extension `Sequence.Scan Tests` {
    @Test
    func `the end holds no result`() async {
        await #expect(processExitsWith: .failure) {
            let view = Sequence.Scan(base: [1, 2], initial: 0, step: +=)
            _ = view[view.endIndex]
        }
    }

    @Test
    func `no position follows the end`() async {
        await #expect(processExitsWith: .failure) {
            let view = Sequence.Scan(base: [1, 2], initial: 0, step: +=)
            _ = view.index(after: view.endIndex)
        }
    }
}
