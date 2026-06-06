//
//  PlayerRowCell.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 03/06/2026.
//

import UIKit

import UIKit

class PlayerRowCell: UITableViewCell {
    
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var playerPhotoImageView: UIImageView!
    @IBOutlet weak var numberLabel: UILabel!
    @IBOutlet weak var playerNameLabel: UILabel!
    @IBOutlet weak var positionLabel: UILabel!
    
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
        
        // Player photo styling
        playerPhotoImageView.layer.cornerRadius = 12
        playerPhotoImageView.clipsToBounds = true
        playerPhotoImageView.contentMode = .scaleAspectFill
        playerPhotoImageView.backgroundColor = .systemGray5

        numberLabel.textAlignment = .center
    }
    
    func configure(with player: FootballPlayer) {
        numberLabel.text = player.player_number
        playerNameLabel.text = player.player_name
        positionLabel.text = player.player_type
        
        // Set player photo placeholder
        let placeholderImg = "https://media.istockphoto.com/id/1142192548/vector/man-avatar-profile-male-face-silhouette-or-icon-isolated-on-white-background-vector.jpg?s=1024x1024&w=is&k=20&c=ISYAkNv_k8SCN_pHkYWqlWdGSbirhx_yCigo7QC8NAw="
        playerPhotoImageView.kf.setImage(with: URL(string: player.player_image ?? placeholderImg ), placeholder: UIImage(systemName: "person.circle.fill"))
        playerPhotoImageView.tintColor = .systemGray2
    }
}
