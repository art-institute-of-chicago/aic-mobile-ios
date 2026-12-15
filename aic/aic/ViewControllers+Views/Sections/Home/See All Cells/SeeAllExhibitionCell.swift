//
//  SeeAllExhibitionCell.swift
//  aic
//
//  Created by Filippo Vanucci on 12/12/17.
//  Copyright © 2017 Art Institute of Chicago. All rights reserved.
//

import UIKit

/// SeeAllExhibitionCell
///
/// UICollectionViewCell for list of all Exhibitions

class SeeAllExhibitionCell: UICollectionViewCell {
	static let reuseIdentifier = "seeAllExhibitionCell"

	@IBOutlet var exhibitionImageView: AICImageView!
	@IBOutlet var exhibitionTitleLabel: UILabel!
	@IBOutlet var throughDateLabel: UILabel!

	override func awakeFromNib() {
		super.awakeFromNib()

		exhibitionImageView.contentMode = .scaleAspectFill
		exhibitionImageView.clipsToBounds = true
		exhibitionTitleLabel.font = .aicSeeAllExhibitionTitleFont
		exhibitionTitleLabel.textColor = .aicDarkGrayColor
		exhibitionTitleLabel.numberOfLines = 0
		exhibitionTitleLabel.lineBreakMode = .byWordWrapping
		throughDateLabel.textColor = .aicDarkGrayColor
		throughDateLabel.numberOfLines = 1
	}

	var exhibitionModel: AICExhibitionModel? = nil {
		didSet {
			guard let exhibitionModel else { return }

            setupContent(exhibitionModel)
            setupAccessibility()
		}
	}

    private func setupContent(_ model: AICExhibitionModel) {
        exhibitionImageView.kf.setImage(with: model.imageUrl)
        exhibitionTitleLabel.text = model.title
        
        if let endDate = model.endDate {
            throughDateLabel.attributedText = attributedStringWithLineHeight(
                text: Common.Info.throughDateString(endDate: endDate),
                font: .aicTextItalicFont,
                lineHeight: 18
            )
        } else {
            throughDateLabel.attributedText = "content_ongoing".localized(using: "Base").attributedString
        }
    }
    private func setupAccessibility() {
        self.isAccessibilityElement = true
        self.accessibilityLabel = "Exhibition"
        self.accessibilityValue = exhibitionTitleLabel.text! + ", " + throughDateLabel.text!
        self.accessibilityTraits = .button
    }
}
