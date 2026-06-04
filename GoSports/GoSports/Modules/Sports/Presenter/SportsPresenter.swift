//
//  SportsPresenter.swift
//  GoSports
//
//  Created by Ahmed Tarek on 31/05/2026.
//

import Foundation
import Reachability

class SportsPresenter {
    weak var view: SportsViewProtocol!
    let networkService : NetworkServiceProtocol!
    
    init(view : SportsViewProtocol, networkService : NetworkServiceProtocol) {
        self.view = view
        
        self.networkService = networkService
    }
    
    func didSelectSport(atIndex index: Int) {
        if isConnectedToInternet() {
            let sportType = self.determineSportType(index: index)
            
            view.navigateToLeaguesViewController(sportType: sportType)
        } else {
            view.showNoInternetAlert()
        }
    }
    
    func isConnectedToInternet() -> Bool {
        do {
            let reachability = try Reachability()

            return reachability.connection != .unavailable
        } catch {
            return false
        }
    }
    
    func determineSportType(index: Int) -> SportType {
        var sportType : SportType!
        
        switch index {
        case 0:
            sportType = .football
        case 1:
            sportType = .basketball
        case 2:
            sportType = .tennis
        default:
            sportType = .cricket
        }
        
        return sportType
    }
    
    func fetchLeagues(sportType: SportType) {
        networkService.fetchLeagues(sportType: sportType) { response, error in
            if let error = error {
                print("Error fetching leagues: \(error.localizedDescription)")
                return
            }
            
            if let leagues = response {
                
                    for league in leagues {
                        // here you are gonna have an object of league and parse on by one and append it to an array
                        // then after the loop finishes you're gonna assign this array to the leagues array of the league response
                        //then you are gonna send it to your view to show it on the table and stop the network indicator
                        // note: you are gonna find 2 methods for the network indicator in the design patterns demos
                    }
                
                
                }
        }
    }
   
}
