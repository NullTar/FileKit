//
//  Make.swift
//  FileKit
//
//  Created by NullSilck on 2026/12/10.
//

import Foundation

public extension File {
    /// 在指定路径创建目录
    ///
    /// 如果目标目录不存在，则自动创建目录及其所有必要的中间目录
    /// 如果目录已经存在，则不会重复创建
    ///
    /// - Parameter directory: 需要创建的目录 URL
    ///
    /// - Returns: 文件操作结果
    ///   - `.success`: 目录创建成功或目录已存在
    ///   - `.failed`: 创建目录过程中发生错误，并返回错误信息及对应 URL
    static func create(path directory: URL) -> File.Response {
        do {
            if !File.isDirectory(directory) {
                try Manager.createDirectory(at: directory, withIntermediateDirectories: true)
            }
            return .success
        } catch {
            return .failed(error, directory)
        }
    }

    /// 将数据写入指定文件
    ///
    /// 写入前会自动创建目标文件所在的父目录
    /// 支持控制是否覆盖已经存在的文件，并使用原子写入方式保证文件写入的完整性
    ///
    /// - Parameters:
    ///   - data: 需要写入文件的数据
    ///   - url: 目标文件 URL
    ///   - overwrite: 是否允许覆盖已存在的文件，默认为 `true`
    ///
    /// - Returns: 文件操作结果
    ///   - `.success`: 数据写入成功
    ///   - `.failed`: 写入过程中发生错误，并返回错误信息及对应 URL
    ///
    /// - Note:
    ///   - 如果父目录不存在，会自动创建
    ///   - 当 `overwrite` 为 `false` 且目标文件已存在时，返回文件已存在错误
    ///   - 使用 `.atomic` 选项执行原子写入，避免写入过程中产生不完整文件
    static func write(_ data: Data, to url: URL, overwrite: Bool = true) -> File.Response {
        let response = File.create(path: url.deletingLastPathComponent())
        guard response.isSuccess else {
            return response
        }
        do {
            if !overwrite, Manager.fileExists(atPath: url.path) {
                return .failed(E.fileExistsAndNotAllowdOverwite, url)
            }
            try data.write(to: url, options: .atomic)
            return .success
        } catch {
            return .failed(error, url)
        }
    }
}
