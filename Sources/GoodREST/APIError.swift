//
//  APIError.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

import Foundation

public enum APIError: Error, Equatable {
    case invalidURL,
         missingData,
         badResponse,
         loggedOut,
         code(code: Int)
}
