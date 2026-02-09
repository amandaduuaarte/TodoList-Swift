import Foundation

struct ItemModel: Identifiable {
    let id: String = UUID().uuidString
    let title: String
    var isCompleted: Bool
    
    
    init(title: String, isCompleted: Bool) {
        self.title = title
        self.isCompleted = isCompleted
    }
    
    func updateIsComplete()-> ItemModel {
        ItemModel(title: title, isCompleted: !isCompleted)
    }
}
