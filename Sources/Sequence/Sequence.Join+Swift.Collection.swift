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
