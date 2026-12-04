struct ErrorBodyDTO: Decodable {
    let error: String
    let field: String?
    let message: String?
}
