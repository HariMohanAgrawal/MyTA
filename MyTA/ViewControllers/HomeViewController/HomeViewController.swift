//
//  HomeViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class HomeViewController: UIViewController {
    @IBOutlet weak var pdpView: UIView!
    @IBOutlet weak var pdpLbl: UILabel!
    @IBOutlet weak var pdpHintLbl: UILabel!

    @IBOutlet weak var lessonView: UIView!
    @IBOutlet weak var lessonLbl: UILabel!
    @IBOutlet weak var lessonHintLbl: UILabel!

    @IBOutlet weak var observerView: UIView!
    @IBOutlet weak var observerLbl: UILabel!
    @IBOutlet weak var observerHintLbl: UILabel!

    
    static let sharedInstance = HomeViewController()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.getAppVersionApi()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            pdpView.isHidden = false
            pdpLbl.text = "My PDP Goals"
            pdpHintLbl.isHidden = true
            
            lessonView.isHidden = false
            lessonLbl.text = "My Lesson Plan"
            lessonHintLbl.isHidden = true
            
            observerView.isHidden = false
            observerLbl.text = "My Classroom Observations"
            observerHintLbl.isHidden = true
        }
        else if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "2" {
            pdpView.isHidden = false
            pdpLbl.text = "Review PDP Goals"
            pdpHintLbl.isHidden = false
            
            lessonView.isHidden = false
            lessonLbl.text = "View Lesson Plan"
            lessonHintLbl.isHidden = false
            
            observerView.isHidden = true
            observerHintLbl.isHidden = true
            
            if tabBarController?.viewControllers!.count == 5 {
                var viewControllers = tabBarController?.viewControllers
                    viewControllers?.remove(at: 2)
                tabBarController?.viewControllers = viewControllers
                }
        }
        else {
            pdpView.isHidden = true  
            pdpHintLbl.isHidden = true
            
            lessonView.isHidden = false
            lessonLbl.text = "View Lesson Plan"
            lessonHintLbl.isHidden = false
            
            observerView.isHidden = false
            observerLbl.text = "Review Classroom Observations"
            observerHintLbl.isHidden = false
            
            if tabBarController?.viewControllers!.count == 5 {
                var viewControllers = tabBarController?.viewControllers
                    viewControllers?.remove(at: 1)
                tabBarController?.viewControllers = viewControllers
                }
        }
    }
    
    func getAppVersionApi() {
        if Reachability.isConnectedToNetwork() {
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.FORCE_UPDATE_API, successBlock: { (json) in
                print(json)
                let status = json["success"].stringValue
                if status  == "true" {
                    let currentVersion = Bundle.main.infoDictionary!["CFBundleShortVersionString"] as! String
                    let serverVersion = json["data"]["ios_version"].stringValue
                    let isForce = json["data"]["is_force"].stringValue
                    if currentVersion < serverVersion { //If installed app version is less that server updated app version then we have to forcefully update the app...
                        self.forceUpdateAppPopUp(currentVersion : currentVersion, serverVersion: serverVersion, isForceUpdate: isForce)
                    }    
                }
                else {
                    iToast.show(json["message"].stringValue)
                }
            }, errorBlock: { (NSError) in
                UIAlertController.showInfoAlertWithTitle("", message:  kUnexpectedErrorAlertString, buttonTitle: "OK")
            })
        }
        else {
            UIAlertController.showInfoAlertWithTitle("", message: "Please Check internet connection", buttonTitle: "OK")
        }
    }
    
    func forceUpdateAppPopUp(currentVersion: String, serverVersion: String, isForceUpdate: String){
        let alertController = UIAlertController(title: "MyTeaching App", message: "A new version of this app available!", preferredStyle: UIAlertController.Style.alert)
        alertController.addAction(UIAlertAction(title: "Update", style: UIAlertAction.Style.default)
        { action -> Void in
            let url  = URL(string: "https://apps.apple.com/us/app/myteaching-app/id1570082472")
            if UIApplication.shared.canOpenURL(url!) {
                UIApplication.shared.open(url!, options: [:], completionHandler: { action in
                    exit(0);
                })
            }
        })
        
        if isForceUpdate == "0" { //0 - false, 1 true
            alertController.addAction(UIAlertAction(title: "Not Now", style: UIAlertAction.Style.default))
        }
        
        self.present(alertController, animated: true, completion: nil)
    }
    
    @IBAction func featuresAndBenefitsBtnTapped(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.featuresAndBenefitsViewController(), animated: true)
//        if SKPaymentQueue.canMakePayments() {
//            let productID: NSSet = NSSet(object: nonrenewingSubscriptionProductId)
//            let productsRequest: SKProductsRequest = SKProductsRequest(productIdentifiers: productID as! Set)
//            productsRequest.delegate = self
//            productsRequest.start()
//        }
//        else {
//            print("Сan’t make purchases")
//        }
    }
    
    @IBAction func pdpBtnTapped(_ sender: Any) {
        self.tabBarController?.selectedIndex = 1
    }
    
    @IBAction func classroomBtnTapped(_ sender: Any) {
        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            self.tabBarController?.selectedIndex = 2
        }
        else if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "2" {
            self.tabBarController?.selectedIndex = 1
        }
        else {
            self.tabBarController?.selectedIndex = 1
        }
    }
    
    @IBAction func lessonBtnTapped(_ sender: Any) {
        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            self.tabBarController?.selectedIndex = 3
        }
        else if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "2" {
            self.tabBarController?.selectedIndex = 2
        }
        else {
            self.tabBarController?.selectedIndex = 2
        }
    }
    
    @IBAction func apstStandardBtnTapped(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.aPSTReferenceViewController(), animated: true)
    }
    
    @IBAction func faQBtnTapped(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.fAQViewController(), animated: true)
    }
    
    
}
