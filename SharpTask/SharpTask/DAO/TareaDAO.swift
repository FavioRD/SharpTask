//
//  TareaDAO.swift
//  SharpTask
//
//  Created by DAMII on 10/12/25.
//   

import UIKit

class TareaDAO: ITareas{
    
    func update(bean: TareasEntity) -> Int {
        let delegate = UIApplication.shared.delegate as! AppDelegate
        let contextodb = delegate.persistentContainer.viewContext
        do {
            try contextodb.save()
            return 1
        } catch let e as NSError {
            print("Error al actualizar CoreData: \(e.localizedDescription)")
            return -1
        }
    }

    
    func save(bean: Tarea)-> Int {
        let delegate = UIApplication.shared.delegate as! AppDelegate
        let contextodb = delegate.persistentContainer.viewContext
        
        let tabla = TareasEntity(context: contextodb)
        
        tabla.titulo = bean.titulo
        tabla.descripcion = bean.descripcion
        tabla.fecha = bean.fecha
        
        do{
            try contextodb.save()
            return 1
        }catch let e as NSError{
            print("Error CoreData: \(e.localizedDescription)")
            return -1
        }
    }
    
    func findAll() -> [TareasEntity] {
        let delegate = UIApplication.shared.delegate as! AppDelegate
        let contextodb = delegate.persistentContainer.viewContext
        
        var lista: [TareasEntity] = []
        
        do {
            let data = TareasEntity.fetchRequest()
            lista = try contextodb.fetch(data)
        } catch let e as NSError {
            print("Error findAll: \(e.localizedDescription)")
        }
        
        return lista
    }
    
    func delete(bean: TareasEntity) -> Int {
        var salida = -1
        let delegate=UIApplication.shared.delegate as! AppDelegate
        let contextodb=delegate.persistentContainer.viewContext
        do{
            contextodb.delete(bean)
            try contextodb.save()
            salida=1
        }catch let e as NSError{
            print(e.localizedDescription)
        }
        return salida
    }
}
