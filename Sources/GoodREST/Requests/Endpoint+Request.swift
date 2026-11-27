//
//  Endpoint+Request.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/27/26.
//

import Foundation

public extension Endpoint {
    func buildRequest(baseURL: URL?) throws -> URLRequest {
        guard let url = URL(string: path, relativeTo: baseURL) else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        headers?.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        switch body {
        case .json(let fields):
            request.httpBody = try JSONEncoder().encode(fields)
            request.setValue("application/json",
                             forHTTPHeaderField: "Content-Type")
        case .jsonStruct(let encodable):
            request.httpBody = try JSONEncoder().encode(encodable)
            request.setValue("application/json",
                             forHTTPHeaderField: "Content-Type")
        case .multipart(let fields):
            let boundary = UUID().uuidString
            request.httpBody = fields().buildMultipartForm(boundary: boundary)
            request.setValue("multipart/form-data; boundary=\(boundary)",
                             forHTTPHeaderField: "Content-Type")
        case .data(let data, let contentType):
            request.httpBody = data
            request.setValue(contentType,
                             forHTTPHeaderField: "Content-Type")
        case .none:
            request.setValue("application/x-www-form-urlencoded",
                             forHTTPHeaderField: "Content-Type")
        }

        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: true) else {
            throw APIError.invalidURL
        }
        components.queryItems = queryItems
        if case .none = body, case .post = method {
            let encodedItems = queryItems?.map { item in
                let encodedValue = item.value?
                    .addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)?
                    .replacingOccurrences(of: ";", with: "%3B")
                    .replacingOccurrences(of: "+", with: "%2B")
                    .replacingOccurrences(of: "&", with: "%26")
                return URLQueryItem(name: item.name, value: encodedValue)
            }
            components.percentEncodedQueryItems = encodedItems
            request.httpBody = components.percentEncodedQuery?.data(using: .utf8)
            components.queryItems = nil
        }

        request.url = components.url
        return request
    }
}
