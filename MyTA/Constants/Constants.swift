//
//  Constants.swift
//  TeamLink
//
//  Created by chawtech solutions on 3/01/18.
//  Copyright © 2018 chawtech solutions. All rights reserved.
//..................Latest Project Update On 15 Aug 2018..............................................

import UIKit
import MBProgressHUD
import LGSideMenuController
import SDWebImage
import AVFoundation
import SwiftyJSON

struct Level_Count_Struct
{
    var id:String = ""
    var name:String = ""
    var depth:String = ""
}

var levelCountArr = [Level_Count_Struct]()
struct Label_Sruct
{
    var level_id:String = ""
    var level_name:String = ""
    var jsonIndex:String = ""
}
var levelArr = [Label_Sruct]()
var levelNamesArr = [String]()
var selectedLevelId:String = "0"
var selectedLavelIdForServer:String = ""
var tempJson:JSON = JSON()
var tempJsonArr = [JSON]()


typealias FetchProfileResponse = (Bool) -> Void

let IS_IPHONE_5 = UIScreen.main.bounds.width == 320
let IS_IPHONE_6 = UIScreen.main.bounds.width == 375
let IS_IPHONE_6P = UIScreen.main.bounds.width == 414
let IS_IPAD = UIScreen.main.bounds.width >= 768.0
let IS_IPAD_Mini = UIScreen.main.bounds.width == 768.0
let IS_IPAD_Pro = UIScreen.main.bounds.width == 834.0
let IS_IPAD_Pro12 = UIScreen.main.bounds.width == 1024.0


let appDelegateInstance = UIApplication.shared.delegate as! AppDelegate

//let sideMenuViewController = appDelegateInstance.window?.rootViewController as! LGSideMenuController

let kPasswordMinimumLength = 6 
let kPasswordMaximumLength = 15
let kUserFullNameMaximumLength = 56
let kPhoneNumberMaximumLength = 10
let kMessageMinimumLength = 25
let kMessageMaximumLength = 250

let selectionColor = UIColor(red: 36/255.0, green: 98/255.0, blue: 126/255.0, alpha: 1.0)

let kLostInternetConnectivityAlertString = "Your internet connection seems to be lost." as String
let kEmoticonInputErrorAlertString = "Emoticons aren't allowed." as String
let kPasswordLengthAlertString = NSString(format:"The Password should consist at least %d characters.",kPasswordMinimumLength) as String
let kPasswordWhiteSpaceAlertString = "The Password should not contain any whitespaces." as String
let kUnequalPasswordsAlertString = "Both Passwords do not match." as String
let kEqualPasswordsAlertString = "Old & New Password are same." as String
let kMessageTextViewPlaceholderString = "Write your experience..." as String
let kMesssageLengthAlertString = NSString(format:"The Message should consist at least %d-%d characters.",kMessageMinimumLength,kMessageMaximumLength) as String
let kUnexpectedErrorAlertString = "An unexpected error has occurred. Please try again." as String
let kNoDataFoundAlertString = "Sorry! No data found." as String
let kSignUpCaseAlertString = "Password should contains at least 1 Upper Case, 1 Lower Case, 1 number & 1 special character."

//let BASE_URL = "https://demo-dsp.xyz/myta/"
//let TRUST_BASE_URL = "https://demo-dsp.xyz/myta/"

let BASE_URL = "https://myta.myteachingapp.com.au/"
let TRUST_BASE_URL = "https://myta.myteachingapp.com.au/"


let default_ThemeColor : UIColor = UIColor.init(red: 13/255, green: 148/255, blue: 142/255, alpha: 1.0) 

let approve_Color : UIColor = UIColor.init(red: 56/255, green: 142/255, blue: 60/255, alpha: 1.0)
let pending_Color : UIColor = UIColor.init(red: 252/255, green: 181/255, blue: 103/255, alpha: 1.0)
let rejected_Color : UIColor = UIColor.init(red: 252/255, green: 177/255, blue: 175/255, alpha: 1.0)


struct PROJECT_URL { 
    /****** COMMON API ******/
    static let LOGIN_API = "api/auth/login"
    static let REGISTER_API = "api/auth/register"
    static let FORGOT_PASSWORD_API = "api/auth/forgot"
    static let CHANGE_PASSWORD_API = "api/main/change_password"
    static let PURCHASE_SUBCRIPTION_API = "api/Auth/purchase_subscription"
    static let UPDATE_FCM_API = "api/main/update_fcm"  
    static let GET_SUBSCRIPTION_PRICE_API = "api/auth/getsubscriptionprices"
    
    static let CREATE_PDP_PLAN_API = "api/main/add_pdp_plan"
    static let PDP_PLAN_LIST_API = "api/main/pdp_plan_list"
    static let PDP_PLAN_OBSERVATION_LIST_API = "api/main/pdp_plan_observation_list"
    static let PDP_PLAN_OBSERVATION_UPDATE_STATUS_API = "api/main/pdp_observation_updatestatus"  
    static let PDP_PLAN_DETAILS_API = "api/main/pdp_plan_datail"
    static let INVITE_SUPERVISOR_API = "api/main/invite_supervisor"
    static let INVITE_OBSERVER_API = "api/main/invite_observer"
    
    static let CREATE_LESSON_PLAN_API = "api/main/add_lesson_plan"
    static let LESSON_PLAN_LIST_API = "api/main/lesson_plan_list"
    static let LESSON_PLAN_OBSERVATION_LIST_API = "api/main/lesson_plan_observation_list"
    static let LESSON_PLAN_OBSERVATION_UPDATE_STATUS_API = "api/main/lesson_observation_updatestatus"
    
    static let CREATE_PROFESSIONAL_DEVELOPMENT_API = "api/main/add_professional"
    static let PROFESSIONAL_DEVELOPMENT_LIST_API = "api/main/professional_list"
    
    static let CREATE_PROFESSIONAL_JOURNAL_API = "api/main/add_jounal"
    static let PROFESSIONAL_JOURNAL_API = "api/main/jounal_list"
    
    static let CREATE_COLLEGIAL_METTING_API = "api/main/add_collegial_meeting"
    static let COLLEGIAL_METTING_API = "api/main/collegial_meeting_list"
    
    static let CREATE_PROFESSIONAL_MEMBERSHIP_API = "api/main/add_professional_membership"
    static let PROFESSIONAL_MEMBERSHIP_API = "api/main/professional_membership_list"
    
    static let STATE_API = "api/main/state_list"
    static let PROFESSIONAL_ACTIVITY_API = "api/main/professional_activity_list"
    static let SCHOOL_API = "api/auth/school_list"
    static let SUPERVISOR_LIST_API = "api/main/users_list"
    static let SUPERVISOR_WORK_LOCATION_API = "api/main/supervisors_work_location_list"
    static let TEACHING_INSTITUTION_API = "api/main/teaching_institution_list"
    static let GOAL_LIST_API = "api/main/goal_list"
    static let CLASS_LIST_API = "api/main/class_list"
    static let SUBJECT_LIST_API = "api/main/subject_list"
    static let TEACHER_AUTHORITY_LIST_API = "api/main/teacher_reg_auth_list"
    static let NATIONAL_PROFESSIONAL_ASSOCIATIONS_LIST_API = "api/main/national_prof_asso_list"
    static let MEETING_TYPE_LIST_API = "api/main/meeting_type_list"
    static let YEAR_LIST_API = "api/auth/year_list"
    
    static let ABOUT_US_API = "api/auth/about"
    static let GET_PROFILE_API = "api/main/get_profile"
    static let UPDATE_PROFILE_API = "api/main/update_profile"
    static let ADD_SCHOOL_API = "api/main/school_add"
    static let PRIVACY_POLICY_API = "api/auth/privacy"
    static let TERMS_API = "api/auth/term"
    static let CONTACT_US_API = "api/auth/contactus"
    static let FAQ_API = "api/auth/faq"
    static let LOGOUT_API = "api/auth/logout"
    static let REMOVE_ACCOUNT_API = "api/main/delete_account" 
    
    static let UPDATE_ROLE_API = "api/main/update_role"
    static let DELETE_LESSON_PLAN_API = "api/main/delete_lesson_plan"
    static let USER_LIST_PDP_PLAN_API = "api/main/user_list_pdp_plan"
    static let ADD_PDP_SUPERVISOR_PLAN_API = "api/main/add_pdp_plan_sup"
    static let GENERATE_INVOICE_API = "api/main/generate_invoice"
    static let UPDATE_CURRENT_ROLE_API = "api/main/update_current_role"
    static let OBSERVATION_LIST_API = "api/main/observation_list"
    static let OBSERVERATION_TEACHER_LIST_API = "api/main/observation_wise_list"
    static let OBSERVERATION_DETAILS_API = "api/main/observation_detail"
    static let ADD_OBSERVATION_API = "api/main/add_observation"
    static let GET_LESSON_PLAN_BY_USER_ID_API = "api/main/getLessonPlanByuserid"
    static let GET_STATES_TERRITORIES_JURISDICTION_API = "api/auth/States_Terrritories_Jurisdictions"
    
    static let UPDATE_ISREAD_API = "api/main/update_isread"
    static let FORCE_UPDATE_API = "api/auth/force_update"    
} 

struct USER_DEFAULTS_KEYS {
    static let LOGIN_TOKEN = "loginToken"
    static let IS_LOGIN = "isLogin"
    static let USER = "User"
    static let USER_ID = "userId"
    static let TYPE = "type"
    static let FCM_KEY = "fcmKey"
    static let USER_NAME = "userName"
    static let USER_IMAGE = "userImage"
    static let USER_EMAIL = "userEmail"
    static let USER_PHONE = "userPhone"
    static let SCHOOL_ID = "schoolId"
    static let SCHOOL_NAME = "schoolName"
    static let USER_CURRENT_ROLE = "userCurrentRole"
}

//MARK:- Logout User
func logoutUser()
{
    UserDefaults.standard.set(false, forKey: USER_DEFAULTS_KEYS.IS_LOGIN)
    flushUserDefaults()
    clearImageCache()
    let navViewController = UINavigationController(rootViewController: UIStoryboard.loginViewController())
    navViewController.navigationBar.isHidden = true
    UIApplication.shared.delegate?.window??.rootViewController = navViewController    
}

//MARK:- Remove User Defaults
func flushUserDefaults()
{
    UserDefaults.standard.removeObject(forKey: USER_DEFAULTS_KEYS.IS_LOGIN)
    UserDefaults.standard.removeObject(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN)
}

//MARK:- Initialise App
func initialiseAppWithController(_ controller : UIViewController)
{
    let navigationController = UINavigationController(rootViewController: controller)
    navigationController.isNavigationBarHidden = true
    //    let sideMenuController = LGSideMenuController(rootViewController: navigationController, leftViewController:UIStoryboard.sideMenuViewController(), rightViewController: nil)
    //    sideMenuController.leftViewWidth = 250.0
    //    sideMenuController.rootViewLayerShadowColor = .black
    //    sideMenuController.leftViewPresentationStyle = .slideBelow
    //    sideMenuController.isRightViewSwipeGestureEnabled = false
    //    sideMenuController.isLeftViewSwipeGestureEnabled = false
    appDelegateInstance.window?.rootViewController = navigationController  
}

//MARK:- Alert Methods
func showNoDataFoundAlert()
{
    UIAlertController.showInfoAlertWithTitle("", message: kNoDataFoundAlertString , buttonTitle: "Okay")
}

func showLostInternetConnectivityAlert()
{
    UIAlertController.showInfoAlertWithTitle("Uh Oh!", message: kLostInternetConnectivityAlertString , buttonTitle: "Okay")
}

func showNonNumericInputErrorAlert(_ fieldName : String)
{
    UIAlertController.showInfoAlertWithTitle("Alert", message: String(format:"The %@ can only be numeric.",fieldName), buttonTitle: "Okay")
}

func showPasswordLengthAlert()
{
    UIAlertController.showInfoAlertWithTitle("Alert", message: kPasswordLengthAlertString, buttonTitle: "Okay")
}

func showPasswordWhiteSpaceAlert()
{
    UIAlertController.showInfoAlertWithTitle("Alert", message: kPasswordWhiteSpaceAlertString, buttonTitle: "Okay")
}

func showPasswordUnEqualAlert()
{
    UIAlertController.showInfoAlertWithTitle("Alert", message: kUnequalPasswordsAlertString, buttonTitle: "Okay")
}

func showPasswordEqualAlert() {
    UIAlertController.showInfoAlertWithTitle("Alert", message: kEqualPasswordsAlertString, buttonTitle: "Okay")
}

func showInvalidInputAlert(_ fieldName : String)
{
    UIAlertController.showInfoAlertWithTitle("Alert", message: String(format:"Please enter a valid %@.",fieldName), buttonTitle: "Okay")
}

func showMessageLengthAlert()
{
    UIAlertController.showInfoAlertWithTitle("Alert", message: kMesssageLengthAlertString , buttonTitle: "Okay")
}

func showSignUpCharacterCaseAlert()
{
    UIAlertController.showInfoAlertWithTitle("Alert", message: kSignUpCaseAlertString , buttonTitle: "Okay")
}

//MARK:- MBProgressHUD Methods
func showProgressOnView(_ view:UIView) {
    let loadingNotification = MBProgressHUD.showAdded(to: view, animated: true)
    loadingNotification.mode = MBProgressHUDMode.indeterminate
    loadingNotification.label.text = "Loading.."
}

func hideProgressOnView(_ view:UIView) {
    MBProgressHUD.hide(for: view, animated: true)
}

func hideAllProgressOnView(_ view:UIView) {
    MBProgressHUD.hide(for: view, animated: true)
}

//MARK:- Clear SDWebImage Cache
func clearImageCache() {
    SDImageCache.shared.clearDisk()
    SDImageCache.shared.clearMemory()
}


//MARK:- Fetch Device Width
func fetchDeviceWidth() -> CGFloat {
    if IS_IPHONE_5 {
        return 320
    } else if IS_IPHONE_6 {
        return 375
    } else if IS_IPHONE_6P{
        return 414
    }else if IS_IPAD_Mini {
        return 768
    } else if IS_IPAD_Pro {
        return 834.0
    }
    else if IS_IPAD_Pro12 {
        return 760
    }
    else {
        return 1024
    }
}

//MARK:- Fetch Device Height
func fetchDeviceHeight() -> CGFloat {
    if IS_IPHONE_5 {
        return 568
    } else if IS_IPHONE_6 {
        return 667
    } else if IS_IPHONE_6P {
        return 736
    } else if IS_IPAD_Mini {
        return 1024
    } else if IS_IPAD_Pro  {
        return 1112
    } else if IS_IPAD_Pro12  {
        return 1366
    }else {
        return 1366
    }
}

public func disableEditinginTextFieldWithTagArr(tagList:Array<Int>,targetView:UIView) {
    for index in tagList {
        let txtField =  targetView.viewWithTag(index) as! UITextField
        txtField.isEnabled = false
    }
}

//MARK:-document directory realted method
public func getDirectoryPath() -> String {
    let paths = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)
    let documentsDirectory = paths[0]
    return documentsDirectory
}

public func saveImageDocumentDirectory(usedImage:UIImage, nameStr:String) {
    let fileManager = FileManager.default
    let paths = (NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] as NSString).appendingPathComponent(nameStr)
    let imageData = usedImage.jpegData(compressionQuality: 0.5)
    fileManager.createFile(atPath: paths as String, contents: imageData, attributes: nil)
}

public func isTimeLyingBetween(target:String,from:String,to:String) -> Bool {
    var  isTimeLying = false
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.dateFormat = "h:mm a"
    formatter.amSymbol = "AM"
    formatter.pmSymbol = "PM"
    let fromTime = formatter.date(from: from)
    let toTime = formatter.date(from: to)
    let targetTime = formatter.date(from: target)
    
    if (fromTime?.compare(targetTime!) == .orderedAscending) && (targetTime?.compare(toTime!) == .orderedAscending)
    {
        isTimeLying = true
    }
    return isTimeLying
}

public func getTimeInAmPm()-> String? {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.dateFormat = "h:mm a"
    //        formatter.dateFormat = "h:mm a yyyy-MM-dd HH:mm:ss"
    formatter.amSymbol = "AM"
    formatter.pmSymbol = "PM"
    
    let dateString = formatter.string(from: Date())
    print("dateInAmPm : \(dateString)")
    return dateString
}

public func getDayName()->String? {
    let date = Date()
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
    let today = formatter.string(from: date)
    
    if let todayDate = formatter.date(from: today) {
        let myCalendar = NSCalendar(calendarIdentifier: NSCalendar.Identifier.gregorian)!
        let myComponents = myCalendar.components(.weekday, from: todayDate)
        let weekDay = myComponents.weekday
        switch weekDay {
        case 1:
            return "Sunday"
        case 2:
            return "Monday"
        case 3:
            return "Tuesday"
        case 4:
            return "Wednesday"
        case 5:
            return "Thursday"
        case 6:
            return "Friday"
        case 7:
            return "Saturday"
        default:
            print("Error fetching days")
            return "Day"
        }
    } else {
        return nil
    }
}
