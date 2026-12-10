//
//  File.swift
//  FileKit
//
//  Created by NullSilck on 2026/11/18.
//

import Foundation

/// 文件管理工具集合
///
/// 提供文件管理相关的默认实例和错误类型别名, 便于统一访问文件系统操作及其错误处理
public enum File {
    /// Foundation 提供的默认文件管理器实例
    ///
    /// 用于执行文件和目录的创建、读取、移动、复制及删除等操作
    static var Manager: FileManager {
        FileManager.default
    }

    /// 文件操作错误类型
    typealias E = File.FileError
}
