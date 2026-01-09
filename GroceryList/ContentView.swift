import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var groceryItems: [GroceryItem]
    @State private var showAddSheet = false

    func addEssentialFoods() {
        modelContext.insert(GroceryItem(title: "Eggs", quantity: 12, unit: "pcs"))
        modelContext.insert(GroceryItem(title: "Milk", quantity: 1, unit: "liter"))
        modelContext.insert(GroceryItem(title: "Bread", quantity: 2, unit: "loaf"))
        modelContext.insert(GroceryItem(title: "Apples", quantity: 6, unit: "pcs"))
        modelContext.insert(GroceryItem(title: "Rice", quantity: 1.5, unit: "kg"))
        modelContext.insert(GroceryItem(title: "Ketchup", quantity: 1, unit: "bottle"))
    }

    var body: some View {
        
        NavigationStack {
            VStack(spacing : 0){
                Text("Grocery List")
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.pink)
                            .padding(2)
            
            List {
                
                ForEach(groceryItems) { item in
                    Text(item.quantity != nil ?
                         "\(item.title) - \(item.quantity!) \(item.unit ?? "")" :
                         item.title)
                        .font(.title3)
                        .padding(.vertical, 2)
                        .foregroundStyle(item.isCompleted ? .purple : .pink)
                        .strikethrough(item.isCompleted)
                        .italic(item.isCompleted)
                        .swipeActions {
                            Button(role: .destructive) {
                                withAnimation { modelContext.delete(item) }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                        .swipeActions(edge: .leading) {
                            Button {
                                item.isCompleted.toggle()
                            } label: {
                                Label(
                                    item.isCompleted ? "Undo" : "Done",
                                    systemImage: item.isCompleted ? "x.circle" : "checkmark.circle"
                                )
                            }
                            .tint(item.isCompleted ? .purple : .pink)
                        }
                }
            }
            .listStyle(.plain)
//            .navigationTitle("Grocery List")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                            .foregroundColor(.pink)
                    }
                }

                ToolbarItem(placement: .topBarLeading) {
                    Button { addEssentialFoods() } label: {
                        Label("Essentials", systemImage: "carrot")
                    }
                    
                }
            }
            .sheet(isPresented: $showAddSheet) {
                AddGroceryItemView()
            }
            .overlay {
                if groceryItems.isEmpty {
                    ContentUnavailableView(
                        "No Grocery Items",
                        systemImage: "cart.circle",
                        description: Text("Add items to get started")
                    )
                }
            }
        }
    }
}
}

#Preview("Sample Data") {
    let sampleData: [GroceryItem] = [
        GroceryItem(title: "Eggs", quantity: 12, unit: "pcs"),
        GroceryItem(title: "Milk", quantity: 1, unit: "liter"),
        GroceryItem(title: "Bread", quantity: 2, unit: "loaf"),
        GroceryItem(title: "Apples", quantity: 6, unit: "pcs"),
        GroceryItem(title: "Rice", quantity: 1.5, unit: "kg"),
        GroceryItem(title: "Ketchup", quantity: 1, unit: "bottle")
    ]

    let container = try! ModelContainer(for: GroceryItem.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))

    for item in sampleData {
        container.mainContext.insert(item)
    }

    return ContentView()
        .modelContainer(container)
}

#Preview("Empty list") {
    ContentView()
        .modelContainer(for: GroceryItem.self, inMemory: true)
}
