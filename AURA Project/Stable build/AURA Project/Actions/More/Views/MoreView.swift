import SwiftUI

struct MoreView: View {
    var body: some View {
        List {
            NavigationLink(destination: ResourcesView()) {
                Label("Resources", systemImage: "book")
            }
            NavigationLink(destination: NotebooksView()) {
                Label("Notebooks", systemImage: "note.text")
            }
        }
        .navigationTitle("More")
    }
}
