import Networking
import Storage
import FinancialHealthCheckerDomain
import FinancialHealthCheckerData
import FinancialHealthCheckerPresentation

final class Dependencies {
    let networking = NetworkingPlaceholder()
    let storage = StoragePlaceholder()
    let domain = DomainPlaceholder()
    let data = DataPlaceholder()
    let presentation = PresentationPlaceholder()
}
