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
   
}
