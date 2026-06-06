//
//  FavoritesPresenter.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 06/06/2026.
//

class FavoritesPresenter {
    
    // MARK: - Properties
    private weak var view: FavoritesViewProtocol?
    private let localService: LocalServiceProtocol
    
    private var footballLeagues: [LeagueEntity] = []
    private var basketballLeagues: [LeagueEntity] = []
    private var cricketLeagues: [LeagueEntity] = []
    private var tennisLeagues: [LeagueEntity] = []
    
    
    
    // MARK: - Initialization
    init(localService: LocalServiceProtocol) {
        self.localService = localService
    }
    
    // MARK: - Public Methods
    
    func setView(view: FavoritesViewProtocol) {
        self.view = view
    }
    
    func fetchLeaguesForEachSection() {
        footballLeagues = localService.fetchLeagues(sportType: .football)
        basketballLeagues = localService.fetchLeagues(sportType: .basketball)
        cricketLeagues = localService.fetchLeagues(sportType: .cricket)
        tennisLeagues = localService.fetchLeagues(sportType: .tennis)
        view?.displayLeagues()
//        let added = localService.addLeague(league: League(leagueId: 3, leagueName: "My basketball League", leagueLogo: "basketball"), sportType: .basketball)
//        let added2 = localService.addLeague(league: League(leagueId: 4, leagueName: "My cricket League", leagueLogo: "cricket"), sportType: .cricket)
//        let added3 = localService.addLeague(league: League(leagueId: 5, leagueName: "My football League 2", leagueLogo: "football"), sportType: .football)
//        let added4 = localService.addLeague(league: League(leagueId: 6, leagueName: "My tennis League", leagueLogo: "tennis"), sportType: .tennis)
        
    }
    
    func numberOfLeaguesInSection(section: Int) -> Int {
        switch section {
        case 0:
            footballLeagues.count
        case 1:
            basketballLeagues.count
        case 2:
            cricketLeagues.count
        case 3:
            tennisLeagues.count
        default:
            0
        }
    }
    
    func league(section: Int, row: Int) -> LeagueEntity {
        switch section {
        case 0:
            footballLeagues[row]
        case 1:
            basketballLeagues[row]
        case 2:
            cricketLeagues[row]
        case 3:
            tennisLeagues[row]
        default:
            footballLeagues[row]
        }
    }
    
    func isSectionEmpty(section: Int) -> Bool {
        switch section {
        case 0:
            return footballLeagues.isEmpty
        case 1:
            return basketballLeagues.isEmpty
        case 2:
            return cricketLeagues.isEmpty
        default:
            return tennisLeagues.isEmpty
        }
    }
    
    func deleteLeague(leagueID: Int) {
        
        let deleted = localService.deleteLeague(leagueID: leagueID)
    }
    
    func handleEmptySections() {
        
    }
    
    // MARK: - Public Methods
    
    
}
