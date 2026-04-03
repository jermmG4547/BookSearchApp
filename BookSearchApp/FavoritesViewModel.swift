import Foundation
import CoreData
import Combine

class FavoritesViewModel: ObservableObject {
    @Published var favorites: [BookEntity] = []
    
    let context = PersistenceController.shared.container.viewContext
    
    func fetchFavorites() {
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        favorites = (try? context.fetch(request)) ?? []
    }
    
    func addFavorite(book: Book) {
        let entity = BookEntity(context: context)
        entity.id = book.id
        entity.title = book.title
        
        save()
    }
    
    func deleteFavorite(_ book: BookEntity) {
        context.delete(book)
        save()
    }
    
    private func save() {
        try? context.save()
        fetchFavorites()
    }
}
