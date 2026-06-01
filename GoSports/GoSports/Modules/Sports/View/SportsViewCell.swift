//
//  SportsViewCell.swift
//  GoSports
//
//  Created by Ahmed Tarek on 31/05/2026.
//

import UIKit

class SportsViewCell: UICollectionViewCell {

    @IBOutlet private weak var sportImage: UIImageView!
    @IBOutlet private weak var blurView: UIView!
    @IBOutlet private weak var sportLabel: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func configureCell(image: String, sportName: String) {
        self.sportImage.image = UIImage(named: image)
        self.sportLabel.text = sportName
    }
}
