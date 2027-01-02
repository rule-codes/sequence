public import Iterator_Test_Support
public import Sequence

extension Sequence::Sequence {

    public enum Laws {}
}

extension Sequence::Sequence.Laws {

    public static func consuming<Value: Sequenceable & ~Copyable & ~Escapable>(
        _ value: consuming Value,
        _ expected: [Value.Element]
    ) throws(Value.Iterator.Failure) -> Bool
    where Value.Element: Copyable & Escapable & Equatable {
        var iterator = value.makeIterator()
        return try Iterator::Iterator.Laws.yielding(&iterator, expected)
    }

    public static func borrowing<Value: Sequence::Sequence.Borrowing.`Protocol` & ~Copyable & ~Escapable>(
        _ value: borrowing Value,
        _ expected: [Value.Element]
    ) throws(Value.Iterator.Failure) -> Bool
    where Value.Element: Copyable & Equatable {
        var first = value.makeIterator()
        let once = try Iterator::Iterator.Laws.chunking(&first, expected, maximumCount: Cardinal.max)
        var second = value.makeIterator()
        let again = try Iterator::Iterator.Laws.chunking(&second, expected, maximumCount: 1)
        return once && again
    }

    public static func draining<Value: Sequence::Sequence.Drain.`Protocol` & ~Copyable>(
        _ value: inout Value,
        _ expected: [Value.Element]
    ) -> Bool
    where Value.Element: Copyable & Equatable {
        var first: [Value.Element] = []
        value.drain { first.append($0) }
        var second: [Value.Element] = []
        value.drain { second.append($0) }
        return first == expected && second.isEmpty
    }
}
