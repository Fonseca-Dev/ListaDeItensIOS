//
//  Product.swift
//  ListaDeComprasiOS
//
//  Created by Kaue Rocha da Fonseca on 21/05/26.
//

import Foundation


struct Product: Identifiable {
    let id: UUID = UUID()
    let name: String
    var completed: Bool
}
