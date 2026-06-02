//
//  LeagueViewController.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 31/05/2026.
//

import UIKit

class LeaguesViewController: UIViewController {

    @IBOutlet weak var leagueSearchBar: UISearchBar!
    @IBOutlet weak var leaguesTableView: UITableView!
    
    private var leagues: [League] = []
    private var filteredLeagues: [League] = []
    private var isSearching = false
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.registerCell()
        self.configNavigationController()
        setupUI()
        setupTableView()
        setupSearchBar()
        loadDummyData()
    }
    
    func registerCell() {
        let nib = UINib(nibName: "LeagueTableViewCell", bundle: nil)
        leaguesTableView.register(nib, forCellReuseIdentifier: "LeagueTableViewCell")
    }
    
    func configNavigationController() {
        self.tabBarController?.navigationItem.title = "Leagues"
        self.tabBarController?.navigationItem.hidesBackButton = true
    }
    
    private func setupTableView() {
        
        leaguesTableView.backgroundColor = .clear
        leaguesTableView.separatorStyle = .none
        leaguesTableView.showsVerticalScrollIndicator = false
        leaguesTableView.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 8, right: 0)
    }
    
    private func setupSearchBar() {
        leagueSearchBar.delegate = self
        leagueSearchBar.placeholder = "Search leagues"
        leagueSearchBar.searchBarStyle = .minimal
        leagueSearchBar.backgroundColor = .clear
        leagueSearchBar.barTintColor = .clear
        
        // Add shadow to search bar container
        leagueSearchBar.layer.shadowColor = UIColor.black.cgColor
        leagueSearchBar.layer.shadowOffset = CGSize(width: 0, height: 2)
        leagueSearchBar.layer.shadowRadius = 4
        leagueSearchBar.layer.shadowOpacity = 0.1
        leagueSearchBar.layer.masksToBounds = false
        
        // Make search bar background white
        if let textField = leagueSearchBar.value(forKey: "searchField") as? UITextField {
            textField.backgroundColor = .white
            textField.layer.cornerRadius = 10
            textField.layer.masksToBounds = true
        }
    }

}


extension LeaguesViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        10
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeagueTableViewCell") as! LeagueTableViewCell
        
        cell.leagueName.text = "League \(indexPath.row)"
        
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        88 // 80 + 8 for spacing
    }
    
    
}
