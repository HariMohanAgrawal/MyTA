//
//  CreateLessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 15/01/21.
//  Copyright © 2020 admin. All rights reserved.  
//

import UIKit
import DropDown

class CreateObservationSixViewController: UIViewController {
    @IBOutlet weak var observerNotesTextView: UITextView!
    var obj : ObserverPlanStruct!

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)  
    }
    
    @IBAction func saveAndCloseBtnTap(_ sender: Any) {
        if (observerNotesTextView.text?.isEmpty)! {
            iToast.show("Please enter your notes")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
                        
            let param1:[String:String] = [
                "pre_observer_notes" : observerNotesTextView.text!,
                "save_status" : "2",
                "step_status" : "6",
                "id" : obj.id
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
