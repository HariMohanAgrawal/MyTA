//
//  AboutUsViewController.swift
//  SelfE
//
//  Created by admin on 31/07/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class AboutUsViewController: UIViewController {
    @IBOutlet weak var textView: UITextView!
      
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.aboutUsApi()
    }
        
     @IBAction func backBtnTapped(_ sender: Any) {
          self.navigationController?.popViewController(animated: true)
      }
    
    func aboutUsApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.ABOUT_US_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.textView.text = json["data"]["description"].stringValue.convertHtml().string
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
