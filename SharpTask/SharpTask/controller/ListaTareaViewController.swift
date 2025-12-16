//
//  ListaTareaViewController.swift
//  SharpTask
//
//  Created by DAMII on 10/12/25.
//

import UIKit



class ListaTareaViewController: UIViewController ,UITableViewDataSource , UITableViewDelegate,UISearchBarDelegate, NuevaTareaDelegate,EditTareaDelegate{
    

    
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var tbTareas: UITableView!

    var lista:[TareasEntity]=[]
    var listaFiltrada:[TareasEntity] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        cargarTareas()
        lista=TareaDAO().findAll()
        listaFiltrada = lista
        
        tbTareas.dataSource=self
        tbTareas.rowHeight=80
        tbTareas.delegate=self
        
        searchBar.delegate = self

    }
    
    func cargarTareas() {
        lista = TareaDAO().findAll().filter { !$0.finalizado }
        listaFiltrada = lista
        tbTareas.reloadData()
    }

    func tareaRegistrada() {
        cargarTareas()
    }
    
    @IBAction func btnNuevaTarea(_ sender: UIButton) {
        performSegue(withIdentifier: "nuevaTarea", sender: nil)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaFiltrada.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celda = tbTareas.dequeueReusableCell(withIdentifier: "row") as! TareasCell
        let tarea = listaFiltrada[indexPath.row]

        celda.lblTitulo.text = tarea.titulo

        let formateo = DateFormatter()
        formateo.dateStyle = .medium
        formateo.timeStyle = .short
        formateo.locale = Locale(identifier: "es_ES")

        if let fecha = tarea.fecha {
            celda.lblFecha.text = formateo.string(from: fecha)
        } else {
            celda.lblFecha.text = "Sin fecha"
        }

        return celda
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "datosTareas", sender: nil)
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
            listaFiltrada = lista
        } else {
            listaFiltrada = lista.filter {
                $0.titulo?.lowercased().contains(searchText.lowercased()) ?? false
            }
        }
        tbTareas.reloadData()
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "nuevaTarea" {
            let vc = segue.destination as! NuevaTareaViewController
            vc.delegate = self
        }

        if segue.identifier == "datosTareas",
           let vc = segue.destination as? DatosTareaViewController,
           let indexPath = tbTareas.indexPathForSelectedRow {

            vc.bean = listaFiltrada[indexPath.row]
            vc.delegate = self
        }
    }
}
