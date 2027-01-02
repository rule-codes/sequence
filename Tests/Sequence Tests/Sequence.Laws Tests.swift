import Sequence
import Sequence_Test_Support
import Testing

extension Sequence::Sequence.Laws {
    @Suite struct Unit {

        @Test(arguments: [[], [1], [1, 2, 3]] as [[Int]])
        func `A sequence yields its elements when consumed, borrowed or drained`(elements: [Int]) {
            let consumed = Sequence::Sequence.Laws.consuming(Sequence::Sequence.Fixture.Source(elements), elements)
            let borrowed = Sequence::Sequence.Laws.borrowing(
                Sequence::Sequence.Fixture.Borrowing.Source(elements),
                elements
            )
            var drainable = Sequence::Sequence.Fixture.Drainable.Source(elements)
            let drained = Sequence::Sequence.Laws.draining(&drainable, elements)
            #expect(consumed)
            #expect(borrowed)
            #expect(drained)
        }
    }
}
