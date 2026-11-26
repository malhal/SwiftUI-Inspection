#if canImport(UIKit)
import UIKit

extension UIView {
    public func superview<T>(of type: T.Type) -> T? {
        superview as? T ?? superview?.superview(of: type)
    }
    
}

#endif
