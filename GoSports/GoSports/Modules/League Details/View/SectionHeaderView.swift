//
//  SectionHeaderView.swift
//  GoSports
//
//  Created by Ahmed Tarek on 02/06/2026.
//

import UIKit

class SectionHeaderView: UICollectionReusableView {

    @IBOutlet private weak var headerLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func configureHeader(title : String) {
        headerLabel.text = title
    }
}
