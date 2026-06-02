//
//  LatestEventsCell.swift
//  GoSports
//
//  Created by Ahmed Tarek on 02/06/2026.
//

import UIKit

class LatestEventsCell: UICollectionViewCell {

    @IBOutlet weak var resultLabel: UILabel!
    @IBOutlet weak var awayTeamLabel: UILabel!
    @IBOutlet weak var homeTeamLabel: UILabel!
    
    @IBOutlet weak var awayTeamLogo: UIImageView!
    @IBOutlet weak var awayTeamView: UIView!
    
    @IBOutlet weak var homeTeamLogo: UIImageView!
    @IBOutlet weak var homeTeamView: UIView!
    
    @IBOutlet weak var dateAndTimeLabel: UILabel!
    @IBOutlet weak var blurView: UIView!
    @IBOutlet weak var backGroundImage: UIImageView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        self.decorateCell()
    }

    func decorateCell() {
        awayTeamView.layer.cornerRadius = 999
        awayTeamView.layer.masksToBounds = true
        
        awayTeamLogo.layer.cornerRadius = 999
        awayTeamLogo.layer.masksToBounds = true
        
        homeTeamView.layer.cornerRadius = 999
        homeTeamView.layer.masksToBounds = true
        
        homeTeamLogo.layer.cornerRadius = 999
        homeTeamLogo.layer.masksToBounds = true
    }
    
    func configureCell() {
        
    }
}
