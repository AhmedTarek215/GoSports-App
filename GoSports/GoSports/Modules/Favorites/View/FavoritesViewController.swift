//
//  FavoritesViewController.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 02/06/2026.
//

import UIKit

class FavoritesViewController: UIViewController {

    @IBOutlet weak var emptyLabel: UILabel!
    @IBOutlet weak var leaguesTableView: UITableView!
    
    private var footballLeagues: [League] = []
    private var basketballLeagues: [League] = []
    private var cricketLeagues: [League] = []
    private var tennisLeagues: [League] = []
    
    let sectionTitles = ["Football Leagues", "Tennis Leagues", "Basketball Leagues", "Cricket Leagues"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        //loadDummyData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.tabBarController?.navigationItem.title = "Favorites"
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        view.backgroundColor = .systemGray6
    
    }
    
    private func setupTableView() {
        leaguesTableView.backgroundColor = .clear
        leaguesTableView.separatorStyle = .none
        leaguesTableView.showsVerticalScrollIndicator = false
        leaguesTableView.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 8, right: 0)
        
        // Register NIB
        let nib = UINib(nibName: "LeagueTableViewCell", bundle: nil)
        leaguesTableView.register(nib, forCellReuseIdentifier: "LeagueTableViewCell")
        
    }
    
//    private func loadDummyData() {
//        footballLeagues = [
//            League(key: 1,name: "NBA",logo: "Football"),
//            League(key: 1,name: "NFL",logo: "Football"),
//            League(key: 1,name: "MLB",logo: "Football"),
//            League(key: 1,name: "NHL",logo: "Football"),
//            League(key: 1,name: "UEFA Champions League",logo: "Football")
//        ]
//        tennisLeagues = [
//            League(key: 1,name: "Premier League",logo: "Football"),
//            League(key: 1,name: "La Liga",logo: "Football"),
//            League(key: 1,name: "Serie A",logo: "Football"),
//            League(key: 1,name: "Bundesliga",logo: "Football"),
//            League(key: 1,name: "Ligue 1",logo: "Football"),
//        ]
//        basketballLeagues = []
//        cricketLeagues = []
//        leaguesTableView.reloadData()
//    }
    
    func leaguesForSection(_ section: Int) -> [League] {
            switch section {
            case 0: return footballLeagues
            case 1: return tennisLeagues
            case 2: return basketballLeagues
            case 3: return cricketLeagues
            default: return []
            }
        }
    
}


extension FavoritesViewController: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        4
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let leagues = leaguesForSection(section)
        return leagues.count == 0 ? 1 : leagues.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let leagues = leaguesForSection(indexPath.section)
        
        if leagues.isEmpty {
            let cell = UITableViewCell()
            cell.textLabel?.text = "No favorites yet"
            cell.textLabel?.textAlignment = .center
            cell.textLabel?.textColor = .gray
            cell.selectionStyle = .none
            return cell
        }
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeagueTableViewCell") as! LeagueTableViewCell
        
        let league = leagues[indexPath.row]
        
        //cell.configure(with: league)
        
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        sectionTitles[section]
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let leagues = leaguesForSection(indexPath.section)
        
        return leagues.isEmpty ? 60 : 88 // 80 + 8 spacing
    }
    
    
}
