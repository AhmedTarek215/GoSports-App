//
//  LeaguesPresenter.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 05/06/2026.
//

import Foundation
import Reachability

class LeaguesPresenter {
    private weak var view: LeaguesViewProtocol!
    private let networkService: NetworkServiceProtocol!
    private var leagues: [League] = []
    private var filteredLeagues: [League] = []
    var isSearching = false
    var sportType: SportType?
    
    init(view: LeaguesViewProtocol, networkService: NetworkServiceProtocol) {
        self.view = view
        self.networkService = networkService
    }
    
    func fetchLeagues(sportType: SportType) {
        self.sportType = sportType
        view.startAnimating()
        networkService.fetchLeagues(sportType: sportType) { response, error in
            if let error = error {
                print("Error fetching leagues: \(error.localizedDescription)")
                return
            }
            
            if let leaguesJson = response {
                
                
                for league in leaguesJson {
                    // here you are gonna have an object of league and parse on by one and append it to an array
                    let tempLeague = League.parseJson(sportType: sportType, json: league)
                    self.leagues.append(tempLeague)
                    
                    // then after the loop finishes you're gonna assign this array to the leagues array of the league response
                    //then you are gonna send it to your view to show it on the table and stop the network indicator
                    // note: you are gonna find 2 methods for the network indicator in the design patterns demos
                }
                self.view.stopAnimating()
                self.view.displayLeagues(leagues: self.leagues)
            }
        }
    }
    
    func isConnectedToInternet() -> Bool {
        do {
            let reachability = try Reachability()

            return reachability.connection != .unavailable
        } catch {
            return false
        }
    }
    
    func didSelectLeague(at index: Int) {
        let selectedLeague = leagues[index]
        print("Selected League \(selectedLeague.leagueName ?? "No Name")")
        

        if isConnectedToInternet() {
            view.navigateToLeagueDetailsViewController(sportType: self.sportType ?? .football, selectedLeague: selectedLeague)
        } else {
            view.showNoInternetAlert()
        }
    }
    
    func searchLeagues(searchText: String) {
        if searchText.isEmpty {
            isSearching = false
            filteredLeagues = []
            view?.displayFilteredLeagues(leagues, isSearching: false)
        } else {
            isSearching = true
            filteredLeagues = leagues.filter {
                $0.leagueName?.localizedCaseInsensitiveContains(searchText) ?? false
            }
            view?.displayFilteredLeagues(filteredLeagues, isSearching: true)
        }
        updateEmptyState()
    }
    
    func cancelSearch() {
        isSearching = false
        filteredLeagues = []
        view?.displayFilteredLeagues(leagues, isSearching: false)
        updateEmptyState()
    }
    
    private func updateEmptyState() {
        let isEmpty = isSearching ? filteredLeagues.isEmpty : leagues.isEmpty
        let message = isSearching ? "No matching leagues found" : "No leagues available"
        view?.showEmptyState(isEmpty, message: message)
    }
}

