//
//  UpcomingEventsCell.swift
//  GoSports
//
//  Created by Ahmed Tarek on 01/06/2026.
//

import UIKit
import Kingfisher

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
        eventNameView.layer.cornerRadius = 10
        eventNameView.layer.masksToBounds = true
        
        homeTeamView.layer.cornerRadius = 12
        homeTeamView.layer.masksToBounds = true
        
        awayTeamView.layer.cornerRadius = 12
        awayTeamView.layer.masksToBounds = true
    }
    
    
    func configureCell(event: Event) {
        let homeTeamUrl = URL(string: event.homeTeamLogo!)
        let awayTeamUrl = URL(string: event.awayTeamLogo!)
        
        eventNameLabel.text = event.eventName
        
        homeTeamLogo.kf.setImage(with: homeTeamUrl)
        awayTeamLogo.kf.setImage(with: awayTeamUrl)
        
        homeTeamLabel.text = event.homeTeam
        awayTeamLabel.text = event.awayTeam
        
        dateLabel.text = event.eventDate
        timeLabel.text = event.eventTime
    }
}
