//
//  ModelsParsingTests.swift
//  GoSportsTests
//
//  Created by Ahmed Tarek on 06/06/2026.
//

import XCTest
@testable import GoSports

final class ModelsParsingTests: XCTestCase {

    var league : League?
    var event : Event?
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testLeagueParsing() {
        let fakeLeagueJSON: [String: Any] = [
            "league_key": 4321,
            "league_name": "Premier League",
            "league_logo": "https://example.com/premier_league_logo.png"
        ]
        
        league = League.parseJson(sportType: .football, json: fakeLeagueJSON)
        
        XCTAssertNotNil(league)
        XCTAssertEqual(league?.leagueId, 4321)
    }

    func testEventParsing() {
        let fakeEventJSON: [String: Any] = [
            "league_round": "Round 5",
            "event_date": "2024-10-25",
            "event_time": "18:30",
            "event_home_team": "Arsenal",
            "event_away_team": "Chelsea",
            "home_team_logo": "https://example.com/arsenal_logo.png",
            "away_team_logo": "https://example.com/chelsea_logo.png",
            "event_final_result": "2 - 1"
        ]
        
        event = Event.parseJson(sportType: .football, json: fakeEventJSON)
        
        XCTAssertNotNil(event)
        XCTAssertEqual(event?.eventName, "Round 5")
    }
}
