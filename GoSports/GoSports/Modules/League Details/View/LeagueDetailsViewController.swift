//
//  LeagueDetailsViewController.swift
//  GoSports
//
//  Created by Ahmed Tarek on 02/06/2026.
//

import UIKit
import Kingfisher

protocol LeagueDetailsViewProtocol: AnyObject {
    func startAnimating()
    func stopAnimating()
    func setFavoriteState(isFavorite: Bool)
    func showRemoveFavoriteAlert(onRemoveTapped: @escaping () -> Void)
    func showComingSoonAlert()
    func showNoInternetAlert()
    func reloadData()
    func navigateToTeamDetails(sportType: SportType?, team: Team?, league: League?)
}

class LeagueDetailsViewController: UIViewController {
    
    @IBOutlet weak var favoriteBtn: UIButton!
    @IBOutlet weak var leagueLabel: UILabel!
    @IBOutlet weak var leagueLogo: UIImageView!
    @IBOutlet weak var backGroundView: UIView!
    @IBOutlet weak var detailsCollectionView: UICollectionView!
    
    let indictor = UIActivityIndicatorView(style: .large)
    
    var presenter : LeagueDetailsPresenter?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        leagueLogo.layer.cornerRadius = 21
        leagueLogo.layer.masksToBounds = true
        
        presenter?.fetchEventsAndTeams()
        
        self.setTopViewDetails()
        
        self.presenter?.checkFavoriteState()
        
        self.setupCompositionalLayoutView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        title = ""
        
        navigationItem.hidesBackButton = true
    }
    
    func configure(with presenter: LeagueDetailsPresenter) {
        self.presenter = presenter
        presenter.view = self
    }
    
    @IBAction func favoriteBtnPressed(_ sender: Any) {
        print("I got pressed")
        presenter?.didTapFavorite()
    }
    
}


extension LeagueDetailsViewController : UICollectionViewDelegate, UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        3
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let count = presenter?.setNumberOfItemsInSection(section: section) ?? 0
        
        return count == 0 ? 1 : count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let actualCount = presenter?.setNumberOfItemsInSection(section: indexPath.section) ?? 0
        
        if actualCount == 0 {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "EmptyStateCell", for: indexPath) as! EmptyStateCell
            
            switch indexPath.section {
            case 0: cell.configureCell(title: "No upcoming events for this week")
            case 1: cell.configureCell(title: "No teams available")
            default: cell.configureCell(title: "No latest events for the last week")
            }
            
            return cell
        }
        
        switch indexPath.section {
        case 0:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UpcomingEventsCell", for: indexPath) as! UpcomingEventsCell
            cell.layer.cornerRadius = 12
            
            let event = presenter?.upcomingEvents?.events![indexPath.item]
            
            cell.configureCell(event: event!)
            
            return cell
        case 1:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TeamCell", for: indexPath) as! TeamCell
            cell.layer.cornerRadius = 12
            
            var teamName : String?
            var teamImg : String?
            
            if presenter?.sportType == .tennis {
                teamName = presenter?.tennisPlayers?[indexPath.item].player_name ?? "N/A"
                teamImg = presenter?.tennisPlayers?[indexPath.item].player_logo
                
                cell.configureCell(teamName: teamName, teamImg: teamImg, sportType: .tennis)
            } else {
                teamName = presenter?.teams?[indexPath.item].team_name ?? "N/A"
                teamImg = presenter?.teams?[indexPath.item].team_logo
                
                cell.configureCell(teamName: teamName, teamImg: teamImg, sportType: presenter?.sportType)
            }
            
            return cell
        default:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LatestEventsCell", for: indexPath) as! LatestEventsCell
            cell.layer.cornerRadius = 12
            
            let event = presenter?.latestEvents?.events![indexPath.item]
            
            cell.configureCell(event: event!)
            
            return cell
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        if kind == UICollectionView.elementKindSectionHeader {
            
            let header = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: "SectionHeaderView",
                for: indexPath
            ) as! SectionHeaderView
            
            let title = presenter?.setSectionHeaderTitle(section: indexPath.section)
            
            header.configureHeader(title: title!)
            
            return header
        }
        
        return UICollectionReusableView()
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let count = presenter?.setNumberOfItemsInSection(section: indexPath.section) else { return }
        
        if indexPath.section == 1 && count > 0{
            presenter?.didSelectItem(at: indexPath.item)
        }
        
    }
}


extension LeagueDetailsViewController {
    
    func setupCompositionalLayoutView() {
        detailsCollectionView.register(UINib(nibName: "UpcomingEventsCell", bundle: nil), forCellWithReuseIdentifier: "UpcomingEventsCell")
        
        detailsCollectionView.register(UINib(nibName: "TeamCell", bundle: nil), forCellWithReuseIdentifier: "TeamCell")
        
        detailsCollectionView.register(UINib(nibName: "LatestEventsCell", bundle: nil), forCellWithReuseIdentifier: "LatestEventsCell")
        
        detailsCollectionView.register(UINib(nibName: "EmptyStateCell", bundle: nil), forCellWithReuseIdentifier: "EmptyStateCell")
        
        detailsCollectionView.register(UINib(nibName: "SectionHeaderView", bundle: nil), forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "SectionHeaderView")
        
        let layout = UICollectionViewCompositionalLayout { index, environment in
            
            let actualCount = self.presenter?.setNumberOfItemsInSection(section: index) ?? 0
            if actualCount == 0 {
                return self.setupEmptyStateSection()
            }
            
            switch index {
            case 0:
                return self.setupUpcomingEventsSection()
            case 1:
                return self.setupTeamsSection()
            default:
                return self.setupLatestEventsSection()
            }
        }
        
        detailsCollectionView.setCollectionViewLayout(layout, animated: true)
    }
    
    
    func setupUpcomingEventsSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(widthDimension: .absolute(340), heightDimension: .absolute(185))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        group.contentInsets = NSDirectionalEdgeInsets(top: 4, leading: 0, bottom: 8, trailing: 12)
        
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .continuous
        section.contentInsets = NSDirectionalEdgeInsets(top: 4, leading: 16, bottom: 20, trailing: 0)
        
        let headerSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(46))
        
        let sectionHeader = NSCollectionLayoutBoundarySupplementaryItem(layoutSize: headerSize,
                                                                        elementKind: UICollectionView.elementKindSectionHeader,
                                                                        alignment: .top)
        
        section.boundarySupplementaryItems = [sectionHeader]
        
        return section
    }
    
    
    func setupTeamsSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.31), heightDimension: .absolute(110))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        group.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 14)
        
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .continuous
        section.contentInsets = NSDirectionalEdgeInsets(top: 4, leading: 16, bottom: 20, trailing: 0)
        
        let headerSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(34))
        
        let sectionHeader = NSCollectionLayoutBoundarySupplementaryItem(layoutSize: headerSize,
                                                                        elementKind: UICollectionView.elementKindSectionHeader,
                                                                        alignment: .top)
        
        section.boundarySupplementaryItems = [sectionHeader]
        
        
        return section
    }
    
    
    func setupLatestEventsSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(145))
        let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])
        group.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 8, bottom: 16, trailing: 8)
        
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .none
        section.contentInsets = NSDirectionalEdgeInsets(top: 16, leading: 16, bottom: 12, trailing: 16)
        
        let headerSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(34))
        
        let sectionHeader = NSCollectionLayoutBoundarySupplementaryItem(layoutSize: headerSize,
                                                                        elementKind: UICollectionView.elementKindSectionHeader,
                                                                        alignment: .top)
        
        section.boundarySupplementaryItems = [sectionHeader]
        
        
        return section
    }
    
    func setupEmptyStateSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(100))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 20, trailing: 16)
        
        let headerSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(46))
        let sectionHeader = NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: headerSize,
            elementKind: UICollectionView.elementKindSectionHeader,
            alignment: .top
        )
        
        section.boundarySupplementaryItems = [sectionHeader]
        
        return section
    }
}

extension LeagueDetailsViewController : LeagueDetailsViewProtocol {
    func startAnimating() {
        self.detailsCollectionView.isHidden = true
        
        self.view.addSubview(self.indictor)
        
        self.indictor.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            self.indictor.centerXAnchor.constraint(equalTo: self.view.centerXAnchor),
            self.indictor.centerYAnchor.constraint(equalTo: self.view.centerYAnchor)
        ])
        
        self.view.bringSubviewToFront(self.indictor)
        
        self.indictor.startAnimating()
    }
    
    func stopAnimating()
    {
        indictor.stopAnimating()
        indictor.removeFromSuperview()
        
        self.detailsCollectionView.isHidden = false
    }
    
    func setFavoriteState(isFavorite: Bool) {
        self.favoriteBtn.isSelected = isFavorite
    }
    
    func showRemoveFavoriteAlert(onRemoveTapped: @escaping () -> Void) {
        let alert = UIAlertController(title: "Remove Favorite", message: "Are you sure you want to remove this league from favorites ?", preferredStyle: .alert)
        
        let cancelBtn = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        
        let removeBtn = UIAlertAction(title: "Remove", style: .default) { _ in
            onRemoveTapped()
        }
        
        alert.addAction(cancelBtn)
        alert.addAction(removeBtn)
        
        self.present(alert, animated: true, completion: nil)
    }
    
    func showComingSoonAlert() {
        let alert = UIAlertController(title: "Coming soon", message: "This feature is not available for this sport at the right time", preferredStyle: .alert)
        
        let okBtn = UIAlertAction(title: "OK", style: .default, handler: nil)
        

        alert.addAction(okBtn)
        
        self.present(alert, animated: true, completion: nil)
    }
    
    func reloadData() {
        DispatchQueue.main.async {
            self.detailsCollectionView.reloadData()
        }
    }
    
    func showNoInternetAlert() {
        let alert = UIAlertController(title: "No Internet !", message: "Please check your internet connection", preferredStyle: .alert)
        
        let okBtn = UIAlertAction(title: "OK", style: .default, handler: nil)
        
        alert.addAction(okBtn)
        
        self.present(alert, animated: true, completion: nil)
        
    }
    
    func setTopViewDetails(){
        let url = URL(string: (presenter?.league?.leagueLogo)!)
        
        self.leagueLabel.text = presenter?.league?.leagueName
        
        self.leagueLogo.kf.setImage(with: url)
    }
    
    func navigateToTeamDetails(sportType: SportType?, team: Team?, league: League?) {
        let storybaord = UIStoryboard(name: "TeamDetailsView", bundle: nil)
        
        let teamDetailsVC = storybaord.instantiateViewController(withIdentifier: "TeamDetailsViewController") as! TeamDetailsViewController
        
        let presenter = TeamDetailsPresenter(team: team!, league: league!, view: teamDetailsVC, networkService: NetworkService())
        
        teamDetailsVC.configure(with: presenter)
        
        navigationController?.pushViewController(teamDetailsVC, animated: true)
    }
}
