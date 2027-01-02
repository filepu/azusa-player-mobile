import Foundation
import UIKit
import SwiftUI

class PhoneSceneDelegate: UIResponder, UIWindowSceneDelegate {
  var window: UIWindow?
  func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
    guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
    appDelegate.initRN(launchOptions: connectionOptions2LaunchOptions(connectionOptions: connectionOptions))
    
    guard let windowScene = scene as? UIWindowScene else { return }
    guard let appRootView = appDelegate.window?.rootViewController?.view else { return }
    
    let rootViewController = UIViewController()
    rootViewController.view.addSubview(appRootView)
    // appRootView keeps the frame it was created with (UIWindow(frame:
    // UIScreen.main.bounds), which is always portrait on iPad) unless it is
    // constrained to the scene window; otherwise landscape leaves the right
    // part of the screen uncovered and clips the bottom.
    appRootView.translatesAutoresizingMaskIntoConstraints = false
    NSLayoutConstraint.activate([
      appRootView.leadingAnchor.constraint(
        equalTo: rootViewController.view.leadingAnchor
      ),
      appRootView.trailingAnchor.constraint(
        equalTo: rootViewController.view.trailingAnchor
      ),
      appRootView.topAnchor.constraint(
        equalTo: rootViewController.view.topAnchor
      ),
      appRootView.bottomAnchor.constraint(
        equalTo: rootViewController.view.bottomAnchor
      ),
    ])

    let window = UIWindow(windowScene: windowScene)
    window.rootViewController = rootViewController
    self.window = window
    window.makeKeyAndVisible()
  }
  
  func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
    if URLContexts.isEmpty {
      return
    }
    RCTLinkingManager.application(UIApplication.shared, open: URLContexts.first!.url)
  }

}

func connectionOptions2LaunchOptions(connectionOptions: UIScene.ConnectionOptions?) -> [UIApplication.LaunchOptionsKey: Any] {
  var launchOptions: [UIApplication.LaunchOptionsKey: Any] = [:]
  
  if let options = connectionOptions {
    if options.notificationResponse != nil {
      launchOptions[UIApplication.LaunchOptionsKey.remoteNotification] = options.notificationResponse?.notification.request.content.userInfo;
    }
    
    if !options.userActivities.isEmpty {
      let userActivity = options.userActivities.first;
      let userActivityDictionary = [
        "UIApplicationLaunchOptionsUserActivityTypeKey": userActivity?.activityType as Any,
        "UIApplicationLaunchOptionsUserActivityKey": userActivity!
      ] as [String : Any];
      launchOptions[UIApplication.LaunchOptionsKey.userActivityDictionary] = userActivityDictionary;
    }
  }
  
  return launchOptions
}
