//
//  MoviesLoading.swift
//  MovieQuiz
//
//  Created by Сергей Буйнов on 30.11.2026.
//

import Foundation

protocol MoviesLoading {
    func loadMovies(handler: @escaping (Result<MostPopularMovies, Error>) -> Void)
}
