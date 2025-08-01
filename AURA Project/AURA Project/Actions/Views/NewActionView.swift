import SwiftUI

struct NewActionView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var actionText: String = ""

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Text("Create New Action")
                    .font(.title2)
                    .bold()
                TextField("Action description", text: $actionText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)
                Button("Add") {
                    // Handle saving the new action here
                    presentationMode.wrappedValue.dismiss()
                }
                .buttonStyle(.borderedProminent)
                .disabled(actionText.trimmingCharacters(in: .whitespaces).isEmpty)
                Button("Cancel") {
                    presentationMode.wrappedValue.dismiss()
                }
                .foregroundColor(.red)
            }
            .padding()
            .navigationTitle("New Action")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}