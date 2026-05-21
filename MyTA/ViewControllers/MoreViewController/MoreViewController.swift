//
//  MoreViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class MoreTableViewCell: UITableViewCell {
    @IBOutlet weak var lblTitle: UILabel!
}


class MoreViewController: UIViewController {
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var versionLbl: UILabel!
    //    var optionsNameArray : [String] = ["Profile", "PDP Plan Observation", "Lesson Plan Observation", "Professional Journal", "Professional Development", "Collegial Meetings", "Professional Membership", "Privacy Policy", "Terms & Conditions", "FAQ", "About Us", "Contact Us", "Logout"]
    
    var optionsNameArray : [String] = ["Profile", "The 7 Teaching Standards", "Accreditation - Maintenance", "States and Territories Educational Jurisdictions", "Privacy Policy", "Terms of Use", "FAQ", "About Us", "Contact Us", "Logout"]
  
    override func viewDidLoad() {
        super.viewDidLoad()
        
        versionLbl.text = "Version : \(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as! String)"  
        
        tblView.tableFooterView = UIView()
        tblView.reloadData()
    }
    
    func getStatesAndTerritories() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GET_STATES_TERRITORIES_JURISDICTION_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    if let url = URL(string: json["data"].stringValue) {  
                        UIApplication.shared.open(url)
                    }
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
    
    func logoutApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.LOGOUT_API, sendJson: [:], successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    logoutUser()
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

extension MoreViewController : UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return optionsNameArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MoreTableViewCell") as! MoreTableViewCell
        cell.lblTitle.text = optionsNameArray[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        switch indexPath.row {
        case 0:
            self.navigationController?.pushViewController(UIStoryboard.profileViewController(), animated: true)
            break
        case 1:
            self.navigationController?.pushViewController(UIStoryboard.aPSTReferenceViewController(), animated: true)
            break
        case 2:
            self.navigationController?.pushViewController(UIStoryboard.professionalDevelopmentListViewController(), animated: true)  
            break
        case 3:
            self.navigationController?.pushViewController(UIStoryboard.statesAndTerritoriesViewController(), animated: true)
            break
        case 4:
            self.navigationController?.pushViewController(UIStoryboard.privacyPolicyViewController(), animated: true)
            break
        case 5:
            self.navigationController?.pushViewController(UIStoryboard.termsAndConditionsViewController(), animated: true)
            break
        case 6:
            self.navigationController?.pushViewController(UIStoryboard.fAQViewController(), animated: true)
            break
        case 7:
            self.navigationController?.pushViewController(UIStoryboard.aboutUsViewController(), animated: true)
            break
        case 8:
            self.navigationController?.pushViewController(UIStoryboard.contactUsViewController(), animated: true)
            break
        case 9:
            let alert = UIAlertController(title: "Are you sure you want to Sign Out?", message: nil, preferredStyle: .alert)
            let noAction = UIAlertAction(title: "No", style: .cancel, handler: { (action) in })
            let yesAction = UIAlertAction(title: "Yes", style: .default, handler: { (action) in
                self.logoutApi()  
            })
            alert.addAction(noAction)
            alert.addAction(yesAction)
            DispatchQueue.main.async {
                self.present(alert, animated: true, completion: nil)
            }
            break
        default : break  
        }  
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 40
    }
}
