public import Cardinal
public import Ordinal

extension Sequence {

    public enum Difference: Sendable {}
}

extension Sequence.Difference {

    @inlinable
    public static func diff(
        oldCount: Cardinal,
        newCount: Cardinal,
        equals: (Ordinal, Ordinal) -> Bool
    ) -> Steps {
        _diff(Int(clamping: oldCount), Int(clamping: newCount)) {
            equals(Ordinal(UInt(bitPattern: $0)), Ordinal(UInt(bitPattern: $1)))
        }
    }
}

extension Sequence.Difference {

    @inlinable
    static func _diff(_ oldCount: Int, _ newCount: Int, _ equals: (Int, Int) -> Bool) -> Steps {
        let n = Swift.max(0, oldCount)
        let m = Swift.max(0, newCount)

        if n == 0 {
            return Steps([Step](repeating: .second, count: m))
        }
        if m == 0 {
            return Steps([Step](repeating: .first, count: n))
        }

        var trace: [Int] = []
        trace.reserveCapacity(64)

        var d = 0
        while true {
            let row = _row(before: d)

            for i in 0...d {
                var x = d == 0 ? 0 : _entry(trace, row: row, edits: d, place: i).x
                var y = x - (2 * i - d)

                while x < n && y < m && equals(x, y) {
                    x += 1
                    y += 1
                }

                trace.append(x)

                if x >= n && y >= m {
                    return backtrack(trace: trace, edits: d, n: n, m: m)
                }
            }
            d += 1
        }
    }
}

extension Sequence.Difference {

    @inlinable
    static func _row(before edits: Int) -> Int {
        edits * (edits - 1) / 2
    }

    @inlinable
    static func _entry(_ trace: [Int], row: Int, edits: Int, place: Int) -> (x: Int, step: Step) {
        guard place > 0 else { return (trace[row], .second) }
        let left = trace[row + place - 1]
        guard place < edits, left < trace[row + place] else { return (left + 1, .first) }
        return (trace[row + place], .second)
    }

    @inlinable
    package static func backtrack(
        trace: [Int],
        edits: Int,
        n: Int,
        m: Int
    ) -> Steps {
        var x = n
        var k = n - m
        var steps: [Step] = []
        let total = n.addingReportingOverflow(m)
        if !total.overflow { steps.reserveCapacity(total.partialValue) }

        for d in stride(from: edits, to: 0, by: -1) {
            let entry = _entry(trace, row: _row(before: d), edits: d, place: (k + d) / 2)

            while x > entry.x {
                x -= 1
                steps.append(.both)
            }

            steps.append(entry.step)
            if entry.step == .first {
                x -= 1
                k -= 1
            } else {
                k += 1
            }
        }

        while x > 0 {
            x -= 1
            steps.append(.both)
        }

        steps.reverse()
        return Steps(steps)
    }
}

extension Sequence.Difference {

    public static func diff<Element: Equatable>(
        _ old: [Element],
        _ new: [Element]
    ) -> Changes<Element> {
        let steps = _diff(old.count, new.count) { old[$0] == new[$1] }

        var changes: [Change<Element>] = []
        changes.reserveCapacity(steps._storage.count)

        var oldPosition = 0
        var newPosition = 0

        for step in steps._storage {
            if step == .second {
                changes.append(.second(new[newPosition]))
                newPosition += 1
                continue
            }
            let element = old[oldPosition]
            oldPosition += 1
            if step == .first {
                changes.append(.first(element))
            } else {
                changes.append(.both(element))
                newPosition += 1
            }
        }

        return Changes(changes)
    }
}
