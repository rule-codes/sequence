extension Sequence.Join: Swift::Collection
where Base: Swift::Collection, Base.Element: Swift::Collection, Separator: Swift::Collection {

    @inlinable
    public var startIndex: Index {
        _base.isEmpty ? endIndex : _first(from: _base.startIndex)
    }

    @inlinable
    public var endIndex: Index {
        Index(_segment: _base.endIndex, _place: .end)
    }

    @inlinable
    public subscript(position: Index) -> Separator.Element {
        switch position._place {
        case .separator(let separator, let index): return separator[index]
        case .content(let index): return _base[position._segment][index]
        case .end: preconditionFailure("index out of range")
        }
    }

    @inlinable
    public func index(after position: Index) -> Index {
        switch position._place {
        case .separator(let separator, let index):
            let next = separator.index(after: index)
            return next == separator.endIndex
                ? _first(from: position._segment)
                : Index(_segment: position._segment, _place: .separator(separator, next))

        case .content(let index):
            let content = _base[position._segment]
            let next = content.index(after: index)
            return next == content.endIndex
                ? _first(following: position._segment, content)
                : Index(_segment: position._segment, _place: .content(next))

        case .end:
            preconditionFailure("index out of range")
        }
    }

    @inlinable
    func _first(from segment: Base.Index) -> Index {
        let content = _base[segment]
        return content.isEmpty
            ? _first(following: segment, content)
            : Index(_segment: segment, _place: .content(content.startIndex))
    }

    @inlinable
    func _first(following segment: Base.Index, _ content: Base.Element) -> Index {
        var segment = segment
        var content = content
        while true {
            let next = _base.index(after: segment)
            guard next != _base.endIndex else { return endIndex }
            let following = _base[next]
            let separator = _separator(content, following)
            if !separator.isEmpty {
                return Index(_segment: next, _place: .separator(separator, separator.startIndex))
            }
            if !following.isEmpty {
                return Index(_segment: next, _place: .content(following.startIndex))
            }
            segment = next
            content = following
        }
    }

    @inlinable
    public func distance(from start: Index, to end: Index) -> Int {
        guard start <= end else { return -distance(from: end, to: start) }
        var total = 0
        var position = start
        while true {
            switch position._place {
            case .separator(let separator, let index):
                if position._segment == end._segment, case .separator(_, let last) = end._place {
                    return total + separator.distance(from: index, to: last)
                }
                total += separator.distance(from: index, to: separator.endIndex)
                position = _first(from: position._segment)

            case .content(let index):
                let content = _base[position._segment]
                if position._segment == end._segment, case .content(let last) = end._place {
                    return total + content.distance(from: index, to: last)
                }
                total += content.distance(from: index, to: content.endIndex)
                position = _first(following: position._segment, content)

            case .end:
                return total
            }
        }
    }

    @inlinable
    public func index(_ position: Index, offsetBy distance: Int) -> Index {
        guard let moved = _moved(position, by: distance, until: distance < 0 ? startIndex : endIndex) else {
            preconditionFailure("index out of range")
        }
        return moved
    }

    @inlinable
    public func index(_ position: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index? {
        guard distance < 0 ? limit <= position : limit >= position else {
            return index(position, offsetBy: distance)
        }
        return _moved(position, by: distance, until: limit)
    }

    @inlinable
    func _moved(_ position: Index, by distance: Int, until limit: Index) -> Index? {
        guard distance != 0 else { return position }
        return distance > 0
            ? _advanced(position, by: distance, until: limit)
            : _receded(position, by: -distance, until: limit)
    }

    @inlinable
    func _advanced(_ position: Index, by distance: Int, until limit: Index) -> Index? {
        var position = position
        var remaining = distance
        while position < limit {
            switch position._place {
            case .separator(let separator, let index):
                if let moved = separator.index(index, offsetBy: remaining, limitedBy: separator.endIndex),
                    moved != separator.endIndex
                {
                    let result = Index(_segment: position._segment, _place: .separator(separator, moved))
                    return result > limit ? nil : result
                }
                remaining -= separator.distance(from: index, to: separator.endIndex)
                position = _first(from: position._segment)

            case .content(let index):
                let content = _base[position._segment]
                if let moved = content.index(index, offsetBy: remaining, limitedBy: content.endIndex),
                    moved != content.endIndex
                {
                    let result = Index(_segment: position._segment, _place: .content(moved))
                    return result > limit ? nil : result
                }
                remaining -= content.distance(from: index, to: content.endIndex)
                position = _first(following: position._segment, content)

            case .end:
                return nil
            }
        }
        return remaining == 0 && position == limit ? position : nil
    }

    @inlinable
    func _receded(_ position: Index, by distance: Int, until limit: Index) -> Index? {
        var position = position
        var remaining = distance
        while position > limit {
            switch position._place {
            case .separator(let separator, let index):
                if let moved = separator.index(index, offsetBy: -remaining, limitedBy: separator.startIndex) {
                    let result = Index(_segment: position._segment, _place: .separator(separator, moved))
                    return result < limit ? nil : result
                }
                remaining -= separator.distance(from: separator.startIndex, to: index)
                position = _close(of: _base.index(position._segment, offsetBy: -1))

            case .content(let index):
                let content = _base[position._segment]
                if let moved = content.index(index, offsetBy: -remaining, limitedBy: content.startIndex) {
                    let result = Index(_segment: position._segment, _place: .content(moved))
                    return result < limit ? nil : result
                }
                guard position._segment != _base.startIndex else { return nil }
                remaining -= content.distance(from: content.startIndex, to: index)
                let previous = _base.index(position._segment, offsetBy: -1)
                let separator = _separator(_base[previous], content)
                position = Index(
                    _segment: position._segment,
                    _place: .separator(separator, separator.endIndex)
                )

            case .end:
                position = _close(of: _base.index(position._segment, offsetBy: -1))
            }
        }
        return nil
    }

    @inlinable
    func _close(of segment: Base.Index) -> Index {
        Index(_segment: segment, _place: .content(_base[segment].endIndex))
    }
}

extension Sequence.Join: Swift::BidirectionalCollection
where
    Base: Swift::BidirectionalCollection,
    Base.Element: Swift::BidirectionalCollection,
    Separator: Swift::BidirectionalCollection
{

    @inlinable
    public func index(before position: Index) -> Index {
        switch position._place {
        case .separator(let separator, let index):
            guard index == separator.startIndex else {
                return Index(
                    _segment: position._segment,
                    _place: .separator(separator, separator.index(before: index))
                )
            }
            return _last(through: _base.index(before: position._segment))

        case .content(let index):
            let content = _base[position._segment]
            guard index == content.startIndex else {
                return Index(
                    _segment: position._segment,
                    _place: .content(content.index(before: index))
                )
            }
            return _last(preceding: position._segment, content)

        case .end:
            return _last(through: _base.index(before: position._segment))
        }
    }

    @inlinable
    func _last(through segment: Base.Index) -> Index {
        let content = _base[segment]
        return content.isEmpty
            ? _last(preceding: segment, content)
            : Index(_segment: segment, _place: .content(content.index(before: content.endIndex)))
    }

    @inlinable
    func _last(preceding segment: Base.Index, _ content: Base.Element) -> Index {
        var segment = segment
        var content = content
        while true {
            precondition(segment != _base.startIndex, "index out of range")
            let previous = _base.index(before: segment)
            let preceding = _base[previous]
            let separator = _separator(preceding, content)
            if !separator.isEmpty {
                return Index(
                    _segment: segment,
                    _place: .separator(separator, separator.index(before: separator.endIndex))
                )
            }
            if !preceding.isEmpty {
                return Index(
                    _segment: previous,
                    _place: .content(preceding.index(before: preceding.endIndex))
                )
            }
            segment = previous
            content = preceding
        }
    }
}
