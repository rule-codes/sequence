import Cardinal
import Either
import Iterator
import Ownership
import Property
import Sequence
import Sequence_Test_Support
import Testing

enum `Sequence.First Tests` {}

extension `Sequence.First Tests` {
    @Suite
    struct `Sequence first match search preserves order and typed failures` {
    }
}

extension `Sequence.First Tests`.`Sequence first match search preserves order and typed failures` {
    @Suite struct `First match search returns the earliest matching element` {}

    @Suite struct `First match search returns nil for empty or nonmatching sequences` {}

    @Suite struct `Borrowed first match search distinguishes iterator and predicate failures` {}
}

extension `Sequence.First Tests`.`Sequence first match search preserves order and typed failures`.`First match search returns the earliest matching element` {
    @Test
    func `borrowing first returns the first match`() {
        let source = Sequence.Fixture.Borrowing.Source([1, 2, 3, 4])
        let result = source.first { element throws(Never) in element > 2 }
        #expect(result == 3)
    }

    @Test
    func `First match search returns the matching sequence element`() {
        var source = Sequence.Fixture.Source([1, 2, 3, 4, 5])
        let result = source.first { $0 > 3 }
        #expect(result == 4)
    }

    @Test
    func `first returns earliest match`() {
        var source = Sequence.Fixture.Source([10, 20, 30, 40])
        let result = source.first { $0 % 2 == 0 }
        #expect(result == 10)
    }
}

extension `Sequence.First Tests`.`Sequence first match search preserves order and typed failures`.`First match search returns nil for empty or nonmatching sequences` {
    @Test
    func `first with no match returns nil`() {
        var source = Sequence.Fixture.Source([1, 2, 3])
        let result = source.first { $0 > 100 }
        #expect(result == nil)
    }

    @Test
    func `first on empty sequence returns nil`() {
        var source = Sequence.Fixture.Source<Int>([])
        let result = source.first { _ in true }
        #expect(result == nil)
    }
}

extension `Sequence.First Tests`.`Sequence first match search preserves order and typed failures`.`Borrowed first match search distinguishes iterator and predicate failures` {

    fileprivate enum PredicateFailure: Swift::Error {
        case stop
    }

    @Test
    func `borrowing first distinguishes iterator failure`() {
        let source = Sequence.Fixture.Borrowing.Failing.Source(
            [10, 20, 30],
            failAt: Cardinal.one
        )
        var receivedIteratorFailure = false

        do throws(Either<Never, Sequence.Fixture.Borrowing.Failing.Failure>) {
            _ = try source.first { _ in false }
        } catch {
            if case .right(.failure) = error { receivedIteratorFailure = true }
        }

        #expect(receivedIteratorFailure)
    }

    @Test
    func `borrowing first distinguishes predicate failure`() {
        let source = Sequence.Fixture.Borrowing.Failing.Source(
            [10, 20, 30],
            failAt: Cardinal(99)
        )
        var visited: [Int] = []
        var receivedPredicateFailure = false

        do throws(Either<PredicateFailure, Sequence.Fixture.Borrowing.Failing.Failure>) {
            _ = try source.first { element throws(PredicateFailure) in
                visited.append(element)
                if element == 20 { throw .stop }
                return false
            }
        } catch {
            if case .left(.stop) = error { receivedPredicateFailure = true }
        }

        #expect(receivedPredicateFailure)
        #expect(visited == [10, 20])
    }

    @Test
    func `borrowing first short circuits before a later iterator failure`() {
        let source = Sequence.Fixture.Borrowing.Failing.Source(
            [10, 20, 30],
            failAt: Cardinal(2)
        )
        var visited: [Int] = []

        do throws(Either<Never, Sequence.Fixture.Borrowing.Failing.Failure>) {
            let result = try source.first { element in
                visited.append(element)
                return element == 20
            }
            #expect(result == 20)
        } catch {
            Issue.record("first should have short-circuited; got \(error)")
        }

        #expect(visited == [10, 20])
    }
}

extension `Sequence.First Tests` {
    @Suite struct `Property accessor` {}
}

extension `Sequence.First Tests`.`Property accessor` {
    @Test
    func `first matching element found`() {
        var source = Sequence.Fixture.Source([1, 2, 3, 4, 5])
        let result = source.first { $0 > 3 }
        #expect(result == 4)
    }

    @Test
    func `first returns earliest match`() {
        var source = Sequence.Fixture.Source([10, 20, 30, 40])
        let result = source.first { $0 % 2 == 0 }
        #expect(result == 10)
    }
}

extension `Sequence.First Tests`.`Property accessor` {
    @Test
    func `first with no match returns nil`() {
        var source = Sequence.Fixture.Source([1, 2, 3])
        let result = source.first { $0 > 100 }
        #expect(result == nil)
    }

    @Test
    func `first on empty sequence returns nil`() {
        var source = Sequence.Fixture.Source<Int>([])
        let result = source.first { _ in true }
        #expect(result == nil)
    }
}

extension `Sequence.First Tests` {
    @Suite struct `Borrowed sources read to their end` {
        @Test
        func `borrowing first gives nothing when no element matches`() throws {
            let source = Sequence.Fixture.Borrowing.Source([1, 3, 5])
            #expect(source.first { $0 == 2 } == nil)
            let failing = Sequence.Fixture.Borrowing.Failing.Source([1, 3, 5], failAt: 9)
            #expect(try failing.first { $0 == 2 } == nil)
        }
    }
}
