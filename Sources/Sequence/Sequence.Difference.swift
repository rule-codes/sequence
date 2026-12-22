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

        let n = Int(bitPattern: oldCount)
        let m = Int(bitPattern: newCount)

        if n == 0 {
            return Steps([Step](repeating: .second, count: m))
        }
        if m == 0 {
            return Steps([Step](repeating: .first, count: n))
        }

        let max = n + m

        var trace: [Int] = []
        trace.reserveCapacity(Swift.min((max + 1) * (max + 2) / 2, 64))

        var d = 0
        while d <= max {
            let previous = d * (d - 1) / 2

            for i in 0...d {
                let k = 2 * i - d
                var x = 0
                if d > 0 {
                    if i == 0 || (i != d && trace[previous + i - 1] < trace[previous + i]) {
                        x = trace[previous + i]
                    } else {
                        x = trace[previous + i - 1] + 1
                    }
                }

                var y = x - k

                while x < n && y < m && equals(Ordinal(UInt(x)), Ordinal(UInt(y))) {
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

        return Steps([Step](repeating: .first, count: n) + [Step](repeating: .second, count: m))
    }
}

extension Sequence.Difference {

    @inlinable
    package static func backtrack(
        trace: [Int],
        edits: Int,
        n: Int,
        m: Int
    ) -> Steps {
        var x = n
        var y = m
        var steps: [Step] = []
        steps.reserveCapacity(n + m)

        for d in stride(from: edits, to: 0, by: -1) {
            let previous = d * (d - 1) / 2
            let k = x - y
            let i = (k + d) / 2

            let inserted = i == 0 || (i != d && trace[previous + i - 1] < trace[previous + i])
            let prevX = trace[previous + (inserted ? i : i - 1)]
            let prevY = prevX - (inserted ? k + 1 : k - 1)

            while x > prevX && y > prevY {
                x -= 1
                y -= 1
                steps.append(.both)
            }

            if x == prevX {
                y -= 1
                steps.append(.second)
            } else {
                x -= 1
                steps.append(.first)
            }
        }

        while x > 0 && y > 0 {
            x -= 1
            y -= 1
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
        let steps = diff(
            oldCount: Cardinal(UInt(old.count)),
            newCount: Cardinal(UInt(new.count)),
            equals: { old[$0] == new[$1] }
        )

        var changes: [Change<Element>] = []
        changes.reserveCapacity(steps._storage.count)

        var oldPosition: Ordinal = .zero
        var newPosition: Ordinal = .zero

        for step in steps._storage {
            switch step {
            case .first:
                changes.append(.first(old[oldPosition]))
                oldPosition = oldPosition.successor.saturating()

            case .second:
                changes.append(.second(new[newPosition]))
                newPosition = newPosition.successor.saturating()

            case .both:
                changes.append(.both(old[oldPosition]))
                oldPosition = oldPosition.successor.saturating()
                newPosition = newPosition.successor.saturating()
            }
        }

        return Changes(changes)
    }
}
