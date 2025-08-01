import SwiftUI

struct ResourcesView: View {
    var body: some View {
        List {
            NavigationLink(destination: NotebooksView()) {
                Label("Notebooks", systemImage: "book.closed")
            }
            NavigationLink(destination: ArchiveView()) {
                Label("Archive", systemImage: "archivebox")
            }
        }
        .navigationTitle("Resources")
        .scrollContentBackground(.hidden)
        .background(Color.white)
        .listStyle(.plain)
    }
}

struct ArchiveView: View {
    var body: some View {
        Text("Archive View")
            .font(.title)
            .padding()
    }
}
