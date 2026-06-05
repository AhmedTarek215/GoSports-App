// LocalServiceTests.swift
import XCTest
import CoreData
@testable import GoSports

final class LocalServiceTests: XCTestCase {
    
    var localService: LocalService!
    var mockContext: NSManagedObjectContext!
    
    override func setUp() {
        super.setUp()
        // Create in-memory context for testing
        mockContext = CoreDataTestHelper.createInMemoryContext()
        localService = LocalService(context: mockContext)
    }
    
    override func tearDown() {
        // Clean up
        localService = nil
        mockContext = nil
        super.tearDown()
    }
    
    // MARK: - Test Add League
    
    func testAddLeagueSuccess() {
        // Given
        let league = League(
            leagueId: 1,
            leagueName: "Premier League",
            leagueLogo: "https://example.com/logo.png"
        )
        let sportType = SportType.football
        
        // When
        let result = localService.addLeague(league: league, sportType: sportType)
        
        // Then
        XCTAssertTrue(result)
        
        // Verify it was actually saved
        let fetched = localService.fetchLeagues()
        XCTAssertEqual(fetched.count, 1)
        XCTAssertEqual(fetched.first?.name, "Premier League")
        XCTAssertEqual(fetched.first?.id, 1)
    }
    
    func testAddLeagueWithInvalidData() {
        // Given - missing required fields
        let league = League(
            leagueId: 0,
            leagueName: "",
            leagueLogo: ""
        )
        let sportType = SportType.football
        
        // When
        let result = localService.addLeague(league: league, sportType: sportType)
        
        // Then - should still add (Core Data allows empty strings)
        XCTAssertTrue(result)
        let fetched = localService.fetchLeagues()
        XCTAssertEqual(fetched.count, 1)
        XCTAssertEqual(fetched.first?.id, 0)
    }
    
    func testAddMultipleLeagues() {
        // Given
        let league1 = League(leagueId: 1, leagueName: "Premier League", leagueLogo: "")
        let league2 = League(leagueId: 2, leagueName: "La Liga", leagueLogo: "")
        
        // When
        let result1 = localService.addLeague(league: league1, sportType: .football)
        let result2 = localService.addLeague(league: league2, sportType: .football)
        
        // Then
        XCTAssertTrue(result1)
        XCTAssertTrue(result2)
        
        let allLeagues = localService.fetchLeagues()
        XCTAssertEqual(allLeagues.count, 2)
    }
    
    // MARK: - Test Fetch Leagues
    
    func testFetchLeaguesReturnsEmptyWhenNoData() {
        // When
        let leagues = localService.fetchLeagues()
        
        // Then
        XCTAssertTrue(leagues.isEmpty)
    }
    
    func testFetchLeaguesReturnsAllLeagues() {
        // Given
        addTestLeague(id: 1, name: "League 1", sportType: .football)
        addTestLeague(id: 2, name: "League 2", sportType: .basketball)
        
        // When
        let leagues = localService.fetchLeagues()
        
        // Then
        XCTAssertEqual(leagues.count, 2)
    }
    
    func testFetchLeaguesWithSportTypeFilter() {
        // Given
        addTestLeague(id: 1, name: "Premier League", sportType: .football)
        addTestLeague(id: 2, name: "NBA", sportType: .basketball)
        addTestLeague(id: 3, name: "La Liga", sportType: .football)
        
        // When
        let footballLeagues = localService.fetchLeagues(sportType: .football)
        
        // Then
        XCTAssertEqual(footballLeagues.count, 2)
        XCTAssertTrue(footballLeagues.allSatisfy { $0.sportType == .football })
    }
    
    func testFetchLeaguesWithNilSportType() {
        // Given
        addTestLeague(id: 1, name: "Football League", sportType: .football)
        addTestLeague(id: 2, name: "Basketball League", sportType: .basketball)
        
        // When
        let allLeagues = localService.fetchLeagues(sportType: nil)
        
        // Then
        XCTAssertEqual(allLeagues.count, 2)
    }
    
    func testFetchLeaguesWithNonExistentSportType() {
        // Given
        addTestLeague(id: 1, name: "Football League", sportType: .football)
        
        // When
        let tennisLeagues = localService.fetchLeagues(sportType: .tennis)
        
        // Then
        XCTAssertTrue(tennisLeagues.isEmpty)
    }
    
    // MARK: - Test Delete League
    
    func testDeleteLeagueSuccess() {
        // Given
        addTestLeague(id: 1, name: "To Delete", sportType: .football)
        XCTAssertEqual(localService.fetchLeagues().count, 1)
        
        // When
        let result = localService.deleteLeague(leagueID: 1)
        
        // Then
        XCTAssertTrue(result)
        XCTAssertTrue(localService.fetchLeagues().isEmpty)
    }
    
    func testDeleteNonExistentLeague() {
        // Given
        addTestLeague(id: 1, name: "League 1", sportType: .football)
        
        // When
        let result = localService.deleteLeague(leagueID: 999)
        
        // Then
        XCTAssertFalse(result)
        XCTAssertEqual(localService.fetchLeagues().count, 1)
    }
    
    func testDeleteLeagueWithMultipleLeagues() {
        // Given
        addTestLeague(id: 1, name: "League 1", sportType: .football)
        addTestLeague(id: 2, name: "League 2", sportType: .football)
        addTestLeague(id: 3, name: "League 3", sportType: .football)
        
        // When
        let result = localService.deleteLeague(leagueID: 2)
        
        // Then
        XCTAssertTrue(result)
        let remainingLeagues = localService.fetchLeagues()
        XCTAssertEqual(remainingLeagues.count, 2)
        XCTAssertFalse(remainingLeagues.contains { $0.id == 2 })
    }
    
    func testDeleteThenAddSameLeague() {
        // Given
        addTestLeague(id: 1, name: "League 1", sportType: .football)
        
        // When
        let deleteResult = localService.deleteLeague(leagueID: 1)
        let addResult = localService.addLeague(
            league: League(leagueId: 1, leagueName: "League 1", leagueLogo: ""),
            sportType: .football
        )
        
        // Then
        XCTAssertTrue(deleteResult)
        XCTAssertTrue(addResult)
        XCTAssertEqual(localService.fetchLeagues().count, 1)
    }
    
    // MARK: - Test Is In Database
    
    func testIsInDatabaseReturnsTrueWhenExists() {
        // Given
        addTestLeague(id: 1, name: "Existing League", sportType: .football)
        
        // When
        let result = localService.isInDatabase(leagueID: 1)
        
        // Then
        XCTAssertTrue(result)
    }
    
    func testIsInDatabaseReturnsFalseWhenNotExists() {
        // Given
        addTestLeague(id: 1, name: "League 1", sportType: .football)
        
        // When
        let result = localService.isInDatabase(leagueID: 999)
        
        // Then
        XCTAssertFalse(result)
    }
    
    func testIsInDatabaseWithEmptyDatabase() {
        // When
        let result = localService.isInDatabase(leagueID: 1)
        
        // Then
        XCTAssertFalse(result)
    }
    
    func testIsInDatabaseAfterDelete() {
        // Given
        addTestLeague(id: 1, name: "To Delete", sportType: .football)
        XCTAssertTrue(localService.isInDatabase(leagueID: 1))
        
        // When
        let boolValue = localService.deleteLeague(leagueID: 1)
        
        // Then
        XCTAssertFalse(boolValue)
    }
    
    // MARK: - Edge Cases
    
    func testAddLeagueWithMaxIDValue() {
        // Given
        let league = League(
            leagueId: Int.max,
            leagueName: "Max ID League",
            leagueLogo: ""
        )
        
        // When
        let result = localService.addLeague(league: league, sportType: .football)
        
        // Then
        XCTAssertTrue(result)
        let fetched = localService.fetchLeagues().first
        XCTAssertEqual(fetched?.id, Int64(Int.max))
    }
    
    func testAddLeagueWithVeryLongName() {
        // Given
        let longName = String(repeating: "A", count: 1000)
        let league = League(
            leagueId: 1,
            leagueName: longName,
            leagueLogo: ""
        )
        
        // When
        let result = localService.addLeague(league: league, sportType: .football)
        
        // Then
        XCTAssertTrue(result)
        let fetched = localService.fetchLeagues().first
        XCTAssertEqual(fetched?.name, longName)
    }
    
    func testDeleteLeagueWithInvalidID() {
        // Given
        addTestLeague(id: 1, name: "League 1", sportType: .football)
        
        // When
        let result = localService.deleteLeague(leagueID: -1)
        
        // Then
        XCTAssertFalse(result)
        XCTAssertEqual(localService.fetchLeagues().count, 1)
    }
    
    func testConsecutiveOperations() {
        // When & Then - Multiple operations in sequence
        let add1 = localService.addLeague(league: League(leagueId: 1, leagueName: "L1", leagueLogo: ""), sportType: .football)
        let add2 = localService.addLeague(league: League(leagueId: 2, leagueName: "L2", leagueLogo: ""), sportType: .basketball)
        
        XCTAssertTrue(add1)
        XCTAssertTrue(add2)
        XCTAssertEqual(localService.fetchLeagues().count, 2)
        
        let delete1 = localService.deleteLeague(leagueID: 1)
        XCTAssertTrue(delete1)
        XCTAssertEqual(localService.fetchLeagues().count, 1)
        
        let exists = localService.isInDatabase(leagueID: 2)
        XCTAssertTrue(exists)
        
        let delete2 = localService.deleteLeague(leagueID: 2)
        XCTAssertTrue(delete2)
        XCTAssertTrue(localService.fetchLeagues().isEmpty)
    }
    
    // MARK: - Helper Methods
    
    private func addTestLeague(id: Int, name: String, sportType: SportType) {
        let league = League(leagueId: id, leagueName: name, leagueLogo: "")
        _ = localService.addLeague(league: league, sportType: sportType)
    }
}

