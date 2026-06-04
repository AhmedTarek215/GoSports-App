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
}
