import Testing

extension `Sequence Tests` {
    static func once<Element>(_ elements: [Element]) -> AnySequence<Element> {
        var iterator = elements.makeIterator()
        let shared = AnyIterator { iterator.next() }
        return AnySequence { shared }
    }

    static func expectForward<View: Swift::Collection>(
        _ view: View,
        equals expected: [View.Element]
    ) where View.Element: Equatable {
        #expect(Array(view) == expected)
        var walked: [View.Element] = []
        var index = view.startIndex
        while index != view.endIndex {
            walked.append(view[index])
            view.formIndex(after: &index)
        }
        #expect(walked == expected)
        #expect(view.count == expected.count)
        let indices = Array(view.indices) + [view.endIndex]
        for (from, start) in indices.enumerated() {
            for (to, end) in indices.enumerated() where from <= to {
                #expect(view.distance(from: start, to: end) == to - from)
                #expect(view.index(start, offsetBy: to - from) == end)
                #expect((start < end) == (from < to))
            }
        }
        expectLimited(view, from: { _ in 0 })
    }

    static func expectLimited<View: Swift::Collection>(_ view: View, from lowest: (Int) -> Int) {
        let indices = Array(view.indices) + [view.endIndex]
        let count = view.count
        for (from, start) in indices.enumerated() {
            for (limit, bound) in indices.enumerated() {
                for offset in lowest(from)...(count - from + 1) {
                    let passes =
                        offset > 0
                        ? limit >= from && limit < from + offset
                        : limit <= from && limit > from + offset
                    guard passes || (0...count).contains(from + offset) else { continue }
                    #expect(
                        view.index(start, offsetBy: offset, limitedBy: bound)
                            == (passes ? nil : indices[from + offset])
                    )
                }
                if limit >= from {
                    #expect(view.index(start, offsetBy: .max, limitedBy: bound) == nil)
                }
                if limit <= from, lowest(from) < 0 {
                    #expect(view.index(start, offsetBy: .min, limitedBy: bound) == nil)
                }
            }
        }
    }

    static func expectHashable<View: Swift::Collection>(_ view: View) where View.Index: Hashable {
        let indices = Array(view.indices) + [view.endIndex]
        #expect(Set(indices).count == indices.count)
        for (offset, index) in indices.enumerated() {
            let reached = view.index(view.startIndex, offsetBy: offset)
            #expect(index.hashValue == reached.hashValue)
        }
    }

    static func expectBidirectional<View: Swift::BidirectionalCollection>(
        _ view: View,
        equals expected: [View.Element]
    ) where View.Element: Equatable {
        expectForward(view, equals: expected)
        #expect(Array(view.reversed()) == expected.reversed())
        let indices = Array(view.indices) + [view.endIndex]
        for (from, start) in indices.enumerated() {
            for (to, end) in indices.enumerated() where from >= to {
                #expect(view.distance(from: start, to: end) == to - from)
                #expect(view.index(start, offsetBy: to - from) == end)
            }
        }
        expectBackward(view)
    }

    static func expectBackward<View: Swift::Collection>(_ view: View) {
        let indices = Array(view.indices) + [view.endIndex]
        for (from, start) in indices.enumerated() {
            for (to, end) in indices.enumerated() where from >= to {
                #expect(view.distance(from: start, to: end) == to - from)
                #expect(view.index(start, offsetBy: to - from) == end)
            }
        }
        expectLimited(view, from: { -$0 - 1 })
    }

    static func expectRandomAccess<View: Swift::RandomAccessCollection>(
        _ view: View,
        equals expected: [View.Element]
    ) where View.Element: Equatable {
        expectBidirectional(view, equals: expected)
    }
}
