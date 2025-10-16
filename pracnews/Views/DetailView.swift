//
//  DetailView.swift
//  pracnews
//
//  Created by DEV on 09/10/25.
//

import SwiftUI

struct ArticleDetailView: View {
    let article: Article
    @ObservedObject var viewModel: ArticleViewModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(article.title)
                    .font(.title)
                    .fontWeight(.bold)
                
                if !article.description.isEmpty {
                    Text(article.description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                if !article.content.isEmpty {
                    Text(article.content)
                        .padding(.top, 8)
                }
                
                HStack {
                    Spacer()
                    Button {
                        viewModel.toggleBookmark(article,idx: 0)
                    } label: {
                        Label(
                            viewModel.isBookmarked(article) ? "Remove Bookmark" : "Add Bookmark",
                            systemImage: viewModel.isBookmarked(article) ? "bookmark.fill" : "bookmark"
                        )
                    }
                    .padding(.top)
                    Spacer()
                }
            }
            .padding()
        }
        .navigationTitle("Article")
        .navigationBarTitleDisplayMode(.inline)
    }
}
