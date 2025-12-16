//
//  ViewController.swift
//  SharpTask
//
//  Created by DAMII on 10/12/25.
//

import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet weak var fraseLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        fraseLabel.textAlignment = .center
        fraseLabel.numberOfLines = 0
        fraseLabel.alpha = 0
        
        cargarFraseMotivacional()
    }

    func cargarFraseMotivacional() {
        FraseService.shared.obtenerFrases { frases in
            guard let frases = frases,
                  let aleatoria = frases.randomElement() else {
                return
            }

            DispatchQueue.main.async {
                self.fraseLabel.text = aleatoria.frase
                
                //animación de entrada
                UIView.animate(withDuration: 1.0) {
                    self.fraseLabel.alpha = 1.0
                }
            }
        }
    }
    
    
    @IBAction func btnHome(_ sender: UIButton) {
        performSegue(withIdentifier: "home", sender: nil)
    }
}

