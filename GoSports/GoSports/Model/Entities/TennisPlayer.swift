//
//  Player.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 02/06/2026.
//


import Foundation

struct TennisPlayerResponse : Decodable {
    let result : [TennisPlayer]?
}

struct TennisPlayer : Decodable{
    let player_key : String?
    let player_name : String?
    let player_logo : String?
}
