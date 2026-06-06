//
//  LeaguesPresenter.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 05/06/2026.
//

import Foundation
import Reachability

class LeaguesPresenter {
    
    // MARK: - Properties
    private weak var view: LeaguesViewProtocol?
    private let networkService: NetworkServiceProtocol
    private let sportType: SportType
    
    private var leagues: [League] = []
    private var filteredLeagues: [League] = []
    private var isSearching = false
    
    // MARK: - Initialization
    init(networkService: NetworkServiceProtocol, sportType: SportType) {
        self.networkService = networkService
        self.sportType = sportType
    }
    
//     MARK: - Public Methods
    func setView(_ view: LeaguesViewProtocol) {
        self.view = view
    }
    
    func numberOfLeagues() -> Int {
        return isSearching ? filteredLeagues.count : leagues.count
    }
    
    func league(at index: Int) -> League? {
        let data = isSearching ? filteredLeagues : leagues
        guard index >= 0 && index < data.count else { return nil }
        return data[index]
    }
    
    func isDataEmpty() -> Bool {
        return isSearching ? filteredLeagues.isEmpty : leagues.isEmpty
    }
    
    func emptyMessage() -> String {
        return isSearching ? "No matching leagues found" : "No leagues available"
    }
    
    func fetchLeagues() {
        view?.startAnimating()
        
        networkService.fetchLeagues(sportType: sportType) { [weak self] response, error in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                self.view?.stopAnimating()
                
                if let error = error {
                    print("Error fetching leagues: \(error.localizedDescription)")
                    self.view?.showEmptyState(true, message: "Failed to load leagues")
                    return
                }
                
                if let leaguesJson = response {
                    self.leagues = self.parseLeagues(from: leaguesJson)
                    self.view?.displayLeagues()
                    self.updateEmptyState()
                } else {
                    self.view?.showEmptyState(true, message: "No leagues available")
                }
            }
        }
    }
    
    func searchLeagues(searchText: String) {
        if searchText.isEmpty {
            isSearching = false
            filteredLeagues = []
        } else {
            isSearching = true
            filteredLeagues = leagues.filter {
                $0.leagueName?.localizedCaseInsensitiveContains(searchText) ?? false
            }
        }
        
        view?.displayLeagues()
        updateEmptyState()
    }
    
    func cancelSearch() {
        isSearching = false
        filteredLeagues = []
        view?.displayLeagues()
        updateEmptyState()
    }
    
    func didSelectLeague(at index: Int) {
        guard let selectedLeague = league(at: index) else { return }
        
        print("Selected League: \(selectedLeague.leagueName ?? "No Name")")
        
        if isConnectedToInternet() {
            view?.navigateToLeagueDetailsViewController(sportType: sportType,
                                                        selectedLeague: selectedLeague)
        } else {
            view?.showNoInternetAlert()
        }
    }
    
    // MARK: - Private Methods
    private func parseLeagues(from jsonArray: [[String: Any]]) -> [League] {
        var tempLeagues: [League] = []
        
        for leagueJson in jsonArray {
            let league = League.parseJson(sportType: sportType, json: leagueJson)
            tempLeagues.append(league)
        }
        
        return tempLeagues
    }
    
    private func updateEmptyState() {
        let isEmpty = isDataEmpty()
        let message = emptyMessage()
        view?.showEmptyState(isEmpty, message: message)
    }
    
    private func isConnectedToInternet() -> Bool {
        do {
            let reachability = try Reachability()
            return reachability.connection != .unavailable
        } catch {
            return false
        }
    }
}
