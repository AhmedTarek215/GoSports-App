//
//  FirstOnboardingViewController.swift
//  GoSports
//
//  Created by Ahmed Tarek on 12/06/2026.
//

import UIKit

class FirstOnboardingViewController: UIViewController {

    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var frontView: UIView!
    @IBOutlet weak var backgroundImage: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        frontView.layer.cornerRadius = 24
        
        frontView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
    }

    @IBAction func nextPressed(_ sender: Any) {
        let SecondOnboardingView = self.storyboard?.instantiateViewController(withIdentifier: "SecondOnboardingViewController") as! SecondOnboardingViewController
        
        self.navigationController?.pushViewController(SecondOnboardingView, animated: true)
    }
    
    @IBAction func skipPressed(_ sender: Any) {
        let stoaryboard = UIStoryboard(name: "Main", bundle: nil)
        
        let sportsViewController = stoaryboard.instantiateViewController(withIdentifier: "SportsViewController") as! SportsViewController
        
        self.navigationController?.pushViewController(sportsViewController, animated: true)
    }
}
