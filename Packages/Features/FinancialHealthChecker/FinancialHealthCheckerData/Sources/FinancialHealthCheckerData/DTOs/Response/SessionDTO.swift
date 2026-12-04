struct SessionDTO: Decodable {
    let sessionId: String
    let status: String
    let question: QuestionDTO?
    let result: ResultDTO?
    let progress: ProgressDTO
}
