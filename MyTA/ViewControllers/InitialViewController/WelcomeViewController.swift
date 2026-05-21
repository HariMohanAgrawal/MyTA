//
//  ViewController.swift
//  Tactical Taylor
//
//  Created by admin on 10/11/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class WelcomeViewController: UIViewController {
    @IBOutlet weak var alreadyHaveAccountSignInLbl: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
       
        let yourAttributes = [NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "RobotoCondensed-Regular", size: 16.0)]
        let yourOtherAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white, NSAttributedString.Key.font: UIFont(name: "RobotoCondensed-Bold", size: 16.0)!, .underlineStyle: NSUnderlineStyle.single.rawValue] as [NSAttributedString.Key : Any]
        
        let partOne = NSMutableAttributedString(string: "Already have an account? ", attributes: yourAttributes as [NSAttributedString.Key : Any])
        let partTwo = NSMutableAttributedString(string: "Sign In", attributes: yourOtherAttributes as [NSAttributedString.Key : Any])
        
        let combination = NSMutableAttributedString()
        combination.append(partOne)
        combination.append(partTwo)
        
        alreadyHaveAccountSignInLbl.attributedText = combination
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
   
    @IBAction func freeTrialBtnTap(_ sender: Any) {
//        let viewController = UIStoryboard.signUpViewController()
//        viewController.freeTrialClickBool = true
//        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    @IBAction func subscriptionBtnTap(_ sender: Any) {
//        let viewController = UIStoryboard.signUpViewController()
//        viewController.subcriptionClickBool = true
//        self.navigationController?.pushViewController(viewController, animated: true)
       }
    
    @IBAction func loginBtnTap(_ sender: Any) {
           self.navigationController?.pushViewController(UIStoryboard.loginViewController(), animated: true)
       }
    
    @IBAction func supervisonBtnTap(_ sender: Any) {
//        let viewController = UIStoryboard.signUpViewController()
//        self.navigationController?.pushViewController(viewController, animated: true)
       }  
}
