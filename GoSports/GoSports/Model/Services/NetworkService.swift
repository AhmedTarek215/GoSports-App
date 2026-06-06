//
//  NetworkService.swift
//  GoSports
//
//  Created by Ahmed Tarek on 31/05/2026.
//

import Foundation
import Alamofire

protocol NetworkServiceProtocol {
    func fetchLeagues(sportType: SportType, completion: @escaping ([[String: Any]]?, Error?) -> Void)
    func fetchUpcomingEvents(sportType: SportType, leagueId: String, completion: @escaping ([[String: Any]]?, Error?) -> Void)
    func fetchLatestEvents(sportType: SportType, leagueId: String, completion: @escaping ([[String: Any]]?, Error?) -> Void)
    func fetchTeams(sportType: SportType, leagueId: String, completion: @escaping (TeamResponse?, Error?) -> Void)
    func fetchTennisPlayers(leagueId: String, completion: @escaping (TennisPlayerResponse?, Error?) -> Void)
    func fetchFootballPlayers(teamId: String, leagueId: String, completion: @escaping (FootballPlayersResponse?, Error?) -> Void)
}

class NetworkService : NetworkServiceProtocol {
    
    
    func fetchLeagues(sportType: SportType, completion: @escaping ([[String: Any]]?, Error?) -> Void) {
        let urlString = "https://apiv2.allsportsapi.com/\(sportType.rawValue)/"
        
        let parameters: [String: String] = [
            "met": "Leagues",
            "APIkey": "35e025e2df21ae6b5752c684a8d91662734303bb3781322ee0d1b78ff420c22d"
        ]
        
        AF.request(urlString, method: .get, parameters: parameters).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let jsonDictionary = value as? [String: Any],
                   let leaguesArray = jsonDictionary["result"] as? [[String: Any]] {
                    
                    completion(leaguesArray, nil)
                } else {
                    let parsingError = NSError(
                        domain: "NetworkManager",
                        code: -1,
                        userInfo: [NSLocalizedDescriptionKey: "Failed to parse the 'result' key from response."]
                    )
                    completion(nil, parsingError)
                }
                
            case .failure(let error):
                completion(nil, error)
            }
        }
    }
    
    
    func fetchUpcomingEvents(sportType: SportType, leagueId: String, completion: @escaping ([[String: Any]]?, Error?) -> Void) {
        let urlString = "https://apiv2.allsportsapi.com/\(sportType.rawValue)/"
        
        let calendar = Calendar.current
        let today = Date()
        
        guard let fromDate = calendar.date(byAdding: .day, value: 1, to: today),
              let toDate = calendar.date(byAdding: .day, value: 7, to: today) else {
            let dateError = NSError(domain: "NetworkManager", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to calculate date ranges"])
            completion(nil, dateError)
            return
        }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let fromDateString = formatter.string(from: fromDate)
        let toDateString = formatter.string(from: toDate)
        
        let parameters: [String: String] = [
            "met": "Fixtures",
            "APIkey": "35e025e2df21ae6b5752c684a8d91662734303bb3781322ee0d1b78ff420c22d",
            "from": fromDateString,
            "to": toDateString,
            "leagueId": leagueId
        ]
        
        AF.request(urlString, method: .get, parameters: parameters).responseJSON { response in
            switch response.result {
            case .success(let value):
                
                guard let jsonDictionary = value as? [String: Any] else {
                    let parsingError = NSError(domain: "NetworkManager", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid JSON response format."])
                    completion(nil, parsingError)
                    return
                }
                
                if let eventsArray = jsonDictionary["result"] as? [[String: Any]] {
                    completion(eventsArray, nil)
                } else {
                    completion([], nil)
                }
                
            case .failure(let error):
                completion(nil, error)
            }
        }
    }
    
    
    func fetchLatestEvents(sportType: SportType, leagueId: String, completion: @escaping ([[String: Any]]?, Error?) -> Void) {
        let urlString = "https://apiv2.allsportsapi.com/\(sportType.rawValue)/"
        
        let calendar = Calendar.current
        let today = Date()
        
        guard let fromDate = calendar.date(byAdding: .day, value: -7, to: today),
              let toDate = calendar.date(byAdding: .day, value: -1, to: today) else {
            let dateError = NSError(domain: "NetworkManager", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to calculate date ranges"])
            completion(nil, dateError)
            return
        }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let fromDateString = formatter.string(from: fromDate)
        let toDateString = formatter.string(from: toDate)
        
        let parameters: [String: String] = [
            "met": "Fixtures",
            "APIkey": "35e025e2df21ae6b5752c684a8d91662734303bb3781322ee0d1b78ff420c22d",
            "from": fromDateString,
            "to": toDateString,
            "leagueId": leagueId
        ]
        
        AF.request(urlString, method: .get, parameters: parameters).responseJSON { response in
            switch response.result {
            case .success(let value):
                
                guard let jsonDictionary = value as? [String: Any] else {
                    let parsingError = NSError(domain: "NetworkManager", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid JSON response format."])
                    completion(nil, parsingError)
                    return
                }
                
                if let eventsArray = jsonDictionary["result"] as? [[String: Any]] {
                    completion(eventsArray, nil)
                } else {
                    completion([], nil)
                }
                
            case .failure(let error):
                completion(nil, error)
            }
        }
    }
    
    func fetchTeams(sportType: SportType, leagueId: String, completion: @escaping (TeamResponse?, Error?) -> Void) {
        let urlString = "https://apiv2.allsportsapi.com/\(sportType.rawValue)/"
        
        let parameters: [String: String] = [
            "met": "Teams",
            "leagueId": leagueId,
            "APIkey": "35e025e2df21ae6b5752c684a8d91662734303bb3781322ee0d1b78ff420c22d"
        ]
        
        AF.request(urlString, method: .get, parameters: parameters)
            .responseDecodable(of: TeamResponse.self) { response in
                
                switch response.result {
                case .success(let teamResponse):
                    
                    completion(teamResponse, nil)
                    
                case .failure(let error):

                    completion(nil, error)
                }
            }
    }
    
    func fetchTennisPlayers(leagueId: String, completion: @escaping (TennisPlayerResponse?, Error?) -> Void) {
        let urlString = "https://apiv2.allsportsapi.com/tennis/"
    
        let parameters: [String: String] = [
            "met": "Players",
            "leagueId": leagueId,
            "APIkey": "35e025e2df21ae6b5752c684a8d91662734303bb3781322ee0d1b78ff420c22d"
        ]
        
        AF.request(urlString, method: .get, parameters: parameters)
            .responseDecodable(of: TennisPlayerResponse.self) { response in
                
                switch response.result {
                case .success(let playersResponse):
                    
                    completion(playersResponse, nil)
                    
                case .failure(let error):

                    completion(nil, error)
                }
            }
    }
    
    func fetchFootballPlayers(teamId: String, leagueId: String, completion: @escaping (FootballPlayersResponse?, Error?) -> Void) {
        let urlString = "https://apiv2.allsportsapi.com/football/"
    
        let parameters: [String: String] = [
            "met": "Teams",
            "teamId": teamId,
            "leagueId": leagueId,
            "APIkey": "35e025e2df21ae6b5752c684a8d91662734303bb3781322ee0d1b78ff420c22d"
        ]
        
        AF.request(urlString, method: .get, parameters: parameters)
            .responseDecodable(of: FootballPlayersResponse.self) { response in
                
                switch response.result {
                case .success(let playersResponse):
                    
                    completion(playersResponse, nil)
                    
                case .failure(let error):

                    completion(nil, error)
                }
            }
    }
}
