//
//  TeamDetailsPresenter.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 06/06/2026.
//
import Foundation

class TeamDetailsPresenter {
    
    private var team: Team
    private var league: League
    private var coach: Coach?
    private var players: [FootballPlayer] = []
    private weak var view: TeamDetailsViewProtocol?
    private var networkService: NetworkServiceProtocol
    
    init(team: Team, league: League, players: [FootballPlayer], view: TeamDetailsViewController? = nil, networkService: NetworkServiceProtocol) {
        self.team = team
        self.league = league
        self.view = view
        self.networkService = networkService
    }
    
    // MARK: - Public Methods
    
    func fetchPlayersAndCoach() {
        // team.team_key!
        networkService.fetchFootballPlayers(teamId: String(96)) { [weak self] response, error in
            
            guard let self = self else {return}
            
            DispatchQueue.main.async {
                
                if let error = error {
                    print("error fetching Players")
                    return
                }
                
                if let response = response {
                    self.players = response.result?[0].players ?? []
                    self.coach = response.result?[0].coaches?[0]
                    self.view?.reloadTableView()
                    self.view?.checkEmptyPlayers()
                } else {
                    print("No Players and coach available")
                    return
                }
                
            }
        }
    }
    
    func getTeam() -> Team {
        self.team
    }
    
    func getCoachName() -> String {
        self.coach?.coach_name ?? "No Coach"
    }
    
    func getLeagueName() -> String {
        self.league.leagueName ?? "No League"
    }
    
    func getPlayer(at index: Int) -> FootballPlayer {
        self.players[index]
    }
    
    func numberOfPlayers() -> Int {
        players.count
    }
}
