//
//  ITareas.swift
//  SharpTask
//
//  Created by DAMII on 10/12/25.
//

import UIKit

protocol ITareas{

    func save(bean : Tarea)-> Int
    func delete(bean: TareasEntity)-> Int
    func findAll()->[TareasEntity]
    func update(bean: TareasEntity) -> Int   
}
