//
//  Delete.swift
//  FileKit
//
//  Created by NullSilck on 2026/12/10.
//

import Foundation

public extension File {
    /// 删除指定路径的文件或目录
    ///
    /// 删除前会检查 URL 是否有效以及目标路径是否存在
    /// 如果目标路径不存在，则返回对应错误
    ///
    /// - Parameter url: 需要删除的文件或目录 URL，可以为 `nil`
    ///
    /// - Returns: 文件操作结果
    ///   - `.success`: 文件或目录删除成功
    ///   - `.failed`: 删除过程中发生错误，并返回错误信息及对应 URL
    ///
    /// - Note:
    ///   - 如果 URL 为 `nil`，返回参数错误
    ///   - 如果目标路径不存在，返回路径不存在相关错误
    ///   - 支持删除文件及目录
    static func delete(path url: URL?) -> File.Response {
        guard let url = url else {
            return .failed(E.parameterError)
        }
        guard File.check(url) else {
            return .failed(E.notFound, url)
        }
        do {
            try Manager.removeItem(at: url)
            return .success
        } catch {
            return .failed(error, url)
        }
    }
}
