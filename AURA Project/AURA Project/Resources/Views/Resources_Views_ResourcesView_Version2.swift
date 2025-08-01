import SwiftUI

struct ResourcesView: View {
    var body: some View {
        List {
            NavigationLink(destination: NotebooksView()) {
                Label {
                    Text("Notebooks")
                } icon: {
                    Image(systemName: "book.closed")
                        .foregroundColor(.accentColor) // Makes the icon blue
                }
            }
            NavigationLink(destination: ArchiveView()) {
                Label {
                    Text("Archive")
                } icon: {
                    Image(systemName: "archivebox")
                        .foregroundColor(.accentColor) // Makes the icon blue
                }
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
