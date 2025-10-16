//
//  DateFormat.swift
//  pracnews
//
//  Created by DEV on 10/10/25.
//

import Foundation

extension Date {
    func asDisplayString() -> String {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f.string(from: self)
    }
}
