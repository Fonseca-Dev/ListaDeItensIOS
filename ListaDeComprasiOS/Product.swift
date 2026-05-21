//
//  Product.swift
//  ListaDeComprasiOS
//
//  Created by Kaue Rocha da Fonseca on 21/05/26.
//

import Foundation
import SwiftData

@Model
class Product: Identifiable {
    var id: UUID = UUID()
    var name: String
    var completed: Bool
    
    init(name: String, completed: Bool = false) {
        self.name = name
        self.completed = completed
    }
}

// Serve para adicionar funcoes a uma classe existente
// Ordenar valores atraves de uma propriedade
extension Product{
    static var nameSort: [SortDescriptor<Product>] {
        [SortDescriptor(\.name, order: .forward)]
    }
}
