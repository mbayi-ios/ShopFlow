//
//  APIClient.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 29/11/2026.
//

/*
 1. What is APIClient?
 - imagine your iOS applcation wants to get a list of products from
 https://dummyjson.com/products
 
 your application needs someone responsible for communicating with that API
 
 That is what APIClient Does
 - Think of it as a person whose job is to
 1. Know the api address
 2. send requests to the API
 3. Receive responses
 4. Check whether the response is successful
 5. Convert the JSON response into swift Object
 
 in simple terms, API is responsible for communicating with the server
 */

import Foundation

/*
 What is Foundation:
 Foundation is a swift framework that provides basic functionality for applcation
 
 For example, it gives us access to
 1. URL - Working with URLS
 2. URLRequest - Creating HTTP requests
 3. URLSession - Communicating with servers
 4. JSONDecoder - Converting JSOn into Swift Objects
 5. Data - Working with raw data
 
 Without foundation, we dont have access to this tools.
 */

 /// ceating our API Struct: this is a way of grouping related properties and functions
struct APIClient {
    
    /// This is apple's networking tool : It is responsible for sending HTTP requests and receiving responses
    /// Think of it as the vehicle we use to communicate with the server
    private let session: URLSession

    /// This stores the main address of our API
    private let baseURL: URL
    
    
    /// Undestanding the init()
    /// An initializer is responsible for creating and configuring an instance of a struct or class
    /// Parameter1: session: URLSession = .shared -> We are saying, give me a URLSession, if nobody provides one, use apple's shared URLSession
    ///  Parameter2: baseURL: URL = URL(string: "https://dummyjson.com")! -> We are saying, if nobody provides one, use dummyjson.com
     init(session: URLSession = .shared, baseURL: URL = URL(string: "https://dummyjson.com")!) {
        self.session = session
        self.baseURL = baseURL
    }
    
    /// This function is responsible for fetching data from our API
    /// We are calling it GET beacuse we are making hTTP GET requests
    /// <T: Decodable> -> This is generic.
    /// endpoint: Sting -> this means the function expects and endpoint as a String
    /// as type: T.Type = T.self -> This part tells the function which type of object we want  returned eg get("products", as: [Product].self)
    /// async throws -> T
    func get<T: Decodable>(_ endpoint: String, as type: T.Type = T.self) async throws -> T {
        
        /// building the URL - if we call get("products") -> the URL bcomes https://dummyjson.com/products
        let url = baseURL.appending(path: endpoint)
        
        /// Creating a request
        var request = URLRequest(url: url)
        
        /// specify the http method
        request.httpMethod = "GET"
        
        /// send the request
        ///session.data(for: request) -> sends our request to the server
        /// it returns two important things
        /// 1. data -> the actual response body, usually containing JSON
        /// 2. response - Information about the server's response, including status code
        let(data, response) = try await session.data(for: request)
        
        /// Check the response
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        /// check the status code
        guard (200...299).contains(httpResponse.statusCode) else {
            throw APIError.httpError(statusCode: httpResponse.statusCode)
        }
        
        /// convert JSOn into swift objects
        return try JSONDecoder().decode(T.self, from: data)
    }
}
