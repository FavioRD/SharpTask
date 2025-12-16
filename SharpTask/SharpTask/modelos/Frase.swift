//
//  Frase.swift
//  SharpTask
//
//  Created by DAMII on 10/12/25.
//

import UIKit

struct Frase: Decodable {
    
    let id: String
    let frase: String
    let categoria: String

    enum CodingKeys: String, CodingKey {
        case id = "Id"
        case frase = "Frase"
        case categoria = "Categoria"
    }
}
