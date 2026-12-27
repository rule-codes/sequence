extension Sequence.Interspersion: Swift::Collection where Base: Swift::Collection {

    @inlinable
    public var startIndex: Index {
        Index(_position: _base.startIndex, _isSeparator: false)
    }

    @inlinable
    public var endIndex: Index {
        Index(_position: _base.endIndex, _isSeparator: false)
    }

    @inlinable
    public subscript(position: Index) -> Base.Element {
        position._isSeparator ? _separator : _base[position._position]
    }

    @inlinable
    public func index(after position: Index) -> Index {
        guard !position._isSeparator else {
            return Index(_position: position._position, _isSeparator: false)
        }
        let next = _base.index(after: position._position)
        return Index(_position: next, _isSeparator: next != _base.endIndex)
    }

    @inlinable
    func _adjustment(_ position: Index) -> Int {
        let isEnd = position._position == _base.endIndex && !_base.isEmpty
        return position._isSeparator || isEnd ? -1 : 0
    }

    @inlinable
    func _move(from position: Index, by distance: Int) -> (offset: Int, isSeparator: Bool) {
        let parity = (distance & 1) + _adjustment(position)
        return (offset: (distance >> 1) + ((parity + 1) >> 1), isSeparator: parity & 1 == 1)
    }

    @inlinable
    public func distance(from start: Index, to end: Index) -> Int {
        2 * _base.distance(from: start._position, to: end._position)
            + _adjustment(end) - _adjustment(start)
    }

    @inlinable
    public func index(_ position: Index, offsetBy distance: Int) -> Index {
        guard distance != 0 else { return position }
        let move = _move(from: position, by: distance)
        let moved = _base.index(position._position, offsetBy: move.offset)
        return Index(_position: moved, _isSeparator: move.isSeparator && moved != _base.endIndex)
    }

    @inlinable
    public func index(_ position: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index? {
        guard distance != 0 else { return position }
        guard distance < 0 ? limit <= position : limit >= position else {
            return index(position, offsetBy: distance)
        }
        guard !_base.isEmpty else { return nil }
        let move = _move(from: position, by: distance)
        guard
            let moved = _base.index(position._position, offsetBy: move.offset, limitedBy: limit._position),
            move.isSeparator || moved != _base.endIndex
        else { return nil }
        let result = Index(_position: moved, _isSeparator: move.isSeparator && moved != _base.endIndex)
        return (distance < 0 ? result < limit : result > limit) ? nil : result
    }
}

extension Sequence.Interspersion: Swift::BidirectionalCollection
where Base: Swift::BidirectionalCollection {

    @inlinable
    public func index(before position: Index) -> Index {
        if position._isSeparator || position._position == _base.endIndex {
            return Index(_position: _base.index(before: position._position), _isSeparator: false)
        }
        precondition(position._position != _base.startIndex, "index out of range")
        return Index(_position: position._position, _isSeparator: true)
    }
}

extension Sequence.Interspersion: Swift::RandomAccessCollection
where Base: Swift::RandomAccessCollection {}
