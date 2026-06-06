//
//  Team.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 02/06/2026.
//


import Foundation

struct TeamResponse : Decodable {
    let result : [Team]?
}

struct Team : Decodable{
    let team_key : String?
    let team_name : String?
    let team_logo : String?
}
