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

protocol LeaguesViewProtocol: AnyObject {
    func navigateToLeagueDetailsViewController(sportType: SportType, selectedLeague: League)
    func displayLeagues(leagues: [League])
    func stopAnimating()
    func startAnimating()
    func displayFilteredLeagues(_ leagues: [League], isSearching: Bool)
    func showEmptyState(_ isEmpty: Bool, message: String)
    func showNoInternetAlert()
}

class LeaguesViewController: UIViewController {
    
    let indictor = UIActivityIndicatorView(style: .large)
    var presenter: LeaguesPresenter?
    var sportType: SportType = .football
    
    @IBOutlet weak var leaguesSearchBar: UISearchBar!
    @IBOutlet weak var emptyLabel: UILabel!
    @IBOutlet weak var leaguesTableView: UITableView!
    
    var leaguesToShow: [League] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        presenter  = LeaguesPresenter(view: self, networkService: NetworkService())
        setupUI()
        setupTableView()
        setupSearchBar()
        presenter?.fetchLeagues(sportType: sportType)
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        view.backgroundColor = .systemGray6
        title = "Leagues"
        
        // Remove back button text
        navigationItem.hidesBackButton = true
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
    
    //    private func loadDummyData() {
    //        leagues = [
    //            League(key: 1,name: "Premier League",logo: "Football"),
    //            League(key: 1,name: "La Liga",logo: "Football"),
    //            League(key: 1,name: "Serie A",logo: "Football"),
    //            League(key: 1,name: "Bundesliga",logo: "Football"),
    //            League(key: 1,name: "Ligue 1",logo: "Football"),
    //            League(key: 1,name: "NBA",logo: "Football"),
    //            League(key: 1,name: "NFL",logo: "Football"),
    //            League(key: 1,name: "MLB",logo: "Football"),
    //            League(key: 1,name: "NHL",logo: "Football"),
    //            League(key: 1,name: "UEFA Champions League",logo: "Football")
    //        ]
    //        leaguesTableView.reloadData()
    //    }
    
}



extension LeaguesViewController: UITableViewDelegate, UITableViewDataSource {
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        leaguesToShow.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeagueTableViewCell") as! LeagueTableViewCell
        
        let league = leaguesToShow[indexPath.row]
        
        cell.configure(with: league)
        
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        88 // 80 + 8 spacing
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        presenter?.didSelectLeague(at: indexPath.row)
    }
    
    
}


extension LeaguesViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        presenter?.searchLeagues(searchText: searchText)
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        // The View should tell the presenter that the Cancel Button is pressed and the Presenter should take the action what should happen
        searchBar.text = ""
        searchBar.resignFirstResponder()
        presenter?.cancelSearch()
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}



extension LeaguesViewController: LeaguesViewProtocol {
    
    
    
    func navigateToLeagueDetailsViewController(sportType: SportType, selectedLeague: League) {
        let storybaord = UIStoryboard(name: "LeagueDetailsScreen", bundle: nil)
        
        let leagueDetailsVC = storybaord.instantiateViewController(withIdentifier: "LeagueDetailsViewController")
        
        // make a sportType variable in the LeagueDetailsVC and assign it to the parameter sportType of this method
        // ex: leagueDetailsVC.sportType = sportType
        
        self.navigationController?.pushViewController(leagueDetailsVC, animated: true)
    }
    
    func displayLeagues(leagues: [League]) {
        self.leaguesToShow = leagues
        leaguesTableView.reloadData()
    }
    
    func startAnimating()
    {
        indictor.center = view .center
        self .view.addSubview(indictor)
        indictor.startAnimating()
    }
    func stopAnimating()
    {
        indictor.stopAnimating()
        indictor.removeFromSuperview()
    }
    
    func displayFilteredLeagues(_ leagues: [League], isSearching: Bool) {
        self.leaguesToShow = leagues
        leaguesTableView.reloadData()
    }
    
    func showEmptyState(_ isEmpty: Bool, message: String) {
        emptyLabel.text = message
        emptyLabel.isHidden = !isEmpty
    }
    
    func showNoInternetAlert() {
        let alert = UIAlertController(title: "No Internet !", message: "Please check your internet connection", preferredStyle: .alert)
        
        let okBtn = UIAlertAction(title: "OK", style: .default, handler: nil)
        
        alert.addAction(okBtn)
        
        self.present(alert, animated: true, completion: nil)
        
    }
}
