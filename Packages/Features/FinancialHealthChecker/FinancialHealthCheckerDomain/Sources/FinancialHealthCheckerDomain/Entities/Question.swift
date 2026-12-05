public struct Question: Sendable, Hashable {
    public let id: String
    public let title: String
    public let description: String?
    public let kind: Kind
    public let options: [Option]
    public let validation: Validation
    
    public init(
        id: String,
        title: String,
        description: String? = nil,
        kind: Kind,
        options: [Option] = [],
        validation: Validation
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.kind = kind
        self.options = options
        self.validation = validation
    }
}

// MARK: - Kind

extension Question {
    public enum Kind: Sendable, Hashable {
        case singleChoice
        case multipleChoice
        case number
        case unsupported(String)
    }
}

// MARK: - Option

extension Question {
    public struct Option: Sendable, Hashable {
        public let id: String
        public let title: String
        
        public init(id: String, title: String) {
            self.id = id
            self.title = title
        }
    }
}

// MARK: - Validation

extension Question {
    public struct Validation: Sendable, Hashable {
        public let isRequired: Bool
        public let min: Double?
        public let max: Double?
        public let minSelections: Int?
        public let maxSelections: Int?
        
        public init(
            isRequired: Bool = false,
            min: Double? = nil,
            max: Double? = nil,
            minSelections: Int? = nil,
            maxSelections: Int? = nil
        ) {
            self.isRequired = isRequired
            self.min = min
            self.max = max
            self.minSelections = minSelections
            self.maxSelections = maxSelections
        }
        
    }
}
