
import Foundation

struct MovieDto: Decodable {
    let imdbID: String
    let title: String
    let year: String
    let poster: String
    let type: String

    enum CodingKeys: String, CodingKey {
        case imdbID
        case title = "Title"
        case year = "Year"
        case poster = "Poster"
        case type = "Type"
    }
}

struct MovieListDto: Decodable {
    let Search: [MovieDto]?
    let totalResults: String?
    let Response: String
    let Error: String?
}

struct MovieDetailDto: Decodable {
    let imdbID: String
    let title: String
    let year: String
    let rated: String
    let released: String
    let runtime: String
    let genre: String
    let director: String
    let actors: String
    let plot: String
    let poster: String
    let imdbRating: String

    enum CodingKeys: String, CodingKey {
        case imdbID
        case title = "Title"
        case year = "Year"
        case rated = "Rated"
        case released = "Released"
        case runtime = "Runtime"
        case genre = "Genre"
        case director = "Director"
        case actors = "Actors"
        case plot = "Plot"
        case poster = "Poster"
        case imdbRating
    }
}

