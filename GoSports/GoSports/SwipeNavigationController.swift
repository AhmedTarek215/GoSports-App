//
//  SwipeNavigationController.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 02/06/2026.
//
import UIKit

class SwipeNavigationController: UINavigationController, UIGestureRecognizerDelegate {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Take control of the pop gesture
        interactivePopGestureRecognizer?.delegate = self
    }

    // MARK: - UIGestureRecognizerDelegate
    
    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        // CRITICAL CHECK: Only allow the swipe gesture if there is more than 
        // one view controller in the stack. This prevents the app from freezing
        // if the user tries to swipe back on the root screen.
        return viewControllers.count > 1
    }
}
