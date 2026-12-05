import XCTest

final class StageTests: XCTestCase {
    @MainActor func testStageLaunch() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["stageTitle"].waitForExistence(timeout: 20))
        XCTAssertTrue(app.staticTexts["SkimePro"].exists)
        XCTAssertTrue(app.staticTexts["Your stage is empty"].exists)
        XCTAssertTrue(app.staticTexts["Your stage, in your pocket."].exists)
        XCTAssertTrue(app.staticTexts["stageTitle"].isHittable)
        XCTAssertTrue(app.staticTexts["Your stage is empty"].isHittable)
        XCTAssertTrue(app.staticTexts["Your stage, in your pocket."].isHittable)
        let capture = XCTAttachment(screenshot: app.screenshot())
        capture.name = "Stage"
        capture.lifetime = .keepAlways
        add(capture)
    }
}
