//
//  PapeleraViewController.swift
//  SharpTask
//
//  Created by DAMII on 13/12/25.
//

import UIKit

class PapeleraViewController: UIViewController, UITableViewDataSource, UITableViewDelegate  {


    var listaFinalizadas: [TareasEntity] = []
    
    @IBOutlet weak var tbPapelera: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tbPapelera.dataSource = self
        tbPapelera.delegate = self
        tbPapelera.rowHeight = 80

        cargarTareasFinalizadas()
    }
    
    func cargarTareasFinalizadas() {
        let todas = TareaDAO().findAll()
        listaFinalizadas = todas.filter { $0.finalizado }
        tbPapelera.reloadData()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaFinalizadas.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    
        let cell = tbPapelera.dequeueReusableCell(withIdentifier: "papelera") as! PapeleraCell
        let tarea = listaFinalizadas[indexPath.row]

        cell.lblTitulo.text = tarea.titulo

        let formateo = DateFormatter()
        formateo.dateStyle = .medium
        formateo.timeStyle = .short
        formateo.locale = Locale(identifier: "es_ES")

        if let fecha = tarea.fecha {
            cell.lblFecha.text = formateo.string(from: fecha)
        } else {
            cell.lblFecha.text = "Sin fecha"
        }

        return cell
    }


    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let tarea = listaFinalizadas[indexPath.row]

        let alerta = UIAlertController(title: "Eliminar", message: "¿Desea eliminar esta tarea permanentemente?", preferredStyle: .alert)
        alerta.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        alerta.addAction(UIAlertAction(title: "Eliminar", style: .destructive, handler: { _ in
            let dao = TareaDAO()
            dao.delete(bean: tarea)
            self.cargarTareasFinalizadas()
        }))
        present(alerta, animated: true)
    }

    @IBAction func btnVolver(_ sender: UIButton) {
        dismiss(animated: true)
    }
    

}
