//
//  ViewController.swift
//  FreeGames
//
//  Created by Turno Mananas on 23/11/2026.
//

import UIKit

class ViewController: UIViewController {
    
    var gameList: [Game] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        Task{
            //Llamada al hilo secundario o tarea asycrona
            gameList = await FreeToGameApi.getGameList()
            DispatchQueue.main.async {
                //Ya puedo tocar la vista
            }
        }
    }


}

