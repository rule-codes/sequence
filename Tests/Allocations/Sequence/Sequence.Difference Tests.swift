#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Sequence
    import Testing

    extension Allocations {
        static let old: [Int?] = [1, 2, nil, 3, 4, 5]
        static let new: [Int?] = [2, 1, 6, nil, 5, 3]

        @Test
        func `Sequence.Increasing.longest(_:) keeps its tails and links and returns its members`() {
            Self.record("Sequence.Increasing.longest(_:)", expected: 3) { Benchmark.consume(Sequence.Increasing.longest(Self.new)) }
        }

        @Test
        func `Sequence.Difference.Keyed.init(old:new:compatible:) matches keys and keeps its placements`() {
            Self.record("Sequence.Difference.Keyed.init(old:new:compatible:)", expected: 1) {
                Benchmark.consume(Sequence.Difference.Keyed(old: Self.old, new: Self.new))
            }
        }
    }
#endif
