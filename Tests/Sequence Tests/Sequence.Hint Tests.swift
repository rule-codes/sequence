import Cardinal
import Iterator
import Ownership
import Property
import Sequence
import Sequence_Test_Support
import Testing

enum `Sequence.Hint Tests` {}

extension `Sequence.Hint Tests` {
    @Suite struct `Property accessor` {}
}

extension `Sequence.Hint Tests`.`Property accessor` {

    @Test
    func `default hint is a zero lower bound`() {
        var source = Sequence.Fixture.Source([1, 2, 3])

        #expect(source.hint.count == Cardinal.zero)
    }
}
