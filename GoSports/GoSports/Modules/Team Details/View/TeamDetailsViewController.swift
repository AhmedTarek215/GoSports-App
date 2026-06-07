//
//  TeamDetailsViewController.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 03/06/2026.
//

import UIKit

protocol TeamDetailsViewProtocol: AnyObject {
    func reloadTableView()
    func checkEmptyPlayers()
}

class TeamDetailsViewController: UIViewController {
    
    @IBOutlet weak var noPlayersLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    var presenter: TeamDetailsPresenter?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // fetch players and coach
        presenter?.fetchPlayersAndCoach()
        
        // get leage name from previous screen
        // set title to team name : title = team?.name ?? "Team Details"
        // handle empty players array
        /**
         if players.isEmpty {
             noPlayersLabel.text = "No Players Available"
         } else {
             noPlayersLabel.isHidden = true
         }
         */
        
        setupUI()
        setupTableView()
        
        
    }
    
    func configure(with presenter: TeamDetailsPresenter) {
        self.presenter = presenter
    }
    
    private func setupUI() {
        view.backgroundColor = .systemGray6
        navigationItem.hidesBackButton = true
    }
    
    private func setupTableView() {
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 8, right: 0)
        
        // Register the NIB
        let teamHeaderNib = UINib(nibName: "TeamHeaderCell", bundle: nil)
        tableView.register(teamHeaderNib, forCellReuseIdentifier: "TeamHeaderCell")
        
        let playerRowNib = UINib(nibName: "PlayerRowCell", bundle: nil)
        tableView.register(playerRowNib, forCellReuseIdentifier: "PlayerRowCell")
    }
    
}


extension TeamDetailsViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: "TeamHeaderCell") as! TeamHeaderCell
            let team: Team = (presenter?.getTeam())!
            let coachName: String = presenter?.getCoachName() ?? "No Coach"
            let leagueName: String = presenter?.getLeagueName() ?? "No League"
            cell.configure(with: team, coachName: coachName, leagueName: leagueName)
            
            return cell
        default:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PlayerRowCell") as! PlayerRowCell
            
            let player = presenter?.getPlayer(at: indexPath.row) ?? FootballPlayer()
            
            cell.configure(with: player)
            
            return cell
        }
        
        
    }
    
    
    func numberOfSections(in tableView: UITableView) -> Int {
        2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            1
        default:
            presenter?.numberOfPlayers() ?? 0
        }
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section {
        case 0:
            ""
        default:
            "Squad"
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        section == 0 ? 0 : 56
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        indexPath.section == 0 ? 308 : 96
    }
    
}

extension TeamDetailsViewController: TeamDetailsViewProtocol {
    func checkEmptyPlayers() {
        let numberOfPlayers = presenter?.numberOfPlayers() ?? 0
        if numberOfPlayers == 0 {
            noPlayersLabel.isHidden = false
        } else {
            noPlayersLabel.isHidden = true
        }
    }
    
    func reloadTableView() {
        tableView.reloadData()
    }
    
}
