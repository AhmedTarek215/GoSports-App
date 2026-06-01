//
//  LeagueTableViewCell.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 31/05/2026.
//

import UIKit

class LeagueTableViewCell: UITableViewCell {
    
    @IBOutlet weak var leagueContentView: UIView!
    @IBOutlet weak var leagueLogo: UIImageView!
    
    @IBOutlet weak var leagueName: UILabel!
    
    static let identifier = "LeagueTableViewCell"

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        setupUI()
    }
    
    private func setupUI() {
        // Clean, shadowed layout on a white background
        selectionStyle = .none
//        backgroundColor = .clear
        
        leagueContentView.backgroundColor = .green
        leagueContentView.layer.cornerRadius = 12
        leagueContentView.layer.shadowColor = UIColor.black.cgColor
        leagueContentView.layer.shadowOpacity = 0.08
        leagueContentView.layer.shadowOffset = CGSize(width: 4, height: 4)
        leagueContentView.layer.shadowRadius = 8
        
        // Circular Image Setup
        leagueLogo.layer.cornerRadius = 84 / 2
        leagueLogo.clipsToBounds = true
        leagueLogo.contentMode = .scaleAspectFill
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
