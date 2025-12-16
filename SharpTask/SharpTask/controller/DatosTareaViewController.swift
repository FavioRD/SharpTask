//
//  DatosTareaViewController.swift
//  SharpTask
//
//  Created by DAMII on 10/12/25.
//

import UIKit

protocol EditTareaDelegate: AnyObject{
    func tareaRegistrada()
}

class DatosTareaViewController: UIViewController {
    
    weak var delegate: EditTareaDelegate?

    @IBOutlet weak var txtDescripcion: UITextView!
    @IBOutlet weak var txtTitulo: UITextField!
    @IBOutlet weak var dpkFecha: UIDatePicker!
    
    var bean : TareasEntity?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        txtDescripcion.layer.borderWidth = 0.5
        txtDescripcion.layer.borderColor = UIColor.systemGray4.cgColor
        txtDescripcion.layer.cornerRadius = 12
        txtDescripcion.clipsToBounds = true
        txtDescripcion.textContainerInset = UIEdgeInsets(top: 8, left: 5, bottom: 8, right: 5)

        if let tarea = bean {
            txtTitulo.text = tarea.titulo
            txtDescripcion.text = tarea.descripcion
            dpkFecha.date = tarea.fecha!
        }
    }
    
    
    @IBAction func btnVolver(_ sender: UIButton) {
        dismiss(animated: true)
    }
    
    @IBAction func btnEditar(_ sender: UIButton) {
        guard let tarea = bean,
              let titulo = txtTitulo.text, !titulo.isEmpty,
              let descripcion = txtDescripcion.text, !descripcion.isEmpty else {
            ventana(msj: "Complete todos los campos")
            return
        }

        tarea.titulo = titulo
        tarea.descripcion = descripcion
        tarea.fecha = dpkFecha.date

        let dao = TareaDAO()
        let result = dao.update(bean: tarea)
        
        if result == 1 {
            delegate?.tareaRegistrada()
            ventana(msj: "Tarea actualizada correctamente") { [weak self] in
                self?.dismiss(animated: true)
            }
        } else {
            ventana(msj: "Error al actualizar la tarea")
        }
    }
    
    @IBAction func btnFinalizar(_ sender: UIButton) {
        guard let tarea = bean else { return }

        let alerta = UIAlertController(
            title: "Confirmar",
            message: "¿Está seguro que desea finalizar esta tarea?",
            preferredStyle: .alert
        )

        alerta.addAction(UIAlertAction(title: "No", style: .cancel, handler: nil))

        alerta.addAction(UIAlertAction(title: "Sí", style: .destructive, handler: { [weak self] _ in
            guard let self = self else { return }

            tarea.finalizado = true

            let delegateApp = UIApplication.shared.delegate as! AppDelegate
            let contextodb = delegateApp.persistentContainer.viewContext

            do {
                try contextodb.save()

                self.delegate?.tareaRegistrada()

                self.dismiss(animated: true)
            } catch let e as NSError {
                self.ventana(msj: "Error al finalizar la tarea: \(e.localizedDescription)")
            }
        }))

        present(alerta, animated: true)
    }
    
    func ventana(msj: String, completion: (() -> Void)? = nil) {
        let modal = UIAlertController(title: "Sistema", message: msj, preferredStyle: .alert)
        modal.addAction(UIAlertAction(title: "Aceptar", style: .default, handler: { _ in
            completion?()
        }))
        present(modal, animated: true)
    }

}
