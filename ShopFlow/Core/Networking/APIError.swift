//
//  APIError.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 29/11/2026.
//

/*
 Why create a seprate error type?
 
 Because network requests can fail for differnt reasons
 1. We might construct an invalid URL
 2. The server might return an unexpected response
 3. The server might return an HTTP Error such as 404 or 500
 
 */

import Foundation

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
}
