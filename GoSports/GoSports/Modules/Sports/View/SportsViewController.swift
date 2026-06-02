//
//  SportsViewController.swift
//  GoSports
//
//  Created by Ahmed Tarek on 31/05/2026.
//

import UIKit

protocol SportsViewProtocol : AnyObject {
    func navigateToLeaguesViewController() // Will take an array of leagues and pass it to the leagues view controller
    func showNoInternetAlert()
}

class SportsViewController: UICollectionViewController {

    let reuseIdentifier = "SportCell"
    var presenter : SportsPresenter?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        presenter = SportsPresenter(self)
        
        self.configNavigationController()
        self.registerCell()
    }
    
    func registerCell() {
        let nib = UINib(nibName: "SportsViewCell", bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: reuseIdentifier)
    }
    
    func configNavigationController() {
        self.tabBarController?.navigationItem.title = "Sports"
        self.tabBarController?.navigationItem.hidesBackButton = true
    }

    // MARK: UICollectionViewDataSource

    override func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }


    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 4
    }

    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: reuseIdentifier, for: indexPath) as! SportsViewCell
    
        cell.contentView.layer.cornerRadius = 12.0
        cell.contentView.layer.masksToBounds = true
    
        switch indexPath.item {
        case 0:
            cell.configureCell(image: "Football", sportName: "Football")
        case 1:
            cell.configureCell(image: "Basketball", sportName: "Basketball")
        case 2:
            cell.configureCell(image: "Tennis", sportName: "Tennis")
        default:
            cell.configureCell(image: "Cricket", sportName: "Cricket")
        }
        
        return cell
    }

    override func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        // Will send the index of the selected item to the presenter
        navigateToLeaguesViewController()
    }
}


extension SportsViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing = 16.0
        let totalSpacing = spacing * 3
        
        let width = ((collectionView.frame.width) - totalSpacing) / 2
        
        let tabBarHeight = self.tabBarController?.tabBar.frame.size.height ?? 49.0
        let navigationBarHeight = self.navigationController?.navigationBar.frame.height ?? 49.0
        
        let height = ((UIScreen.main.bounds.height) - (tabBarHeight + navigationBarHeight) - 120) / 2
        
        return CGSize(width: width, height: height)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
    }
}

extension SportsViewController : SportsViewProtocol {
    func navigateToLeaguesViewController() {
        let storybaord = UIStoryboard(name: "LeagueDetailsScreen", bundle: nil)
        
        let leagueDetailsVC = storybaord.instantiateViewController(withIdentifier: "LeagueDetailsViewController")
        
        self.navigationController?.pushViewController(leagueDetailsVC, animated: true)
    }
    
    func showNoInternetAlert() {
        
    }
}
