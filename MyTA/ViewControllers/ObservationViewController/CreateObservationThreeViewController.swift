//
//  CreateLessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 15/01/21.
//  Copyright © 2020 admin. All rights reserved.  
//

import UIKit
import DropDown

class CreateObservationThreeViewController: UIViewController {
    @IBOutlet weak var question1TextView: UITextView!
    @IBOutlet weak var question2TextView: UITextView!
    @IBOutlet weak var question3TextView: UITextView!
    @IBOutlet weak var question4TextField: UITextView!
    var obj : ObserverPlanStruct!

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)  
    }
    
    @IBAction func saveAndCloseBtnTap(_ sender: Any) {
        if (question1TextView.text?.isEmpty)! {
            iToast.show("Please enter your first answer")
        }
        else if (question2TextView.text?.isEmpty)! {
            iToast.show("Please enter your second answer")
        }
        else if (question3TextView.text?.isEmpty)! {
            iToast.show("Please enter your third answer")
        }
        else if (question4TextField.text?.isEmpty)! {
            iToast.show("Please enter your fourth answer")
        }  
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
                        
            let param1:[String:String] = [
                "most_effect" : question1TextView.text!,
                "least_effect" : question2TextView.text!,
                "repeat_lesson" : question3TextView.text!,  
                "better_next" : question4TextField.text!,
                "id" : obj.id,
                "save_status" : "2", 
                "step_status" : "3",  
            ]
               
            print(param1)
            ServerClass.sharedInstance.sendImageMultipartRequestToServerWithToken(urlString: BASE_URL + PROJECT_URL.ADD_OBSERVATION_API, sendJson: param1, imageUrl: [], imageKeyName: [], successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    self.navigationController?.popToRootViewController(animated: true)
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
