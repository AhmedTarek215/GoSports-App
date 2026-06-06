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
        
        waitForExpectations(timeout: 10)
    }
    
    
//    func testFetchUpcomingEvents() {
//        let myExpectation = expectation(description: "Fetch data for 0 events")
//        
//        networkService.fetchUpcomingEvents(sportType: .football, leagueId: String(1)){ result, error in
//            if let error = error {
//                XCTFail()
//            } else {
//                XCTAssertEqual(result?.count, 0, "Football upcoming events should be 0 events")
//                
//                myExpectation.fulfill()
//            }
//        }
//        
//        waitForExpectations(timeout: 10)
//    }
    
    func testFetchTeams() {
        let myExpectation = expectation(description: "Fetch data for 27 teams")
        
        networkService.fetchTeams(sportType: .football, leagueId: String(5)){ result, error in
            if let error = error {
                XCTFail()
            } else {
                XCTAssertEqual(result?.result?.count, 27, "Teams should be 27 teams")
                
                myExpectation.fulfill()
            }
        }
        
        waitForExpectations(timeout: 10)
    }
    
    func testFetchTennisPlayers() {
        let myExpectation = expectation(description: "Fetch data for 32 players")
        
        networkService.fetchTennisPlayers(leagueId: String(2833)) { result, error in
            if let error = error {
                XCTFail()
            } else {
                XCTAssertEqual(result?.result?.count, 32, "Tennis players should be 32 players")
                
                myExpectation.fulfill()
            }
            
        }
        
        waitForExpectations(timeout: 10)
    }
    
    func testFetchFootballPlayers() {
        let myExpectation = expectation(description: "Fetch data for 34 players")
        
        networkService.fetchFootballPlayers(teamId: String(96)) { result, error in
            if let error = error {
                XCTFail()
            } else {
                XCTAssertEqual(result?.result?[0].players?.count, 34, "football players should be 34 players")
                
                myExpectation.fulfill()
            }
            
        }
        
        waitForExpectations(timeout: 10)
    }
}
