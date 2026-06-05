//
//  SportsViewController.swift
//  GoSports
//
//  Created by Ahmed Tarek on 31/05/2026.
//

import UIKit

protocol SportsViewProtocol : AnyObject {
    func navigateToLeaguesViewController(sportType: SportType)
    func showNoInternetAlert()
}

class SportsViewController: UICollectionViewController {

    let reuseIdentifier = "SportCell"
    var presenter : SportsPresenter?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        presenter = SportsPresenter(view: self, networkService: NetworkService())
        
        self.registerCell()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.tabBarController?.navigationItem.title = "Sports"
    }
    
    func registerCell() {
        let nib = UINib(nibName: "SportsViewCell", bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: reuseIdentifier)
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
        
        presenter?.didSelectSport(atIndex: indexPath.item)
        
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
    func navigateToLeaguesViewController(sportType: SportType) {
        let storybaord = UIStoryboard(name: "LeaguesView", bundle: nil)
        
        let networkService = NetworkService()
        let presenter = LeaguesPresenter(networkService: networkService,
                                                 sportType: sportType)
        
        let leaguesVC = storybaord.instantiateViewController(withIdentifier: "LeaguesViewController") as! LeaguesViewController
        
        leaguesVC.configure(with: presenter)
        
        self.navigationController?.pushViewController(leaguesVC, animated: true)
    }
    
    func showNoInternetAlert() {
        let alert = UIAlertController(title: "No Internet !", message: "Please check your internet connection", preferredStyle: .alert)
        
        let okBtn = UIAlertAction(title: "OK", style: .default, handler: nil)
        
        alert.addAction(okBtn)
        
        self.present(alert, animated: true, completion: nil)
        
    }
}
