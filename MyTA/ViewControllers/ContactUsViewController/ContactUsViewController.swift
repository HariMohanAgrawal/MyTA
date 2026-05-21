//
//  ContactUsViewController.swift
//  Hareef
//
//  Created by admin on 07/10/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class ContactUsViewController: UIViewController {
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var phoneTextField: UITextField!
    @IBOutlet weak var commentTextView: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
          
        emailTextField.text = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_EMAIL) as? String  
    }
    
    @IBAction func backBtnTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func sendBtnTapped(_ sender: Any) {
        if (nameTextField.text?.isEmpty)! {
            iToast.show("Please enter your name")
        }
        
        else if !(ValidationManager.validateEmail(email: emailTextField.text!)) {
            iToast.show("Please enter your email")
        }
        else if (phoneTextField.text?.isEmpty)! {
            iToast.show("Please enter your phone number")
        }
        else if (commentTextView.text?.isEmpty)! {
            iToast.show("Please enter your comment")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let param1:[String:String] = [
                "name": self.nameTextField.text!,
                "email": self.emailTextField.text!,
                "phone": self.phoneTextField.text!,
                "comment": self.commentTextView.text!
            ]
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.CONTACT_US_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    self.navigationController?.popViewController(animated: true)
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
        else{
            iToast.show("Please Check internet connection")
        }
    }
}

