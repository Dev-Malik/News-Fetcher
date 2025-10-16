//
//  ListView.swift
//  pracnews
//
//  Created by DEV on 09/10/25.
//

import SwiftUI

struct ArticlesListView: View {
    @StateObject private var viewModel: ArticleViewModel
    
        init() {
            _viewModel = StateObject(wrappedValue: ArticleViewModel(repository: DIContainer.shared.repo))
        }

        var body: some View {
            NavigationView {
                List {
                    if viewModel.isLoading {
                        HStack {
                            Spacer()
                            ProgressView()
                            Spacer()
                        }
                    } else {
                        ForEach(Array(viewModel.articles.enumerated()), id: \.offset) { idx, article in
                            ArticleRowView(
                                article: article,
                                isBookmarked: viewModel.isBookmarked(article),
                                onToggleBookmark: { viewModel.toggleBookmark(article,idx:idx) },
                                viewModel: viewModel
                            )
                        }
                    }
                }
                .listStyle(PlainListStyle())
                .searchable(text: $viewModel.query, prompt: "Search headlines")
                .onChange(of: viewModel.query) { _ in
                    viewModel.search()
                }
                .navigationTitle("News")
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: { Task{await viewModel.load(forceRefresh: true) }}) {
                            Image(systemName: "arrow.clockwise")
                        }
                    }
                }
                .refreshable {
                    await viewModel.load(forceRefresh: true)
                }
                .onAppear {
                    Task{
                        await viewModel.load()
                    }
                }
            }
        }
}
