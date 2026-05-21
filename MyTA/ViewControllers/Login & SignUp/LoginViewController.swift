//
//  ViewController.swift
//  VanityPass
//
//  Created by Amit on 05/03/19.
//  Copyright © 2019 Amit. All rights reserved.
//

import UIKit
//import GoogleSignIn
//import FBSDKCoreKit
//import FBSDKLoginKit

class LoginViewController: UIViewController {
    @IBOutlet weak var baseUIView: UIView!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
//    @IBOutlet weak var passwordEyeBtn: UIButton!  
    @IBOutlet weak var rememberMeBtn: UIButton!
    @IBOutlet weak var newUserSignUpLbl: UILabel!
  
    var fcmKey : String?
        
    override func viewDidLoad() {
        super.viewDidLoad()
       
        let yourAttributes = [NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "RobotoCondensed-Regular", size: 16.0)]
        let yourOtherAttributes = [NSAttributedString.Key.foregroundColor: UIColor.init(red: 252/255, green: 181/255, blue: 103/255, alpha: 1.0), NSAttributedString.Key.font: UIFont(name: "RobotoCondensed-Bold", size: 16.0)!, .underlineStyle: NSUnderlineStyle.single.rawValue] as [NSAttributedString.Key : Any]
  
        let partOne = NSMutableAttributedString(string: "Don't have an account? ", attributes: yourAttributes as [NSAttributedString.Key : Any])
        let partTwo = NSMutableAttributedString(string: "Sign Up", attributes: yourOtherAttributes as [NSAttributedString.Key : Any])

        let combination = NSMutableAttributedString()
        combination.append(partOne)
        combination.append(partTwo)
        
        newUserSignUpLbl.attributedText = combination
    }
        
    @IBAction func forgotPasswordBtnTap(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.forgotPasswordViewController(), animated: true)
    }  
    
    @IBAction func loginBtnTap(_ sender: Any) {
        if !(ValidationManager.validateEmail(email: emailTextField.text!)) {
            showInvalidInputAlert("Email")
        }
        else if (passwordTextField.text?.isEmpty)! {
            showInvalidInputAlert("Password")
        }
        else if ValidationManager.validatePassword(password: passwordTextField.text!) == 0 {
            showPasswordLengthAlert()
        }  
        else if Reachability.isConnectedToNetwork() { 
            showProgressOnView(self.view)
            let param1:[String:String] = ["email":self.emailTextField.text!,
                                          "password": self.passwordTextField.text!,
//                                          "fcm" : UserDefaults.standard.object(forKey: USER_DEFAULTS_KEYS.FCM_KEY) as? String ?? "",
            ]
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.LOGIN_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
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
    
    @IBAction func registerBtnTap(_ sender: Any) {
//        let viewController = UIStoryboard.signUpViewController()
//        self.navigationController?.pushViewController(viewController, animated: true)  
    }
    
    @IBAction func gmailLoginBtnTap(_ sender: Any) {
//        GIDSignIn.sharedInstance().presentingViewController = self
//        GIDSignIn.sharedInstance().delegate = self
//        GIDSignIn.sharedInstance().clientID = GOOGLE_CLIENT_ID
//        GIDSignIn.sharedInstance().signIn()
    }
    
    @IBAction func facebookLoginBtnTap(_ sender: Any) {
//        let fbLoginManager : LoginManager = LoginManager()
//        fbLoginManager.logIn(permissions: ["email"], from: self) { (result, error) -> Void in
//            if (error == nil){
//                let fbloginresult : LoginManagerLoginResult = result!
//                // if user cancel the login
//                if (result?.isCancelled)!{
//                    return
//                }
//                if(fbloginresult.grantedPermissions.contains("email"))
//                {
//                    self.getFBUserData()
//                }
//                else {
//                    showPopUpWithTitle(viewController: self, title: "Your data is not found, Please Signup manually".localized)
//
//                }
//            }
//            else {
//                showPopUpWithTitle(viewController: self, title: "Your data is not found, Please Signup manually".localized)
//            }
//        }
    }
    
    func getFBUserData(){
//        if((AccessToken.current) != nil){
//            GraphRequest(graphPath: "me", parameters: ["fields": "id, name, first_name, last_name, picture.type(large), email"]).start(completionHandler: { (connection, result, error) -> Void in
//           if (error == nil){
//             //everything works print the user data
//            let data:[String:AnyObject] = result as! [String : AnyObject]
//            if data["email"] as? String != nil {
//                self.socialLoginApi(email: data["email"] as? String ?? "", fname: data["first_name"] as? String ?? "", lname: data["last_name"] as? String ?? "", tokenIDStr: data["id"] as? String ?? "")
//            }
//            else {
//                showPopUpWithTitle(viewController: self, title: "Your data is not found, Please Signup manually".localized)
//            }
//           }
//         })
       }
    }
    
    func socialLoginApi(email:String, fname:String, lname:String, tokenIDStr:String) {
//        if Reachability.isConnectedToNetwork() {
//            showProgressOnView(self.view)
//            let param1:[String:String] = [
//                "email":email,
//                "fname": fname,
//                "lname": lname,
//                "social_token": tokenIDStr,
//                "fcm" : UserDefaults.standard.object(forKey: USER_DEFAULTS_KEYS.FCM_KEY) as? String ?? "",
//                "language" : UserDefaults.standard.object(forKey: USER_DEFAULTS_KEYS.APP_LANGUAGE) as? String ?? "en"
//            ]
//            print(param1)
//            ServerClass.sharedInstance.sendMultipartRequestToServer(urlString: BASE_URL + PROJECT_URL.SOCIAL_LOGIN_API, sendJson: param1, successBlock: { (json) in
//                print(json)
//                hideAllProgressOnView(self.view)
//                let success = json["success"].stringValue
//                if success  == "true"  {
//                    UserDefaults.standard.setValue(json["data"]["token"].stringValue, forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN)
//                    UserDefaults.standard.set(json["data"]["id"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_ID)
//                    UserDefaults.standard.set(json["data"]["fname"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_FIRST_NAME)
//                    UserDefaults.standard.set(json["data"]["lname"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_LAST_NAME)
//                    UserDefaults.standard.set(json["data"]["email"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_EMAIL)
//                    UserDefaults.standard.set(json["data"]["image"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_IMAGE)
//                    UserDefaults.standard.set(json["data"]["phone"].stringValue, forKey: USER_DEFAULTS_KEYS.USER_PHONE)
//                    UserDefaults.standard.set("Kuwait", forKey: USER_DEFAULTS_KEYS.USER_COUNTRY)
//
//                    UserDefaults.standard.set(true, forKey: USER_DEFAULTS_KEYS.IS_LOGIN)
//
//                    UserDefaults.standard.set(true, forKey: USER_DEFAULTS_KEYS.IS_REMEMBER_ME)
//
//                    if self.isComingFromSideMenu == true {
//                        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "SIDE_MENU"), object: nil, userInfo: ["selectedIndex": "0"])
//                        self.navigationController?.pushViewController(UIStoryboard.homeViewController(), animated: true)
//                    }
//                    else {
//                        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "SIDE_MENU"), object: nil, userInfo: ["selectedIndex": "-1"])
//                        self.navigationController?.popViewController(animated: true)
//                    }
//                }
//                else {
//                    showPopUpWithTitle(viewController: self, title: json["message"].stringValue)
//                }
//            }, errorBlock: { (NSError) in
//                showPopUpWithTitle(viewController: self, title: kUnexpectedErrorAlertString.localized)
//                hideAllProgressOnView(self.view)
//            })
//        }
//        else{
//            showPopUpWithTitle(viewController: self, title: "Please Check internet connection".localized)
//        }
//    }
}

//extension LoginViewController : GIDSignInDelegate {
//    func sign(_ signIn: GIDSignIn!, didSignInFor user: GIDGoogleUser!, withError error: Error!) {
//        if let user = user {
//            let userID = user.userID
//            //        let fullName = user.profile.name
//            let givenName = user.profile.givenName ?? ""
//            let familyName = user.profile.familyName ?? ""
//
//            let email = user.profile.email
//            if email != nil {
//                self.socialLoginApi(email: email!, fname: givenName ?? "", lname: familyName ?? "", tokenIDStr: userID ?? "")
//            }
//            else {
//                showPopUpWithTitle(viewController: self, title: "Your data is not found, Please Signup manually".localized)
//            }
//        }
//    }
//}
