//
//  ProfileViewController.swift
//  Tactical Taylor
//
//  Created by admin on 12/11/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class ProfileViewController: UIViewController {
    @IBOutlet weak var profleImgView: UIImageView!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var emailBtn: UIButton!
    @IBOutlet weak var phoneBtn: UIButton!
    @IBOutlet weak var subscriptionDaysLbl: UILabel!
    @IBOutlet weak var teacherCheckBoxBtn: UIButton!
    @IBOutlet weak var supervisorCheckBoxBtn: UIButton!
    @IBOutlet weak var observerCheckBoxBtn: UIButton!
    @IBOutlet weak var teacherSwitchBtn: UIButton!
    @IBOutlet weak var supervisorSwitchBtn: UIButton!
    @IBOutlet weak var observerSwitchBtn: UIButton!
    @IBOutlet weak var switchToLbl: UILabel!

    var teachingRoleList : [String] = ["Teacher", "Supervisor", "Observer"]

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
        self.teacherSwitchBtn.isHidden = true
        self.supervisorSwitchBtn.isHidden = true
        self.observerSwitchBtn.isHidden = true
        
        self.getProfileAPI()
    } 
    
    @IBAction func backBtnTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func editProfileBtnTapped(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.editProfileViewController(), animated: true)
    }
    
    @IBAction func changePassowrdBtnTapped(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.changePasswordViewController(), animated: true)
    }
    
    @IBAction func requestForAddSchoolBtnTapped(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.addSchoolViewController(), animated: true)
    }
    
    @IBAction func removeAccountBtnTapped(_ sender: Any) {
        let alert = UIAlertController(title: "Are you sure you want to remove your account?", message: nil, preferredStyle: .alert)
        let noAction = UIAlertAction(title: "No", style: .cancel, handler: { (action) in })
        let yesAction = UIAlertAction(title: "Yes", style: .default, handler: { (action) in
            self.removeAccountApi()
        })
        alert.addAction(noAction)
        alert.addAction(yesAction)
        DispatchQueue.main.async {
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    @IBAction func teacherCheckboxBtnTapped(_ sender: Any) {
        if teacherCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxUnselected")!.pngData() {
            teacherCheckBoxBtn.setImage(#imageLiteral(resourceName: "checkBoxSelected"), for: .normal)
            self.updateRoleApi()
        }
        else {
            if supervisorCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxUnselected")!.pngData() && observerCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxUnselected")!.pngData() {
                iToast.show("You need to select at least one role")
            }
            else {
                teacherCheckBoxBtn.setImage(#imageLiteral(resourceName: "checkBoxUnselected"), for: .normal)
                self.updateRoleApi()
            }
        }  
    }
    
    @IBAction func supervisorCheckboxBtnTapped(_ sender: Any) {
        if supervisorCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxUnselected")!.pngData() {
            supervisorCheckBoxBtn.setImage(#imageLiteral(resourceName: "checkBoxSelected"), for: .normal)
            self.updateRoleApi()
        }
        else {
            if teacherCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxUnselected")!.pngData() && observerCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxUnselected")!.pngData() {
                iToast.show("You need to select at least one role")
            }
            else {
                supervisorCheckBoxBtn.setImage(#imageLiteral(resourceName: "checkBoxUnselected"), for: .normal)
                self.updateRoleApi()
            }
        }
    }
    
    @IBAction func observerCheckboxBtnTapped(_ sender: Any) {
        if observerCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxUnselected")!.pngData() {
            observerCheckBoxBtn.setImage(#imageLiteral(resourceName: "checkBoxSelected"), for: .normal)
            self.updateRoleApi()
        }
        else {
            if teacherCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxUnselected")!.pngData() && supervisorCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxUnselected")!.pngData() {
                iToast.show("You need to select at least one role")
            }
            else {
                observerCheckBoxBtn.setImage(#imageLiteral(resourceName: "checkBoxUnselected"), for: .normal)
                self.updateRoleApi()
            }
        }
    }
    
    @IBAction func emailBtnTap(_ sender: Any) {
        let appURL = URL(string: "mailto:\(emailBtn.currentTitle ?? "")")!
        UIApplication.shared.open(appURL, options: [:], completionHandler: nil)
    }
    
    @IBAction func phoneBtnTap(_ sender: Any) {
        if let url = URL(string: "tel://\(phoneBtn.currentTitle ?? "")") {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
    @IBAction func teacherSwitchBtnTapped(_ sender: Any) {
        UserDefaults.standard.setValue("1", forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE)
        self.updateCurrentRoleApi(currentRoleStr: "1")
        initialiseAppWithController(UIStoryboard.tabBarViewController())
    }
    
    @IBAction func supervisorSwitchBtnTapped(_ sender: Any) {
        UserDefaults.standard.setValue("2", forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE)
        self.updateCurrentRoleApi(currentRoleStr: "2")
        initialiseAppWithController(UIStoryboard.tabBarViewController())
    }
    
    @IBAction func observerSwitchBtnTapped(_ sender: Any) {
        UserDefaults.standard.setValue("3", forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE)
        self.updateCurrentRoleApi(currentRoleStr: "3")
        initialiseAppWithController(UIStoryboard.tabBarViewController())
    }
    
    func updateCurrentRoleApi(currentRoleStr : String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let param1:[String:String] = ["role":currentRoleStr]
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.UPDATE_CURRENT_ROLE_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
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
    
    func updateRoleApi() {
        var roleStr = ""
        if teacherCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxSelected")!.pngData() {
            roleStr = "1,"
        }
        if supervisorCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxSelected")!.pngData() {
            roleStr = roleStr + "2,"
        }
        if observerCheckBoxBtn.image(for: .normal)!.pngData() == UIImage(named: "checkBoxSelected")!.pngData() {
            roleStr = roleStr + "3,"
        }
        let finalRoleStr : String = String(roleStr.dropLast())
        
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let param1:[String:String] = ["role":finalRoleStr]
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.UPDATE_ROLE_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.getProfileAPI()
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
    
    func getProfileAPI() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GET_PROFILE_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.profleImgView.sd_setImage(with: URL.init(string: json["data"]["image"].stringValue.trimURLString()), placeholderImage: #imageLiteral(resourceName: "profile_picture"))
                    self.nameLbl.text = json["data"]["fname"].stringValue + " " + json["data"]["lname"].stringValue
                    self.emailBtn.setTitle(json["data"]["email"].stringValue, for: .normal)
                    self.phoneBtn.setTitle(json["data"]["phone"].stringValue, for: .normal)
                    self.subscriptionDaysLbl.text = ""
                    self.switchToLbl.isHidden = false
                    if json["data"]["role"].stringValue.contains("1") {
                        self.subscriptionDaysLbl.text = json["data"]["day_left"].stringValue + " days left for your next subscription."
                    }
                    UserDefaults.standard.setValue(json["data"]["fname"].stringValue + " " + json["data"]["lname"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_NAME)
                    UserDefaults.standard.setValue(json["data"]["email"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_EMAIL)
                    UserDefaults.standard.setValue(json["data"]["phone"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_PHONE)
                    
                    self.teacherSwitchBtn.isHidden = true
                    self.supervisorSwitchBtn.isHidden = true
                    self.observerSwitchBtn.isHidden = true
                        
                    let roleStr = json["data"]["role"].stringValue
                    if roleStr.contains("1") {
                        self.teacherCheckBoxBtn.setImage(#imageLiteral(resourceName: "checkBoxSelected"), for: .normal)
                        self.teacherSwitchBtn.isHidden = false
                    }
                    if roleStr.contains("2") {
                        self.supervisorCheckBoxBtn.setImage(#imageLiteral(resourceName: "checkBoxSelected"), for: .normal)
                        self.supervisorSwitchBtn.isHidden = false
                    }
                    if roleStr.contains("3") {
                        self.observerCheckBoxBtn.setImage(#imageLiteral(resourceName: "checkBoxSelected"), for: .normal)
                        self.observerSwitchBtn.isHidden = false
                    }
                    
                    if roleStr == "1" {
                        self.switchToLbl.isHidden = true
                        UserDefaults.standard.setValue("1", forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE)
                        self.updateCurrentRoleApi(currentRoleStr: "1")
                    }
                    if roleStr == "2" {
                        self.switchToLbl.isHidden = true
                        UserDefaults.standard.setValue("2", forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE)
                        self.updateCurrentRoleApi(currentRoleStr: "2")
                    }
                    if roleStr == "3" {
                        self.switchToLbl.isHidden = true
                        UserDefaults.standard.setValue("3", forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE)
                        self.updateCurrentRoleApi(currentRoleStr: "3")
                    }
                      
                    let currentRole = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as? String ?? ""
                    if currentRole == "1" {
                        self.teacherSwitchBtn.isHidden = true
                    }
                    else if currentRole == "2" {
                        self.supervisorSwitchBtn.isHidden = true
                    }
                    else if currentRole == "3" {
                        self.observerSwitchBtn.isHidden = true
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
    
    func removeAccountApi() {
        let param1:[String:String] = [
            "id": UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_ID) as! String
        ]
        print(param1)
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.REMOVE_ACCOUNT_API, sendJson: param1, successBlock: { (json) in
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
