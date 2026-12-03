//
//  NetworkClientProtocol.swift
//  MovieQuiz
//
//  Created by Сергей Буйнов on 02.12.2026.
//

import Foundation

/// Протокол выполнения сетевых запросов.
protocol NetworkClientProtocol {
    /// Выполняет сетевой запрос по указанному URL.
    func fetch(url: URL, handler: @escaping (Result<Data, Error>) -> Void)
}

