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
        guard start._repetition < end._repetition else {
            return -distance(from: end, to: start)
        }
        let head = _base.distance(from: start._position, to: _base.endIndex)
        let tail = _base.distance(from: _base.startIndex, to: end._position)
        let whole = end._repetition - start._repetition - 1
        return head + tail + (whole == 0 ? 0 : whole * _base.count)
    }

    @inlinable
    public func index(_ position: Index, offsetBy distance: Int) -> Index {
        guard distance != 0 else { return position }
        return distance > 0
            ? _index(position, forwardBy: distance)
            : _index(position, backwardBy: distance)
    }

    @inlinable
    public func index(_ position: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index? {
        guard distance != 0 else { return position }
        guard distance < 0 ? limit <= position : limit >= position else {
            return index(position, offsetBy: distance)
        }
        guard !_base.isEmpty else { return nil }
        guard limit._repetition != position._repetition else {
            return _base.index(position._position, offsetBy: distance, limitedBy: limit._position)
                .map { Index(_repetition: position._repetition, _position: $0) }
        }
        guard distance < .max - limit._repetition || _isWithin(limit, from: position, by: distance) else { return nil }
        let result = index(position, offsetBy: distance)
        return (distance < 0 ? result < limit : result > limit) ? nil : result
    }

    @inlinable
    func _isWithin(_ limit: Index, from position: Index, by distance: Int) -> Bool {
        let rest = distance - _base.distance(from: position._position, to: _base.endIndex)
        return rest / _base.count < limit._repetition - position._repetition
    }

    @inlinable
    func _index(_ position: Index, forwardBy distance: Int) -> Index {
        let start = _base.startIndex
        let end = _base.endIndex
        if let moved = _base.index(position._position, offsetBy: distance, limitedBy: end) {
            return moved == end
                ? Index(_repetition: position._repetition + 1, _position: start)
                : Index(_repetition: position._repetition, _position: moved)
        }
        var remaining = distance - _base.distance(from: position._position, to: end)
        let repetition = position._repetition + 1
        if let moved = _base.index(start, offsetBy: remaining, limitedBy: end) {
            return moved == end
                ? Index(_repetition: repetition + 1, _position: start)
                : Index(_repetition: repetition, _position: moved)
        }
        let length = _base.count
        let skipped = remaining / length
        remaining %= length
        return Index(
            _repetition: repetition + skipped,
            _position: _base.index(start, offsetBy: remaining)
        )
    }

    @inlinable
    func _index(_ position: Index, backwardBy distance: Int) -> Index {
        let start = _base.startIndex
        if let moved = _base.index(position._position, offsetBy: distance, limitedBy: start) {
            return Index(_repetition: position._repetition, _position: moved)
        }
        var remaining = distance + _base.distance(from: start, to: position._position)
        let end = _base.endIndex
        if let moved = _base.index(end, offsetBy: remaining, limitedBy: start) {
            return Index(_repetition: position._repetition - 1, _position: moved)
        }
        let length = _base.count
        let skipped = -(remaining + 1) / length
        remaining += skipped * length
        return Index(
            _repetition: position._repetition - 1 - skipped,
            _position: _base.index(end, offsetBy: remaining)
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
where Base: Swift::RandomAccessCollection {}
