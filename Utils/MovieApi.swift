import Foundation

class MovieApi {
    static let BASE_URL = "https://www.omdbapi.com/"
    // Introduce aquí tu clave personal de OMDb.
    static let API_KEY = "90dc5b72"

    static func searchMoviesByName(_ query: String) async -> [MovieDto] {
        guard var components = URLComponents(string: BASE_URL) else { return [] }
        components.queryItems = [
            URLQueryItem(name: "apikey", value: API_KEY),
            URLQueryItem(name: "s", value: query),
            URLQueryItem(name: "type", value: "movie")
        ]
        guard let url = components.url else { return [] }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let result = try JSONDecoder().decode(MovieListDto.self, from: data)
            return result.Search ?? []
        } catch {
            print("Error al buscar películas: \(error)")
            return []
        }
    }

    static func getMovieById(_ id: String) async -> MovieDetailDto? {
        guard var components = URLComponents(string: BASE_URL) else { return nil }
        components.queryItems = [
            URLQueryItem(name: "apikey", value: API_KEY),
            URLQueryItem(name: "i", value: id),
            URLQueryItem(name: "plot", value: "full")
        ]
        guard let url = components.url else { return nil }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            return try JSONDecoder().decode(MovieDetailDto.self, from: data)
        } catch {
            print("Error al cargar el detalle: \(error)")
            return nil
        }
    }
}
