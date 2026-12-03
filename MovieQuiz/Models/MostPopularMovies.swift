//
//  MostPopularMovies.swift
//  MovieQuiz
//
//  Created by Сергей Буйнов on 30.11.2026.
//

import Foundation

/// Модель ответа API со списком популярных фильмов.
struct MostPopularMovies: Codable {
    
    /// Сообщение об ошибке, полученное от сервера.
    let errorMessage: String?
    
    /// Список популярных фильмов.
    let items: [MostPopularMovie]
}



