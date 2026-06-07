//
//  FavoritesPresenter.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 06/06/2026.
//

import UIKit
import Reachability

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
        
        view?.reloadLeaguesTableView()
    }
    
    func numberOfLeaguesInSection(section: Int) -> Int {
        switch section {
        case 0:
            footballLeagues.count
        case 1:
            basketballLeagues.count
        case 2:
            cricketLeagues.count
        default:
            tennisLeagues.count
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
        default:
            tennisLeagues[row]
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
    
    func requestDeleteConfirmation(section: Int, row: Int) {
        view?.showDeleteAlert(section: section, row: row)
    }
    
    func deleteLeague(section: Int, row: Int) {
        let leagueToDelete = league(section: section, row: row)
        let deleted = localService.deleteLeague(leagueID: Int(leagueToDelete.id))
        if deleted {
            fetchLeaguesForEachSection()
            view?.reloadLeaguesTableView()
            view?.showDeleteSuccessSnackbar(leagueName: leagueToDelete.name ?? "No Name")
        } else {
            view?.showDeleteErrorSnackbar(leagueName: leagueToDelete.name ?? "No Name")
        }
    }
    
    func didSelectLeague(section: Int, row: Int) {
        let selectedLeague = league(section: section, row: row)
        print("Selected League: \(selectedLeague.name ?? "No Name")")
        
        if isConnectedToInternet() {
            view?.navigateToLeagueDetailsViewController(sportType: selectedLeague.sportType, selectedLeague: selectedLeague)
        } else {
            view?.showNoInternetAlert()
        }
    }
    
    func willSelectRow(indexPath: IndexPath) -> IndexPath? {
        switch indexPath.section {
        case 0:
            footballLeagues.isEmpty ? nil : indexPath
        case 1:
            basketballLeagues.isEmpty ? nil : indexPath
        case 2:
            cricketLeagues.isEmpty ? nil : indexPath
        default:
            tennisLeagues.isEmpty ? nil : indexPath
        }
    }
    
    
    
    // MARK: - Private Methods
    
    private func isConnectedToInternet() -> Bool {
        do {
            let reachability = try Reachability()
            return reachability.connection != .unavailable
        } catch {
            return false
        }
    }

}
