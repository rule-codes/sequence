# sequence

Use this package to iterate, search, fold and lazily transform sequences whose elements, iterators or the sequences themselves may be ~Copyable or ~Escapable, with typed failures.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/sequence", branch: "main")`
- `.product(name: "Sequence", package: "sequence")`
- `.product(name: "Sequence Test Support", package: "sequence")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Sequence` (library)
- `Sequence Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Sequence

- `Sequence` (struct)
- `Sequence.Borrowing` (enum)
- `Sequence.Borrowing.Protocol` (protocol)
- `Sequence.CompactMap` (typealias)
- `Sequence.Concatenation` (struct)
- `Sequence.Concatenation.Element` (typealias)
- `Sequence.Concatenation.Index` (enum)
- `Sequence.Concatenation.Iterator` (struct)
- `Sequence.Contains` (enum)
- `Sequence.Difference` (enum)
- `Sequence.Difference.Change` (enum)
- `Sequence.Difference.Changes` (struct)
- `Sequence.Difference.Changes.Iterator` (struct)
- `Sequence.Difference.Hunk` (struct)
- `Sequence.Difference.Hunk.Side` (struct)
- `Sequence.Difference.Keyed` (struct)
- `Sequence.Difference.Keyed.Placement` (enum)
- `Sequence.Difference.Step` (enum)
- `Sequence.Difference.Steps` (struct)
- `Sequence.Difference.Steps.Iterator` (struct)
- `Sequence.Drain` (enum)
- `Sequence.Drain.Protocol` (protocol)
- `Sequence.Drop` (enum)
- `Sequence.Drop.First` (struct)
- `Sequence.Drop.First.Iterator` (struct)
- `Sequence.Drop.First.Iterator.ChunkElement` (typealias)
- `Sequence.Drop.First.Iterator.ChunkFailure` (typealias)
- `Sequence.Drop.First.Iterator.ScalarElement` (typealias)
- `Sequence.Drop.First.Iterator.ScalarFailure` (typealias)
- `Sequence.Drop.While` (struct)
- `Sequence.Drop.While.Element` (typealias)
- `Sequence.Drop.While.Iterator` (struct)
- `Sequence.Drop.While.Iterator.ChunkElement` (typealias)
- `Sequence.Drop.While.Iterator.ChunkFailure` (typealias)
- `Sequence.Drop.While.Iterator.ScalarElement` (typealias)
- `Sequence.Drop.While.Iterator.ScalarFailure` (typealias)
- `Sequence.Filter` (struct)
- `Sequence.Filter.Element` (typealias)
- `Sequence.Filter.Iterator` (struct)
- `Sequence.First` (enum)
- `Sequence.FlatMap` (typealias)
- `Sequence.ForEach` (enum)
- `Sequence.Hint` (enum)
- `Sequence.Increasing` (enum)
- `Sequence.Interspersion` (struct)
- `Sequence.Interspersion.Element` (typealias)
- `Sequence.Interspersion.Index` (struct)
- `Sequence.Interspersion.Iterator` (struct)
- `Sequence.Iterator` (enum)
- `Sequence.Join` (struct)
- `Sequence.Join.Element` (typealias)
- `Sequence.Join.Index` (struct)
- `Sequence.Join.Iterator` (struct)
- `Sequence.Map` (enum)
- `Sequence.Map.Compact` (struct)
- `Sequence.Map.Compact.Element` (typealias)
- `Sequence.Map.Compact.Iterator` (struct)
- `Sequence.Map.Compact.Iterator.Element` (typealias)
- `Sequence.Map.Eager` (struct)
- `Sequence.Map.Eager.Element` (typealias)
- `Sequence.Map.Eager.Iterator` (struct)
- `Sequence.Map.Eager.Iterator.Element` (typealias)
- `Sequence.Map.Flat` (struct)
- `Sequence.Map.Flat.Element` (typealias)
- `Sequence.Map.Flat.Iterator` (struct)
- `Sequence.Map.Flat.Iterator.Element` (typealias)
- `Sequence.Omission` (enum)
- `Sequence.Prefix` (enum)
- `Sequence.Prefix.First` (struct)
- `Sequence.Prefix.First.Iterator` (struct)
- `Sequence.Prefix.First.Iterator.ChunkElement` (typealias)
- `Sequence.Prefix.First.Iterator.ChunkFailure` (typealias)
- `Sequence.Prefix.First.Iterator.ScalarElement` (typealias)
- `Sequence.Prefix.First.Iterator.ScalarFailure` (typealias)
- `Sequence.Prefix.While` (struct)
- `Sequence.Prefix.While.Element` (typealias)
- `Sequence.Prefix.While.Iterator` (struct)
- `Sequence.Prefix.While.Iterator.ChunkElement` (typealias)
- `Sequence.Prefix.While.Iterator.ChunkFailure` (typealias)
- `Sequence.Prefix.While.Iterator.ScalarElement` (typealias)
- `Sequence.Prefix.While.Iterator.ScalarFailure` (typealias)
- `Sequence.Reduce` (enum)
- `Sequence.Repetition` (struct)
- `Sequence.Repetition.Element` (typealias)
- `Sequence.Repetition.Index` (struct)
- `Sequence.Satisfies` (enum)
- `Sequence.Scan` (struct)
- `Sequence.Scan.Element` (typealias)
- `Sequence.Scan.Index` (struct)
- `Sequence.Scan.Iterator` (struct)
- `Sequence.Span` (enum)
- `Sequence.Span.Iterator` (struct)
- `Sequence.Span.Iterator.Batch` (struct)
- `Sequence.Span.Iterator.Batch.Failure` (typealias)
- `Sequence.Span.Iterator.Failure` (typealias)
- `Sequence.Split` (struct)
- `Sequence.Split.Iterator` (struct)
- `Sequence.Strided` (struct)
- `Sequence.Strided.Iterator` (struct)
- `Sequence.Unique` (struct)
- `Sequence.Unique.Element` (typealias)
- `Sequence.Unique.Iterator` (struct)
- `Sequenceable` (protocol)

### Sequence_Test_Support

- `Sequence.Fixture` (enum)
- `Sequence.Fixture.Borrowing` (enum)
- `Sequence.Fixture.Borrowing.Failing` (enum)
- `Sequence.Fixture.Borrowing.Failing.Failure` (enum)
- `Sequence.Fixture.Borrowing.Failing.Iterator` (struct)
- `Sequence.Fixture.Borrowing.Failing.Iterator.Failure` (typealias)
- `Sequence.Fixture.Borrowing.Failing.Source` (struct)
- `Sequence.Fixture.Borrowing.Source` (struct)
- `Sequence.Fixture.Drainable` (enum)
- `Sequence.Fixture.Drainable.Source` (struct)
- `Sequence.Fixture.Source` (struct)
- `Sequence.Fixture.Source.Iterator` (struct)
