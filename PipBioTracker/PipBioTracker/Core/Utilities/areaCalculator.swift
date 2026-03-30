//
//  areaCalculator.swift
//  PipBioTracker
//
//  Created by Joao.Silva.1m on 2026-03-08.
//

import Foundation

//creates a rought area given some coordinates that can be used to query occurrences inside
func gbifBoundingBox(
    lat: String,
    lon: String,
    radiusKm: Double = 20
) -> (latRange: String, lonRange: String) {

    let lat = Double(lat) ?? 0
    let lon = Double(lon) ?? 0
    
    let earthRadius = 6371.0

    let deltaLat = (radiusKm / earthRadius) * (180.0 / Double.pi)
    let safeCos = max(cos(lat * Double.pi / 180.0), 0.000001)
    let deltaLon = (radiusKm / earthRadius) * (180.0 / Double.pi) / safeCos

    var minLat = lat - deltaLat
    var maxLat = lat + deltaLat
    var minLon = lon - deltaLon
    var maxLon = lon + deltaLon

    minLat = fixLatRange(value: minLat);
    maxLat = fixLatRange(value: maxLat);
    minLon = fixLongRange(value: minLon);
    maxLon = fixLongRange(value: maxLon);

    let latRange = "\(minLat),\(maxLat)"
    let lonRange = "\(minLon),\(maxLon)"

    return (latRange, lonRange)
}

//function to ensure lat stays withing range for api call
private func fixLatRange(value:Double) -> Double {
    if(value <= -90) {return -90}
    if(value >= 90) {return 90}
    return value
}

//function to ensure long stays withing range for api call
private func fixLongRange(value:Double) -> Double {
    if(value <= Double(-180)) {return -180}
    if(value >= Double(180)) {return 180}
    return value
}
