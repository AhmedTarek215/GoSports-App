//
//  TeamDetailsPresenter.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 06/06/2026.
//

class TeamDetailsPresenter {
    
    private var team: Team
    private var league: League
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
    
    func fetchPlayers() {
        let temp = 3
        let teamId: String = String(team.team_key ?? temp)
        let leagueId: String = league.leagueId ?? "3"
        networkService.fetchFootballPlayers(teamId: teamId, leagueId: leagueId ) { [weak self] response, error in
        }
    }
}
