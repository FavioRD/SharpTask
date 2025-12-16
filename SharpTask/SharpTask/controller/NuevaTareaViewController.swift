//
//  NuevaTareaViewController.swift
//  SharpTask
//
//  Created by DAMII on 10/12/25.
//

import UIKit

protocol NuevaTareaDelegate: AnyObject{
    func tareaRegistrada()
}

class NuevaTareaViewController: UIViewController {
    
    weak var delegate: NuevaTareaDelegate?
    
    @IBOutlet weak var txtTitulo: UITextField!
    @IBOutlet weak var dpkFecha: UIDatePicker!
    @IBOutlet weak var txtDescripcion: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        dpkFecha.datePickerMode = .dateAndTime
        
        txtDescripcion.layer.borderWidth = 0.5
        txtDescripcion.layer.borderColor = UIColor.systemGray4.cgColor
        txtDescripcion.layer.cornerRadius = 12
        txtDescripcion.clipsToBounds = true
        txtDescripcion.textContainerInset = UIEdgeInsets(top: 8, left: 5, bottom: 8, right: 5)
    }
    
    
    @IBAction func btnVolver(_ sender: UIButton) {
        dismiss(animated: true)
    }
    
    
    @IBAction func btnGuardar(_ sender: UIButton) {
        
        guard let titulo = txtTitulo.text, !titulo.isEmpty else {
            ventana(msj: "Ingrese Titulo")
            return
        }
        guard let descripcion = txtDescripcion.text, !descripcion.isEmpty else {
            ventana(msj: "Ingrese Descripcion")
            return
        }
        
        let fechaSelec = dpkFecha.date
        
        let tarea = Tarea(titulo: titulo, descripcion: descripcion, fecha: fechaSelec)
        
        let dao = TareaDAO()
        let result = dao.save(bean: tarea)
        
        if result == 1 {
            delegate?.tareaRegistrada()
            
            ventana(msj: "Tarea guardada") { [weak self] in
                self?.txtTitulo.text = ""
                self?.txtDescripcion.text = ""
                self?.dpkFecha.date = Date()
                self?.dismiss(animated: true)
            }
        } else {
            ventana(msj: "Error al guardar la tarea")
        }
    }
    
    func ventana(msj: String, completion: (() -> Void)? = nil) {
        let modal = UIAlertController(title: "Sistema", message: msj, preferredStyle: .alert)
        modal.addAction(UIAlertAction(title: "Aceptar", style: .default, handler: { _ in
            completion?()
        }))
        present(modal, animated: true)
    }

}
