extension Sequence.Repetition: Swift::Collection {

    public typealias Element = Base.Element

    @inlinable
    public var startIndex: Index {
        _base.isEmpty ? endIndex : Index(_repetition: 0, _position: _base.startIndex)
    }

    @inlinable
    public var endIndex: Index {
        Index(_repetition: _count, _position: _base.startIndex)
    }

    @inlinable
    public subscript(position: Index) -> Base.Element {
        precondition(position._repetition < _count, "index out of range")
        return _base[position._position]
    }

    @inlinable
    public func index(after position: Index) -> Index {
        let next = _base.index(after: position._position)
        return next == _base.endIndex
            ? Index(_repetition: position._repetition + 1, _position: _base.startIndex)
            : Index(_repetition: position._repetition, _position: next)
    }

    @inlinable
    public func distance(from start: Index, to end: Index) -> Int {
        guard start._repetition != end._repetition else {
            return _base.distance(from: start._position, to: end._position)
        }
        return (end._repetition - start._repetition) * _base.count
            + _base.distance(from: _base.startIndex, to: end._position)
            - _base.distance(from: _base.startIndex, to: start._position)
    }

    @inlinable
    public func index(_ position: Index, offsetBy distance: Int) -> Index {
        guard distance != 0 else { return position }
        let length = _base.count
        let target = _base.distance(from: _base.startIndex, to: position._position) + distance
        let remainder = target % length
        let offset = remainder < 0 ? remainder + length : remainder
        return Index(
            _repetition: position._repetition + (target - offset) / length,
            _position: _base.index(_base.startIndex, offsetBy: offset)
        )
    }
}

extension Sequence.Repetition: Swift::BidirectionalCollection
where Base: Swift::BidirectionalCollection {

    @inlinable
    public func index(before position: Index) -> Index {
        guard position._position == _base.startIndex else {
            return Index(
                _repetition: position._repetition,
                _position: _base.index(before: position._position)
            )
        }
        return Index(
            _repetition: position._repetition - 1,
            _position: _base.index(before: _base.endIndex)
        )
    }
}

extension Sequence.Repetition: Swift::RandomAccessCollection
where Base: Swift::RandomAccessCollection {

    @inlinable
    public func index(_ position: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index? {
        _index(position, constantTimeOffsetBy: distance, limitedBy: limit)
    }
}
