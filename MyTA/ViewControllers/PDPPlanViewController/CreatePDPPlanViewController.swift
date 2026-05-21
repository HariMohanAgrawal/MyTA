//
//  CreatePDPPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

struct SupervisorStruct {
    var id : String = ""
    var name : String = ""
    var email : String = ""
    var phone : String = ""
}

class CreatePDPPlanViewController: UIViewController, closePlanPopUpTransparent, closeAPST {
    func closeAPST(list: [String]) {
        self.myGoalList = list
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * apstRowHeight)
        self.planUIViewHeightConstraints.constant = CGFloat(1090 + (self.myGoalList.count * apstRowHeight))
    
        self.goalTextField.text = ""
        self.apstTableView.reloadData()
    }
    
    func closeTimePopUpView() {
        for controller in self.navigationController!.viewControllers as Array {
            if controller.isKind(of: PDPPlanYearViewController.self) {
                self.navigationController!.popToViewController(controller, animated: true)
                break
            }
        }
    }
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var apstTableView: UITableView!
    @IBOutlet weak var apstTableViewHeightConstraints: NSLayoutConstraint!

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var stateTextField: UITextField!
    @IBOutlet weak var schoolTextField: UITextField!
    @IBOutlet weak var keyLearningAreasTextField: UITextField!
    @IBOutlet weak var teachingSubjectTextField: UITextField!
    @IBOutlet weak var coursesTextField: UITextField!
    @IBOutlet weak var classesTextField: UITextField!

    @IBOutlet weak var supervisorNameTextField: UITextField!
    @IBOutlet weak var supervisorEmailTextField: UITextField!
   @IBOutlet weak var supervisorTeacherRegistrationAuthorityTextField: UITextField!
    
    @IBOutlet weak var pdpGoalTextView: UITextView!
    @IBOutlet weak var goalTextField: UITextField!
    @IBOutlet weak var professionalLearningTextView: UITextView!
    @IBOutlet weak var evidenceTextView: UITextView!
    @IBOutlet weak var implementTextView: UITextView!
    @IBOutlet weak var selfAssessmentTextView: UITextView!
    @IBOutlet weak var annualReviewTextView: UITextView!
    @IBOutlet weak var optionalCommentTextView: UITextView!
    @IBOutlet weak var teacherSignatureUIView: UIView!
    @IBOutlet weak var closePdpBtn: UIButton!
    @IBOutlet weak var checkBoxImageView: UIImageView!

    @IBOutlet weak var personnalDetailsUIViewHeightConstraints: NSLayoutConstraint!
    @IBOutlet weak var supervisorDetailsUIViewHeightConstraints: NSLayoutConstraint!
    @IBOutlet weak var planUIViewHeightConstraints: NSLayoutConstraint!

    var stateList : [String] = []
    var teachingLearningList : [String] = ["Teaching", "Learning"]
    var employmentStatusList : [String] = ["Full-time", "Part-time"]
    var supervisorList : [SupervisorStruct] = []
    var supervisorWorkLocationList : [String] = []
    var dutiesList : [String] = ["Teaching Role", "Classroom Teacher / Practitioner", "Head Teacher", "Deputy Principal"]  
    var registrationAuthorityList : [String] = []

    let dropDown = DropDown()
    let multiDropDown = DropDown()
    var obj : PDPPlanStruct!
    
    var goalList : [String] = []
    var myGoalList : [String] = []
    var timer: Timer? = nil
    var supervisorIdStr = "0"
    var yearStr : String = ""
    let apstRowHeight = 95
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.nameTextField.text = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_NAME) as? String
        self.emailTextField.text = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_EMAIL) as? String
        
        self.schoolTextField.text = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.SCHOOL_NAME) as? String  

        if obj != nil {
            titleLbl.text = "Update PDP Plan"
            nameTextField.text = obj.p_name
            emailTextField.text = obj.p_email
            stateTextField.text = obj.p_state
            schoolTextField.text = obj.p_school
            keyLearningAreasTextField.text = obj.p_key_learn
            teachingSubjectTextField.text = obj.p_teaching_sub
            coursesTextField.text = obj.p_courses
            classesTextField.text = obj.p_class
            pdpGoalTextView.text = obj.pdp_goals_details  
             
            supervisorNameTextField.text = obj.s_name
            supervisorEmailTextField.text = obj.s_email
            supervisorTeacherRegistrationAuthorityTextField.text = obj.s_teacher_reg_authority
            
            goalTextField.text = obj.p_professional_goal
            professionalLearningTextView.text = obj.p_learning
            evidenceTextView.text = obj.p_evidence
            implementTextView.text = obj.p_implement
            selfAssessmentTextView.text = obj.r_self_assessment
            annualReviewTextView.text = obj.r_annual_review
            optionalCommentTextView.text = obj.r_optional_comment
           
            if obj.p_professional_goal != "" {
                self.myGoalList = obj.p_professional_goal.components(separatedBy: "&amp")
            }
            goalTextField.text = ""
            
            supervisorIdStr = obj.supervisor_id
        }
        
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * apstRowHeight)
        
        personnalDetailsUIViewHeightConstraints.constant = 360
        supervisorDetailsUIViewHeightConstraints.constant = 0
        planUIViewHeightConstraints.constant = 0
        
        self.getTeacherRegistrationAuthorityApi()
        self.getStateApi()
        self.getSupervisorListApi()
        self.getSuperwisorWorkLocationApi()
//        self.getGoalListApi()
     
        self.customizeDropDown()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
        teacherSignatureUIView.isHidden = true
        closePdpBtn.isHidden = true
    }
    
    func customizeDropDown() {
        //        let appearance = DropDown.appearance()
        //        appearance.cellHeight = 60
        //        appearance.backgroundColor = UIColor(white: 1, alpha: 1)
        //        appearance.selectionBackgroundColor = UIColor(red: 0.6494, green: 0.8155, blue: 1.0, alpha: 0.2)
        //        appearance.layer.cornerRadius = 10
        //        appearance.shadowColor = UIColor(white: 0.6, alpha: 1)
        //        appearance.shadowOpacity = 0.9
        //        appearance.shadowRadius = 25
        //        appearance.animationduration = 0.25
        //        appearance.textColor = .darkGray
        dropDowns.forEach {
            /*** FOR CUSTOM CELLS ***/
            $0.cellNib = UINib(nibName: "MyCell", bundle: nil)
            $0.customCellConfiguration = { (index: Index, item: String, cell: DropDownCell) -> Void in
                guard let cell = cell as? MyCell else { return }
                cell.optionLabel.numberOfLines = 0
                cell.optionLabel.lineBreakMode = .byWordWrapping
            }
        }
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)  
    }
    
    @IBAction func apstBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.aPSTReferenceViewController()
        viewController.showCheckBoxBool = true
        viewController.list = self.myGoalList
        viewController.delegate = self
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    @IBAction func emailBtnTap(_ sender: Any) {
        let appURL = URL(string: "mailto:\(supervisorEmailTextField.text ?? "")")!
        UIApplication.shared.open(appURL, options: [:], completionHandler: nil)
    }
    
    @IBAction func inviteSupervisorBtnTap(_ sender: Any) {
        let vc = UIStoryboard.inviteSupervisorViewController()
        vc.modalPresentationStyle = .overFullScreen
        vc.isObserver = false
        self.present(vc, animated: false)
    }
    
    func getTeacherRegistrationAuthorityApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.TEACHER_AUTHORITY_LIST_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.registrationAuthorityList.removeAll()
                    for i in 0..<json["data"].count {
                        self.registrationAuthorityList.append(json["data"][i]["name"].stringValue)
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
    
    func getStateApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.STATE_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.stateList.removeAll()
                    for i in 0..<json["data"].count {
                        self.stateList.append(json["data"][i]["name"].stringValue)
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
   
    func getSupervisorListApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let schoolIdStr = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.SCHOOL_ID) as! String
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.SUPERVISOR_LIST_API + "?school_id=\(schoolIdStr)&role=\(2)", successBlock: { (json) in  
                print(json)  
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.supervisorList.removeAll()
                    for i in 0..<json["data"].count {
                        self.supervisorList.append(SupervisorStruct.init(id: json["data"][i]["id"].stringValue, name: json["data"][i]["fname"].stringValue + " " + json["data"][i]["lname"].stringValue, email: json["data"][i]["email"].stringValue, phone: json["data"][i]["phone"].stringValue))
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
    
    func getSuperwisorWorkLocationApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.SUPERVISOR_WORK_LOCATION_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.supervisorWorkLocationList.removeAll()
                    for i in 0..<json["data"].count {
                        self.supervisorWorkLocationList.append(json["data"][i]["name"].stringValue)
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
    
//    func getGoalListApi() {
//        if Reachability.isConnectedToNetwork() {
//            showProgressOnView(self.view)
//            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GOAL_LIST_API, successBlock: { (json) in
//                print(json)
//                hideAllProgressOnView(self.view)
//                let success = json["success"].stringValue
//                if success  == "true"  {
//                    self.goalList.removeAll()
//                    for i in 0..<json["data"].count {
//                        self.goalList.append(json["data"][i]["name"].stringValue)
//                    }
//                }
//                else {
//                    iToast.show(json["message"].stringValue)
//                }
//            }, errorBlock: { (NSError) in
//                iToast.show(kUnexpectedErrorAlertString)
//                hideAllProgressOnView(self.view)
//            })
//        }
//        else{
//            iToast.show("Please Check internet connection")
//        }
//    }
    
    lazy var dropDowns: [DropDown] = {
        return [
            self.dropDown
        ]
    }()
    
    func setupDropDown(arr:[String],textfield:UITextField) {
        dropDown.anchorView = textfield.superview
        dropDown.selectionBackgroundColor = UIColor.lightGray
        dropDown.bottomOffset = CGPoint(x: 0, y: (textfield.superview?.bounds.height ?? 0) + 10)
        dropDown.dataSource = arr
        if textfield == self.stateTextField {
            for i in 0..<self.stateList.count {
                if self.stateList[i] == self.stateTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
//        if textfield == self.schoolTextField {
//            for i in 0..<self.schoolList.count {
//                if self.schoolList[i].name == self.schoolTextField.text {
//                    dropDown.selectRow(at: i)
//                }
//            }
//        }
        if textfield == self.supervisorTeacherRegistrationAuthorityTextField {
            for i in 0..<self.registrationAuthorityList.count {
                if self.registrationAuthorityList[i] == self.supervisorTeacherRegistrationAuthorityTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        if textfield == self.supervisorNameTextField {
            for i in 0..<self.supervisorList.count {
                if self.supervisorList[i].name == self.supervisorNameTextField.text {
                    supervisorIdStr = self.supervisorList[i].id
                    dropDown.selectRow(at: i)
                }
            }
        }
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.stateTextField {
                self.stateTextField.text = item
            }
            if textfield == self.schoolTextField {
                self.schoolTextField.text = item
            }
            if textfield == self.supervisorTeacherRegistrationAuthorityTextField {
                self.supervisorTeacherRegistrationAuthorityTextField.text = item
            }
            if textfield == self.supervisorNameTextField {
                self.supervisorNameTextField.text = self.supervisorList[index].name
                self.supervisorEmailTextField.text = self.supervisorList[index].email
                supervisorIdStr = self.supervisorList[index].id
            }
//            if textfield == self.goalTextField {
//                self.myGoalList.append(item)
//
//                self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * apstRowHeight)
//                self.planUIViewHeightConstraints.constant = CGFloat(935 + (self.myGoalList.count * apstRowHeight))
//
//                self.goalTextField.text = ""
//                self.apstTableView.reloadData()
//            }
        }
    }

    
    @IBAction func selectStateBtnTap(_ sender: Any) {
        self.setupDropDown(arr: stateList, textfield: self.stateTextField)
    }
    
//    @IBAction func selectSchoolBtnTap(_ sender: Any) {
//        self.setupDropDown(arr: schoolList, textfield: self.schoolTextField)
//    }
    
    @IBAction func selectSupervisorBtnTap(_ sender: Any) {
        var list : [String] = []
        for obj in supervisorList {
            list.append(obj.name)
        }
        self.setupDropDown(arr: list, textfield: self.supervisorNameTextField)
    }
    
    @IBAction func selectRegistrationAuthorityBtnTap(_ sender: Any) {
        self.setupDropDown(arr: registrationAuthorityList, textfield: self.supervisorTeacherRegistrationAuthorityTextField)
    }
    
    @IBAction func personnalDetailsBtnTap(_ sender: Any) {
        personnalDetailsUIViewHeightConstraints.constant = 360  
        supervisorDetailsUIViewHeightConstraints.constant = 0
        planUIViewHeightConstraints.constant = 0
    }
    
    @IBAction func supervisorDetailsBtnTap(_ sender: Any) {
        supervisorDetailsUIViewHeightConstraints.constant = 140
        personnalDetailsUIViewHeightConstraints.constant = 0
        planUIViewHeightConstraints.constant = 0
    }
    
    @IBAction func planBtnTap(_ sender: Any) {
        planUIViewHeightConstraints.constant = CGFloat(1090 + (self.myGoalList.count * apstRowHeight))
        personnalDetailsUIViewHeightConstraints.constant = 0
        supervisorDetailsUIViewHeightConstraints.constant = 0
    }
    
    @IBAction func acknowledgeBtnTap(_ sender: Any) {
        if checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
            checkBoxImageView.image = UIImage(named: "checkBoxSelected")
        }
        else {
            checkBoxImageView.image = UIImage(named: "checkBoxUnselected")
        }  
    }
    
    @IBAction func savePDPPlanBtnTap(_ sender: Any) {
        self.savePDPAPI(status : "1")
    }
    
    @IBAction func saveAndEmailPDPPlanBtnTap(_ sender: Any) {
        self.savePDPAPI(status : "2")
    }
    
    @IBAction func SaveAndFinaliseBtnTap(_ sender: Any) {
        teacherSignatureUIView.isHidden = false
        closePdpBtn.isHidden = false
    }
    
    @IBAction func closePDPPlanBtnTap(_ sender: Any) {
        if (nameTextField.text?.isEmpty)! {
            iToast.show("Please enter Name")
        }
        else if !(ValidationManager.validateEmail(email: emailTextField.text!)) {
            iToast.show("Please enter valid email")
        }
        else if (stateTextField.text?.isEmpty)! {
            iToast.show("Please select state / territory")
        }
        else if (schoolTextField.text?.isEmpty)! {
            iToast.show("Please select school")
        }
        else if (keyLearningAreasTextField.text?.isEmpty)! {
            iToast.show("Please enter key learning areas")
        }
        else if (teachingSubjectTextField.text?.isEmpty)! {
            iToast.show("Please enter Teaching Subject")
        }
        else if (coursesTextField.text?.isEmpty)! {
            iToast.show("Please enter courses")
        }
        else if (classesTextField.text?.isEmpty)! {
            iToast.show("Please enter classes")
        }
        else if (supervisorNameTextField.text?.isEmpty)! {
            iToast.show("Please enter supervisor name")
        }
        else if (supervisorTeacherRegistrationAuthorityTextField.text?.isEmpty)! {
            iToast.show("Please select teacher registration authority")
        }
        else if self.myGoalList.count == 0 {
            iToast.show("Please select Teaching Standard")
        }
        else if self.myGoalList.count < 1 {
            iToast.show("Please select at least 1 Teaching Standard")
        }
        else if self.myGoalList.count > 3 {
            iToast.show("You can not select more than 3 Teaching Standard")
        }
        else if (professionalLearningTextView.text?.isEmpty)! {
            iToast.show("Please enter professional learning")
        }
        else if (evidenceTextView.text?.isEmpty)! {
            iToast.show("Please enter evidence")
        }
        else if (implementTextView.text?.isEmpty)! {
            iToast.show("Please enter implement")
        }
        else if (selfAssessmentTextView.text?.isEmpty)! {
            iToast.show("Please enter self assessment")
        }
        else if (annualReviewTextView.text?.isEmpty)! {
            iToast.show("Please enter annual review")
        }
        else if checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
            iToast.show("Please agree acknowledge")
        }
        else if (optionalCommentTextView.text?.isEmpty)! {
            iToast.show("Please enter optional comment")
        }
        else {
            self.savePDPAPI(status : "3")
        }
    }
    
    func savePDPAPI(status : String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            
            if status == "2" && self.obj.id != "" {
                self.getPDPInvoiceApi(idStr: self.obj.id)
            }  
             
            var goalStr = ""
            for apst in self.myGoalList {
                goalStr = goalStr + apst + "&amp"
            }
            
            if goalStr != "" {
                goalStr.removeLast(4)
            }
            
            var param1:[String:String] = [
                "p_name" : nameTextField.text!,
                "p_email" : emailTextField.text!,
                "p_phone" : "",
                "p_state" : stateTextField.text!,
                "p_school" : schoolTextField.text!,
                "pdp_goals_details" : pdpGoalTextView.text!,
                "p_type" : "",
                "p_key_learn" : keyLearningAreasTextField.text!,
                "p_teaching_sub" : teachingSubjectTextField.text!,
                "p_courses" : coursesTextField.text!,
                "p_class" : classesTextField.text!,
                "p_education_status" : "",
                "p_teaching_day" : "",
                "s_name" : supervisorNameTextField.text!,
                "s_email" : supervisorEmailTextField.text!,
                "s_phone" : "",
                "s_work_location" : "",
                "s_duties" : "",
                "s_teacher_reg_authority" : supervisorTeacherRegistrationAuthorityTextField.text!,
                "p_professional_goal" : goalStr,
                "p_learning" : professionalLearningTextView.text!,
                "p_evidence" : evidenceTextView.text!,
                "p_implement" : implementTextView.text!,
                "r_self_assessment" : selfAssessmentTextView.text!,
                "r_annual_review" : annualReviewTextView.text!,
                "r_optional_comment" : optionalCommentTextView.text!,
                "supervisor_id" : supervisorIdStr,
                "status" : "0",
                "year" : yearStr,
                "teacher_status" : status
            ]
             
            if obj != nil {
                param1.updateValue(obj.id, forKey: "id")
            }
            
            if status == "3" {
                param1.updateValue("1", forKey: "teacher_checked")  
            }
        
            print(param1)
            ServerClass.sharedInstance.sendImageMultipartRequestToServerWithToken(urlString: BASE_URL + PROJECT_URL.CREATE_PDP_PLAN_API, sendJson: param1, imageUrl: [], imageKeyName: [], successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    let vc = UIStoryboard.successfullyCreatedPopUpViewController()
                    vc.modalPresentationStyle = .overFullScreen
                    vc.delegate = self
                    vc.messageStr = json["message"].stringValue // "PDP Plan created successfully and submitted to supervisor for approval."
                    self.present(vc, animated: false)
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
        else {
            iToast.show("Please Check internet connection")
        }
    }
    
    func getPDPInvoiceApi(idStr:String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GENERATE_INVOICE_API + "?id=\(idStr)&type=pdp", successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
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

//extension CreatePDPPlanViewController : UITextFieldDelegate {
//    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange,
//                   replacementString string: String) -> Bool {
//        if textField == goalTextField {
//            if self.myGoalList.count == 3 {
//                textField.resignFirstResponder()
//                iToast.show("You can not select more than 3 Teaching Standard")
//                return false
//            }
//            let placeTextFieldStr = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) ?? string
//            timer?.invalidate()
//            timer = Timer.scheduledTimer(
//                timeInterval: 0.5,
//                target: self,
//                selector: #selector(getHints),
//                userInfo: placeTextFieldStr,
//                repeats: false)
//        }
//        return true
//    }
//
//    @objc func getHints(timer: Timer) {
//        let userInfo = timer.userInfo as! String
//        var searchList : [String] = []
//        searchList = self.goalList.filter{ $0.lowercased().contains(userInfo.lowercased()) }
//
//        if searchList.count>0{
//            //                self.autoCompleteTableView.isHidden = false
//            self.setupDropDown(arr: searchList,textfield: self.goalTextField)
//            self.dropDown.reloadAllComponents()
//        }
//    }
//
////    @objc func getSchoolHints(timer: Timer) {
////        let userInfo = timer.userInfo as! String
////        if userInfo.count > 2 {
////            self.getSchoolApi(searchTextStr: userInfo)
////        }
////    }
//
//    func textFieldDidEndEditing(_ textField: UITextField) {
//        if textField == goalTextField {
//            textField.text = ""
//        }
//    }
//}

extension CreatePDPPlanViewController : UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return myGoalList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = apstTableView.dequeueReusableCell(withIdentifier: "APSTTableViewCell") as! APSTTableViewCell
        cell.lblTitle.text = self.myGoalList[indexPath.row]
        cell.crossBtn.tag = indexPath.row
        cell.crossBtn.addTarget(self, action: #selector(crossBtnTap), for: .touchUpInside)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return CGFloat(apstRowHeight)
    }
    
    @objc func crossBtnTap(sender : UIButton) {
        self.myGoalList.remove(at: sender.tag)
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * apstRowHeight)
        self.planUIViewHeightConstraints.constant = CGFloat(1090 + (self.myGoalList.count * apstRowHeight))
        self.apstTableView.reloadData()
    }
}

extension CreatePDPPlanViewController : UITextViewDelegate {
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        if textView == professionalLearningTextView || textView == evidenceTextView || textView == implementTextView {
            let isAtLimit = textView.text.count + text.count <= 200
            return isAtLimit
        }
        return true
    }
}
