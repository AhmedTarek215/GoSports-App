//
//  MockNetwokService.swift
//  GoSportsTests
//
//  Created by Ahmed Tarek on 06/06/2026.
//

import Foundation
@testable import GoSports

class MockEventsNetworkService {
    
    var shouldReturnError: Bool
    
    init(shouldReturnError: Bool) {
        self.shouldReturnError = shouldReturnError
    }
    
    let fakeJSON: [String: Any] = [
        "success": 1,
        "result": [
            [
                "event_key": "123",
                "event_home_team": "Team A",
                "event_away_team": "Team B"
            ],
            [
                "event_key": "456",
                "event_home_team": "Team C",
                "event_away_team": "Team D"
            ]
        ]
    ]
    
    enum MockError: Error {
        case forcedResponseError
    }
    
    func fetchUpcomingEvents(sportType: SportType, leagueId: String, completion: @escaping ([[String: Any]]?, Error?) -> Void) {
        
        if shouldReturnError {
            completion(nil, MockError.forcedResponseError)
        } else {
            if let eventsArray = fakeJSON["result"] as? [[String: Any]] {
                completion(eventsArray, nil)
            } else {
                completion([], nil)
            }
        }
    }
    
    func fetchLatestEvents(sportType: SportType, leagueId: String, completion: @escaping ([[String: Any]]?, Error?) -> Void) {
            
            if shouldReturnError {
                completion(nil, MockError.forcedResponseError)
            } else {
                if let eventsArray = fakeJSON["result"] as? [[String: Any]] {
                    completion(eventsArray, nil)
                } else {
                    completion([], nil)
                }
            }
        }
}
