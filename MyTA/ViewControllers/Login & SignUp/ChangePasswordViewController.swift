//
//  ChangePasswordViewController.swift
//  SelfE
//
//  Created by admin on 12/08/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class ChangePasswordViewController: UIViewController {
    @IBOutlet weak var oldPasswordTxtField : UITextField!
    @IBOutlet weak var newPasswordTxtField : UITextField!
    @IBOutlet weak var confirmPasswordTxtField : UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func changePasswordBtnTap(_ sender: Any) {
        if (oldPasswordTxtField.text?.isEmpty)! {
            showInvalidInputAlert("Current Password")
        }
        else if (newPasswordTxtField.text?.isEmpty)! {
            showInvalidInputAlert("New Password")
        }
        else if (confirmPasswordTxtField.text?.isEmpty)! {
            showInvalidInputAlert("Confirm Password")
        }
        else if ValidationManager.validatePassword(password: newPasswordTxtField.text!) == 0 {
            showPasswordLengthAlert()
        }  
        else if oldPasswordTxtField.text == newPasswordTxtField.text {
            showPasswordEqualAlert()
        }
        else if newPasswordTxtField.text != confirmPasswordTxtField.text {
            showPasswordUnEqualAlert()
        }
        else {
            self.changePasswordApi()
        }
    }
    
     @IBAction func backBtnTapped(_ sender: Any) {
         self.navigationController?.popViewController(animated: true)
     }
    
    func changePasswordApi(){
        if Reachability.isConnectedToNetwork() {
            let param1:[String:String] = [
                "old_password": oldPasswordTxtField.text!,
                "new_password": newPasswordTxtField.text!
            ]
            print(param1)
            showProgressOnView(self.view)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.CHANGE_PASSWORD_API, sendJson: param1, successBlock: { (json) in
                hideAllProgressOnView(self.view)
                print(json)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    self.navigationController?.popViewController(animated: true)
                  }
                else {
                    hideProgressOnView(self.view)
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
            hideAllProgressOnView(self.view)
            iToast.show("Please Check internet connection")
        }
    }
}
