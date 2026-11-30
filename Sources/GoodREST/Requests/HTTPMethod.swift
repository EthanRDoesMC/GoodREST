//
//  HTTPMethod.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

/// An enum that strongly types the different methods of REST.
///
/// I mean, what were you expecting here? :)
public enum HTTPMethod: String, Sendable {
    case get = "GET",
         post = "POST",
         put = "PUT",
         delete = "DELETE"
}
