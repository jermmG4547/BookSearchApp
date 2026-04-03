import SwiftUI

struct SearchView: View {
    @StateObject var vm = SearchViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                TextField("Search books...", text: $vm.query)
                    .textFieldStyle(.roundedBorder)
                
                Button("Search") {
                    Task {
                        await vm.search()
                    }
                }
                
                List(vm.books) { book in
                    Text(book.title)
                }
            }
            .padding()
            .navigationTitle("Search")
        }
    }
}
