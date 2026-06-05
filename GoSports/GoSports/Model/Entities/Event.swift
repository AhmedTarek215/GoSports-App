//
//  Event.swift
//  GoSports
//
//  Created by Ahmed Tarek on 05/06/2026.
//

import Foundation

let footballPlaceholder = "https://images.unsplash.com/vector-1767626092210-22fbc7e76a01?q=80&w=580&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
let basketballPlaceholder = "https://images.unsplash.com/vector-1761642042306-47933a991579?q=80&w=580&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
let tennisPlaceholder = "https://media.istockphoto.com/id/1142192548/vector/man-avatar-profile-male-face-silhouette-or-icon-isolated-on-white-background-vector.jpg?s=1024x1024&w=is&k=20&c=ISYAkNv_k8SCN_pHkYWqlWdGSbirhx_yCigo7QC8NAw="
let cricketPlaceholder = "https://media.istockphoto.com/id/2026855771/vector/cricket-ball-icon-isolated-on-white-background.jpg?s=1024x1024&w=is&k=20&c=WX1lzF6pmlyjoHpJ_J_Q9IPoXEl6681OMfoyIOhz9LA="


struct EventResponse {
    let events : [Event]?
}

struct Event {
    let eventName : String?
    let eventDate : String?
    let eventTime : String?
    let homeTeam : String?
    let awayTeam : String?
    let homeTeamLogo : String?
    let awayTeamLogo : String?
    let finalResult : String?
    
    static func parseJson(sportType : SportType, json : [String:Any]) -> Event {
        let event : Event!
        
        switch sportType {
        case .football:
            let eventName = json["league_round"] as? String ?? "N/A"
            let eventDate = json["event_date"] as? String ?? "N/A"
            let eventTime = json["event_time"] as? String ?? "N/A"
            let homeTeam = json["event_home_team"] as? String ?? "N/A"
            let awayTeam = json["event_away_team"] as? String ?? "N/A"
            let homeTeamLogo = json["home_team_logo"] as? String ?? footballPlaceholder
            let awayTeamLogo = json["away_team_logo"] as? String ?? footballPlaceholder
            let finalResult = json["event_final_result"] as? String ?? "-"
            
            event = Event(eventName: eventName, eventDate: eventDate, eventTime: eventTime, homeTeam: homeTeam, awayTeam: awayTeam, homeTeamLogo: homeTeamLogo, awayTeamLogo: awayTeamLogo, finalResult: finalResult)
        case .basketball:
            let eventName = json["league_round"] as? String ?? "N/A"
            let eventDate = json["event_date"] as? String ?? "N/A"
            let eventTime = json["event_time"] as? String ?? "N/A"
            let homeTeam = json["event_home_team"] as? String ?? "N/A"
            let awayTeam = json["event_away_team"] as? String ?? "N/A"
            let homeTeamLogo = json["event_home_team_logo"] as? String ?? basketballPlaceholder
            let awayTeamLogo = json["event_away_team_logo"] as? String ?? basketballPlaceholder
            let finalResult = json["event_final_result"] as? String ?? "-"
            
            event = Event(eventName: eventName, eventDate: eventDate, eventTime: eventTime, homeTeam: homeTeam, awayTeam: awayTeam, homeTeamLogo: homeTeamLogo, awayTeamLogo: awayTeamLogo, finalResult: finalResult)
        case .cricket:
            let eventName = json["league_round"] as? String ?? "N/A"
            let eventDate = json["event_date_start"] as? String ?? "N/A"
            let eventTime = json["event_time"] as? String ?? "N/A"
            let homeTeam = json["event_home_team"] as? String ?? "N/A"
            let awayTeam = json["event_away_team"] as? String ?? "N/A"
            let homeTeamLogo = json["event_home_team_logo"] as? String ?? cricketPlaceholder
            let awayTeamLogo = json["event_away_team_logo"] as? String ?? cricketPlaceholder
            let homeFinalResult = json["event_home_final_result"] as? String ?? "/"
            let awayFinalResult = json["event_away_final_result"] as? String ?? "/"
            let dash = " - "
            let finalResult = homeFinalResult + dash + awayFinalResult
            
            event = Event(eventName: eventName, eventDate: eventDate, eventTime: eventTime, homeTeam: homeTeam, awayTeam: awayTeam, homeTeamLogo: homeTeamLogo, awayTeamLogo: awayTeamLogo, finalResult: finalResult)
        default: // tennis
            let eventName = json["league_round"] as? String ?? "N/A"
            let eventDate = json["event_date"] as? String ?? "N/A"
            let eventTime = json["event_time"] as? String ?? "N/A"
            let firstPlayer = json["event_first_player"] as? String ?? "N/A"
            let secondPlayer = json["event_second_player"] as? String ?? "N/A"
            let firstPlayerLogo = json["event_first_player_logo"] as? String ?? tennisPlaceholder
            let secondPlayerLogo = json["event_second_player_logo"] as? String ?? tennisPlaceholder
            let finalResult = json["event_final_result"] as? String ?? "-"
            
            event = Event(eventName: eventName, eventDate: eventDate, eventTime: eventTime, homeTeam: firstPlayer, awayTeam: secondPlayer, homeTeamLogo: firstPlayerLogo, awayTeamLogo: secondPlayerLogo, finalResult: finalResult)
        }
        
        return event
    }
}
