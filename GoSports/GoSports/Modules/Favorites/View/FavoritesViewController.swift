//
//  FavoritesViewController.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 02/06/2026.
//

import UIKit

protocol FavoritesViewProtocol: AnyObject {
    
    func reloadLeaguesTableView()
    func showDeleteAlert(section: Int, row: Int)
    func showDeleteSuccessSnackbar(leagueName: String)
    func showDeleteErrorSnackbar(leagueName: String) 
    
}

class FavoritesViewController: UIViewController {

    @IBOutlet weak var emptyLabel: UILabel!
    @IBOutlet weak var leaguesTableView: UITableView!
    
    var presenter: FavoritesPresenter?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        // Attaching presenter with view
        presenter = FavoritesPresenter(localService: LocalService())
        presenter?.setView(view: self)
        // fetch leagues
//        presenter?.fetchLeaguesForEachSection()

    }
    
    override func viewDidAppear(_ animated: Bool) {
        presenter?.fetchLeaguesForEachSection()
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
    
}


extension FavoritesViewController: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        4
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return (presenter?.numberOfLeaguesInSection(section: section) == 0 ? 1 : presenter?.numberOfLeaguesInSection(section: section) ) ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        // fetch specific league with section and row
        let isEmpty: Bool = presenter?.isSectionEmpty(section: indexPath.section) ?? true
        if isEmpty {
            let cell = UITableViewCell()
            cell.textLabel?.text = "No favorites yet"
            cell.textLabel?.textAlignment = .center
            cell.textLabel?.textColor = .gray
            cell.selectionStyle = .none
            return cell
        }
        
        let league = presenter?.league(section: indexPath.section, row: indexPath.row)
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeagueTableViewCell") as! LeagueTableViewCell
        
        
        cell.configure(with: league!)
        
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        let sectionTitles = ["Football Leagues", "Tennis Leagues", "Basketball Leagues", "Cricket Leagues"]
        switch section {
        case 0: return sectionTitles[section]
        case 1: return sectionTitles[section]
        case 2: return sectionTitles[section]
        default: return sectionTitles[section]
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return (presenter?.isSectionEmpty(section: indexPath.section) ?? false) ? 60 : 88 // 80 + 8 spacing
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { (action, view, completion) in
            // Handle deletion
            self.presenter?.requestDeleteConfirmation(section: indexPath.section, row: indexPath.row)
            completion(true)
        }
        
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
    
    
}


extension FavoritesViewController: FavoritesViewProtocol {
    func reloadLeaguesTableView() {
        leaguesTableView.reloadData()
    }
    
    func showDeleteAlert(section: Int, row: Int) {
        
        let alert = UIAlertController(
            title: "Delete League",
            message: "Are you sure you want to delete this league ? This action cannot be undone.",
            preferredStyle: .alert
        )
        // Delete action (destructive style makes it red)
        let deleteAction = UIAlertAction(title: "Delete", style: .destructive) { [weak self] _ in
            self?.presenter?.deleteLeague(section: section, row: row)
        }
        
        // Cancel action
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        
        alert.addAction(deleteAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }
    
    func showDeleteSuccessSnackbar(leagueName: String) {
        showSnackbar(
            message: "✅ League deleted successfully",
            duration: .short
        )
    }
    
    func showDeleteErrorSnackbar(leagueName: String) {
        showSnackbar(
            message: "❌ Failed to delete League",
            duration: .short
        )
    }
    
    // MARK: - Private Methods
    
    private func showSnackbar(message: String,
                              actionTitle: String? = nil,
                              duration: SnackbarView.SnackbarDuration = .short,
                              action: (() -> Void)? = nil) {
        
        let snackbar = SnackbarView(
            message: message,
            actionTitle: actionTitle,
            duration: duration,
            actionHandler: action
        )
        
        // Optional: Add haptic feedback
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
    
}
