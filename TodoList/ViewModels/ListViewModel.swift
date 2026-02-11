
import Foundation

class ListViewModel: ObservableObject {
    let itemsKey: String = "savedItems"
    @Published var items:[ItemModel] = []{
        didSet {
            saveItems()
        }
    }
    
    init(){
        getItems()
    }
    
    func getItems(){
        guard let data = UserDefaults.standard.data(forKey: itemsKey),
              let decodedItems = try? JSONDecoder().decode([ItemModel].self, from: data)
        else { return }
        
        self.items = decodedItems
    }
    
    func deleteItems(indexSet: IndexSet) {
        items.remove(atOffsets: indexSet)
    }
    
    func moveItem(from: IndexSet, to: Int){
        items.move(fromOffsets: from, toOffset: to)
    }
    
    func addItem(title: String){
        items.append(ItemModel(title: title, isCompleted: false))
    }
    
    func handleItemCompletion(item: ItemModel){
        if let index = items.firstIndex(where: {$0.id == item.id}) {
            items[index] = item.updateIsComplete()
        }
    }
    
    func saveItems(){
        if let encodedData = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encodedData, forKey: itemsKey)
        }
    }
}
