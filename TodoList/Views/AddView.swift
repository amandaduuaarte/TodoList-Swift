import SwiftUI

struct AddView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var listViewModel: ListViewModel
    @State var textFieldText: String = ""
    
    @State var alertTitle: String =  ""
    @State var showAlert: Bool =  false
    
    var body: some View {
        ScrollView {
            TextField("Type something here...", text: $textFieldText)
                .padding(.horizontal)
                .frame(height: 55)
                .background(Color(cgColor: CGColor(red: 240/255, green: 240/255, blue: 240/255, alpha: 1)))
                .cornerRadius(10)
            
            Button(action: addNewItem, label: {
                Text("Save".uppercased())
                    .foregroundColor(.white)
                    .font(.headline)
                    .frame(height: 55)
                    .frame(maxWidth: .infinity)
                    .background(Color.accentColor)
                    .cornerRadius(10)
            })
        }
        .padding(14)
        .navigationTitle("Add an item 🖋️")
        .alert(isPresented: $showAlert, content: getAlert)
    }
    
    func addNewItem() {
        if (!textIsAppropriate()) {
            return
        }
        
        listViewModel.addItem(title: textFieldText)
        presentationMode.wrappedValue.dismiss()
    }
    
    func textIsAppropriate() -> Bool {
        if(textFieldText.isEmpty) {
            alertTitle = "Please enter a valid item name."
            showAlert.toggle()
            return false
        }
        
        if (textFieldText.count <= 4){
            alertTitle = "Please enter a valid item name whit more than 4 characters."
            showAlert.toggle()
            return false
        }
        
        return true
    }
    
    func getAlert() -> Alert {
        return Alert(
            title: Text(alertTitle)
        )
    }
}

#Preview {
    NavigationView {
        AddView()
    }
    .environmentObject(ListViewModel())
}
