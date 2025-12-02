//
//  Character.swift
//  LuisFlores_Ordinario2
//
//  Created by win603 on 01/12/25.
//

import Foundation

struct CharacterResponse: Codable {
    let content: [Character]
}

struct Character: Codable, Identifiable {
    let id: Int
    let name: String
    let age: Int?
    let gender: String?
    let race: String
    let description: String?
    let img: String?
    let affiliation_id: Int
    let arc_id: Int
    let quote: String
}
