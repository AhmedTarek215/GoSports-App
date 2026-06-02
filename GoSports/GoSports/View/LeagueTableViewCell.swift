//
//  LeagueTableViewCell.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 31/05/2026.
//

import UIKit

class LeagueTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var leagueUIView: UIView!
    @IBOutlet weak var leagueLogo: UIImageView!
    
    @IBOutlet weak var leagueName: UILabel!
    
    static let identifier = "LeagueTableViewCell"

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        setupTableViewUI()
    }
    
    private func setupTableViewUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        leagueUIView.layer.cornerRadius = 12
        leagueUIView.layer.masksToBounds = false
        
        // Shadow
        leagueUIView.layer.shadowColor = UIColor.black.cgColor
        leagueUIView.layer.shadowOffset = CGSize(width: 0, height: 2)
        leagueUIView.layer.shadowRadius = 4
        leagueUIView.layer.shadowOpacity = 0.1
        
        // League Image View
        leagueLogo.layer.cornerRadius = 25
        leagueLogo.clipsToBounds = true
        leagueLogo.contentMode = .scaleAspectFill
    }

    func configure(with league: League) {
        leagueName.text = league.name
        
        // Set placeholder image - replace with actual image loading
        if let imageUrl = league.logo {
            // Use SDWebImage or URLSession here
            leagueLogo.image = UIImage(systemName: "Football")
            leagueLogo.tintColor = .systemBlue
        } else {
            leagueLogo.image = UIImage(systemName: "Football")
            leagueLogo.tintColor = .systemBlue
        }
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
