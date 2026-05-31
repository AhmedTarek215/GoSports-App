//
//  LeagueTableViewCell.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 31/05/2026.
//

import UIKit

class LeagueTableViewCell: UITableViewCell {
    
    @IBOutlet weak var leagueName: UILabel!
    @IBOutlet weak var leagueLogo: UIImageView!
    
    static let identifier = "LeagueTableViewCell"

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        setupUI()
    }
    
    private func setupUI() {
        // Clean, shadowed layout on a white background
//        selectionStyle = .none
//        backgroundColor = .clear
//        
//        containerView.backgroundColor = .white
//        containerView.layer.cornerRadius = 12
//        containerView.layer.shadowColor = UIColor.black.cgColor
//        containerView.layer.shadowOpacity = 0.08
//        containerView.layer.shadowOffset = CGSize(width: 4, height: 4)
//        containerView.layer.shadowRadius = 8
        
        // Circular Image Setup
        leagueLogo.layer.cornerRadius = leagueLogo.frame.height / 2
        leagueLogo.clipsToBounds = true
        leagueLogo.contentMode = .scaleAspectFill
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
