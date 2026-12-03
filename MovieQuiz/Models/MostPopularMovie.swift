//
//  MostPopularMovie.swift
//  MovieQuiz
//
//  Created by Сергей Буйнов on 02.12.2026.
//

import Foundation

/// Модель популярного фильма, полученного от API.
struct MostPopularMovie: Codable {
    
    // MARK: - Properties
    
    /// Полное название фильма.
    let title: String
    
    /// Рейтинг фильма на IMDb.
    let rating: Float
    
    /// URL оригинального постера фильма.
    let imageURL: URL
    
    // MARK: - Computed Properties
    
    /// URL постера в улучшенном качестве (шириной 600px).
    var resizedImageURL: URL {
        let urlString = imageURL.absoluteString
        let imageUrlString = urlString.components(separatedBy: "._")[0] + "._V0_UX600_.jpg"
        
        guard let newURL = URL(string: imageUrlString) else {
            return imageURL
        }
        
        return newURL
    }
    
    // MARK: - CodingKeys
    
    private enum CodingKeys: String, CodingKey {
        case title = "fullTitle"
        case rating = "imDbRating"
        case imageURL = "image"
    }
}

