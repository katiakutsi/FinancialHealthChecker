struct SubmitRequestDTO: Encodable {
    let questionId: String
    let answer: AnswerDTO
}
