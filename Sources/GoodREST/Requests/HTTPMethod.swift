//
//  HTTPMethod.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

public enum HTTPMethod: String, Sendable {
    case get = "GET",
         post = "POST",
         put = "PUT",
         delete = "DELETE"
}
