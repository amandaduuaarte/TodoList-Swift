
import Foundation

class ListViewModel: ObservableObject {
    @Published var items:[ItemModel] = []
    
    init(){
        getItems()
    }
    
    func getItems(){
        let newItems = [
            ItemModel(title: "This is the first item", isCompleted: true),
            ItemModel(title: "This is the second item", isCompleted: false),
            ItemModel(title: "This is the third item", isCompleted: true),
        ]
        
        items.append(contentsOf: newItems)
    }
    
    func deleteItems(indexSet: IndexSet) {
        items.remove(atOffsets: indexSet)
    }
    
    func moveItem(from: IndexSet, to: Int){
        items.move(fromOffsets: from, toOffset: to)
    }
}
