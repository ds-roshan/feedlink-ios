//
//  AuthResponse.swift
//  FeedLink
//

struct TokenData: Codable {
    let accessToken: String
    let refreshToken: String
    let expiresIn: Int
    
    enum CodingKeys: String, CodingKey {
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
        case expiresIn = "expires_in"
    }
}

enum AuthData: Codable {
    case string(String)
    case token(TokenData)
    
    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let token = try? container.decode(TokenData.self) {
            self = .token(token)
            return
        }
        if let string = try? container.decode(String.self) {
            self = .string(string)
            return
        }
        throw DecodingError.typeMismatch(AuthData.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for AuthData"))
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .string(let str):
            try container.encode(str)
        case .token(let token):
            try container.encode(token)
        }
    }
}

struct AuthResponse: Codable {
    let statusCode: Int
    let message: String
    let data: AuthData?
    
    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case message
        case data
    }
}
