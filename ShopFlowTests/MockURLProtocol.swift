//
//  ShopFlowTests.swift
//  ShopFlowTests
//
//  Created by Ambrose Mbayi on 29/11/2026.
//
import Foundation

/*
 What does this class do.
 
 Normally, URLSession sends requests over the internet
 
 Our MockURLProtocol intercepts those requests
 
 instead of contacting DummyJSON, it allows us to provide our own HTTP response and JSON data
 
 */

final class MockURLProtocol: URLProtocol {
    
    static var requestHandler: ((URLRequest) throws -> (HTTPURLResponse, Data))?
    
    override class func canInit(with request: URLRequest) -> Bool {
        true
    }
    
    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }
    
    override func startLoading() {
        guard let handler = Self.requestHandler else {
            return
        }
        do {
            let (response, data) = try handler(request)
            
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            client?.urlProtocol(self, didLoad: data)
            client?.urlProtocolDidFinishLoading(self)
        } catch {
            client?.urlProtocol(self, didFailWithError: error)
        }
    }
    
    override func stopLoading() { }
}
