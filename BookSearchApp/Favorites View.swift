import SwiftUI
import CoreData

struct FavoritesView: View {
    @StateObject var vm = FavoritesViewModel()
    
    var body: some View {
        NavigationView {
            List {
                ForEach(vm.favorites, id: \.self) { book in
                    VStack(alignment: .leading) {
                        Text(book.title ?? "Unknown Title")
                            .font(.headline)
                    }
                }
                .onDelete(perform: deleteBook)
            }
            .navigationTitle("Favorites")
            .onAppear {
                vm.fetchFavorites()
            }
        }
    }
    
    private func deleteBook(at offsets: IndexSet) {
        offsets.map { vm.favorites[$0] }.forEach(vm.deleteFavorite)
    }
}
