import Foundation
import FinancialHealthCheckerDomain

enum ErrorMapper {
    static func map(statusCode: Int, data: Data) -> FinancialHealthCheckError {
        let body = try? JSONDecoder().decode(ErrorBodyDTO.self, from: data)
        switch (statusCode, body?.error) {
        case (409, _), (400, "INVALID_QUESTION"), (400, "QUESTION_NOT_FOUND"):
            return .outOfDate
        case (404, _), (400, "INVALID_SESSION_ID"):
            return .noSession
        case (422, _):
            return .validation(
                field: body?.field,
                message: body?.message ?? "Please check your answer."
            )
        case (429, _):
            return .rateLimited
        default:
            return .unexpected
        }
    }
}
