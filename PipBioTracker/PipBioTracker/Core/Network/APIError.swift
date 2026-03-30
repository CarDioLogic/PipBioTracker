//
//  APIError.swift
//  PipBioTracker
//
//  Created by Joao.Silva.1m on 2026-03-07.
//

import Foundation

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
    case network(Error)
}
