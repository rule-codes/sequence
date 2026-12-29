#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Sequence
    import Testing

    extension Allocations {
        @Test
        func `a join by one separator holds it as the value it is`() {
            let base = Self.collected.map { [$0] }
            Self.record("Sequence.Join.init(base:separator:)", expected: 0) {
                Benchmark.consume(Sequence.Join(base: base, separator: 0))
            }
        }
    }
#endif
