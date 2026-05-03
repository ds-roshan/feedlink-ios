import Foundation

struct BaseResponse<T: Codable>: Codable {
    let statusCode: Int?
    let message: String?
    let data: T?
    
    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case message
        case data
    }
    
    func unwrapData() throws -> T {
        if let data = data, let code = statusCode, (200...299).contains(code) {
            return data
        }
        if let data = data, statusCode == nil {
            return data
        }
        throw NSError(domain: "AppError", code: statusCode ?? 400, userInfo: [NSLocalizedDescriptionKey: message ?? "Unknown error"])
    }
}
