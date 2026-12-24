#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Sequence
    import Testing

    extension Allocations {
        @Test
        func `Sequence.Concatenation.Index.<(_:_:) compares two positions`() {
            typealias Index = Sequence.Concatenation<[Int], [Int]>.Index
            let first = Index.first(2)
            let second = Index.second(0)
            Self.record("Sequence.Concatenation.Index.<(_:_:)", expected: 0) { Benchmark.consume(first < second) }
        }
    }
#endif
