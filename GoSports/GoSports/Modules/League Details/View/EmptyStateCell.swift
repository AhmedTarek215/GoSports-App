//
//  EmptyStateCell.swift
//  GoSports
//
//  Created by Ahmed Tarek on 06/06/2026.
//

import UIKit

class EmptyStateCell: UICollectionViewCell {

    @IBOutlet private weak var emptyStateLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func configureCell(title: String) {
        emptyStateLabel.text = title
    }

}
