//
//  GameViewCellTableViewCell.swift
//  FreeGames
//
//  Created by Turno Mananas on 23/11/2026.
//

import UIKit

class GameViewCell: UITableViewCell {

    @IBOutlet weak var genreView: UIView!
    @IBOutlet weak var genreLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var thumbnailImageView: UIImageView!
    @IBOutlet weak var platformWebImageView: UIImageView!
    @IBOutlet weak var platformPCImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var cardShadowView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        //estilos del cardview desde codigo, se aplica una vez para todo los cell uno por uno
        /*
        cardView.layer.cornerRadius = 24
        cardView.layer.borderWidth = 1
        cardView.layer.borderColor = UIColor.lightGray.cgColor
        cardShadowView.layer.cornerRadius = 24
        cardShadowView.layer.shadowRadius = 2
        cardShadowView.layer.shadowOffset = CGSize(width: 4, height: 4)
        cardShadowView.layer.shadowColor = UIColor.lightGray.cgColor
        cardShadowView.layer.shadowOpacity = 1*/
        
        //estilos usando libreria publica
        cardView
            .roundCorners(radius: 24)
            .setBorder(width: 1, color: .lightGray)
        cardShadowView
            .roundCorners(radius: 24)
            .setShadow()
        genreView.roundCorners(radius: 8)
        selectionStyle = .none
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state donde asignamos que queremos seleccionar
        if selected{
            cardView.backgroundColor = .systemGray3
        }else{
            cardView.backgroundColor = .systemBackground
        }
        
    }

    func configure(with game:Game){
        titleLabel.text = game.title
        descriptionLabel.text = game.shortDescription
        genreLabel.text = game.genre
        thumbnailImageView.loadFrom(url: game.thumbnail)
        //platform
        switch (game.platform){
        case "PC (Windows)": platformPCImageView.isHidden = false
            platformWebImageView.isHidden = true
        case "Web Browser" : platformWebImageView.isHidden = false
            platformPCImageView.isHidden = true
        default : platformPCImageView.isHidden = false
            platformWebImageView.isHidden = false
        }
    }
}
