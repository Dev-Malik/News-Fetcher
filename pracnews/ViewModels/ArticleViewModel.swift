//
//  ArticleViewModel.swift
//  pracnews
//
//  Created by DEV on 09/10/25.
//

import Foundation

@MainActor
final class ArticleViewModel: ObservableObject {
    @Published var articles: [Article] = []
    @Published var isLoading: Bool = false
    @Published private(set) var bookmarks: [Article] = []
    @Published var query: String = ""
    
    private let repository: NewsRepositoryProtocol
    
    init(repository: NewsRepositoryProtocol) {
            self.repository = repository
        }
    
    func load(forceRefresh: Bool = false) async{
        isLoading = true
        
        let result = await repository.fetchTopHeadlines(forceRefresh: forceRefresh)
        articles = result
        isLoading = false
        
    }
    
    func search() {
        Task {
            if self.articles.isEmpty && !self.isLoading {
                         await self.load()
                    }
            if self.query.isEmpty {
                self.articles = await self.repository.fetchTopHeadlines(forceRefresh: false)
            } else {
                self.articles = await self.repository.searchLocal(query: self.query)
            }
        }
    }
    func toggleBookmark(_ article: Article, idx: Int) {
        if repository.isBookmarked(article) {
            repository.unbookmark(article)
            var newArticle = articles[idx]
            newArticle.isBookMarked = false
            articles[idx] = newArticle
        } else {
            repository.bookmark(article)
            var newArticle = articles[idx]
            newArticle.isBookMarked = true
            articles[idx] = newArticle
        }
        bookmarks = repository.allBookmarks()
    }
    
    func isBookmarked(_ article: Article) -> Bool {
        
        print("Bookmarked successfully:")
        return repository.isBookmarked(article)
    }
    
    func allBookmarks() -> [Article] {
        repository.allBookmarks()
    }
    
    
    func refresh() {
        Task{
            await load()
        }
    }
}
