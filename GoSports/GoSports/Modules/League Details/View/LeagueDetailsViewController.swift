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
}

class LeagueDetailsViewController: UIViewController {

    @IBOutlet weak var leagueLabel: UILabel!
    @IBOutlet weak var leagueLogo: UIImageView!
    @IBOutlet weak var backGroundView: UIView!
    @IBOutlet weak var detailsCollectionView: UICollectionView!
    
    let indictor = UIActivityIndicatorView(style: .large)
    
    var presenter : LeagueDetailsPresenter?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        
        self.setTopViewDetails()
        
        self.setupCompositionalLayoutView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        //title = ""
    
        navigationItem.hidesBackButton = true
    }

    func configure(with presenter: LeagueDetailsPresenter) {
        self.presenter = presenter
        presenter.view = self
    }
    
    @IBAction func favoriteBtnPressed(_ sender: Any) {
        print("Favorite Pressed")
    }
    
}


extension LeagueDetailsViewController : UICollectionViewDelegate, UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        3
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        presenter?.setNumberOfItemsInSection(section: section) ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        var cell : UICollectionViewCell!
        
        switch indexPath.section {
        case 0:
            cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UpcomingEventsCell", for: indexPath) as? UpcomingEventsCell
            cell.layer.cornerRadius = 12
        case 1:
            cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TeamCell", for: indexPath) as? TeamCell
        default:
            cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LatestEventsCell", for: indexPath) as? LatestEventsCell
            cell.layer.cornerRadius = 12
        }
    
        return cell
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
        
        if indexPath.section == 1 { // team section
            let storybaord = UIStoryboard(name: "TeamDetailsView", bundle: nil)
            
            let teamDetailsVC = storybaord.instantiateViewController(withIdentifier: "TeamDetailsViewController")
            
            navigationController?.pushViewController(teamDetailsVC, animated: true)
        }
        
    }
}


extension LeagueDetailsViewController {
    
    func setupCompositionalLayoutView() {
        detailsCollectionView.register(UINib(nibName: "UpcomingEventsCell", bundle: nil), forCellWithReuseIdentifier: "UpcomingEventsCell")
        
        detailsCollectionView.register(UINib(nibName: "TeamCell", bundle: nil), forCellWithReuseIdentifier: "TeamCell")
        
        detailsCollectionView.register(UINib(nibName: "LatestEventsCell", bundle: nil), forCellWithReuseIdentifier: "LatestEventsCell")
        
        detailsCollectionView.register(UINib(nibName: "SectionHeaderView", bundle: nil), forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "SectionHeaderView")
        
        let layout = UICollectionViewCompositionalLayout { index, environment in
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
        
        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.23), heightDimension: .absolute(110))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        group.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 18)
        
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
        
        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(135))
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
}

extension LeagueDetailsViewController : LeagueDetailsViewProtocol {
    func startAnimating()
    {
        indictor.center = view .center
        self .view.addSubview(indictor)
        
        self.detailsCollectionView.isHidden = true
        
        indictor.startAnimating()
    }
    
    func stopAnimating()
    {
        indictor.stopAnimating()
        indictor.removeFromSuperview()
        
        self.detailsCollectionView.isHidden = false
    }
    
    func setTopViewDetails(){
        let url = URL(string: (presenter?.league?.leagueLogo)!)
        
        self.leagueLabel.text = presenter?.league?.leagueName
        
        self.leagueLogo.kf.setImage(with: url)
    }
}
