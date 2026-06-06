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
        awayTeamView.layer.cornerRadius = 10
        awayTeamView.layer.masksToBounds = true
        
        homeTeamView.layer.cornerRadius = 10
        homeTeamView.layer.masksToBounds = true
        
        homeTeamLogo.layer.cornerRadius = 4
        homeTeamLogo.layer.masksToBounds = true
        
        awayTeamLogo.layer.cornerRadius = 4
        awayTeamLogo.layer.masksToBounds = true
        
    }
    
    func configureCell(event: Event) {
        let homeTeamUrl = URL(string: event.homeTeamLogo!)
        let awayTeamUrl = URL(string: event.awayTeamLogo!)
        
        resultLabel.text = event.finalResult
        
        homeTeamLabel.text = event.homeTeam
        awayTeamLabel.text = event.awayTeam
        
        homeTeamLogo.kf.setImage(with: homeTeamUrl)
        awayTeamLogo.kf.setImage(with: awayTeamUrl)
        
        dateAndTimeLabel.text = event.eventDate! + "  |  " + event.eventTime!
    }
}
