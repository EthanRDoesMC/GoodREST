//
//  GoodREST.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

import Foundation

/// A macro to automatically create and implement an ``Endpoint``, and optionally, its ``Endpoint/Response``, from a `func`, setting its method to GET.
@attached(peer, names: arbitrary)
@attached(body)
public macro GET(_ path: String) = #externalMacro(
    module: "GoodRESTMacros",
    type: "EndpointMacro"
)

/// A macro to automatically create and implement an ``Endpoint``, and optionally, its ``Endpoint/Response``, from a `func`, setting its method to POST.
@attached(peer, names: arbitrary)
@attached(body)
public macro POST(_ path: String) = #externalMacro(
    module: "GoodRESTMacros",
    type: "EndpointMacro"
)

/// A macro to automatically create and implement an ``Endpoint``, and optionally, its ``Endpoint/Response``, from a `func`, setting its method to PUT.
@attached(peer, names: arbitrary)
@attached(body)
public macro PUT(_ path: String) = #externalMacro(
    module: "GoodRESTMacros",
    type: "EndpointMacro"
)

/// A macro to automatically create and implement an ``Endpoint``, and optionally, its ``Endpoint/Response``, from a `func`, setting its method to DELETE.
@attached(peer, names: arbitrary)
@attached(body)
public macro DELETE(_ path: String) = #externalMacro(
    module: "GoodRESTMacros",
    type: "EndpointMacro"
)

/// A macro to build and attach a ``GoodRESTClient`` to a given struct, class, or actor, as syntactic sugar.
@attached(member, names: named(client))
public macro Client(_ type: any GoodRESTClient.Type) = #externalMacro(
    module: "GoodRESTMacros",
    type: "ClientMacro"
)
