//  FavoritesPresenterTests.swift

import Foundation
import XCTest
import CoreData
@testable import GoSports

class FavoritesPresenterTests: XCTestCase {

    var sut: FavoritesPresenter! // sut = System Under Test
    var mockLocalService: MockLocalService!
    var dummyContext: NSManagedObjectContext!

    override func setUp() {
        super.setUp()
        // Setup an in-memory Core Data context for our dummy entities
        dummyContext = createInMemoryContext()
        
        mockLocalService = MockLocalService()
        sut = FavoritesPresenter(localService: mockLocalService)
    }

    override func tearDown() {
        sut = nil
        mockLocalService = nil
        dummyContext = nil
        super.tearDown()
    }

    // MARK: - Tests
    
    func test_fetchLeaguesForEachSection_populatesPresenterArrays() {
        // Given
        // Adding objects into local mock Core Data, so the presenters fetches it
        let dummyFootball = LeagueEntity(context: dummyContext)
        mockLocalService.stubbedFootballLeagues = [dummyFootball, dummyFootball] // 2 items
        
        let dummyBasketball = LeagueEntity(context: dummyContext)
        mockLocalService.stubbedBasketballLeagues = [dummyBasketball] // 1 item
        
        // When
        // the presenter will fetch the leagues from the arrays that is in the mock data that we just added objects into
        sut.fetchLeaguesForEachSection()
        
        // Then
        XCTAssertEqual(sut.footballLeagues.count, 2)
        XCTAssertEqual(sut.basketballLeagues.count, 1)
        XCTAssertTrue(sut.cricketLeagues.isEmpty)
        XCTAssertTrue(sut.tennisLeagues.isEmpty)
    }
    
    func test_numberOfLeaguesInSection_returnsCorrectCount() {
        // Given
        sut.footballLeagues = [LeagueEntity(context: dummyContext)] // 1 item
        sut.cricketLeagues = [LeagueEntity(context: dummyContext), LeagueEntity(context: dummyContext)] // 2 items
        
        // When & Then
        XCTAssertEqual(sut.numberOfLeaguesInSection(section: 0), 1, "Football section should have 1 item")
        XCTAssertEqual(sut.numberOfLeaguesInSection(section: 1), 0, "Basketball section should have 0 items")
        XCTAssertEqual(sut.numberOfLeaguesInSection(section: 2), 2, "Cricket section should have 2 items")
    }
    
    func test_isSectionEmpty_returnsTrueWhenEmpty() {
        // Given
        sut.footballLeagues = [] // Empty
        sut.tennisLeagues = [LeagueEntity(context: dummyContext)] // Not empty
        
        // When & Then
        XCTAssertTrue(sut.isSectionEmpty(section: 0))
        XCTAssertFalse(sut.isSectionEmpty(section: 3))
    }
    
    func test_willSelectRow_returnsNilWhenSectionIsEmpty() {
        // Given
        sut.basketballLeagues = [] // Empty
        let indexPath = IndexPath(row: 0, section: 1)
        
        // When
        let result = sut.willSelectRow(indexPath: indexPath)
        
        // Then
        XCTAssertNil(result, "Should return nil to prevent selection of empty state cell")
    }
    
    func test_willSelectRow_returnsIndexPathWhenSectionIsNotEmpty() {
        // Given
        sut.cricketLeagues = [LeagueEntity(context: dummyContext)]
        let indexPath = IndexPath(row: 0, section: 2)
        
        // When
        let result = sut.willSelectRow(indexPath: indexPath)
        
        // Then
        XCTAssertEqual(result, indexPath, "Should return the index path to allow selection")
    }

    // MARK: - Helper Methods
    
    /// Creates an in-memory Core Data stack solely for instantiating objects safely in tests.
    private func createInMemoryContext() -> NSManagedObjectContext {
        // Load your actual data model name here (e.g., "GoSportsModel")
        let managedObjectModel = NSManagedObjectModel.mergedModel(from: [Bundle.main])!
        let persistentStoreCoordinator = NSPersistentStoreCoordinator(managedObjectModel: managedObjectModel)
        
        try! persistentStoreCoordinator.addPersistentStore(ofType: NSInMemoryStoreType, configurationName: nil, at: nil, options: nil)
        
        let context = NSManagedObjectContext(concurrencyType: .mainQueueConcurrencyType)
        context.persistentStoreCoordinator = persistentStoreCoordinator
        return context
    }
}
