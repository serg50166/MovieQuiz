//
//  NetworkClient.swift
//  MovieQuiz
//
//  Created by Сергей Буйнов on 28.11.2026.
//

import Foundation

struct NetworkClient: NetworkClientProtocol {
    func fetch(url: URL, handler: @escaping (Result<Data, Error>) -> Void) {
        let request = URLRequest(url: url)
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                handler(.failure(error))
                return
            }
            
            guard let response = response as? HTTPURLResponse else {
                handler(.failure(NetworkError.invalidResponse))
                return
            }
            
            guard (200..<300).contains(response.statusCode) else {
                handler(.failure(NetworkError.httpStatusCode(response.statusCode)))
                return
            }
            
            guard let data = data else {
                handler(.failure(NetworkError.noData))
                return
            }
            
            handler(.success(data))
        }
        
        task.resume()
    }
}

