import Cardinal
import Sequence
import Testing

@Suite
struct `Sequence.Strided Tests` {}

extension `Sequence.Strided Tests` {
    @Test(arguments: 0...7, 1...9)
    func `a base walked once gives the array selected eagerly`(_ count: Int, _ step: Int) throws {
        let base = Array(0..<count)
        let view = try #require(
            Sequence.Strided(base: `Sequence Tests`.once(base), step: Cardinal(UInt(step)))
        )

        #expect(Array(view) == base.filter { $0 % step == 0 })
    }

    @Test
    func `a step of zero gives no view`() {
        #expect(Sequence.Strided(base: [1, 2], step: .zero) == nil)
    }

    @Test
    func `an endless base is read only as far as the results asked`() throws {
        var read = 0
        let base = AnyIterator<Int> {
            read += 1
            return read
        }
        let view = try #require(Sequence.Strided(base: base, step: 3))

        #expect(Array(view.prefix(3)) == [1, 4, 7])
        #expect(read == 7)
    }

    @Test
    func `a step past the largest integer gives the first element`() throws {
        let view = try #require(Sequence.Strided(base: [1, 2, 3], step: Cardinal(UInt.max)))

        #expect(Array(view) == [1])
    }
}
