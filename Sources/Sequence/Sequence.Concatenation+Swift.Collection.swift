extension Sequence.Concatenation: Swift::Collection
where First: Swift::Collection, Second: Swift::Collection {

    @inlinable
    public var startIndex: Index {
        _first.isEmpty ? .second(_second.startIndex) : .first(_first.startIndex)
    }

    @inlinable
    public var endIndex: Index {
        .second(_second.endIndex)
    }

    @inlinable
    public subscript(position: Index) -> First.Element {
        switch position {
        case .first(let index): _first[index]
        case .second(let index): _second[index]
        }
    }

    @inlinable
    public func index(after position: Index) -> Index {
        switch position {
        case .first(let index):
            let next = _first.index(after: index)
            return next == _first.endIndex ? .second(_second.startIndex) : .first(next)

        case .second(let index):
            return .second(_second.index(after: index))
        }
    }

    @inlinable
    public func distance(from start: Index, to end: Index) -> Int {
        switch (start, end) {
        case (.first(let from), .first(let to)):
            _first.distance(from: from, to: to)

        case (.second(let from), .second(let to)):
            _second.distance(from: from, to: to)

        case (.first(let from), .second(let to)):
            _first.distance(from: from, to: _first.endIndex)
                + _second.distance(from: _second.startIndex, to: to)

        case (.second(let from), .first(let to)):
            -(_first.distance(from: to, to: _first.endIndex)
                + _second.distance(from: _second.startIndex, to: from))
        }
    }

    @inlinable
    public func index(_ position: Index, offsetBy distance: Int) -> Index {
        switch position {
        case .first(let index):
            guard distance >= 0 else {
                return .first(_first.index(index, offsetBy: distance))
            }
            if let moved = _first.index(index, offsetBy: distance, limitedBy: _first.endIndex),
                moved != _first.endIndex
            {
                return .first(moved)
            }
            let remaining = distance - _first.distance(from: index, to: _first.endIndex)
            return .second(_second.index(_second.startIndex, offsetBy: remaining))

        case .second(let index):
            guard distance < 0 else {
                return .second(_second.index(index, offsetBy: distance))
            }
            if let moved = _second.index(index, offsetBy: distance, limitedBy: _second.startIndex) {
                return .second(moved)
            }
            let remaining = distance + _second.distance(from: _second.startIndex, to: index)
            return .first(_first.index(_first.endIndex, offsetBy: remaining))
        }
    }

    @inlinable
    public func index(_ position: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index? {
        guard distance < 0 ? limit <= position : limit >= position else {
            return index(position, offsetBy: distance)
        }
        switch (position, limit) {
        case (.first(let index), .first(let limit)):
            return _first.index(index, offsetBy: distance, limitedBy: limit).map(Index.first)

        case (.second(let index), .second(let limit)):
            return _second.index(index, offsetBy: distance, limitedBy: limit).map(Index.second)

        case (.first(let index), .second(let limit)):
            if let moved = _first.index(index, offsetBy: distance, limitedBy: _first.endIndex),
                moved != _first.endIndex
            {
                return .first(moved)
            }
            let remaining = distance - _first.distance(from: index, to: _first.endIndex)
            return _second.index(_second.startIndex, offsetBy: remaining, limitedBy: limit).map(Index.second)

        case (.second(let index), .first(let limit)):
            if let moved = _second.index(index, offsetBy: distance, limitedBy: _second.startIndex) {
                return .second(moved)
            }
            let remaining = distance + _second.distance(from: _second.startIndex, to: index)
            return _first.index(_first.endIndex, offsetBy: remaining, limitedBy: limit).map(Index.first)
        }
    }
}

extension Sequence.Concatenation: Swift::BidirectionalCollection
where First: Swift::BidirectionalCollection, Second: Swift::BidirectionalCollection {

    @inlinable
    public func index(before position: Index) -> Index {
        switch position {
        case .first(let index):
            .first(_first.index(before: index))

        case .second(let index):
            if index == _second.startIndex {
                .first(_first.index(before: _first.endIndex))
            } else {
                .second(_second.index(before: index))
            }
        }
    }
}

extension Sequence.Concatenation: Swift::RandomAccessCollection
where First: Swift::RandomAccessCollection, Second: Swift::RandomAccessCollection {}
