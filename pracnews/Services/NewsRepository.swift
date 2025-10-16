//
//  NewsRepository.swift
//  pracnews
//
//  Created by DEV on 10/10/25.
//

import Foundation

final class NewsRepository: NewsRepositoryProtocol {
    private let network: NewsServiceProtocol
    private let store: LocalNewsStore
    private let connectivity: Connectivity

    init(network: NewsServiceProtocol, store: LocalNewsStore = .init(), connectivity: Connectivity = .shared) {
        self.network = network
        self.store = store
        self.connectivity = connectivity
    }

    func fetchTopHeadlines(forceRefresh: Bool = false) async -> [Article] {
        if connectivity.isConnected {
            do {
                let remote = try await network.fetchTopHeadlines()
                store.saveCachedArticles(remote)
                return remote
            } catch {
                return store.loadCachedArticles()
            }
        } else {
            return store.loadCachedArticles()
        }
    }

    func searchLocal(query: String) async -> [Article] {
        let local = store.loadCachedArticles()
        guard !query.isEmpty else { return local }
        let filtered = local.filter {
            $0.title.localizedCaseInsensitiveContains(query) ||
            $0.description.localizedCaseInsensitiveContains(query) ||
            $0.content.localizedCaseInsensitiveContains(query)
        }
        print("Filtered results count: \(filtered.count)")
        return filtered
    }

    // bookmarks
    func bookmark(_ article: Article) { store.addBookmark(article) }
    func unbookmark(_ article: Article) { store.removeBookmark(article) }
    func isBookmarked(_ article: Article) -> Bool {
        store.isBookmarked(article)
    }
    func allBookmarks() -> [Article] { store.loadBookmarks() }
}
