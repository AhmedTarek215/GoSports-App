//
//  FootballPlayer.swift
//  GoSports
//
//  Created by Ahmed Tarek on 06/06/2026.
//

import Foundation

struct FootballPlayersResponse: Decodable {
    var result: [PlayersAndCoaches]?
}
 
struct PlayersAndCoaches : Decodable{
    let players: [FootballPlayer]?
    let coaches: [Coach]?
}
 
struct FootballPlayer: Decodable {
    var player_name : String?
    var player_number : String?
    var player_type : String?
    var player_image : String?
}
 
struct Coach: Decodable {
    var coach_name : String?
}
