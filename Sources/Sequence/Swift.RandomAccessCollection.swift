extension Swift::RandomAccessCollection {

    @inlinable
    package func _index(
        _ position: Index,
        constantTimeOffsetBy distance: Int,
        limitedBy limit: Index
    ) -> Index? {
        let room = self.distance(from: position, to: limit)
        let passes = distance > 0 ? room >= 0 && room < distance : room <= 0 && room > distance
        return passes ? nil : index(position, offsetBy: distance)
    }
}
