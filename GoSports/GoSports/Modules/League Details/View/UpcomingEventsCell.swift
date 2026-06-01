//
//  UpcomingEventsCell.swift
//  GoSports
//
//  Created by Ahmed Tarek on 01/06/2026.
//

import UIKit

class UpcomingEventsCell: UICollectionViewCell {

    @IBOutlet private weak var backGroundImage: UIImageView!
    @IBOutlet private weak var blurView: UIView!
    
    @IBOutlet private weak var eventNameLabel: UILabel!
    @IBOutlet private weak var eventNameView: UIView!
    
    @IBOutlet private weak var vsLabel: UILabel!
    
    @IBOutlet private weak var homeTeamLogo: UIImageView!
    @IBOutlet private weak var homeTeamView: UIView!
    
    @IBOutlet private weak var awayTeamView: UIView!
    @IBOutlet private weak var awayTeamLogo: UIImageView!
    
    @IBOutlet private weak var homeTeamLabel: UILabel!
    @IBOutlet private weak var awayTeamLabel: UILabel!
    
    @IBOutlet private weak var dateLabel: UILabel!
    @IBOutlet private weak var timeLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        self.decorateCell()
    }

    func decorateCell() {
        eventNameView.layer.cornerRadius = 999
        eventNameView.layer.masksToBounds = true
        
        homeTeamLogo.layer.cornerRadius = 999
        homeTeamLogo.layer.masksToBounds = true
        
        homeTeamView.layer.cornerRadius = 999
        homeTeamView.layer.masksToBounds = true
        
        awayTeamLogo.layer.cornerRadius = 999
        awayTeamLogo.layer.masksToBounds = true
        
        awayTeamView.layer.cornerRadius = 999
        awayTeamView.layer.masksToBounds = true
    }
    
    
    func configureCell() {
        // This method will take the model object and through it's properties it will configure the cell
    }
}
