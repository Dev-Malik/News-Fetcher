//
//  NewsService.swift
//  pracnews
//
//  Created by DEV on 09/10/25.
//

import Foundation

final class NewsService: NewsServiceProtocol {
    private let session: URLSession
    private let apiKey: String
    
    init(apiKey: String = APIKeys.newsAPIkey, session: URLSession = .shared) {
        self.apiKey = apiKey
        self.session = session
    }
    
    func fetchTopHeadlines() async throws -> [Article] {
        guard let url = URL(string: "https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=\(apiKey)") else {
            return []
        }
        
        let (data, response) = try await session.data(from: url)
        
        guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
            return []
        }
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        let apiResponse = try decoder.decode(NewsAPIResponse.self, from: data)
        return apiResponse.articles.map { $0.toArticle() }
    }
}
