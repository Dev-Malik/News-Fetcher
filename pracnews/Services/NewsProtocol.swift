//
//  NewsProtocol.swift
//  pracnews
//
//  Created by DEV on 09/10/25.
//

import Foundation

protocol NewsServiceProtocol {
    func fetchTopHeadlines() async throws -> [Article]
}


