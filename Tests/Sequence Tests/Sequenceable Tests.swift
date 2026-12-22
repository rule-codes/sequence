import Iterator
import Sequence
import Sequence_Test_Support
import Testing

@Suite
struct `Sequenceable Tests` {
    struct Countdown: Swift::Sequence, Sequenceable {
        let start: Int

        struct Iterator: IteratorProtocol, Iterator::Iterator.`Protocol` {
            var left: Int

            mutating func next() -> Int? {
                guard left > 0 else { return nil }
                defer { left -= 1 }
                return left
            }
        }

        consuming func makeIterator() -> Iterator { Iterator(left: start) }
    }

    struct Owned: ~Copyable, Sequenceable {
        let elements: [Int]

        consuming func makeIterator() -> Sequence.Fixture.Source<Int>.Iterator {
            Sequence.Fixture.Source(elements).makeIterator()
        }
    }

    @Test
    func `the first element is the one the iterator gives first, and an empty sequence has none`() {
        let first: Int? = Sequence.Fixture.Source([7, 8]).first
        let none: Int? = Sequence.Fixture.Source<Int>([]).first
        #expect(first == 7)
        #expect(none == nil)
    }

    @Test
    func `a type that is also a sequence of the standard library is visited in order`() {
        var seen: [Int] = []
        Countdown(start: 3).forEach { seen.append($0) }
        #expect(seen == [3, 2, 1])
    }

    @Test
    func `a sequence that cannot be copied is mapped, and consumed element by element in order`() {
        #expect(Owned(elements: [1, 2, 3]).map { $0 * 2 }.collect() == [2, 4, 6])
        var seen: [Int] = []
        Owned(elements: [1, 2, 3]).consume { (element: consuming Int) in seen.append(element) }
        #expect(seen == [1, 2, 3])
    }
}
