//
//  PhotoTableViewCell.swift
//  LoadAlbumData
//
//  Created by Mishra, Aviral on 27/10/25.
//

import UIKit

class PhotoTableViewCell: UITableViewCell {
    


    @IBOutlet  weak var thumbnailImageView: UIImageView!
    @IBOutlet  weak var titleLabel: UILabel!


    override func awakeFromNib() {
        super.awakeFromNib()
        thumbnailImageView.layer.cornerRadius = 8
        
        thumbnailImageView.contentMode = .scaleAspectFill
        
        thumbnailImageView.layer.shadowColor = UIColor.black.cgColor
        
        thumbnailImageView.layer.shadowOffset = CGSize(width: 0, height: 2)
        
        thumbnailImageView.layer.shadowOpacity = 0.2
        
        thumbnailImageView.layer.shadowRadius = 4
        
        thumbnailImageView.layer.masksToBounds = false
        
        titleLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        
        titleLabel.textColor = .label
        titleLabel.numberOfLines = 0
        
        self.selectionStyle = .none
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
