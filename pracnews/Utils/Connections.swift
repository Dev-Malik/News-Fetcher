//
//  Connections.swift
//  pracnews
//
//  Created by DEV on 10/10/25.
//

import Network

final class Connectivity {
    static let shared = Connectivity()
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "connectivity-monitor")
    private var currentStatus: NWPath.Status = .requiresConnection

    private init() {
        monitor.pathUpdateHandler = { [weak self] path in
            self?.currentStatus = path.status
        }
        monitor.start(queue: queue)
    }

    var isConnected: Bool { currentStatus == .satisfied }
}
