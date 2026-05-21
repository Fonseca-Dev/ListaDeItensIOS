//
//  ListaDeComprasiOSApp.swift
//  ListaDeComprasiOS
//
//  Created by Kaue Rocha da Fonseca on 21/05/26.
//

import SwiftUI
import SwiftData

@main
struct ListaDeComprasiOSApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }.modelContainer(for: Product.self)
    }
}
