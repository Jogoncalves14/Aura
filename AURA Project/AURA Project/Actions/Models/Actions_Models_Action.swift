import Foundation

enum ActionStatus: String, Codable, CaseIterable {
    case inbox = "Inbox"
    case notStarted = "Not started"
    case inProgress = "In Progress"
    case needsReview = "Needs Review"
    case done = "Done"
}

struct Action: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var details: String?
    let createdAt: Date
    var dueDate: Date?
    var solidDeadline: Date?
    var status: ActionStatus
    var projectId: UUID?
    var areaId: UUID?
    var resourceIds: [UUID]

    init(
        id: UUID = UUID(),
        name: String,
        details: String? = nil,
        createdAt: Date = Date(),
        dueDate: Date? = nil,
        solidDeadline: Date? = nil,
        status: ActionStatus = .inbox,
        projectId: UUID? = nil,
        areaId: UUID? = nil,
        resourceIds: [UUID] = []
    ) {
        self.id = id
        self.name = name
        self.details = details
        self.createdAt = createdAt
        self.dueDate = dueDate
        self.solidDeadline = solidDeadline
        self.status = status
        self.projectId = projectId
        self.areaId = areaId
        self.resourceIds = resourceIds
    }
}