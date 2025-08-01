import SwiftUI

struct QuickAddActionView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var name: String = ""
    @State private var details: String = ""
    @State private var showAlert = false

    // Closure to handle the addition of a new action
    var onAdd: (Action) -> Void

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Action Details")) {
                    TextField("Name", text: $name)
                        .autocapitalization(.sentences)
                    TextField("Details/Notes (optional)", text: $details)
                }
            }
            .navigationBarTitle("Quick Add Action", displayMode: .inline)
            .navigationBarItems(
                leading: Button("Cancel") {
                    presentationMode.wrappedValue.dismiss()
                },
                trailing: Button("Add") {
                    if name.trimmingCharacters(in: .whitespaces).isEmpty {
                        showAlert = true
                    } else {
                        let newAction = Action(
                            name: name,
                            details: details.isEmpty ? nil : details,
                            createdAt: Date(), status: .inbox
                        )
                        onAdd(newAction)
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
            )
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("Missing Name"),
                    message: Text("Please enter a name for the action."),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
}
