//
//  GenreCollectionViewCell.swift
//  FreeGames
//
//  Created by Turno Mananas on 25/11/2026.
//

import UIKit

class GenreCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var genreContainerView: UIView!
    
    //static let identifier = "GenreCollectionViewCell"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Forma de píldora redondeada y borde sutil
        contentView.layer.cornerRadius = 8
        contentView.layer.masksToBounds = true
    }
    
    func configure(title:String,icon:String,selected:Bool){
        nameLabel.text = title
        iconImageView.image = UIImage(systemName: icon)
        UIView.animate(withDuration: 0.2) {
                if selected {
                    // ESTADO SELECCIONADO (Color moderno, texto e icono blancos y fuente en negrita)
                    self.genreContainerView.backgroundColor = .systemIndigo
                    self.genreContainerView.layer.borderColor = UIColor.systemIndigo.cgColor
                    self.nameLabel.textColor = .white
                    self.nameLabel.font = .systemFont(ofSize: 14, weight: .bold)
                    self.iconImageView.tintColor = .white
                    self.genreContainerView.transform = CGAffineTransform(scaleX: 1.03, y: 1.03) // Ligero efecto de resaltado
                } else {
                    // ESTADO NO SELECCIONADO
                    self.genreContainerView.backgroundColor = .secondarySystemBackground
                    self.genreContainerView.layer.borderColor = UIColor.separator.cgColor
                    self.nameLabel.textColor = .label
                    self.nameLabel.font = .systemFont(ofSize: 14, weight: .medium)
                    self.iconImageView.tintColor = .secondaryLabel
                    self.genreContainerView.transform = .identity // Vuelve a su tamaño normal
                }
            }
    }
}
