//
//  MultipartField.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

import Foundation

public enum MultipartField: Sendable {
    case text(name: String, value: String),
         data(name: String, filename: String, contentType: String, data: Data)

    nonisolated func encode(boundary: String) -> Data {
        switch self {
        case .text(let name, let value):
            let content: String = "--\(boundary)\r\n"
            + "Content-Disposition: form-data; name=\"\(name)\"\r\n"
            + "Content-Type: text/plain; charset=UTF-8\r\n"
            + "\r\n"
            + "\(value)\r\n"
            return Data(content.utf8)
        case .data(let name, let filename, let contentType, let data):
            let preamble: String = "--\(boundary)\r\n"
            + "Content-Disposition: form-data; name=\"\(name)\"; filename=\"\(filename)\"\r\n"
            + "Content-Type: \(contentType)\r\n"
            + "\r\n"
            return Data(preamble.utf8) + data + Data("\r\n".utf8)
        }
    }
}

public typealias MultipartBuilder = CollectionBuilder<MultipartField>

public extension Array where Element == MultipartField {
    nonisolated nonmutating func buildMultipartForm(boundary: String = UUID().uuidString) -> Data {
        reduce(into: Data()) { $0 += $1.encode(boundary: boundary) } + Data("--\(boundary)--\r\n".utf8)
    }
}
