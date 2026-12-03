//
//  ScreenshotViewCell.swift
//  FreeGames
//
//  Created by Turno Mananas on 30/11/2026.
//

import UIKit

class ScreenshotViewCell: UICollectionViewCell {
    
    @IBOutlet weak var screenshotImageView: UIImageView!
    
    func render(url: String) {
        screenshotImageView.loadFrom(url: url)
    }
    /*func configure(with screenshot: Screenshot) {
     screenshotImageView.loadFrom(url: screenshot.image)
     con este solo es necesario el datasource en el detail
 }*/
}
