import Foundation
import Combine

@MainActor
class SearchViewModel: ObservableObject {
    @Published var query = ""
    @Published var books: [Book] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let api = BookAPIService()
    
    func search() async {
        isLoading = true
        do {
            books = try await api.searchBooks(query: query)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
