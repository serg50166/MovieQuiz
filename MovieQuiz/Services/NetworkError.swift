//
//  NetworkError.swift
//  MovieQuiz
//
//  Created by Сергей Буйнов on 02.12.2026.
//

import Foundation

enum NetworkError: Error {
    case invalidResponse
    case httpStatusCode(Int)
    case noData
    case apiError(String)
}

