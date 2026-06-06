//
//  LeaguesViewController.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 01/06/2026.
//

import UIKit

protocol LeaguesViewProtocol: AnyObject {
    func navigateToLeagueDetailsViewController(sportType: SportType, selectedLeague: League)
    func displayLeagues()
    func stopAnimating()
    func startAnimating()
    func showEmptyState(_ isEmpty: Bool, message: String)
    func showNoInternetAlert()
}

class LeaguesViewController: UIViewController {
    
    // MARK: - Properties
    let indicator = UIActivityIndicatorView(style: .large)
    var presenter: LeaguesPresenter?
    
    // MARK: - IBOutlets
    @IBOutlet weak var leaguesSearchBar: UISearchBar!
    @IBOutlet weak var emptyLabel: UILabel!
    @IBOutlet weak var leaguesTableView: UITableView!
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        setupSearchBar()
    }
    
    // MARK: - Public Methods
    func configure(with presenter: LeaguesPresenter) {
        self.presenter = presenter
        presenter.setView(self)
        presenter.fetchLeagues()
    }
    
    // MARK: - Private Methods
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
        leaguesTableView.delegate = self
        leaguesTableView.dataSource = self
        
        // Register NIB
        let nib = UINib(nibName: "LeagueTableViewCell", bundle: nil)
        leaguesTableView.register(nib, forCellReuseIdentifier: "LeagueTableViewCell")
    }
    
    private func setupSearchBar() {
        leaguesSearchBar.placeholder = "Search for league"
        leaguesSearchBar.searchBarStyle = .minimal
        leaguesSearchBar.backgroundColor = .clear
        leaguesSearchBar.barTintColor = .clear
        leaguesSearchBar.delegate = self
        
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
    
    private func updateEmptyState() {
        let isEmpty = presenter?.isDataEmpty() ?? true
        let message = presenter?.emptyMessage() ?? "No leagues available"
        emptyLabel.text = message
        emptyLabel.isHidden = !isEmpty
    }
}

// MARK: - UITableViewDelegate & UITableViewDataSource
extension LeaguesViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfLeagues() ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeagueTableViewCell") as! LeagueTableViewCell
        
        if let league = presenter?.league(at: indexPath.row) {
            cell.configure(with: league)
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 88
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        presenter?.didSelectLeague(at: indexPath.row)
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

// MARK: - UISearchBarDelegate
extension LeaguesViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        presenter?.searchLeagues(searchText: searchText)
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = ""
        searchBar.resignFirstResponder()
        presenter?.cancelSearch()
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}

// MARK: - LeaguesViewProtocol
extension LeaguesViewController: LeaguesViewProtocol {
    
    func navigateToLeagueDetailsViewController(sportType: SportType, selectedLeague: League) {
        let presenter = LeagueDetailsPresenter(sportType: sportType, league: selectedLeague, networkService: NetworkService(), localService: LocalService())
        
        let storyboard = UIStoryboard(name: "LeagueDetailsScreen", bundle: nil)
        
        let leagueDetailsVC = storyboard.instantiateViewController(withIdentifier: "LeagueDetailsViewController") as! LeagueDetailsViewController
        
        leagueDetailsVC.configure(with: presenter)
        
        navigationController?.pushViewController(leagueDetailsVC, animated: true)
    }
    
    func displayLeagues() {
        leaguesTableView.reloadData()
        updateEmptyState()
    }
    
    func startAnimating() {
        indicator.center = view.center
        view.addSubview(indicator)
        indicator.startAnimating()
        view.isUserInteractionEnabled = false
    }
    
    func stopAnimating() {
        indicator.stopAnimating()
        indicator.removeFromSuperview()
        view.isUserInteractionEnabled = true
    }
    
    func showEmptyState(_ isEmpty: Bool, message: String) {
        emptyLabel.text = message
        emptyLabel.isHidden = !isEmpty
    }
    
    func showNoInternetAlert() {
        let alert = UIAlertController(title: "No Internet!",
                                      message: "Please check your internet connection",
                                      preferredStyle: .alert)
        
        let okBtn = UIAlertAction(title: "OK", style: .default)
        alert.addAction(okBtn)
        
        present(alert, animated: true)
    }
}
