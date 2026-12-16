import Foundation

// MARK: - Localization Key Enum

/// Centralized enum for all localization keys
/// Provides type-safe localization with enum case names as keys
/// Keys in Localizable.xcstrings should match the case names exactly
enum LocalizationKey: String, CaseIterable {
    // MARK: - Common
    case client
    case date
    case share
    case done
    case total
    case settings
    
    // MARK: - Share/Export
    case costEstimate
    case materials
    case materialsTotal
    case labor
    case laborTotal
    case totalCost
    case totalLabel
    case generatedByCostivo
    case costEstimateWithClient
    
    // MARK: - Settings
    case support
    case sendFeedback
    case preferences
    case currency
    case selectPreferredCurrency
    case laborRates
    case manageLaborPricing
    case shareFeedbackPrompt
    case addLaborRate
    case noLaborRates
    case addFirstLaborRate
    
    // MARK: - Materials
    case noMaterials
    case addMaterialButton
    case addLabor
    case materialsSection
    case laborSection
    case totalCostSection
    case commonMaterials
    case cancel
    
    // MARK: - Jobs
    case jobs
    case noJobs
    case createFirstJob
    case searchByClientName
    case jobDetails
    case clientName
    case quantity
    case newJob
    case save
    case add
    
    // MARK: - Materials View
    case materialsTitle
    case noMaterialsYet
    case addFirstMaterial
    case quickAdd
    case chooseFromCommon
    case selectFromCommonMaterials
    case materialDetails
    case materialNamePlaceholder
    case pricePerUnit
    case unit
    
    // MARK: - Labor
    case hour
    case job
    case unitLabel
    
    // MARK: - Picker Views
    case selectMaterial
    case selectLabor
    case noMaterialsAvailable
    case noLaborRatesAvailable
    case addMaterialsFirst
    case addLaborRatesFirst
    
    // MARK: - Handyman Types
    case profession
    case construction
    case plumber
    case electrician
    case painter
    case carpenter
    case tiler
    case chooseProfession
    case professionDescription
    case preview

    // MARK: - Edit Views
    case editMaterial
    case editLaborRate
    case name
    case price
    case laborDetails
    case laborNamePlaceholder
    case pricingModel
    case model
    case unitPlaceholder

    // MARK: - Job Status & Due Date
    case statusDraft
    case statusScheduled
    case statusCompleted
    case dueDate
    case dueDateOptional
    case overdue
    case filterAll
    case filterUpcoming
    case filterOverdue
    case filterCompleted
    case markCompleted
    case markScheduled
    case archiveJob
    case status
    case statusArchived
    case filterArchived
    case noFilterResults

    // MARK: - Tutorial
    case profileTitle
    case profileDescription
    case profileNotSet
    case handymanNamePlaceholder
    case companyNamePlaceholder
    case continueButton
    case currencyDescription

    case tutorialSlide1
    case tutorialSlide2
    case tutorialSlide3
    case tutorialGetStarted

    // MARK: - Feature Walkthrough
    case walkthroughNext
    case walkthroughSkip
    case walkthroughStart
    case walkthroughMaterialsTitle
    case walkthroughMaterialsSubtitle
    case walkthroughJobTitle
    case walkthroughJobSubtitle
    case walkthroughSwipeCompleteTitle
    case walkthroughSwipeCompleteSubtitle
    case walkthroughSwipeArchiveTitle
    case walkthroughSwipeArchiveSubtitle
    case walkthroughJobCompleted
    case walkthroughJobArchived

    // MARK: - Subscription
    case paywallTitle
    case paywallSubtitle
    case subscription
    case subscriptionSection
    case subscriptionActive
    case subscriptionTrial
    case subscriptionExpired
    case trialExpiresOn
    case manageSubscription
    case subscribe
    case startFreeTrial
    case restorePurchases

    // MARK: - Trial Offer
    case trialOfferTitle
    case trialOfferSubtitle
    case trialOfferFeature1
    case trialOfferFeature2
    case trialOfferFeature3
    case trialOfferFeature4
    case trialOfferSeePricing
    case trialOfferDisclaimer

    // MARK: - Legal
    case termsOfUse
    case privacyPolicy
}

// MARK: - Localization Protocol

/// Protocol for localization providers
/// Allows easy integration with Phrase, Lokalise, etc.
protocol LocalizationProvider {
    func localizedString(_ key: LocalizationKey) -> String
    func localizedString(_ key: LocalizationKey, _ args: CVarArg...) -> String
}

// MARK: - Default Provider

/// Default localization provider using iOS String Catalogs
struct DefaultLocalizationProvider: LocalizationProvider {
    func localizedString(_ key: LocalizationKey) -> String {
        return NSLocalizedString(key.rawValue, comment: "")
    }
    
    func localizedString(_ key: LocalizationKey, _ args: CVarArg...) -> String {
        let format = NSLocalizedString(key.rawValue, comment: "")
        return String(format: format, arguments: args)
    }
}

// MARK: - Localization Service

/// Centralized localization service
/// Usage: L(.client) or L(.costEstimateWithClient, "John Doe")
class LocalizationService {
    static let shared = LocalizationService()
    
    private var provider: LocalizationProvider
    
    private init(provider: LocalizationProvider = DefaultLocalizationProvider()) {
        self.provider = provider
    }
    
    /// Update the localization provider (e.g., to use Phrase)
    func setProvider(_ provider: LocalizationProvider) {
        self.provider = provider
    }
    
    /// Get localized string for a key
    func callAsFunction(_ key: LocalizationKey) -> String {
        return provider.localizedString(key)
    }
    
    /// Get localized string with format arguments
    func callAsFunction(_ key: LocalizationKey, _ args: CVarArg...) -> String {
        return provider.localizedString(key, args)
    }
}

// MARK: - Convenience

/// Global shorthand for localization
/// Usage: L(.client) or L(.costEstimateWithClient, clientName)
func L(_ key: LocalizationKey) -> String {
    return LocalizationService.shared(key)
}

func L(_ key: LocalizationKey, _ args: CVarArg...) -> String {
    return LocalizationService.shared(key, args)
}
