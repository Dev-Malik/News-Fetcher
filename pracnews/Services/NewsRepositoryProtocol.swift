//
//  NewsRepositoryProtocol.swift
//  pracnews
//
//  Created by DEV on 12/10/25.
//

protocol NewsRepositoryProtocol {
    func fetchTopHeadlines(forceRefresh: Bool) async -> [Article]
    func searchLocal(query: String) async -> [Article]
    func bookmark(_ article: Article)
    func unbookmark(_ article: Article)
    func isBookmarked(_ article: Article) -> Bool
    func allBookmarks() -> [Article]
}
