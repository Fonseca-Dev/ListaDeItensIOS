//
//  ContentView.swift
//  ListaDeComprasiOS
//
//  Created by Kaue Rocha da Fonseca on 21/05/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query(sort: Product.nameSort) private var items : [Product]
    @State private var showDuplicateAlert: Bool = false
    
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
        }.alert("Item Duplicado", isPresented: $showDuplicateAlert){
            Button("Ok", role: .cancel) {
            
            }
    
        } message: {
            Text("Já existe um item com esse nome na lista.")
        }
    }
    
    private func addItem() {
        let itemNameTrimmed = newItem.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !itemNameTrimmed.isEmpty else { return }
        let exists = items.contains{$0.name == itemNameTrimmed}
        if exists {
            showDuplicateAlert.toggle()
            return
        }
        modelContext.insert(Product(name: itemNameTrimmed))
        do {
            try modelContext.save()
            newItem = ""
        } catch {
            modelContext.rollback()
            print("Não foi possível adicionar o item. \(error)")
        }
        //        items.append(Product(name: itemNameTrimmed, completed: false))
    }
    
    private func toggle(_ item: Product) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].completed.toggle()
            do {
                try modelContext.save()
            } catch {
                modelContext.rollback()
                print("Não foi possível atualizar o item. \(error)")
            }
        }
    }
    
    private func deleteItems(offsets: IndexSet) {
        for index in offsets{
            modelContext.delete(items[index])
        }
        do {
            try modelContext.save()
        } catch {
            modelContext.rollback()
            print("Não foi possível deletar o item. \(error)")
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Product.self, inMemory: true)
}
