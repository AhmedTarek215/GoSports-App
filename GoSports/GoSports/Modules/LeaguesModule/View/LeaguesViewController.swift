//
//  LeaguesViewController.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 01/06/2026.
//


//
//  LeagueViewController.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 31/05/2026.
//

import UIKit

class LeaguesViewController: UIViewController {
    
    @IBOutlet weak var leaguesSearchBar: UISearchBar!
    @IBOutlet weak var emptyLabel: UILabel!
    @IBOutlet weak var leaguesTableView: UITableView!
    
    private var leagues: [League] = []
    private var filteredLeagues: [League] = []
    private var isSearching = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        setupSearchBar()
        loadDummyData()
        updateEmptyState()
    }
    
    private func updateEmptyState() {
        if isSearching {
            if filteredLeagues.isEmpty {
                emptyLabel.text = "No matching leagues found"
                emptyLabel.isHidden = false
                leaguesTableView.isHidden = true
            } else {
                emptyLabel.isHidden = true
                leaguesTableView.isHidden = false
            }
            
        } else {
            if leagues.isEmpty {
                emptyLabel.text = "No leagues available"
                emptyLabel.isHidden = false
                leaguesTableView.isHidden = true
            } else {
                emptyLabel.isHidden = true
                leaguesTableView.isHidden = false
            }
        }
        leaguesTableView.reloadData()
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        view.backgroundColor = .systemGray6
        title = "Leagues"
        
        // Remove back button text
        navigationItem.hidesBackButton = true
//        let closeButton = UIBarButtonItem(image: UIImage(systemName: "chevron.backward"),
//                                          style: .plain,
//                                          target: self,
//                                          action: #selector(closeTapped))
//        navigationItem.leftBarButtonItem = closeButton
    }
//    @objc func closeTapped() {
//        navigationController?.popViewController(animated: true)
//    }
    
    private func setupTableView() {
        leaguesTableView.backgroundColor = .clear
        leaguesTableView.separatorStyle = .none
        leaguesTableView.showsVerticalScrollIndicator = false
        leaguesTableView.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 8, right: 0)
        
        // Register NIB
        let nib = UINib(nibName: "LeagueTableViewCell", bundle: nil)
        leaguesTableView.register(nib, forCellReuseIdentifier: "LeagueTableViewCell")
        
    }
    
    private func setupSearchBar() {
        leaguesSearchBar.placeholder = "Search for league"
        leaguesSearchBar.searchBarStyle = .minimal
        leaguesSearchBar.backgroundColor = .clear
        leaguesSearchBar.barTintColor = .clear
        
        // Add shadow to search bar container
        leaguesSearchBar.layer.shadowColor = UIColor.black.cgColor
        leaguesSearchBar.layer.shadowOffset = CGSize(width: 0, height: 2)
        leaguesSearchBar.layer.shadowRadius = 4
        leaguesSearchBar.layer.shadowOpacity = 0.1
        leaguesSearchBar.layer.masksToBounds = false
        
        // Make search bar background white
        if let textField = leaguesSearchBar.value(forKey: "searchField") as? UITextField {
            textField.backgroundColor = .white
            textField.layer.cornerRadius = 10
            textField.layer.masksToBounds = true
        }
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


extension LeaguesViewController: UITableViewDelegate, UITableViewDataSource {
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        isSearching ? filteredLeagues.count : leagues.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeagueTableViewCell") as! LeagueTableViewCell
        
        let league = isSearching ? filteredLeagues[indexPath.row] : leagues[indexPath.row]
        
        cell.configure(with: league)
        
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        88 // 80 + 8 spacing
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storybaord = UIStoryboard(name: "LeagueDetailsScreen", bundle: nil)
        
        let leagueDetailsVC = storybaord.instantiateViewController(withIdentifier: "LeagueDetailsViewController")
        
        self.navigationController?.pushViewController(leagueDetailsVC, animated: true)
    }
    
    
}


extension LeaguesViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
            isSearching = false
            filteredLeagues.removeAll()
        } else {
            isSearching = true
            filteredLeagues = leagues.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
        updateEmptyState()
//        leaguesTableView.reloadData()
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = ""
        isSearching = false
        filteredLeagues.removeAll()
        searchBar.resignFirstResponder()
        leaguesTableView.reloadData()
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}
