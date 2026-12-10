//
//  Configuration.swift
//  FileKit
//
//  Created by NullSilck on 2026/11/18.
//

import Foundation
import Synchronization

public enum FileConfiguration {
    private static let loggerStorage = LoggerStorage()

    public static var logger: (any FileLogging.Type)? {
        get {
            loggerStorage.get()
        }
        set {
            loggerStorage.set(newValue)
        }
    }
}

private final class LoggerStorage: @unchecked Sendable {
    private let lock = NSLock()
    private var logger: (any FileLogging.Type)?

    func get() -> (any FileLogging.Type)? {
        lock.lock()
        defer { lock.unlock() }
        return logger
    }

    func set(_ logger: (any FileLogging.Type)?) {
        lock.lock()
        defer { lock.unlock() }
        self.logger = logger
    }
}
