# ``GoodREST``

A straightforward, one-size-fits-most implementation of REST for Swift that focuses on getting you up and running instead of reinventing the wheel.

## Overview

GoodREST is an architecture *around* networking and not necessarily a networking package. You can customize a lot and it doesn't really do anything you couldn't do from scratch in about half an hour with some clever thinking. The main reason it exists is so that you don't have to make it yourself. With that in mind, the features of GoodREST focus on providing stuff *you'd probably have to write anyway* (or that you wish you had the time to do so).

GoodREST has two main protocols: ``GoodRESTClient-protocol`` and ``Endpoint-protocol``. You generally write one client per API and one Endpoint per... endpoint. Each endpoint has at least a path, a method, and an associated response type. You pass an instance of your Endpoint into your client's send function, and (because it's try-await) you either throw or you get the response body decoded into your response type.

GoodREST also comes with some utilities you might find handy:
- ``MultipartField``: a ready-to-go implementation of `form/multipart`! Why on EARTH no one does it this way is beyond me. Some day I'd like to handle some kind of file streaming with this, but gosh this is just the best way to do Multipart.
- ``JsonObject``: Set your Response type to this and get strongly-typed JSON back :)
- ``CollectionBuilder``: A generic result builder for arrays that's used to make writing arrays as computed properties a whole lot nicer. This is particuarly useful for query items, multipart forms, and JsonObject!

## Macros

GoodREST's *macros* are largely inspired by my encounter with Retrofit. Retrofit is awesome and is about the only thing that took me by surprise while I learned Kotlin. Kotlin can be full of pitfalls, but Retrofit just works. I am honestly surprised that Swift doesn't have an equivalent. I mean, okay, sure, Alamofire exists... who uses AF anymore though? It's completely over-the-top for most purposes.

Papyrus is the closest analogue to GoodREST, but it hasn't gotten an update in a while. Plus, Papyrus is more focused on macros. GoodREST is a system I was already using, with macros around it. You can use GoodREST without macros and it's still quite expressive.

GoodREST's macros are still in development. Swift Macros don't quiiiite let us do what Retrofit can do, but there's some clever tricks we can still pull. But please note that these are not the main focus of GoodREST.

## Topics

### <!--@START_MENU_TOKEN@-->Group<!--@END_MENU_TOKEN@-->

- <!--@START_MENU_TOKEN@-->``Symbol``<!--@END_MENU_TOKEN@-->
