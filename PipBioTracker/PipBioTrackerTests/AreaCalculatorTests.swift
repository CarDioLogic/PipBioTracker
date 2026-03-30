import XCTest
@testable import PipBioTracker

final class AreaCalculatorTests: XCTestCase {

    func testBoundingBoxReturnsValidRanges() {
        let result = gbifBoundingBox(lat: "40", lon: "-8")

        let latValues = result.latRange.split(separator: ",").compactMap { Double($0) }
        let lonValues = result.lonRange.split(separator: ",").compactMap { Double($0) }

        XCTAssertEqual(latValues.count, 2)
        XCTAssertEqual(lonValues.count, 2)

        XCTAssertLessThan(latValues[0], latValues[1])
        XCTAssertLessThan(lonValues[0], lonValues[1])
    }

    func testLatitudeDoesNotExceedLimits() {
        let result = gbifBoundingBox(lat: "100", lon: "0")

        let latValues = result.latRange.split(separator: ",").compactMap { Double($0) }

        XCTAssertEqual(latValues.count, 2)
        XCTAssertGreaterThanOrEqual(latValues[0], -90.0)
        XCTAssertLessThanOrEqual(latValues[1], 90.0)
    }

    func testLongitudeDoesNotExceedLimits() {
        let result = gbifBoundingBox(lat: "0", lon: "200")

        let lonValues = result.lonRange.split(separator: ",").compactMap { Double($0) }

        XCTAssertEqual(lonValues.count, 2)
        XCTAssertGreaterThanOrEqual(lonValues[0], -180.0)
        XCTAssertLessThanOrEqual(lonValues[1], 180.0)
    }

    func testInvalidCoordinatesFallbackToZero() {
        let result = gbifBoundingBox(lat: "abc", lon: "xyz")

        let latValues = result.latRange.split(separator: ",").compactMap { Double($0) }
        let lonValues = result.lonRange.split(separator: ",").compactMap { Double($0) }

        XCTAssertEqual(latValues.count, 2)
        XCTAssertEqual(lonValues.count, 2)

        XCTAssertLessThan(latValues[0], 0.0)
        XCTAssertGreaterThan(latValues[1], 0.0)
        XCTAssertLessThan(lonValues[0], 0.0)
        XCTAssertGreaterThan(lonValues[1], 0.0)
    }

    func testBoundingBoxNearNorthPoleIsClamped() {
        let result = gbifBoundingBox(lat: "89.9", lon: "0")

        let latValues = result.latRange.split(separator: ",").compactMap { Double($0) }
        let lonValues = result.lonRange.split(separator: ",").compactMap { Double($0) }

        XCTAssertEqual(latValues.count, 2)
        XCTAssertEqual(lonValues.count, 2)

        XCTAssertGreaterThanOrEqual(latValues[0], -90.0)
        XCTAssertLessThanOrEqual(latValues[1], 90.0)
        XCTAssertGreaterThanOrEqual(lonValues[0], -180.0)
        XCTAssertLessThanOrEqual(lonValues[1], 180.0)
    }
}
