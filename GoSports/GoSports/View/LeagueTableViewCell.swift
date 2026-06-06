//
//  LeagueTableViewCell.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 31/05/2026.
//

import UIKit
import Kingfisher

class LeagueTableViewCell: UITableViewCell {
    
    @IBOutlet weak var leagueImageView: UIImageView!
    @IBOutlet weak var cardView: UIView!
    
    @IBOutlet weak var leagueNameLabel: UILabel!
    
    static let identifier = "LeagueTableViewCell"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCell()
    }
    
    private func setupCell() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        // Card styling
        cardView.layer.cornerRadius = 12
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView.layer.shadowRadius = 4
        cardView.layer.shadowOpacity = 0.1
        cardView.layer.masksToBounds = false
        
        // Image styling
        leagueImageView.layer.cornerRadius = 12
        leagueImageView.clipsToBounds = true
        leagueImageView.contentMode = .scaleAspectFill
        leagueImageView.backgroundColor = .systemGray5
    }
    
    func configure(with league: League) {
        self.leagueNameLabel.text = league.leagueName
        
        // Set placeholder image - replace with actual image loading
        if league.leagueLogo != nil {
            // Use SDWebImage or URLSession here
            self.leagueImageView.kf.setImage(with: URL(string: league.leagueLogo!),placeholder: UIImage(named: "Football"))
        } else {
            self.leagueImageView.image = UIImage(named: "Football")
        }
    }
    
    func configure(with leagueEntity: LeagueEntity) {
        self.leagueNameLabel.text = leagueEntity.name
        
        // Set placeholder image - replace with actual image loading
        if leagueEntity.logo != nil {
            // Use SDWebImage or URLSession here
            self.leagueImageView.kf.setImage(with: URL(string: leagueEntity.logo!),placeholder: UIImage(named: "Football"))
        } else {
            self.leagueImageView.image = UIImage(named: "Football")
        }
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
}
