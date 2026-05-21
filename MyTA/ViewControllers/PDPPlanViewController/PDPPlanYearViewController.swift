//
//  PDPPlanYearViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

struct TeacherStruct {
    var id : String = ""
    var lname : String = ""
    var fname : String = ""
    var userid : String = ""
    var year : String = ""
    var email : String = ""
    var phone : String = ""
}

class PDPPlanYearViewController: UIViewController {
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var emailPDPLbl: UILabel!
    @IBOutlet weak var teacherNameLbl: UILabel!
    @IBOutlet weak var acknowledgeLbl: UILabel!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var emailLbl: UILabel!
    @IBOutlet weak var stateLbl: UILabel!
    @IBOutlet weak var schoolLbl: UILabel!
    @IBOutlet weak var teachingLearningLbl: UILabel!
    @IBOutlet weak var keyLearningAreasLbl: UILabel!
    @IBOutlet weak var coursesLbl: UILabel!
    @IBOutlet weak var classesLbl: UILabel!
    
    @IBOutlet weak var firstTextLbl: UILabel!
    @IBOutlet weak var secondTextLbl: UILabel!

    
    @IBOutlet weak var createBtn: UIButton!
    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var chooseYearUIView: UIView!
    @IBOutlet weak var chooseTeacherUIView: UIView!
    @IBOutlet weak var teacherTextField: UITextField!
    @IBOutlet weak var yearTextField: UITextField!
    @IBOutlet weak var statusLbl: UILabel!
    @IBOutlet weak var emptyTitleLbl: UILabel!

    @IBOutlet weak var supervisorNameLbl: UILabel!
    @IBOutlet weak var supervisorEmailLbl: UILabel!
    @IBOutlet weak var supervisorTeacherRegistrationAuthorityLbl: UILabel!
    
    @IBOutlet weak var goalDetailsTextLbl: UILabel!
    @IBOutlet weak var goalLbl: UILabel!
    @IBOutlet weak var professionalLearningLbl: UILabel!
    @IBOutlet weak var evidenceLbl: UILabel!
    @IBOutlet weak var implementLbl: UILabel!
    @IBOutlet weak var selfAssessmentLbl: UILabel!
    @IBOutlet weak var annualReviewLbl: UILabel!
    @IBOutlet weak var optionalCommentLbl: UILabel!
    @IBOutlet weak var supervisorSignatureUIView: UIView!
       
    @IBOutlet weak var supervisorLearningUIView: UIView!
    @IBOutlet weak var supervisorEvidenceUIView: UIView!
    @IBOutlet weak var supervisorImplementUIView: UIView!
    @IBOutlet weak var supervisorAnnualReviewUIView: UIView!
    @IBOutlet weak var supervisorSignatureButtonUIView: UIView!
    @IBOutlet weak var supervisorCommentUIView: UIView!
    
    @IBOutlet weak var teacherLearningUIView: UIView!
    @IBOutlet weak var teacherEvidenceUIView: UIView!
    @IBOutlet weak var teacherImplementUIView: UIView!
    @IBOutlet weak var teacherAnnualReviewUIView: UIView!
    @IBOutlet weak var teacherCommentUIView: UIView!
    
    @IBOutlet weak var supervisorLearningUITextView: UITextView!
    @IBOutlet weak var supervisorEvidenceUITextView: UITextView!
    @IBOutlet weak var supervisorImplementUITextView: UITextView!
    @IBOutlet weak var supervisorAnnualReviewUITextView: UITextView!
    @IBOutlet weak var supervisorCommentUITextView: UITextView!
  
    @IBOutlet weak var teacherLearningUILabel: UILabel!
    @IBOutlet weak var teacherEvidenceUILabel: UILabel!
    @IBOutlet weak var teacherImplementUILabel: UILabel!
    @IBOutlet weak var teacherAnnualReviewUILabel: UILabel!
    @IBOutlet weak var teacherCommentUILabel: UILabel!

    @IBOutlet weak var planUIViewHeightConstraints: NSLayoutConstraint!
    @IBOutlet weak var personalDetailsUIViewHeightConstraints: NSLayoutConstraint!
    @IBOutlet weak var supervisorDetailsUIViewHeightConstraints: NSLayoutConstraint!
    @IBOutlet weak var planUIViewExpandUIView: UIView!
    @IBOutlet weak var exportBtnHeightConstraints: NSLayoutConstraint!

    @IBOutlet weak var checkBoxImageView: UIImageView!
        
    @IBOutlet weak var redAlertImageView: UIImageView!

    let dropDown = DropDown()
    var listArr : [PDPPlanStruct] = []
    var yearList : [String] = []
    var teacherList : [TeacherStruct] = []
    var selectedUserId : String!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
      
        let year = Calendar.current.component(.year, from: Date())
        self.yearTextField.text = "\(year)"
         
        self.teacherTextField.text = ""
        self.emailPDPLbl.text = ""
        
        self.planUIViewHeightConstraints.constant = 0
        self.personalDetailsUIViewHeightConstraints.constant = 0
        self.supervisorDetailsUIViewHeightConstraints.constant = 0
        self.planUIViewExpandUIView.isHidden = true
          
        self.createBtn.isHidden = true
        self.editBtn.isHidden = true
        self.exportBtnHeightConstraints.constant = 0
        self.statusLbl.text = ""
           
        self.firstTextLbl.isHidden = true
        self.secondTextLbl.isHidden = true

        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            self.getYearListApi()
            self.emptyTitleLbl.text = "Welcome to your PDP Goals section. \n\n Begin your PDP Goals by matching the Standards to professional learning and teaching activites supporting your PDP Goals. \n\n Start by selecting + button to select which Standards you'll focus on this year AND \n\n Nominate your Supervisor"
            self.emptyTitleLbl.isHidden = false
            titleLbl.text = "My PDP Goals"
            chooseYearUIView.isHidden = false
            chooseTeacherUIView.isHidden = true
            self.getPDPPlanDetailsAPI(currentYear : year, userId: "")
        }
        else if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "2" {
            self.getTeacherListApi(typeStr : "supervisor")
            self.emptyTitleLbl.text = "Welcome to your PDP Goals review Section. \n\n Once a Teacher has nominated you as Supervisor, from this section you'll be able to select them from drop down menu to access, review and comment on their PDP Goals."
            self.emptyTitleLbl.isHidden = false
            titleLbl.text = "Review PDP Goals"
            chooseYearUIView.isHidden = true
            chooseTeacherUIView.isHidden = false
            supervisorSignatureButtonUIView.isHidden = true
            self.firstTextLbl.isHidden = true
            self.secondTextLbl.isHidden = true
        }
    }
    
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
        if textfield == self.yearTextField {
            for i in 0..<self.yearList.count {
                if self.yearList[i] == self.yearTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.yearTextField {
                self.yearTextField.text = item
                self.getPDPPlanDetailsAPI(currentYear: Int(item.prefix(4))!, userId: "")
            }
            if textfield == self.teacherTextField {
                self.teacherTextField.text = item
                self.selectedUserId = self.teacherList[index].userid
                self.getPDPPlanDetailsAPI(currentYear: Int(Calendar.current.component(.year, from: Date())), userId: selectedUserId)
            }
        }
    }
    
    @IBAction func createPdpPlanBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createPDPPlanViewController()
        viewController.yearStr = self.yearTextField.text!
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    @IBAction func selectYearBtnTap(_ sender: Any) {
        self.setupDropDown(arr: yearList, textfield: self.yearTextField)
    }
      
    @IBAction func exportBtnBtnTap(_ sender: Any) {
        self.getPDPInvoiceApi()
    }
    
    @IBAction func selectTeacherBtnTap(_ sender: Any) {
        var teacherList : [String] = []
        for i in 0..<self.teacherList.count {
            teacherList.append(self.teacherList[i].fname + " " + self.teacherList[i].lname)
        }
        self.setupDropDown(arr: teacherList, textfield: self.teacherTextField)
    }
    
    func getYearListApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.YEAR_LIST_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.yearList.removeAll()
                    for i in 0..<json["data"].count {
                        self.yearList.append(json["data"][i].stringValue)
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
    
    func getPDPInvoiceApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GENERATE_INVOICE_API + "?id=\(self.listArr[0].id ?? "")&type=pdp", successBlock: { (json) in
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
    
    func getTeacherListApi(typeStr : String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.USER_LIST_PDP_PLAN_API + "?type=\(typeStr)", successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.teacherList.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.teacherList.append(TeacherStruct.init(id: data["id"].stringValue, lname: data["lname"].stringValue, fname: data["fname"].stringValue, userid: data["userid"].stringValue, year: data["year"].stringValue))
                    }
                    
                    if self.teacherList.count == 0 {
                        self.chooseTeacherUIView.isHidden = true
                    }
                    else {
                        self.chooseTeacherUIView.isHidden = false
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
    
    
        
    func getPDPPlanDetailsAPI(currentYear : Int, userId : String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            
            self.supervisorSignatureButtonUIView.isHidden = true

            var param1:[String:String] = [:]
            if userId == "" {
                 param1 = ["year": "\(currentYear)"]
            }
            else {
                param1 = ["year": "\(currentYear)", "user_id" : userId]
            }

            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.PDP_PLAN_DETAILS_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.listArr.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.listArr.append(PDPPlanStruct.init(
                                                id: data["id"].stringValue,
                                                p_name: data["p_name"].stringValue,
                                                p_email: data["p_email"].stringValue,
                                                p_phone: data["p_phone"].stringValue,
                                                p_state: data["p_state"].stringValue,
                                                p_school: data["p_school"].stringValue,
                                                p_type: data["p_type"].stringValue,
                                                p_key_learn: data["p_key_learn"].stringValue,
                                                p_teaching_sub: data["p_teaching_sub"].stringValue,
                                                p_courses: data["p_courses"].stringValue,
                                                p_class: data["p_class"].stringValue,
                                                p_education_status: data["p_education_status"].stringValue,
                                                p_teaching_day: data["p_teaching_day"].stringValue,
                                                s_name: data["s_name"].stringValue,
                                                s_email: data["s_email"].stringValue,
                                                s_phone: data["s_phone"].stringValue,
                                                s_work_location: data["s_work_location"].stringValue,
                                                s_duties: data["s_duties"].stringValue,
                                                s_teacher_reg_authority: data["s_teacher_reg_authority"].stringValue,
                                                p_professional_goal: data["p_professional_goal"].stringValue,
                                                p_learning: data["p_learning"].stringValue,
                                                p_evidence: data["p_evidence"].stringValue,
                                                p_implement: data["p_implement"].stringValue,
                                                r_self_assessment: data["r_self_assessment"].stringValue,
                                                r_annual_review: data["r_annual_review"].stringValue,
                                                teacher_checked: data["teacher_checked"].stringValue,
                                                supervisor_checked: data["supervisor_checked"].stringValue,
                                                r_optional_comment: data["r_optional_comment"].stringValue,
                                                comment: data["comment"].stringValue,
                                                status: data["status"].stringValue,
                                                teacher_status: data["teacher_status"].stringValue,
                                                created_on: data["created_on"].stringValue,
                                                s_plearning: data["s_plearning"].stringValue,
                                                s_evidence: data["s_evidence"].stringValue,
                                                s_implement: data["s_implement"].stringValue,
                                                s_annual_review: data["s_annual_review"].stringValue,
                                                supervisor_comment: data["supervisor_comment"].stringValue,
                                                supervisor_status : data["supervisor_status"].stringValue,
                                                supervisor_id: data["supervisor_id"].stringValue,
                                                pdp_goals_details: data["pdp_goals_details"].stringValue,
                                                is_read: data["is_read"].stringValue))
                    }
                    
                    if self.listArr.count == 0 {
                        self.planUIViewHeightConstraints.constant = 0
                        self.personalDetailsUIViewHeightConstraints.constant = 0
                        self.supervisorDetailsUIViewHeightConstraints.constant = 0
                        self.planUIViewExpandUIView.isHidden = true
                        self.createBtn.isHidden = false
                        self.editBtn.isHidden = true
                        self.exportBtnHeightConstraints.constant = 0
                        self.emptyTitleLbl.isHidden = false
                        self.firstTextLbl.isHidden = true
                        self.secondTextLbl.isHidden = true
                        self.emailPDPLbl.text = ""
                    }
                    else { 
                        self.emptyTitleLbl.text = ""
                        self.emptyTitleLbl.isHidden = true
                        
                        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
                            self.emailPDPLbl.text = "Email your PDP Goals at anytime in pdf"
                            self.firstTextLbl.isHidden = false
                            self.secondTextLbl.isHidden = false
                            self.exportBtnHeightConstraints.constant = 40
                        }
  
                        self.updateDetails(obj: self.listArr[0])
                        self.createBtn.isHidden = true
                       
                        if self.listArr[0].teacher_status != "3" && UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
                            self.editBtn.isHidden = false  
                        }
                        else {
                            self.editBtn.isHidden = true
                        }
                        
                        if self.listArr[0].supervisor_status == "2" || UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
                            self.supervisorSignatureUIView.isHidden = true
                        }
                        else {
                            self.supervisorSignatureUIView.isHidden = false
                        }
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
    
    func updateDetails(obj : PDPPlanStruct) {
        teacherNameLbl.text = obj.p_name
        nameLbl.text = obj.p_teaching_sub
        emailLbl.text = obj.p_email
        stateLbl.text = obj.p_state
        schoolLbl.text = obj.p_school
        teachingLearningLbl.text = obj.p_type
        keyLearningAreasLbl.text = obj.p_key_learn
        coursesLbl.text = obj.p_courses
        classesLbl.text = obj.p_class
              
        supervisorNameLbl.text = obj.s_name
        supervisorEmailLbl.text = obj.s_email
        supervisorTeacherRegistrationAuthorityLbl.text = obj.s_teacher_reg_authority
        
        goalDetailsTextLbl.text = obj.pdp_goals_details
        goalLbl.text = obj.p_professional_goal.replacingOccurrences(of: "&amp", with: "\n")
        
        
        professionalLearningLbl.text = obj.p_learning
        evidenceLbl.text = obj.p_evidence
        implementLbl.text = obj.p_implement
        selfAssessmentLbl.text = obj.r_self_assessment
        annualReviewLbl.text = obj.r_annual_review
        optionalCommentLbl.text = obj.r_optional_comment
        
        supervisorLearningUITextView.text = obj.s_plearning
        supervisorEvidenceUITextView.text = obj.s_evidence
        supervisorImplementUITextView.text = obj.s_implement
        supervisorAnnualReviewUITextView.text = obj.s_annual_review
        supervisorCommentUITextView.text = obj.supervisor_comment
        
        teacherLearningUILabel.text = obj.s_plearning
        teacherEvidenceUILabel.text = obj.s_evidence
        teacherImplementUILabel.text = obj.s_implement
        teacherAnnualReviewUILabel.text = obj.s_annual_review
        teacherCommentUILabel.text = obj.supervisor_comment
                     
        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            personalDetailsUIViewHeightConstraints.constant = 0
            supervisorDetailsUIViewHeightConstraints.constant = 60
            
            if obj.is_read == "0" {
                self.redAlertImageView.isHidden = false
            }
            else {
                self.redAlertImageView.isHidden = true
            }  

        }
        else {
            personalDetailsUIViewHeightConstraints.constant = 60
            supervisorDetailsUIViewHeightConstraints.constant = 0
        }
        
        self.planUIViewHeightConstraints.constant = 60
     
        acknowledgeLbl.text = "I acknowledge that \(teacherNameLbl.text ?? "") has completed their PDP and that closing it does not allow further editing"
        
        if obj.supervisor_status != "2" && UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String != "1" {
            supervisorLearningUIView.isHidden = false
            supervisorEvidenceUIView.isHidden = false
            supervisorImplementUIView.isHidden = false
            supervisorAnnualReviewUIView.isHidden = false
            supervisorCommentUIView.isHidden = false
            
            teacherLearningUIView.isHidden = true
            teacherEvidenceUIView.isHidden = true
            teacherImplementUIView.isHidden = true
            teacherAnnualReviewUIView.isHidden = true
            teacherCommentUIView.isHidden = true
        }
        else {
            supervisorLearningUIView.isHidden = true
            supervisorEvidenceUIView.isHidden = true
            supervisorImplementUIView.isHidden = true
            supervisorAnnualReviewUIView.isHidden = true
            supervisorCommentUIView.isHidden = true
            
            teacherLearningUIView.isHidden = false
            teacherEvidenceUIView.isHidden = false
            teacherImplementUIView.isHidden = false
            teacherAnnualReviewUIView.isHidden = false
            teacherCommentUIView.isHidden = false
        }
    }
    
    @IBAction func personalDetailsBtnTap(_ sender: Any) {
        personalDetailsUIViewHeightConstraints.constant = 260
        self.planUIViewExpandUIView.isHidden = true
    }
    
    @IBAction func supervisorDetailsBtnTap(_ sender: Any) {
        supervisorDetailsUIViewHeightConstraints.constant = 160
        self.planUIViewExpandUIView.isHidden = true
    }
    
    @IBAction func planBtnTap(_ sender: Any) {
        self.planUIViewExpandUIView.isHidden = false
        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            if self.listArr[0].is_read == "0" {
                self.updateReadStatusApi()
            }
            
            if self.listArr[0].teacher_status != "3" {
                if self.listArr[0].supervisor_status == "0" {
                    supervisorLearningUIView.isHidden = true
                    supervisorEvidenceUIView.isHidden = true
                    supervisorImplementUIView.isHidden = true
                    supervisorAnnualReviewUIView.isHidden = true
                    supervisorCommentUIView.isHidden = true
                    
                    teacherLearningUIView.isHidden = true
                    teacherEvidenceUIView.isHidden = true
                    teacherImplementUIView.isHidden = true
                    teacherAnnualReviewUIView.isHidden = true
                    teacherCommentUIView.isHidden = true
                }
            }
            else {
                if self.listArr[0].supervisor_status == "0" {
                    supervisorLearningUIView.isHidden = true
                    supervisorEvidenceUIView.isHidden = true
                    supervisorImplementUIView.isHidden = true
                    supervisorAnnualReviewUIView.isHidden = true
                    supervisorCommentUIView.isHidden = true
                    
                    teacherLearningUIView.isHidden = true
                    teacherEvidenceUIView.isHidden = true
                    teacherImplementUIView.isHidden = true
                    teacherAnnualReviewUIView.isHidden = true
                    teacherCommentUIView.isHidden = true
                }
            }
            supervisorDetailsUIViewHeightConstraints.constant = 60
        }
        else {
            personalDetailsUIViewHeightConstraints.constant = 60
            if self.listArr[0].supervisor_status != "2" {
                supervisorLearningUIView.isHidden = false
                supervisorEvidenceUIView.isHidden = false
                supervisorImplementUIView.isHidden = false
                supervisorAnnualReviewUIView.isHidden = false
                supervisorCommentUIView.isHidden = false
                
                teacherLearningUIView.isHidden = true
                teacherEvidenceUIView.isHidden = true
                teacherImplementUIView.isHidden = true
                teacherAnnualReviewUIView.isHidden = true
                teacherCommentUIView.isHidden = true
            }
            else {
                supervisorLearningUIView.isHidden = true
                supervisorEvidenceUIView.isHidden = true
                supervisorImplementUIView.isHidden = true
                supervisorAnnualReviewUIView.isHidden = true
                supervisorCommentUIView.isHidden = true
                
                teacherLearningUIView.isHidden = false
                teacherEvidenceUIView.isHidden = false
                teacherImplementUIView.isHidden = false
                teacherAnnualReviewUIView.isHidden = false
                teacherCommentUIView.isHidden = false
            }  
        }
    }
    
    func updateReadStatusApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let param1:[String:String] = ["id":self.listArr[0].id,
                                          "type": "pdp"
            ]
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.UPDATE_ISREAD_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.listArr[0].is_read = "1"  
                    self.redAlertImageView.isHidden = true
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
    
    @IBAction func editBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createPDPPlanViewController()
        viewController.obj = self.listArr[0]
        viewController.yearStr = self.yearTextField.text!  
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    @IBAction func savePDPSupervisorBtnTap(_ sender: Any) {
        if supervisorLearningUITextView.text == "" {
            iToast.show("Please enter Professional Learning")
        }
        else if supervisorEvidenceUITextView.text == "" {
            iToast.show("Please enter Evidence")
        }
        else if supervisorImplementUITextView.text == "" {
            iToast.show("Please enter Implement")
        }
        else if supervisorAnnualReviewUITextView.text == "" {
            iToast.show("Please enter Self-Assessment")
        }
        else if supervisorCommentUITextView.text == "" {
            iToast.show("Please enter your comment")
        }
        else {
            self.updatePDPBySupervisorApi(status: "1")
        }
    }
    
    @IBAction func acknowledgeBtnTap(_ sender: Any) {
        if checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
            checkBoxImageView.image = UIImage(named: "checkBoxSelected")
        }
        else {
            checkBoxImageView.image = UIImage(named: "checkBoxUnselected")
        }
    }
    
    @IBAction func closePDPSupervisorBtnTap(_ sender: Any) {
        if self.listArr[0].teacher_status != "3" {
            iToast.show("Teacher has not submitted their final PDP for the year")
        }
        else {
            if self.supervisorSignatureButtonUIView.isHidden == false { 
                if supervisorLearningUITextView.text == "" {
                    iToast.show("Please enter Professional Learning")
                }
                else if supervisorEvidenceUITextView.text == "" {
                    iToast.show("Please enter Evidence")
                }
                else if supervisorImplementUITextView.text == "" {
                    iToast.show("Please enter Implement")
                }
                else if supervisorAnnualReviewUITextView.text == "" {
                    iToast.show("Please enter Self-Assessment")
                }
                else if supervisorCommentUITextView.text == "" {
                    iToast.show("Please enter your comment")
                }
                else if checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
                    iToast.show("Please agree achknowledge")
                }
                else {
                    self.updatePDPBySupervisorApi(status: "2")
                }
            }
            else {
                self.supervisorSignatureButtonUIView.isHidden = false
            }
        }
    }
}

extension PDPPlanYearViewController {
    func updatePDPBySupervisorApi(status: String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            var param1:[String:String] = [
                "id": self.listArr[0].id,
                "s_plearning": supervisorLearningUITextView.text,
                "s_evidence": supervisorEvidenceUITextView.text,
                "s_implement": supervisorImplementUITextView.text,
                "s_annual_review": supervisorAnnualReviewUITextView.text,
                "supervisor_comment": supervisorCommentUITextView.text,
                "supervisor_status": status,
            ]
           
            if status == "2" {
                param1.updateValue("1", forKey: "supervisor_checked")
            }
        
            ServerClass.sharedInstance.sendImageMultipartRequestToServerWithToken(urlString: BASE_URL + PROJECT_URL.ADD_PDP_SUPERVISOR_PLAN_API, sendJson: param1, imageUrl: [], imageKeyName: [], successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    self.getPDPPlanDetailsAPI(currentYear: Calendar.current.component(.year, from: Date()), userId: self.selectedUserId)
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
