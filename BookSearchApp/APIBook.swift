
import Foundation

struct OpenLibraryResponse: Codable {
    let docs: [APIBook]
}

struct APIBook: Codable, Identifiable {
    var id: String { key }
    let key: String
    let title: String
    let author_name: [String]?
    let publisher: [String]?
    let cover_i: Int?

    var authors: String {
        author_name?.joined(separator: ", ") ?? "Unknown Author"
    }
    
    var publisherName: String {
        publisher?.joined(separator: ", ") ?? "Unknown Publisher"
    }
    
    var coverURL: URL? {
        guard let cover_i = cover_i else { return nil }
        return URL(string: "https://covers.openlibrary.org/b/id/\(cover_i)-M.jpg")
    }

    private enum CodingKeys: String, CodingKey {
        case key, title, author_name, publisher, cover_i
    }
}
