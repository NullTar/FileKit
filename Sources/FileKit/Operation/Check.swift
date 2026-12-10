//
//  Check.swift
//  FileKit
//
//  Created by NullSilck on 2026/12/10.
//

import Foundation

public extension File {
    /// 检查指定路径是否存在。
    ///
    /// 用于判断指定 URL 对应的文件或目录是否存在
    ///
    /// - Parameter url: 待检查的文件或目录 URL
    ///
    /// - Returns: 如果路径存在则返回 `true`，否则返回 `false`
    static func check(_ url: URL) -> Bool {
        Manager.fileExists(atPath: url.path)
    }

    /// 检查指定路径是否为文件
    ///
    /// 通过文件系统判断路径是否存在且不是目录
    ///
    /// - Parameter url: 待检查的文件 URL
    ///
    /// - Returns: 如果路径存在且对应普通文件，则返回 `true`，否则返回 `false`
    static func isFile(_ url: URL) -> Bool {
        var isDirectory: ObjCBool = false
        let exists = Manager.fileExists(atPath: url.path, isDirectory: &isDirectory)
        return exists && !isDirectory.boolValue
    }

    /// 检查指定路径是否为目录
    ///
    /// 通过文件系统判断路径是否存在且为目录
    ///
    /// - Parameter url: 待检查的目录 URL
    ///
    /// - Returns: 如果路径存在且对应目录，则返回 `true`，否则返回 `false`
    static func isDirectory(_ url: URL) -> Bool {
        var isDirectory: ObjCBool = false
        let exists = Manager.fileExists(atPath: url.path, isDirectory: &isDirectory)
        return exists && isDirectory.boolValue
    }
}
