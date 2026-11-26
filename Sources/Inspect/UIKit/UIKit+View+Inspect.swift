#if canImport(UIKit)
import SwiftUI
import UIKit

#if !os(watchOS)
@MainActor
public protocol IntrospectableViewType {
    /// The scope of introspection for this particular view type, i.e. where introspect
    /// should look to find the desired target view relative to the applied
    /// `.introspect(...)` modifier.
    ///
    /// While the scope can be overridden by the user in their `.introspect(...)` call,
    /// most of the time it's preferable to defer to the view type's own scope,
    /// as it guarantees introspection is working as intended by the vendor.
    ///
    /// Defaults to `.receiver` if left unimplemented, which is a sensible one in
    /// most cases if you're looking to implement your own view type.
    //var scope: IntrospectionScope { get }
}

extension IntrospectableViewType {
   // public var scope: IntrospectionScope { .receiver }
}
#endif

public struct ListType: IntrospectableViewType {
    public enum Style: Sendable {
        case plain
    }
}

extension IntrospectableViewType where Self == ListType {
    public static var list: Self { .init() }
    public static func list(style: Self.Style) -> Self { .init() }
}

public struct Inspection: PreferenceKey {
    public static var defaultValue: CGFloat = 0
    public static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = value + nextValue()
    }
}

public struct ListInspectionNativeViewPreferenceKey: PreferenceKey {
    public static var defaultValue: ListInspectionNativeView? = nil
    public static func reduce(value: inout ListInspectionNativeView?, nextValue: () -> ListInspectionNativeView?) {
        value = nextValue()
    }
}


extension View {
//    func _inspectListOrForm(customize: @escaping (ListInspectionNativeView) -> Void) -> some View {
//        _inspect(
//            additionalCheck: { $0 is UITableView || $0 is UICollectionView }
//            customize: { view in
//                if let tableView = view as? UITableView {
//                    customize(.tableView(tableView))
//                } else {
//                    customize(.collectionView(view as! UICollectionView))
//                }
//            }
      //  )
   // }
    
    //func _inspectListOrFormCell(customize: @escaping (ListCellInspectionNativeView) -> Void) -> some View {
//    func _inspectListOrFormCell() -> some View {
//        _inspect(
//            options: [.superFrame],
//            additionalCheck: { $0 is UITableViewCell || $0 is UICollectionViewCell }
//            customize: { view in
//                if let tableView = view as? UITableViewCell {
//                    //customize(.tableView(tableView))
//                } else {
//                    //customize(.collectionView(view as! UICollectionViewCell))
//                }
//            }
    //    )
  //  }
    
//    func _inspect<T: UIView>(
//        options: [InspectionOption] = [],
//        additionalCheck: ((T) -> Bool)? = nil
//     //   customize: @escaping (T) -> Void
//    ) -> some View {
//        self
//            .background (
//                // GeometryReader { proxy in
//                InspectionUIView
//                //       frame: proxy.frame(in: .global),
//                //       safeAreaInsets: proxy.safeAreaInsets,
//                //        options: options
//                //  additionalCheck: additionalCheck
//                //      customize: customize
//                { a in
//                    Color.clear
//                        .preference(key: ListInspectionNativeViewPreferenceKey.self, value: a)
//                }
//            )
//    }
}

public extension TextField {
    /// Finds a `UITextField` from a `TextField`.
//    func inspect(customize: @escaping (UITextField) -> Void) -> some View {
//        _inspect()//customize: customize)
//    }
}

@available(iOS 14.0, *)
@available(tvOS, unavailable)
public extension TextEditor {
    /// Finds a `UITextView` from a `TextEditor`.
//    func inspect(customize: @escaping (UITextView) -> Void) -> some View {
//        _inspect()//customize: customize)
//    }
}

public extension ScrollView {
    /// Finds a `UIScrollView` from a `ScrollView`.
//    func inspect(customize: @escaping (UIScrollView) -> Void) -> some View {
//        _inspect()//customize: customize)
//    }
}

/// A view that is either a `UITableView` or a `UICollectionView`.
///
/// - note: `List` and `Form` usually become `UITableView` in os versions below iOS 16 and `UICollectionView` in os versions from iOS 16.
public enum ListInspectionNativeView: Equatable {
    case tableView(UITableView)
    case collectionView(UICollectionView)
}

public extension List {
    /// Finds a `ListInspectionNativeView` from a `List`.
//    func inspect(customize: @escaping (ListInspectionNativeView) -> Void) -> some View {
//        _inspectListOrForm(customize: customize)
//    }
}



public extension Form {
    /// Finds a `ListInspectionNativeView` from a `Form`.
//    func inspect(customize: @escaping (ListInspectionNativeView) -> Void) -> some View {
//        _inspectListOrForm(customize: customize)
//    }
}

/// A view that is either a `UITableViewCell` or a `UITableViewCell`.
///
/// - note: `List` and `Form` cells usually become `UITableViewCell` in os versions below iOS 16 and `UITableViewCellCell` in os versions from iOS 16.
public enum ListCellInspectionNativeView {
    case tableView(UITableViewCell)
    case collectionView(UICollectionViewCell)
}

//public extension View {
//    /// Finds a `ListCellInspectionNativeView` from any `View`.
//    func inspectListOrFormCell(customize: @escaping (ListCellInspectionNativeView) -> Void) -> some View {
//        _inspectListOrFormCell(customize: customize)
//    }
//}


//struct ExposeViewModifier<T: UIView, X>: ViewModifier {
//    let path: KeyPath<T, X>
//    let action: (X) -> Void
//    
//    func body(content: Content) -> some View {
//        content
//            .background (
//                ExposeUIView<T>(action: action)
//            )
//    }
//}

public extension View {
    
//    func expose<T: UIView, X>(ofType: T.Type? = nil, path: KeyPath<T, X>, action: @escaping (X) -> ()) -> some View {
//        //self.modifier(ExposeViewModifier(action: action))
//        self
//            .background (
//                ExposeUIView<T,X>(path: path, action: action)
//            )
//    }
}

//public struct UIViewReader<T, X>: View where T: UIView {
//public struct UIViewReader<T, X>: View where T: UIView {
//    public  let type: T.Type
//   // public let keypath: KeyPath<T, X>
//    public let content: (X) -> (any View)
//    
//    public init(type: T.Type,
//        //keypath: KeyPath<T, X>,
//                content: @escaping (X) -> any View) {
//        self.type = type
//        //self.keypath = keypath
//        self.content = content
//    }
//    
//    public var body: some View {
//        Text("")
//    }
//}


//@available(tvOS, unavailable)
//public extension Toggle {
//    /// Finds a `UISwitch` from a `Toggle`.
//    func inspect(customize: @escaping (UISwitch) -> Void) -> some View {
//        _inspect(options: [.subFrame], customize: customize)
//    }
//}
//
//@available(tvOS, unavailable)
//public extension Slider {
//    /// Finds a `UISlider` from a `Slider`.
//    func inspect(customize: @escaping (UISlider) -> Void) -> some View {
//        _inspect(options: [.subFrame], customize: customize)
//    }
//}
//
//@available(tvOS, unavailable)
//public extension Stepper {
//    /// Finds a `UIStepper` from a `Stepper`.
//    func inspect(customize: @escaping (UIStepper) -> Void) -> some View {
//        _inspect(options: [.subFrame], customize: customize)
//    }
//}
//
//@available(tvOS, unavailable)
//public extension DatePicker {
//    /// Finds a `UIDatePicker` from a `DatePicker`.
//    func inspect(customize: @escaping (UIDatePicker) -> Void) -> some View {
//        _inspect(options: [.subFrame], customize: customize)
//    }
//}
//
//public extension Picker {
//    /// Finds a `UISegmentedControl` from a `Picker`.
//    func inspectSegmentedControl(customize: @escaping (UISegmentedControl) -> Void) -> some View {
//        _inspect(customize: customize)
//    }
//}
//
//@available(iOS 14.0, *)
//@available(tvOS, unavailable)
//public extension ColorPicker {
//    /// Finds a `UIColorWell` from a `ColorPicker`.
//    func inspect(customize: @escaping (UIColorWell) -> Void) -> some View {
//        _inspect(options: [.subFrame], customize: customize)
//    }
//}

//public extension NavigationView {
//    /// Finds a `UINavigationController` from a `NavigationView`.
//    func inspect(customize: @escaping (UINavigationController) -> Void) -> some View {
//        _inspect(
//            options: [.containingSafeArea],
//            additionalCheck: { $0.findControllerInResponderChain(ofType: UINavigationController.self) != nil }
//        ) { (view: UIView) in
//            if let controller = view.findControllerInResponderChain(ofType: UINavigationController.self) {
//                customize(controller)
//            }
//        }
//    }
//    
//    /// Finds a `UISplitViewController` from a `NavigationView`.
//    func inspectSplitViewController(customize: @escaping (UISplitViewController) -> Void) -> some View {
//        _inspect(
//            options: [.containingSafeArea],
//            additionalCheck: { $0.findControllerInResponderChain(ofType: UISplitViewController.self) != nil }
//        ) { (view: UIView) in
//            if let controller = view.findControllerInResponderChain(ofType: UISplitViewController.self) {
//                customize(controller)
//            }
//        }
//    }
//    
//    /// Finds a `UINavigationBar` from a `NavigationView`.
//    func inspectNavigationBar(customize: @escaping (UINavigationBar) -> Void) -> some View {
//        _inspect(options: [.subFrame], customize: customize)
//    }
//}

//@available(iOS 16.0, *)
//public extension NavigationStack {
//    /// Finds a `UINavigationController` from a `NavigationStack`.
//    func inspect(customize: @escaping (UINavigationController) -> Void) -> some View {
//        _inspect(
//            options: [.containingSafeArea],
//            additionalCheck: { $0.findControllerInResponderChain(ofType: UINavigationController.self) != nil }
//        ) { (view: UIView) in
//            if let controller = view.findControllerInResponderChain(ofType: UINavigationController.self) {
//                customize(controller)
//            }
//        }
//    }
//    
//    /// Finds a `UISplitViewController` from a `NavigationStack`.
//    func inspectSplitViewController(customize: @escaping (UISplitViewController) -> Void) -> some View {
//        _inspect(
//            options: [.containingSafeArea],
//            additionalCheck: { $0.findControllerInResponderChain(ofType: UISplitViewController.self) != nil }
//        ) { (view: UIView) in
//            if let controller = view.findControllerInResponderChain(ofType: UISplitViewController.self) {
//                customize(controller)
//            }
//        }
//    }
//    
//    /// Finds a `UINavigationBar` from a `NavigationStack`.
//    func inspectNavigationBar(customize: @escaping (UINavigationBar) -> Void) -> some View {
//        _inspect(options: [.subFrame], customize: customize)
//    }
//}

//public extension TabView {
//    /// Finds a `UITabBarController` from a `TabView`.
//    func inspect(customize: @escaping (UITabBarController) -> Void) -> some View {
//        _inspect(
//            options: [.containingSafeArea],
//            additionalCheck: { $0.findControllerInResponderChain(ofType: UITabBarController.self) != nil }
//        ) { (view: UIView) in
//            if let controller = view.findControllerInResponderChain(ofType: UITabBarController.self) {
//                customize(controller)
//            }
//        }
//    }
//    
//    /// Finds a `UITabBar` from a `TabView`.
//    func inspectTabBar(customize: @escaping (UITabBar) -> Void) -> some View {
//        _inspect(options: [.subFrame])//, customize: customize)
//    }
//}
#endif
