//
//  League.swift
//  GoSports
//
//  Created by Ahmed Tarek on 31/05/2026.
//

import Foundation

let placeholderImage = "https://plus.unsplash.com/premium_photo-1712275287670-b05075484b94?q=80&w=941&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"

struct LeagueResponse {
    let leagues : [League]
}

struct League {
    let leagueId: Int?
    let leagueName: String?
    let leagueLogo: String?
    
    static func parseJson(sportType : SportType, json : [String:Any]) -> League {
        let league : League!
        
        switch sportType {
        case .football:
            let leagueId = json["league_key"] as? Int ?? 0
            let leagueName = json["league_name"] as? String ?? "No Name"
            let leagueLogo = json["league_logo"] as? String ?? placeholderImage
            
            league = League(leagueId: leagueId, leagueName: leagueName, leagueLogo: leagueLogo)
        case .basketball:
            let leagueId = json["league_key"] as? Int ?? 0
            let leagueName = json["league_name"] as? String ?? "No Name"
            let leagueLogo = placeholderImage
            
            league = League(leagueId: leagueId, leagueName: leagueName, leagueLogo: leagueLogo)
        case .cricket:
            let leagueId = json["league_key"] as? Int ?? 0
            let leagueName = json["league_name"] as? String ?? "No Name"
            let leagueLogo = placeholderImage
            
            league = League(leagueId: leagueId, leagueName: leagueName, leagueLogo: leagueLogo)
        default:
            let leagueId = json["league_key"] as? Int ?? 0
            let leagueName = json["league_name"] as? String ?? "No Name"
            let leagueLogo = placeholderImage
            
            league = League(leagueId: leagueId, leagueName: leagueName, leagueLogo: leagueLogo)
        }
        
        return league
    }
}
