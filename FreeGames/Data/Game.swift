//
//  Game.swift
//  FreeGames
//
//  Created by Turno Mananas on 23/11/2026.
//
struct Game: Codable {
    let id : Int
    let title : String
    let thumbnail : String
    let genre: String
    let platform: String
    let shortDescription : String
    let profileUrl : String
    let publisher : String
    let developer : String
    let description : String?
    let gameUrl : String
    let systemRequirements : SystemRequirements?
    let screenshots:[Screenshot]?
    
    //esto es como el serializer en android
    enum CodingKeys: String, CodingKey{
        case shortDescription = "short_description"
        case profileUrl = "freetogame_profile_url"
        case systemRequirements = "minimum_system_requirements"
        case gameUrl = "game_url"
        case id, title, thumbnail, genre, platform, publisher,developer, description,screenshots
    }
}

struct SystemRequirements: Codable{
    let os: String
    let processor : String
    let memory :String
    let graphics: String
    let storage: String
}

struct Screenshot : Codable{
    let id : Int
    let image : String
}
