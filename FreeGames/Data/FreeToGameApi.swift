//
//  FreeToGameApi.swift
//  FreeGames
//
//  Created by Turno Mananas on 23/11/2026.
//

import Foundation

class FreeToGameApi{
    static let BASE_URL = "https://www.freetogame.com/api"
    static func getGameList() async -> [Game]{
        guard let url = URL(string:"\(FreeToGameApi.BASE_URL)/games") else {
            print("Invalid URL")
            return []
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            //esto solo devuelve el string para ver si esta haciendolo bien
            /*if let str = String(data:data,encoding: .utf8){
                print("Succesfully decoded: \(str)")
            }*/  //le declaramos que le estamos pasando los planos de la tabla Game para construir luego en la llamada y contruir una lista de juegos en andoid es similar a DetailActivity::class.java
            
            let result = try JSONDecoder().decode([Game].self, from: data)
            return result
        } catch {
            print("Invalid Data: \(error)")
            return []
        }
    }
    //devuelve un juego opcional
    static func getGameById(id: Int) async -> Game?{
        guard let url = URL(string:"\(FreeToGameApi.BASE_URL)/game?id=\(id)") else {
            print("Invalid URL")
            return nil
        }
        //esto es la mas profecional de usar y se cambia la url qu esta en let por var
        //url.append(queryItems: [URLQueryItem(name: id, value: "\(id)")])
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            return try JSONDecoder().decode(Game.self, from: data)
        } catch {
            print("Invalid Data:")
            return nil
        }
    }
}
