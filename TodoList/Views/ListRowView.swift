import SwiftUI

struct ListRowView: View {
    let item: ItemModel
    
    var body: some View {
        HStack{
            Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(item.isCompleted ?  Color.green : Color.red)
            Text(item.title)
            Spacer()
        }
        .font(.title2)
        .padding(.vertical, 8)
    }
}
#Preview {
    var item1 = ItemModel(title: "Test Item", isCompleted: true)
    var item2 = ItemModel(title: "Test Item 2", isCompleted: false)
    
    Group {
        ListRowView(item: item1)
        ListRowView(item: item2)
    }
    
}
