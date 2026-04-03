import Foundation

class BookAPIService {
    
    func searchBooks(query: String) async throws -> [Book] {
        let urlString = "https://openlibrary.org/search.json?q=\(query)"
        guard let url = URL(string: urlString) else { return [] }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let decoded = try JSONDecoder().decode(OpenLibraryResponse.self, from: data)
        
        return decoded.docs.map {
            Book(
                id: $0.key,
                title: $0.title,
                authors: $0.author_name ?? [],
                publisher: $0.publisher?.first,
                coverURL: nil,
                description: nil
            )
        }
    }
}
