//
//  SportsPresenterTests.swift
//  GoSportsTests
//
//  Created by Ahmed Tarek on 06/06/2026.
//

import XCTest
@testable import GoSports

final class SportsPresenterTests: XCTestCase {
    var presenter : SportsPresenter!
    
    override func setUpWithError() throws {
        presenter = SportsPresenter(view: SportsViewController())
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testDetermineSportType() {
        XCTAssertEqual(presenter.determineSportType(index: 0), .football, "Index 0 should be football")
        XCTAssertEqual(presenter.determineSportType(index: 1), .basketball, "Index 1 should be basketball")
        XCTAssertEqual(presenter.determineSportType(index: 2), .tennis, "Index 2 should be tennis")
        
        XCTAssertEqual(presenter.determineSportType(index: 3), .cricket, "Index 3 should default to cricket")
        XCTAssertEqual(presenter.determineSportType(index: 99), .cricket, "Any unknown index should default to cricket")
        XCTAssertEqual(presenter.determineSportType(index: -1), .cricket, "Negative indexes should default to cricket")
    }
    
    func testIsConnectedToInternet_AssumingOnline() {
            let isConnected = presenter.isConnectedToInternet()
            
            XCTAssertTrue(isConnected, "The device should be connected to the internet during testing.")
        }
}
