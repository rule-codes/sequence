public import Cardinal
internal import Ordinal

extension Sequence.Difference.Changes where Value: CustomStringConvertible {

    public func hunks(contextLines: Cardinal = 3) -> [Sequence.Difference.Hunk] {
        let context = Int(clamping: contextLines)
        var hunks: [Sequence.Difference.Hunk] = []
        var currentLines: [Sequence.Difference.Change<String>] = []
        var oldStart: Ordinal = .zero
        var oldCount: Cardinal = .zero
        var newStart: Ordinal = .zero
        var newCount: Cardinal = .zero
        var inHunk = false

        var oldLine: Ordinal = 1
        var newLine: Ordinal = 1
        var contextBuffer: [(change: Sequence.Difference.Change<String>, oldLine: Ordinal, newLine: Ordinal)] = []
        var trailingCount: Cardinal = .zero

        for change in _storage {
            let stringChange = change.stringified

            if change.isChange {
                if !inHunk {
                    oldStart = contextBuffer.first?.oldLine ?? oldLine
                    newStart = contextBuffer.first?.newLine ?? newLine
                    oldCount = .zero
                    newCount = .zero
                    currentLines = []
                    inHunk = true
                }

                for line in contextBuffer {
                    currentLines.append(line.change)
                    oldCount = oldCount.add.saturating(.one)
                    newCount = newCount.add.saturating(.one)
                }

                currentLines.append(stringChange)
                if case .first = change {
                    oldCount = oldCount.add.saturating(.one)
                } else {
                    newCount = newCount.add.saturating(.one)
                }

                trailingCount = .zero
                contextBuffer.removeAll()
            } else {
                if inHunk, trailingCount < contextLines {
                    currentLines.append(stringChange)
                    oldCount = oldCount.add.saturating(.one)
                    newCount = newCount.add.saturating(.one)
                    trailingCount = trailingCount.add.saturating(.one)
                } else {
                    contextBuffer.append((stringChange, oldLine, newLine))
                    if contextBuffer.count > context {
                        contextBuffer.removeFirst()
                    }
                    if inHunk, contextBuffer.count >= context {
                        hunks.append(
                            Sequence.Difference.Hunk(
                                old: .unified(start: oldStart, count: oldCount),
                                new: .unified(start: newStart, count: newCount),
                                lines: currentLines
                            )
                        )
                        inHunk = false
                    }
                }
            }

            change.advance(old: &oldLine, new: &newLine)
        }

        if inHunk {
            hunks.append(
                Sequence.Difference.Hunk(
                    old: .unified(start: oldStart, count: oldCount),
                    new: .unified(start: newStart, count: newCount),
                    lines: currentLines
                )
            )
        }

        return hunks
    }
}
