//
//  Articles.swift
//  pracnews
//
//  Created by DEV on 09/10/25.
//

import Foundation

struct Article: Identifiable, Codable, Equatable{
    let id: String
    let title: String
    let description: String
    let content: String
    let author: String?
    let sourceName: String?
    let publishedAt: Date?
    let url: String?
    var isBookMarked: Bool = false
    
}
