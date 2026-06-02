//
//  FavoritesViewController.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 02/06/2026.
//

import UIKit

class FavoritesViewController: UIViewController {

    @IBOutlet weak var leaguesTableView: UITableView!
    private var leagues: [League] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        loadDummyData()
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
    
    private func loadDummyData() {
        leagues = [
            League(key: 1,name: "Premier League",logo: "Football"),
            League(key: 1,name: "La Liga",logo: "Football"),
            League(key: 1,name: "Serie A",logo: "Football"),
            League(key: 1,name: "Bundesliga",logo: "Football"),
            League(key: 1,name: "Ligue 1",logo: "Football"),
            League(key: 1,name: "NBA",logo: "Football"),
            League(key: 1,name: "NFL",logo: "Football"),
            League(key: 1,name: "MLB",logo: "Football"),
            League(key: 1,name: "NHL",logo: "Football"),
            League(key: 1,name: "UEFA Champions League",logo: "Football")
        ]
        leaguesTableView.reloadData()
    }
    
    
    
}


extension FavoritesViewController: UITableViewDelegate, UITableViewDataSource {
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        leagues.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeagueTableViewCell") as! LeagueTableViewCell
        
        let league = leagues[indexPath.row]
        
        cell.configure(with: league)
        
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        88 // 80 + 8 spacing
    }
    
    
}
