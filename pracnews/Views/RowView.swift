//
//  RowView.swift
//  pracnews
//
//  Created by DEV on 09/10/25.
//

import SwiftUI

struct ArticleRowView: View {
    let article: Article
    let isBookmarked: Bool
    let onToggleBookmark: () -> Void
    let viewModel: ArticleViewModel
    
    var body: some View {
        HStack(alignment: .top) {
            NavigationLink(destination: ArticleDetailView(article: article, viewModel: viewModel)) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(article.title)
                        .font(.headline)
                    if !article.description.isEmpty {
                        Text(article.description)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(2)
                    }
                    
                    HStack(spacing: 8) {
                        Text(article.author ?? "")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .opacity(article.author == nil ? 0 : 1)
                        
                        if let date = article.publishedAt {
                            Text(date.asDisplayString())
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            
            Spacer()
            
            Button(action: onToggleBookmark) {
                Image(systemName: isBookmarked ? "bookmark.fill" : "bookmark")
                    .imageScale(.large)
                    .symbolRenderingMode(.hierarchical)
                    .foregroundStyle(isBookmarked ? .blue : .secondary)
                    .padding(.leading, 6)
            }
            .buttonStyle(.borderless)
            .accessibilityLabel(isBookmarked ? "Remove bookmark" : "Add bookmark")
        }
        .padding(.vertical, 6)
    }
}
