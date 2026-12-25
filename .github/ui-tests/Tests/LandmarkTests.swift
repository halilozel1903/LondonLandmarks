import XCTest

final class LandmarkTests: AppTestCase {
    func testOpensALandmarkAndGoesBack() throws {
        waitFor(app.staticTexts["Big Ben"])
        try screenshot("landmarks")

        let landmark = app.staticTexts["Tower Bridge"]
        if !landmark.exists || !landmark.isHittable { app.swipeUp() }
        landmark.tap()
        waitFor(app.buttons["Directions"])
        sleep(8) // the map tiles come from the network
        try screenshot("landmark")

        app.navigationBars.buttons.element(boundBy: 0).tap()
        waitFor(landmark)
    }
}
