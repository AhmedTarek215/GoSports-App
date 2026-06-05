//
//  LeagueDetailsPresenter.swift
//  GoSports
//
//  Created by Ahmed Tarek on 05/06/2026.
//

import Foundation
import Reachability


class LeagueDetailsPresenter {
    weak var view: LeagueDetailsViewProtocol!
    let networkService : NetworkServiceProtocol!
    
    init(view: LeagueDetailsViewProtocol!, networkService: NetworkServiceProtocol!) {
        self.view = view
        self.networkService = networkService
    }
    
}
