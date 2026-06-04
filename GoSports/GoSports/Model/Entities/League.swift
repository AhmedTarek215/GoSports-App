//
//  League.swift
//  GoSports
//
//  Created by Ahmed Tarek on 31/05/2026.
//

import Foundation

struct LeagueResponse {
    let leagues : [League]
}

struct League {
    let leagueId: Int?
    let leagueName: String?
    let leagueLogo: String?
}
