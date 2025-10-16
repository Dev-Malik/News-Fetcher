//
//  DI.swift
//  pracnews
//
//  Created by DEV on 13/10/25.
//

import Foundation

final class DIContainer {
    static let shared = DIContainer()
    
    private(set) lazy var network: NewsServiceProtocol = NewsService()
    
    private(set) lazy var store = LocalNewsStore()
    
    private(set) lazy var repo: NewsRepositoryProtocol = NewsRepository(network: network, store: store)
    
}
