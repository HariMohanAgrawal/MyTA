//
//  TimePopUpViewController.swift
//

import UIKit
import DropDown


class InviteSupervisorViewController: UIViewController {
    @IBOutlet weak var popUpView: UIView!
    @IBOutlet weak var fnameTextField: UITextField!
    @IBOutlet weak var lnameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    var isObserver : Bool = false
    var urlStr = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let dimAlphaRedColor =  UIColor.black.withAlphaComponent(0.5)
        self.view.backgroundColor = dimAlphaRedColor
        view.isOpaque = true
        
        //        popUpView.layer.cornerRadius = 10.0
        //        popUpView.layer.borderColor = UIColor.gray.cgColor
        //        popUpView.layer.borderWidth = 0.5
        //        popUpView.clipsToBounds = true
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        self.view.addGestureRecognizer(tap)
        
        urlStr = BASE_URL + PROJECT_URL.INVITE_SUPERVISOR_API
        if isObserver {
            fnameTextField.placeholder = "Observer First Name"
            lnameTextField.placeholder = "Observer Surname"
            emailTextField.placeholder = "Observer Email"
            urlStr = BASE_URL + PROJECT_URL.INVITE_OBSERVER_API
        }
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        self.dismiss(animated: false, completion: nil)
    }
    
    @IBAction func okayBtnClicked(_ sender: Any) {
        if (fnameTextField.text?.isEmpty)! {
            iToast.show("Please enter First Name")  
        }
        else if (lnameTextField.text?.isEmpty)! {
            iToast.show("Please enter Last Name")
        }
        else if !(ValidationManager.validateEmail(email: emailTextField.text!)) {
            iToast.show("Please enter valid email")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let param1:[String:String] = [
                "teacher_name" : UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_NAME) as! String,
                "first_name" : fnameTextField.text!,
                "sur_name" : lnameTextField.text!,
                "email" : emailTextField.text!,
            ]
            print(param1)
            ServerClass.sharedInstance.sendImageMultipartRequestToServerWithToken(urlString: urlStr, sendJson: param1, imageUrl: [], imageKeyName: [], successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    self.dismiss(animated: false, completion: nil)
                }
                else {
                    iToast.show(json["message"].stringValue)
//                    if json["status"].stringValue == "Subscription Expired" {
//                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
//                    }
                }
            }, errorBlock: { (NSError) in
                iToast.show(kUnexpectedErrorAlertString)
                hideAllProgressOnView(self.view)
            })
        }
        else {
            iToast.show("Please Check internet connection")
        }
    }
}
