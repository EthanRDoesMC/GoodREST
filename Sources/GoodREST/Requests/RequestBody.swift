//
//  RequestBody.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

import Foundation

public enum RequestBody: Sendable {
    case jsonStruct(any Encodable & Sendable),
         json(JsonObject),
         multipart(@Sendable () -> [MultipartField]),
         data(Data, contentType: String),
         none

    public static func multipart(
        @MultipartBuilder parts: @escaping @Sendable () -> [MultipartField]
    ) -> RequestBody {
        .multipart(parts)
    }
}
