//
//  TeamHeaderCell.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 03/06/2026.
//

import UIKit

class TeamHeaderCell: UITableViewCell {

    @IBOutlet weak var teamLogoImageView: UIImageView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var teamNameLabel: UILabel!
    @IBOutlet weak var coachLabel: UILabel!
    @IBOutlet weak var leagueLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCell()
    }
    
    func setupCell() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        // Card styling
        cardView.layer.cornerRadius = 12
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView.layer.shadowRadius = 4
        cardView.layer.shadowOpacity = 0.1
        cardView.layer.masksToBounds = false
        
        
    }
    
    func configure(with team: Team, coachName: String, leagueName: String) {
        teamNameLabel.text = team.team_name
        coachLabel.text = "Coach: \(coachName)"
        leagueLabel.text = leagueName.uppercased()
        teamLogoImageView.kf.setImage(with: URL(string: team.team_logo!),placeholder: UIImage(named: "Football"))
        teamLogoImageView.tintColor = .systemBlue
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
