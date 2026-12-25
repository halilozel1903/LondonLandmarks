import XCTest

final class LandmarkTests: AppTestCase {
    func testOpensALandmarkAndGoesBack() throws {
        waitFor(app.staticTexts["Big Ben"])
        try screenshot("landmarks")

        app.staticTexts["Tower Bridge"].tap()
        waitFor(app.maps.firstMatch)
        XCTAssertTrue(app.buttons["Directions"].exists)
        sleep(8) // the map tiles come from the network
        try screenshot("landmark")

        app.navigationBars.buttons.element(boundBy: 0).tap()
        waitFor(app.staticTexts["Westminster Abbey"])
    }
}
