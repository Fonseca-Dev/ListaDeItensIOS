//
//  ContentView.swift
//  ListaDeComprasiOS
//
//  Created by Kaue Rocha da Fonseca on 21/05/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var items = [
        Product(name: "Leite", completed: false),
        Product(name: "Pao", completed: true),
    ]
    
    @State private var newItem: String = ""
    
    var body: some View {
        VStack(alignment: .leading) {
            
            Text("Lista de Compras")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            HStack{
                TextField("Adicionar Item", text: $newItem)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.sentences)
                    .disableAutocorrection(false)
                    .onSubmit (addItem)
                Button {
                    addItem()
                    self.newItem = ""
                } label: {
                    Image(systemName: "plus.circle.fill")
                    Text("Adicionar")
                }
                .buttonStyle(.borderedProminent)
                .disabled(newItem.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                
            }
            .padding(.horizontal)
            
            List{
                ForEach(items){ item in
                    HStack{
                        Image(systemName: item.completed ? "checkmark.circle.fill"  : "circle")
                            .foregroundStyle(item.completed ? .green : .secondary)
                        Text(item.name)
                            .foregroundStyle(item.completed ? .secondary : .primary)
                            .strikethrough(item.completed, color: .secondary)
                            .lineLimit(2)
                        Spacer(minLength: 0)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {toggle(item)}
                }
                .onDelete { index in
                    deleteItems(offsets: index)
                }
            }
        }
    }
    
    private func addItem() {
        let itemNameTrimmed = newItem.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !itemNameTrimmed.isEmpty else { return }
        items.append(Product(name: itemNameTrimmed, completed: false))
    }
    
    private func toggle(_ item: Product) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].completed.toggle()
        }
    }
    
    private func deleteItems(offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
