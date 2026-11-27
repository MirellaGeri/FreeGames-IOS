//
//  DetailViewController.swift
//  FreeGames
//
//  Created by Turno Mananas on 26/11/2026.
//

import UIKit

class DetailViewController: UIViewController {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var developerLabel: UILabel!
    @IBOutlet weak var publisherLabel: UILabel!
    @IBOutlet weak var thumbnailImageView: UIImageView!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var platformWebImageView: UIImageView!
    @IBOutlet weak var platformPCImageView: UIImageView!
    @IBOutlet weak var genreLabel: UILabel!
    
    @IBOutlet weak var systemRequirementsOSLabel: UILabel!
    @IBOutlet weak var systemRequirementsProcessorLabel: UILabel!
    @IBOutlet weak var systemRequirementsMemoryLabel: UILabel!
    @IBOutlet weak var systemRequirementsGraphicsLabel: UILabel!
    @IBOutlet weak var systemRequirementsStorageLabel: UILabel!
    
    @IBOutlet var cardViews: [UIView]!
    var game : Game!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        for card in cardViews{
            card.roundCorners(radius: 8)
        }
        self.navigationItem.title = game.title
        self.loadData()
        Task{
            if let updatedGame = await FreeToGameApi.getGameById(id: game.id){
                game = updatedGame
                DispatchQueue.main.async{
                    self.loadData()
                }
            }else{
                print("No se pudieron cargad los detaññes extra por el ID \(game.id). Se mantienen los datos básicos.")
            }
            
            
        }
    }
    func loadData(){
        thumbnailImageView.loadFrom(url: game.thumbnail)
        titleLabel.text = game.title
        developerLabel.text = game.developer
        publisherLabel.text = game.publisher
        genreLabel.text = game.genre
        descriptionLabel.text = game.description ?? game.shortDescription
        
        systemRequirementsOSLabel.text = game.systemRequirements?.os ?? "------------"
        systemRequirementsProcessorLabel.text = game.systemRequirements?.processor ?? "------------"
        systemRequirementsMemoryLabel.text = game.systemRequirements?.memory ?? "------------"
        systemRequirementsGraphicsLabel.text = game.systemRequirements?.graphics ?? "------------"
        systemRequirementsStorageLabel.text = game.systemRequirements?.storage ?? "------------"
        
        switch (game.platform){
        case "Windows": platformPCImageView.isHidden = false
            platformWebImageView.isHidden = true
        case "Web Browser" : platformWebImageView.isHidden = false
            platformPCImageView.isHidden = true
        default : platformPCImageView.isHidden = false
            platformWebImageView.isHidden = false
        }
    }

    @IBAction func showMoreCLicked(_ sender: UIButton) {
        if descriptionLabel.numberOfLines == 0 {
            descriptionLabel.numberOfLines = 5
            sender.setTitle("Show More", for: .normal)
            sender.setImage(UIImage(systemName: "chevron.down"), for: .normal)
        }else{
            descriptionLabel.numberOfLines = 0
            sender.setTitle("Show Less", for: .normal)
            sender.setImage(UIImage(systemName: "chevron.up"), for: .normal)
        }
    }
}
