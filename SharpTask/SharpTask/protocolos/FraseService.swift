//
//  FraseService.swift
//  SharpTask
//
//  Created by DAMII on 10/12/25.
//

import UIKit

class FraseService {

    static let shared = FraseService()

    func obtenerFrases(completion: @escaping ([Frase]?) -> Void) {

        guard let url = URL(string: "https://692f59e191e00bafccd75787.mockapi.io/Frases/") else {
            print("URL inválida")
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in

            if let error = error {
                print("Error en la petición:", error.localizedDescription)
                completion(nil)
                return
            }

            guard let data = data else {
                completion(nil)
                return
            }

            do {
                let frases = try JSONDecoder().decode([Frase].self, from: data)
                completion(frases)
            } catch {
                print("Error al decodificar JSON:", error)
                completion(nil)
            }

        }.resume()
    }
}
