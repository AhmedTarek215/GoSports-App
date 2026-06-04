//
//  GoSportsTests.swift
//  GoSportsTests
//
//  Created by Ahmed Tarek on 31/05/2026.
//

import XCTest
@testable import GoSports

final class GoSportsTests: XCTestCase {

    var networkService : NetworkServiceProtocol!
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        
        networkService = NetworkService()
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testFetchLeagues() {
        let myExpectation = expectation(description: "Fetch data for 1019 leagues")
        
        networkService.fetchLeagues(sportType: .football) { result, error in
            if let error = error {
                XCTFail()
            } else {
                XCTAssertEqual(result?.count, 1019, "Football leagues should be 1019 leagues")
                
                myExpectation.fulfill()
            }
        }
        
        waitForExpectations(timeout: 1)
    }
    
}
