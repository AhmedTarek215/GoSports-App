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
    let localSrvice : LocalServiceProtocol!
    
    var sportType : SportType?
    var league : League?
    var upcomingEvents : EventResponse?
    var latestEvents : EventResponse?
    
    init(sportType: SportType, networkService: NetworkServiceProtocol, localService: LocalServiceProtocol) {
        self.sportType = sportType
        self.networkService = networkService
        self.localSrvice = localService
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
                    
                } else {
                    self.upcomingEvents = EventResponse(events: [])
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
                    
                } else {
                    self.latestEvents = EventResponse(events: [])
                }
            }
        }
    }
    
}
