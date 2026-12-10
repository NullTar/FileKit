//
//  Status.swift
//  FileKit
//
//  Created by NullSilck on 2026/12/10.
//

import Foundation

/// 文件操作结果的状态定义
public extension File.Response {
    enum Status {
        /// 操作成功
        case success
        /// 文件操作失败
        ///
        /// - Parameters:
        ///   - error: 操作过程中发生的错误
        ///   - url: 发生错误时对应的文件 URL，可以为 `nil`
        case failed(Error, URL?)
    }
}
