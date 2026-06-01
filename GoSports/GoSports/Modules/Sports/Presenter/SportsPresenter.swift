//
//  SportsPresenter.swift
//  GoSports
//
//  Created by Ahmed Tarek on 31/05/2026.
//

import Foundation

class SportsPresenter {
    weak var view: SportsViewProtocol!
    //array of leagues
    
    init(_ view: SportsViewProtocol) {
        self.view = view
    }
    
    func didSelectSport(atIndex: Int) {
        // Will check reachability and if there is no internet the view will show an alert
        // if the there is internet based on the index using a switch case will fetch the desired sport leagues
        // and store them in an array to send it to the view through naviagteToLeaguesViewController()
    }
    
    func chechReachability() {
        
    }
}
