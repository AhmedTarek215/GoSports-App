//
//  OnboardingPageViewController.swift
//  GoSports
//
//  Created by Ahmed Tarek on 12/06/2026.
//

import UIKit

class OnboardingPageViewController: UIPageViewController, UIPageViewControllerDelegate, UIPageViewControllerDataSource {
    
    var viewControllersArray: [UIViewController] = []
    
    var pageControl: UIPageControl!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        delegate = self
        dataSource = self

        setFirstView()
        
        setPageControl()
        
    }
    

    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        guard let currentIndex = viewControllersArray.firstIndex(of: viewController) else { return nil }
        
        let prevIndex = currentIndex - 1
        
        guard prevIndex >= 0 else { return nil }
        
        return viewControllersArray[prevIndex]
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        guard let currentIndex = viewControllersArray.firstIndex(of: viewController) else { return nil }
        
        let nextIndex = currentIndex + 1
        
        guard nextIndex < viewControllersArray.count else { return nil }
        
        return viewControllersArray[nextIndex]
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        let contentViewController = pageViewController.viewControllers![0]
        
        self.pageControl.currentPage = viewControllersArray.firstIndex(of: contentViewController)!
    }
}


extension OnboardingPageViewController {
    func setFirstView() {
        let firstView = self.storyboard?.instantiateViewController(withIdentifier: "FirstOnboardingViewController")
        
        let secondView = self.storyboard?.instantiateViewController(withIdentifier: "SecondOnboardingViewController")
        
        let thirdView = self.storyboard?.instantiateViewController(withIdentifier: "ThirdOnboardingViewController")
        
        viewControllersArray.append(firstView!)
        viewControllersArray.append(secondView!)
        viewControllersArray.append(thirdView!)
        
        if let firstView = viewControllersArray.first {
            setViewControllers([firstView], direction: .forward, animated: true)
        }
    }
    
    func setPageControl() {
        pageControl = UIPageControl(frame: CGRect(x: 0, y: Int(UIScreen.main.bounds.maxY) - 158,
                                                  width: Int(UIScreen.main.bounds.width), height: 40))
        
        pageControl.numberOfPages = 3
        pageControl.currentPage = 0
        
        pageControl.currentPageIndicatorTintColor = .black
        pageControl.pageIndicatorTintColor = .gray
        
        view.addSubview(pageControl)
    }
}
