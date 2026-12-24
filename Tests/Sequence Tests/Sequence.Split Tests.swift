import Cardinal
import Sequence
import Testing

@Suite
struct `Sequence.Split Tests` {
    static let texts = ["", ",", ",,", "a", "ab", "a,b", ",a", "a,", "ab,,c", ",ab,c,,", ",,a,,b,,c,,"]
}

extension `Sequence.Split Tests` {
    @Test(arguments: texts, [Sequence.Omission.nothing, .empty])
    func `a base walked once gives the pieces split eagerly`(_ text: String, _ omission: Sequence.Omission) {
        let base = Array(text)
        for limit in 0...8 {
            let expected = base.split(separator: ",", maxSplits: limit, omittingEmptySubsequences: omission == .empty)
                .map { Array($0) }
            let view = Sequence.Split(
                base: `Sequence Tests`.once(base),
                separator: ",",
                limit: Cardinal(UInt(limit)),
                omitting: omission
            )

            #expect(Array(view) == expected)
        }
        let expected = base.split(separator: ",", omittingEmptySubsequences: omission == .empty).map { Array($0) }
        let view = Sequence.Split(base: `Sequence Tests`.once(base), omitting: omission) { $0 == "," }

        #expect(Array(view) == expected)
    }

    @Test
    func `an endless base is read only as far as the pieces asked`() {
        var read = 0
        let base = AnyIterator<Int> {
            read += 1
            return read
        }
        let view = Sequence.Split(base: base) { $0.isMultiple(of: 3) }

        #expect(Array(view.prefix(2)) == [[1, 2], [4, 5]])
        #expect(read == 6)
    }

    @Test
    func `the end stays the end`() {
        var pieces = Sequence.Split(base: [1, 0], separator: 0).makeIterator()

        #expect(pieces.next() == [1])
        #expect(pieces.next() == [])
        #expect(pieces.next() == nil)
        #expect(pieces.next() == nil)
    }
}
