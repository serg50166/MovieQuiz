//
//  MoviesLoaderProtocol.swift
//  MovieQuiz
//
//  Created by Сергей Буйнов on 02.12.2026.
//

import Foundation

/// Протокол загрузки списка популярных фильмов.
protocol MoviesLoaderProtocol {
    /// Загружает список популярных фильмов с сервера.
    func loadMovies(handler: @escaping (Result<MostPopularMovies, Error>) -> Void)
}

