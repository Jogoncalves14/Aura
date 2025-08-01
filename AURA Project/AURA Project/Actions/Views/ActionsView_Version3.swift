import SwiftUI

struct ActionsView: View {
    @State private var actions: [String] = [
        "Review project proposal",
        "Send weekly report",
        "Organize files"
    ]
    @State private var showNewAction = false
    @State private var newActionText = ""

    var body: some View {
        NavigationView {
            List {
                ForEach(actions, id: \.self) { action in
                    Text(action)
                }
            }
            .navigationTitle("Actions")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showNewAction = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showNewAction) {
                VStack(spacing: 20) {
                    Text("New Action")
                        .font(.headline)
                    TextField("Action description", text: $newActionText)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                    Button("Add") {
                        if !newActionText.isEmpty {
                            actions.append(newActionText)
                            newActionText = ""
                            showNewAction = false
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    Button("Cancel") {
                        showNewAction = false
                        newActionText = ""
                    }
                    .foregroundColor(.red)
                }
                .padding()
            }
        }
    }
}