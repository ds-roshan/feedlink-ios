//
//  MockAuthService.swift
//  FeedLink
//
//  Created by roshan lamichhane on 2/9/26.
//

import Foundation

struct MockAuthService: AuthService {
    func login(email: String, password: String) async throws -> AuthResponse {
        return AuthResponse(statusCode: 200, message: "Login Success", data: .token(TokenData(accessToken: "mock_token", refreshToken: "mock_refresh", expiresIn: 3600)))
    }
    
    func register(name: String, email: String, contact: String, password: String, role: String, location: (lat: Double, long: Double)) async throws -> AuthResponse {
        return AuthResponse(statusCode: 201, message: "Register success", data: .string(email))
    }
    
    func verify(email: String, code: String) async throws -> AuthResponse {
        return AuthResponse(statusCode: 200, message: "Verification success", data: .token(TokenData(accessToken: "mock_token", refreshToken: "mock_refresh", expiresIn: 3600)))
    }
    
    func resendCode(email: String) async throws -> AuthResponse {
        return AuthResponse(statusCode: 200, message: "Code sent", data: nil)
    }
}
