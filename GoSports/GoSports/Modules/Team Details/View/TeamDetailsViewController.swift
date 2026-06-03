//
//  TeamDetailsViewController.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 03/06/2026.
//

import UIKit

class TeamDetailsViewController: UIViewController {
    
    var team: Team?
    private var players: [Player] = []
    
    @IBOutlet weak var noPlayersLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        loadData()
        setupUI()
        setupTableView()
        
        if players.isEmpty {
            noPlayersLabel.text = "No Players Available"
        } else {
            noPlayersLabel.isHidden = true
        }
    }
    
    private func setupUI() {
        view.backgroundColor = .systemGray6
        title = team?.name ?? "Team Details"
        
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
    
    private func loadData() {
        // Sample team data
        team = Team(
            id: 1,
            name: "Manchester City",
            logo: "sportscourt.fill",
            coach: "Pep Guardiola",
            league: "PREMIER LEAGUE",
            country: "ENGLAND"
        )
        
        // Sample players data
        players = [
            Player(id: "1", name: "Marcus Bettinelli", number: "13", position: "Goalkeepers", imageUrl: nil),
            Player(id: "2", name: "Gianluigi Donnarumma", number: "25", position: "Goalkeepers", imageUrl: nil),
            Player(id: "3", name: "James Trafford", number: "1", position: "Goalkeepers", imageUrl: nil),
            Player(id: "4", name: "Kyle Walker", number: "2", position: "Defenders", imageUrl: nil),
            Player(id: "5", name: "John Stones", number: "5", position: "Defenders", imageUrl: nil),
            Player(id: "6", name: "Ruben Dias", number: "3", position: "Defenders", imageUrl: nil),
            Player(id: "7", name: "Kevin De Bruyne", number: "17", position: "Midfielders", imageUrl: nil),
            Player(id: "8", name: "Ilkay Gundogan", number: "8", position: "Midfielders", imageUrl: nil),
            Player(id: "9", name: "Bernardo Silva", number: "20", position: "Midfielders", imageUrl: nil),
            Player(id: "10", name: "Erling Haaland", number: "9", position: "Forwards", imageUrl: nil),
            Player(id: "11", name: "Jack Grealish", number: "10", position: "Forwards", imageUrl: nil),
            Player(id: "12", name: "Phil Foden", number: "47", position: "Forwards", imageUrl: nil)
        ]
        
        tableView.reloadData()
    }
    
}


extension TeamDetailsViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: "TeamHeaderCell") as! TeamHeaderCell
            
            cell.configure(with: team ?? Team(id: 12345, name: "No Name", logo: "sportscourt.fill", coach: "No Coach", league: "No League", country: "No Country"))
            
            return cell
        default:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PlayerRowCell") as! PlayerRowCell
            
            let player = players[indexPath.row]
            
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
            players.count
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
