//
//  EnforcementSignUpViewController.swift
//  VanityPass
//
//  Created by Amit on 05/03/19.
//  Copyright © 2019 Amit. All rights reserved.
//

import UIKit
import DropDown
import FRHyperLabel

struct SchoolStruct {
    var name: String!
     var id: String!
}

class SignUpViewController: UIViewController {
    @IBOutlet weak var firstNameTextField: UITextField!
    @IBOutlet weak var lastNameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var confirmPasswordTextField: UITextField!
    @IBOutlet weak var teachingRoleTextField: UITextField!
    @IBOutlet weak var schoolTextField: UITextField!
    @IBOutlet weak var label: FRHyperLabel!
    @IBOutlet weak var alreadyHaveAccountSignInLbl: UILabel!
    @IBOutlet weak var signupBtn: UIButton!
    var subcriptionClickBool : Bool = false
    var freeTrialClickBool : Bool = false

    var selectedRoleList : [String] = []
    var teachingRoleList : [String] = ["Teacher", "Supervisor", "Observer"]  
    var schoolList : [SchoolStruct] = []
    let dropDown = DropDown()
    let multiDropDown = DropDown()
    var selectedSchoolIdStr : String!
    var timer: Timer? = nil

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if subcriptionClickBool {
            signupBtn.setTitle("Start Subscription", for: .normal)
        }
        else if freeTrialClickBool {
            signupBtn.setTitle("Start Free Trial Now", for: .normal)
        }
        else {
            signupBtn.setTitle("Registration Now", for: .normal)
        }
        
        let yourAttributes = [NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "RobotoCondensed-Regular", size: 16.0)]
        let yourOtherAttributes = [NSAttributedString.Key.foregroundColor: UIColor.init(red: 252/255, green: 181/255, blue: 103/255, alpha: 1.0), NSAttributedString.Key.font: UIFont(name: "RobotoCondensed-Bold", size: 16.0)!, .underlineStyle: NSUnderlineStyle.single.rawValue] as [NSAttributedString.Key : Any]
        
        let partOne = NSMutableAttributedString(string: "Already have an account? ", attributes: yourAttributes as [NSAttributedString.Key : Any])
        let partTwo = NSMutableAttributedString(string: "Sign In", attributes: yourOtherAttributes as [NSAttributedString.Key : Any])
        
        let combination = NSMutableAttributedString()
        combination.append(partOne)
        combination.append(partTwo)
        
        alreadyHaveAccountSignInLbl.attributedText = combination

        self.customizeDropDown()
        self.customizeMultiDropDown()

        label.numberOfLines = 0

        let string = "By clicking join now, you agree to MyTeachingApp Privacy Policy & Term and Conditions."
        
        let attributes = [NSAttributedString.Key.foregroundColor: UIColor.lightGray,
                          NSAttributedString.Key.font: UIFont.preferredFont(forTextStyle: UIFont.TextStyle.headline)]
        
        label.attributedText = NSAttributedString(string: string, attributes: attributes)
        
        label.linkAttributeDefault = [NSAttributedString.Key.foregroundColor: default_ThemeColor,
        NSAttributedString.Key.font: UIFont.preferredFont(forTextStyle: UIFont.TextStyle.headline), NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue, NSAttributedString.Key.underlineColor: default_ThemeColor]
       
        //Step 2: Define a selection handler block
        let handler = {
            (hyperLabel: FRHyperLabel?, substring: String?) -> Void in
            if substring == "Privacy Policy" {
                let viewController = UIStoryboard.privacyPolicyViewController()
                self.navigationController?.pushViewController(viewController, animated: true)
            }
            else if substring == "Term and Conditions." {
                let viewController = UIStoryboard.termsAndConditionsViewController()
                self.navigationController?.pushViewController(viewController, animated: true)  
            }
        }
        
        //Step 3: Add link substrings
        label.setLinksForSubstrings(["Privacy Policy", "Term and Conditions."], withLinkHandler: handler)
        
//        self.getSchoolApi(searchTextStr: "")
    }  
    
    func getSchoolApi(searchTextStr: String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let urlStr = BASE_URL + PROJECT_URL.SCHOOL_API + "?name=\(searchTextStr)"
            let validUrlStr = urlStr.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: validUrlStr!, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.schoolList.removeAll()
                    var schoolNameList : [String] = []
                    for i in 0..<json["data"].count {
                        self.schoolList.append(SchoolStruct.init(name: json["data"][i]["name"].stringValue, id: json["data"][i]["id"].stringValue))
                        schoolNameList.append(json["data"][i]["name"].stringValue)
                    }
                    
                    self.setupDropDown(arr: schoolNameList,textfield: self.schoolTextField)
                    self.dropDown.reloadAllComponents()

                }
                else {
                    iToast.show(json["message"].stringValue)
                    if json["status"].stringValue == "Subscription Expired" {
                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
                    }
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
    
    func customizeDropDown() {
        dropDowns.forEach {
            /*** FOR CUSTOM CELLS ***/
            $0.cellNib = UINib(nibName: "MyCell", bundle: nil)
            $0.customCellConfiguration = { (index: Index, item: String, cell: DropDownCell) -> Void in
                guard let cell = cell as? MyCell else { return }
                // Setup your custom UI components
            }
        }
    }
    lazy var dropDowns: [DropDown] = {
        return [
            self.dropDown
        ]
    }()
    
    func customizeMultiDropDown() {
        multidropDowns.forEach {
            /*** FOR CUSTOM CELLS ***/
            $0.cellNib = UINib(nibName: "MyCell", bundle: nil)
            $0.customCellConfiguration = { (index: Index, item: String, cell: DropDownCell) -> Void in
                guard let cell = cell as? MyCell else { return }
                // Setup your custom UI components
            }
        }
    }
    lazy var multidropDowns: [DropDown] = {
        return [
            self.multiDropDown
        ]
    }()
    
    func setupDropDown(arr:[String],textfield:UITextField) {
        dropDown.anchorView = textfield.superview
        dropDown.selectionBackgroundColor = UIColor.lightGray
        dropDown.bottomOffset = CGPoint(x: 0, y: (textfield.superview?.bounds.height ?? 0) + 10)
        dropDown.dataSource = arr
        if textfield == self.schoolTextField {
            for i in 0..<self.schoolList.count {
                if self.schoolList[i].name == self.schoolTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.schoolTextField {
                self.schoolTextField.text = item
                selectedSchoolIdStr = self.schoolList[index].id
            }
        }
    }
    
    func setupMultiDropDown(arr:[String],textfield:UITextField) {
        if textfield == self.teachingRoleTextField {
            multiDropDown.anchorView = textfield
            multiDropDown.selectionBackgroundColor = UIColor.lightGray
            multiDropDown.bottomOffset = CGPoint(x: 0, y: textfield.bounds.height+10)
            multiDropDown.dataSource = arr
            if textfield == self.teachingRoleTextField {
                for i in 0..<teachingRoleList.count {
                    if selectedRoleList.contains(teachingRoleList[i]) {
                        multiDropDown.selectRow(at: i)
                    }
                }
            }
            
            multiDropDown.show()
            multiDropDown.multiSelectionAction = { [unowned self] (index, item) in
                if textfield == self.teachingRoleTextField {
                    var str : String! = ""
                    
                    self.selectedRoleList.removeAll()
                    for i in 0..<index.count {
                        self.selectedRoleList.append(self.teachingRoleList[index[i]])
                        str = str + "\(item[i])" + ","
                    }
                    self.teachingRoleTextField.text = String(str.dropLast(1))
                }
            }
        }
    }
    
    @IBAction func selectTeachingRoleBtnTap(_ sender: Any) {
        self.setupMultiDropDown(arr: teachingRoleList, textfield: self.teachingRoleTextField)
    }
      
//    @IBAction func selectSchoolBtnTap(_ sender: Any) {
//        var schoolNameList : [String] = []
//        for i in 0..<self.schoolList.count {
//            schoolNameList.append(self.schoolList[i].name)
//        }
//        self.setupDropDown(arr: schoolNameList, textfield: self.schoolTextField)
//    }
    
    @IBAction func signUpBtnTap(_ sender: Any) {
        if (firstNameTextField.text?.isEmpty)! {
            showInvalidInputAlert("First Name")
        }
        else if (lastNameTextField.text?.isEmpty)! {
            showInvalidInputAlert("Last Name")
        }
        else if !(ValidationManager.validateEmail(email: emailTextField.text!)) {
            showInvalidInputAlert("Email")
        }
        else if (passwordTextField.text?.isEmpty)! {
            showInvalidInputAlert("Password")
        }
        else if ValidationManager.validatePassword(password: passwordTextField.text!) == 0 {
            showPasswordLengthAlert()
        }
        else if (confirmPasswordTextField.text?.isEmpty)! {
            showInvalidInputAlert("Confirm Password")
        }
        else if (passwordTextField.text != confirmPasswordTextField.text) {
            showPasswordUnEqualAlert()
        }  
        else if (teachingRoleTextField.text?.isEmpty)! {
            showInvalidInputAlert("Teaching Role")
        }
        else if (schoolTextField.text?.isEmpty)! {
            iToast.show("Please select school")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            
            var selectedRoleStr = ""
            for i in 0..<self.teachingRoleList.count {
                if selectedRoleList.contains(self.teachingRoleList[i]) {
                    selectedRoleStr = selectedRoleStr + "\(i+1)" + ","
                }
            }  
            
            selectedRoleStr = String(selectedRoleStr.dropLast(1))
  
            let param1:[String:String] = ["fname": self.firstNameTextField.text!,
                                          "lname": self.lastNameTextField.text!,
                                          "email": self.emailTextField.text!,
                                          "phone" : "",
                                          "password": self.passwordTextField.text!,
                                          "role": "\(selectedRoleStr)",
                                          "school_id" : selectedSchoolIdStr,
                                          "is_subscribe" : "0",
                                          "subscribe_days" : "0"
            ]
            print(param1)  
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.REGISTER_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                   
                    if json["IsTeacherRegistered"].stringValue == "1" {
                        //                    self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
    //                    self.navigationController?.popViewController(animated: true)
                        
                        UserDefaults.standard.setValue(true, forKey: USER_DEFAULTS_KEYS.IS_LOGIN)
                        UserDefaults.standard.setValue(json["data"]["token"].stringValue, forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN)
                        UserDefaults.standard.setValue(json["data"]["fname"].stringValue + " " + json["data"]["lname"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_NAME)
                        UserDefaults.standard.setValue(json["data"]["id"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_ID)
                        UserDefaults.standard.setValue(json["data"]["email"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_EMAIL)
                        UserDefaults.standard.setValue(json["data"]["school_id"].stringValue, forKey: USER_DEFAULTS_KEYS.SCHOOL_ID)
                        UserDefaults.standard.setValue(json["data"]["school_name"].stringValue, forKey: USER_DEFAULTS_KEYS.SCHOOL_NAME)
                        UserDefaults.standard.setValue(json["data"]["phone"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_PHONE)

                        if json["data"]["current_role"].stringValue == "" {
                            UserDefaults.standard.setValue(json["data"]["role"].stringValue.prefix(1), forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE)
                        }
                        else {
                            UserDefaults.standard.setValue(json["data"]["current_role"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE)
                        }
                        UserDefaults.standard.synchronize()
                        
                        initialiseAppWithController(UIStoryboard.tabBarViewController())

    //                    if self.subcriptionClickBool {
    //                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
    //                    }
    //                    else if self.freeTrialClickBool {
    //                        initialiseAppWithController(UIStoryboard.tabBarViewController())
    //                    }
    //                    else {
    //                        initialiseAppWithController(UIStoryboard.tabBarViewController())
    //                    }
                    } else {
                        logoutUser()
                        iToast.show("E-mail sent successfully, Please verify your mail Id.")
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
    
    @IBAction func loginBtnTap(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.loginViewController(), animated: true)
    }  
}

extension SignUpViewController : UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        if textField == schoolTextField{
            let placeTextFieldStr = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) ?? string
            timer?.invalidate()
            timer = Timer.scheduledTimer(
                timeInterval: 0.5,
                target: self,
                selector: #selector(getHints),
                userInfo: placeTextFieldStr,
                repeats: false)
        }
        return true
    }
    
    @objc func getHints(timer: Timer) {
        let userInfo = timer.userInfo as! String
        if userInfo.count > 2 {
            self.getSchoolApi(searchTextStr: userInfo)
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == schoolTextField {
//            textField.text = ""
        }
    }
}
