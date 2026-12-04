struct QuestionDTO: Decodable {
    let id: String
    let title: String
    let description: String?
    let type: String
    let options: [OptionDTO]?
    let validation: ValidationDTO?
}
