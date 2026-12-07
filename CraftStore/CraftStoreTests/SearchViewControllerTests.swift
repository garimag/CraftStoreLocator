import XCTest
@testable import CraftStore
import CoreLocation

private class MockLocationManager: CLLocationManager {
    private var mockLocation: CLLocation?

    init(location: CLLocation?) {
        self.mockLocation = location
        super.init()
    }

    override var location: CLLocation? {
        mockLocation
    }
}

class SearchViewControllerTests: XCTestCase {

    var sut: SearchViewController!

    override func setUp() {
        super.setUp()
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        sut = storyboard.instantiateViewController(withIdentifier: "SearchViewController") as? SearchViewController
        sut.loadViewIfNeeded()
    }

    override func tearDown() {
        sut = nil
        super.tearDown()
    }

    func testViewDidLoad_initializesViews() {
        XCTAssertNotNil(sut.mapView)
        XCTAssertNotNil(sut.listTableView)
        XCTAssertNotNil(sut.mainTableView)
        XCTAssertNotNil(sut.resultLabel)
    }

    func testUpdateCurrentLocation_setsCurrentLocation() {
        let mockLocation = CLLocation(latitude: 37.0, longitude: -122.0)
        sut.locationManager = MockLocationManager(location: mockLocation)
        sut.locationManager.delegate = sut
        sut.updateCurrentLocation()
        XCTAssertEqual(sut.currentLocation.coordinate.latitude, 37.0, accuracy: 0.001)
        XCTAssertEqual(sut.currentLocation.coordinate.longitude, -122.0, accuracy: 0.001)
    }

    func testWriteResultLabel_setsCorrectText() {
        sut.writeResultLabel(storesCount: 1)
        XCTAssertEqual(sut.resultLabel.text, " 1 Result ")
        sut.writeResultLabel(storesCount: 2)
        XCTAssertEqual(sut.resultLabel.text, " 2 Results ")
    }

    func testCalculateDistanceBetweenPoints_returnsCorrectDistance() {
        let loc1 = CLLocation(latitude: 0, longitude: 0)
        let loc2 = CLLocation(latitude: 0, longitude: 1)
        let distance = sut.calculateDistnaceBetweenPoints(mapWidthStart: loc1, mapWidthEnd: loc2)
        XCTAssertGreaterThan(distance, 0)
    }
}
