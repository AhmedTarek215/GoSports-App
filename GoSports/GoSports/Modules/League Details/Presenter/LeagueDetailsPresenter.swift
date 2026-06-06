//
//  LeagueDetailsPresenter.swift
//  GoSports
//
//  Created by Ahmed Tarek on 05/06/2026.
//

import Foundation
import Reachability


class LeagueDetailsPresenter {
    weak var view : LeagueDetailsViewProtocol!
    let networkService : NetworkServiceProtocol!
    let localService : LocalServiceProtocol!
    
    var sportType : SportType?
    var league : League?
    var upcomingEvents : EventResponse?
    var latestEvents : EventResponse?
    
    var teams : [Team]?
    var tennisPlayers : [TennisPlayer]?
    
    var isCurrentLeagueFavorite: Bool = false
    
    init(sportType: SportType, league: League, networkService: NetworkServiceProtocol, localService: LocalServiceProtocol) {
        self.sportType = sportType
        self.league = league
        self.networkService = networkService
        self.localService = localService
    }
    
    func checkFavoriteState() {
        print("state checked")
        isCurrentLeagueFavorite = localService.isInDatabase(leagueID: league!.leagueId)
        
        view.setFavoriteState(isFavorite: isCurrentLeagueFavorite)
    }
    
    func didTapFavorite() {
        print("I'm called")
        
        if isCurrentLeagueFavorite {
            view.showRemoveFavoriteAlert {
                self.localService.deleteLeague(leagueID: self.league!.leagueId)
                self.isCurrentLeagueFavorite = false
                self.view.setFavoriteState(isFavorite: self.isCurrentLeagueFavorite)
            }
            
        } else {
            self.isCurrentLeagueFavorite = localService.addLeague(league: self.league!, sportType: self.sportType!)
            
            view.setFavoriteState(isFavorite: isCurrentLeagueFavorite)
        }
    }
    
    func fetchEventsAndTeams() {
        print("Presenter is telling view to start animating")
        view.startAnimating()
        self.fetchUpcomingEvents()
        
        self.sportType == .tennis ? self.fetchTennisPlayers() : self.fetchTeams()
        
        self.fetchLatestEvents()
    }
    
    func setNumberOfItemsInSection(section: Int) -> Int? {
        let itemsCount : Int?
        switch section {
        case 0:
            itemsCount = upcomingEvents?.events?.count ?? 0
        case 1:
            itemsCount = self.sportType == .tennis ? self.tennisPlayers?.count : self.teams?.count
        case 2:
            itemsCount = latestEvents?.events?.count ?? 0
        default:
            itemsCount = 0
        }
        
        print("Hey I'm called succesfully")
        
        return itemsCount
    }
    
    func setSectionHeaderTitle(section: Int) -> String {
        let title : String
        
        switch section {
        case 0:
            title = "Upcoming Events"
        case 1:
            if sportType == .tennis {
                title = "Players"
            } else {
                title = "Teams"
            }
        case 2:
            title = "Latest Events"
        default:
            title = " "
        }
        
        return title
    }
    
    func didSelectItem(at index: Int) {
        if sportType == .football {
            if isConnectedToInternet() {
                view.navigateToTeamDetails(sportType: self.sportType, team: self.teams![index], league: self.league)
            } else {
                view.showNoInternetAlert()
            }
            
        } else {
            view.showComingSoonAlert()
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
}


extension LeagueDetailsPresenter {
    
    func fetchUpcomingEvents() {
        
        networkService.fetchUpcomingEvents(sportType: sportType!, leagueId: String(league!.leagueId)) { response , error in
            if let error = error {
                print("Error fetching events: \(error.localizedDescription)")
                return
            }
            
            if let eventsJson = response {
                
                if eventsJson.count > 0 {
                    var tempEventsArray : [Event] = []
                    
                    for event in eventsJson {
                        let event = Event.parseJson(sportType: self.sportType!, json: event)
                        
                        tempEventsArray.append(event)
                    }
                    
                    self.upcomingEvents = EventResponse(events: tempEventsArray)
                    
                    print("Upcoming events are stored successfully")
                    
                    self.view.reloadData()
                    
                } else {
                    self.upcomingEvents = EventResponse(events: [])
                    
                    print("No upcomping events")
                    
                    self.view.reloadData()
                }
            }
        }
    }
    
    func fetchTeams() {
        networkService.fetchTeams(sportType: self.sportType!, leagueId: String(self.league!.leagueId)) { response, error in
            if let error = error {
                print("Error fetching events: \(error.localizedDescription)")
                return
            }
            
            if let response = response {
                self.teams = response.result
                
                DispatchQueue.main.async {
                    self.view.reloadData()
                }
            }
        }
    }
    
    func fetchTennisPlayers() {
        networkService.fetchTennisPlayers(leagueId: String(league!.leagueId)) { response, error in
            if let error = error {
                print("Error fetching events: \(error.localizedDescription)")
                return
            }
            
            if let response = response {
                self.tennisPlayers = response.result
                
                DispatchQueue.main.async {
                    self.view.reloadData()
                }
            }
            
        }
    }
    
    func fetchLatestEvents() {
        
        networkService.fetchLatestEvents(sportType: sportType!, leagueId: String(league!.leagueId)) { response , error in
            if let error = error {
                print("Error fetching events: \(error.localizedDescription)")
                return
            }
            
            if let eventsJson = response {
                
                if eventsJson.count > 0 {
                    var tempEventsArray : [Event] = []
                    
                    for event in eventsJson {
                        let event = Event.parseJson(sportType: self.sportType!, json: event)
                        
                        tempEventsArray.append(event)
                        
                    }
                    
                    self.latestEvents = EventResponse(events: tempEventsArray)
                    
                    print("Latest events are stored successfully")
                    
                    self.view.reloadData()
                    self.view.stopAnimating()
                    
                } else {
                    self.latestEvents = EventResponse(events: [])
                    
                    print("No latest events")
                    
                    self.view.reloadData()
                    self.view.stopAnimating()
                }
            }
        }
    }
    
}
