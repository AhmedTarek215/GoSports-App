//
//  TeamCell.swift
//  GoSports
//
//  Created by Ahmed Tarek on 01/06/2026.
//

import UIKit

class TeamCell: UICollectionViewCell {

    @IBOutlet private weak var teamLabel: UILabel!
    @IBOutlet private weak var teamLogo: UIImageView!
    @IBOutlet private weak var teamLogoView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        self.decorateCell()
    }
    
    func decorateCell() {
        teamLogoView.layer.cornerRadius = 16
        teamLogoView.layer.masksToBounds = true
        
        teamLogo.layer.cornerRadius = 4
        teamLogo.layer.masksToBounds = true
    }
    
    func configureCell(teamName: String?, teamImg: String?, sportType: SportType?) {
        var placeholderImg : String
        
        if sportType == .tennis {
            placeholderImg = "https://media.istockphoto.com/id/1142192548/vector/man-avatar-profile-male-face-silhouette-or-icon-isolated-on-white-background-vector.jpg?s=1024x1024&w=is&k=20&c=ISYAkNv_k8SCN_pHkYWqlWdGSbirhx_yCigo7QC8NAw="
        } else {
            placeholderImg = "https://media.istockphoto.com/id/2203190566/vector/professional-football-academy-badge-with-shield-and-laurel-design.jpg?s=1024x1024&w=is&k=20&c=qzIJJpBSRw15b4v2gWl7fRjya29UMysMpY4xcXLfAKw="
        }
        
        let url = URL(string: teamImg ?? placeholderImg)
        
        teamLabel.text = teamName
        teamLogo.kf.setImage(with: url)
    }

}
