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
    
    var isCurrentLeagueFavorite: Bool = false
    
    init(sportType: SportType, league: League, networkService: NetworkServiceProtocol, localService: LocalServiceProtocol) {
        self.sportType = sportType
        self.league = league
        self.networkService = networkService
        self.localService = localService
    }
    
    func checkFavoriteState() {
        isCurrentLeagueFavorite = localService.isInDatabase(leagueID: league!.leagueId)
        
        view.setFavoriteState(isFavorite: isCurrentLeagueFavorite)
    }
    
    func didTapFavorite() {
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
        print("Presenter: Telling view to start animating...")
        view.startAnimating()
        self.fetchUpcomingEvents()
        self.fetchLatestEvents()
        //view.stopAnimating()
    }
    
    func setNumberOfItemsInSection(section: Int) -> Int {
        let itemsCount : Int
        switch section {
        case 0:
            itemsCount = upcomingEvents?.events?.count ?? 0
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
                    self.view.stopAnimating()
                    
                } else {
                    self.upcomingEvents = EventResponse(events: [])
                    
                    print("No upcomping events")
                    
                    self.view.reloadData()
                    self.view.stopAnimating()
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
                    print(self.latestEvents?.events![0].homeTeam as Any)
                    print(self.latestEvents?.events!.count as Any)
                    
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
