//
//  MoviesLoader.swift
//  MovieQuiz
//
//  Created by Сергей Буйнов on 30.11.2026.
//

import Foundation

struct MoviesLoader: MoviesLoaderProtocol {
    // MARK: - NetworkClient
    private let networkClient: NetworkClientProtocol
    
    init(networkClient: NetworkClientProtocol = NetworkClient()) {
        self.networkClient = networkClient
    }
    
    // MARK: - URL
    private var mostPopularMoviesUrl: URL {
        guard let url = URL(string: "https://tv-api.com/api/top-250-movies?apikey=juv0ohccyeycmvbwn4du") else {
            preconditionFailure("Unable to construct mostPopularMoviesUrl")
        }
        return url
    }
    
    func loadMovies(handler: @escaping (Result<MostPopularMovies, Error>) -> Void) {
        networkClient.fetch(url: mostPopularMoviesUrl) { result in
            switch result {
            case .success(let data):
                do {
                    let mostPopularMovies = try JSONDecoder().decode(MostPopularMovies.self, from: data)
                    
                    // Проверяем, не вернул ли API текст ошибки в теле ответа
                    if let errorMessage = mostPopularMovies.errorMessage, !errorMessage.isEmpty {
                        handler(.failure(NetworkError.apiError(errorMessage)))
                        return
                    }
                    
                    handler(.success(mostPopularMovies))
                } catch {
                    handler(.failure(error))
                }
            case .failure(let error):
                handler(.failure(error))
            }
        }
    }
}
