//
//  APIResponse.swift
//  pracnews
//
//  Created by DEV on 09/10/25.
//

import Foundation

struct NewsAPIResponse: Codable {
    let status: String
    let totalResults: Int?
    let articles: [NewsAPIArticle]
}

struct NewsAPIArticle: Codable {
    struct Source: Codable {
        let id: String?
        let name: String?
    }
    let source: Source?
    let author: String?
    let title: String?
    let description: String?
    let url: String?
    let urlToImage: String?
    let publishedAt: Date?
    let content: String?
    
    func toArticle() -> Article {
        let articleUrl = url ?? ""
        let stableId = articleUrl.isEmpty ? UUID().uuidString : articleUrl
        return Article(id: stableId,
                      title: title ?? "No Title",
                      description: description ?? "",
                      content: content ?? "",
                      author: author,
                      sourceName: source?.name,
                      publishedAt: publishedAt,
                      url: articleUrl)
    }
}
