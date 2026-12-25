import Foundation

/// SwiftPM delivers this target's bundle beside the client that links the static loader.
public enum LoaderResources {
    public static var bundle: Bundle { Bundle.module }
}
