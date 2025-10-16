//
//  LocalStore.swift
//  pracnews
//
//  Created by DEV on 10/10/25.
//

import Foundation

final class LocalNewsStore {
    private let cacheKey = "cached_articles_v1"
    private let bookmarksKey = "bookmarked_articles_v1"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init() {
        decoder.dateDecodingStrategy = .iso8601
        encoder.dateEncodingStrategy = .iso8601
    }

    func saveCachedArticles(_ articles: [Article]) {
        do {
            let data = try encoder.encode(articles)
            UserDefaults.standard.set(data, forKey: cacheKey)
            print("Successfully saved \(articles.count) articles to cache")
        } catch {
            print("Failed to encode articles: \(error)")
        }
    }
    func loadCachedArticles() -> [Article] {
        guard let data = UserDefaults.standard.data(forKey: cacheKey) else { 
            print("No cached data found")
            return [] 
        }
        do {
            let articles = try decoder.decode([Article].self, from: data)
            return articles
        } catch {
            print("Failed to decode cached articles: \(error)")
            return []
        }
    }
    
    func loadBookmarks() -> [Article] {
        guard let data = UserDefaults.standard.data(forKey: bookmarksKey),
              let articles = try? decoder.decode([Article].self, from: data) else { return [] }
        return articles
    }
    func saveBookmarks(_ list: [Article]) {
        guard let data = try? encoder.encode(list) else { return }
        UserDefaults.standard.set(data, forKey: bookmarksKey)
    }
    func addBookmark(_ article: Article) {
        var list = loadBookmarks()
        if !list.contains(where: { $0.id == article.id }) {
            list.insert(article, at: 0)
            saveBookmarks(list)
        }
    }
    func removeBookmark(_ article: Article) {
        var list = loadBookmarks()
        list.removeAll { $0.id == article.id }
        saveBookmarks(list)
    }
    func isBookmarked(_ article: Article) -> Bool {
        print(article)
        return loadBookmarks().contains(where: { $0.id == article.id })
    }
    
    func clearCache() {
        UserDefaults.standard.removeObject(forKey: cacheKey)
        UserDefaults.standard.removeObject(forKey: bookmarksKey)
        print("Cache cleared")
    }
}
