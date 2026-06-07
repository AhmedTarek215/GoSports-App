//
//  MockLocalService.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 07/06/2026.
//

//
//  FavoritesPresenterLogicTests.swift
//  GoSportsTests
//
//  Created by Your Name on 06/06/2026.
//

import XCTest
import CoreData
@testable import GoSports // Replace with your actual app module name

class MockLocalService: LocalServiceProtocol {
    // Arrays we can populate from our tests to simulate database results
    var stubbedFootballLeagues: [LeagueEntity] = []
    var stubbedBasketballLeagues: [LeagueEntity] = []
    var stubbedCricketLeagues: [LeagueEntity] = []
    var stubbedTennisLeagues: [LeagueEntity] = []

    func fetchLeagues(sportType: SportType?) -> [LeagueEntity] {
        guard let sportType = sportType else { return [] }
        switch sportType {
        case .football: return stubbedFootballLeagues
        case .basketball: return stubbedBasketballLeagues
        case .cricket: return stubbedCricketLeagues
        case .tennis: return stubbedTennisLeagues
        }
    }
    
    // We provide dummy implementations for the rest to satisfy the protocol
    func addLeague(league: League, sportType: SportType) -> Bool { return true }
    func deleteLeague(leagueID: Int) -> Bool { return true }
    func isInDatabase(leagueID: Int) -> Bool { return false }
}
