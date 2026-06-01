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
        teamLogoView.layer.cornerRadius = 999
        teamLogoView.layer.masksToBounds = true
    }
    
    func configureCell() {
        // This method will take the model object and through it's properties it will configure the cell
    }

}
