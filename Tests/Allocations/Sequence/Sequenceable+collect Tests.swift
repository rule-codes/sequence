#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Sequence
    import Sequence_Test_Support
    import Testing

    extension Allocations {
        static let collected: [Int] = [1, 2, 3]

        @Test
        func `Sequenceable.collect() grows its array, since no source states its count`() {
            var source = Sequence.Fixture.Source(Self.collected)
            // CEILING: the hint of a generic source is zero, so the array of three elements is allocated and then grown once.
            Self.record("Sequenceable.collect()", expected: 2) { Benchmark.consume(source.collect()) }
        }
    }
#endif
