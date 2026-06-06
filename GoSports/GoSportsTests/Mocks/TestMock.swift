//
//  TestMock.swift
//  GoSportsTests
//
//  Created by Ahmed Tarek on 06/06/2026.
//

import XCTest
@testable import GoSports // Replace with your actual module name

final class MockEventsTests: XCTestCase {
    
    var mockObj: MockEventsNetworkService!
    
    override func tearDownWithError() throws {
        mockObj = nil
        try super.tearDownWithError()
    }
    
    func testFetchUpcomingEvents_Success() {
        mockObj = MockEventsNetworkService(shouldReturnError: false)
        
        mockObj.fetchUpcomingEvents(sportType: .football, leagueId: "123") { result, error in
            
            if let error = error {
                XCTFail("Expected success but got error: \(error.localizedDescription)")
            } else {
                XCTAssertNotNil(result)
                XCTAssertEqual(result?.count, 2, "There should be exactly 2 events in the fake JSON.")
                
                let firstEvent = result?.first
                XCTAssertEqual(firstEvent?["event_home_team"] as? String, "Team A")
            }
        }
    }
    
    func testFetchUpcomingEvents_Failure() {
        mockObj = MockEventsNetworkService(shouldReturnError: true)
        
        mockObj.fetchUpcomingEvents(sportType: .football, leagueId: "123") { result, error in
            
            XCTAssertNotNil(error, "Expected an error but got success.")
            XCTAssertNil(result, "Result should be nil when an error occurs.")
        }
    }
    
    func testFetchLatestEvents_Success() {
            mockObj = MockEventsNetworkService(shouldReturnError: false)
            
            mockObj.fetchLatestEvents(sportType: .football, leagueId: "123") { result, error in
                
                if let error = error {
                    XCTFail("Expected success but got error: \(error.localizedDescription)")
                } else {
                    XCTAssertNotNil(result)
                    XCTAssertEqual(result?.count, 2)
                    
                }
            }
        }
        
        func testFetchLatestEvents_Failure() {
            mockObj = MockEventsNetworkService(shouldReturnError: true)
            
            mockObj.fetchLatestEvents(sportType: .football, leagueId: "123") { result, error in
                
                XCTAssertNotNil(error)
                XCTAssertNil(result)
            }
        }
}
