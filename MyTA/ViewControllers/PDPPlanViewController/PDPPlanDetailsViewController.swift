//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class PDPPlanDetailsViewController: UIViewController, closeSuperVisorSignaturePopUpTransparent {
    func closeSignaturePopUpView(comment: String, image: UIImage) {
        self.supervisorSignature = image
        self.commentTextStr = comment
        
        self.pdpObservationUpdateStatusApi()
    }
    
    @IBOutlet weak var teacherNameLbl: UILabel!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var emailLbl: UILabel!
    @IBOutlet weak var phoneLbl: UILabel!
    @IBOutlet weak var stateLbl: UILabel!
    @IBOutlet weak var schoolLbl: UILabel!
    @IBOutlet weak var teachingLearningLbl: UILabel!
    @IBOutlet weak var keyLearningAreasLbl: UILabel!
    @IBOutlet weak var coursesLbl: UILabel!
    @IBOutlet weak var classesLbl: UILabel!
    @IBOutlet weak var employmentStatusLbl: UILabel!
    @IBOutlet weak var teachingDaysLbl: UILabel!

    @IBOutlet weak var supervisorNameLbl: UILabel!
    @IBOutlet weak var supervisorEmailLbl: UILabel!
    @IBOutlet weak var supervisorPhoneLbl: UILabel!
    @IBOutlet weak var supervisorWorkLocationLbl: UILabel!
    @IBOutlet weak var supervisorDutiesLbl: UILabel!
    @IBOutlet weak var supervisorTeacherRegistrationAuthorityLbl: UILabel!
    
    @IBOutlet weak var goalLbl: UILabel!
    @IBOutlet weak var professionalLearningLbl: UILabel!
    @IBOutlet weak var evidenceLbl: UILabel!
    @IBOutlet weak var implementLbl: UILabel!
    @IBOutlet weak var selfAssessmentLbl: UILabel!
    @IBOutlet weak var annualReviewLbl: UILabel!
    @IBOutlet weak var signatureImageView: UIImageView!
    @IBOutlet weak var optionalCommentLbl: UILabel!
    @IBOutlet weak var supervisorSignatureImageView: UIImageView!
    @IBOutlet weak var supervisorSignatureCommentLbl: UILabel!
    @IBOutlet weak var supervisorSignatureUIView: UIView!
    @IBOutlet weak var supervisorCommentUIView: UIView!

    @IBOutlet weak var personnalDetailsUIViewHeightConstraints: NSLayoutConstraint!
    @IBOutlet weak var supervisorDetailsUIViewHeightConstraints: NSLayoutConstraint!
    @IBOutlet weak var planUIViewHeightConstraints: NSLayoutConstraint!
    var obj : PDPPlanStruct!

    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var approveRejectUIView: UIView!

   var isComingFromMore : Bool = false
    var commentTextStr = ""
    var supervisorSignature : UIImage!
    var isApproveClick : Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        nameLbl.text = obj.p_teaching_sub  
        emailLbl.text = obj.p_email
        phoneLbl.text = obj.p_phone
        stateLbl.text = obj.p_state
        schoolLbl.text = obj.p_school
        teachingLearningLbl.text = obj.p_type
        keyLearningAreasLbl.text = obj.p_key_learn
        coursesLbl.text = obj.p_courses
        classesLbl.text = obj.p_class
        employmentStatusLbl.text = obj.p_education_status
        teachingDaysLbl.text = obj.p_teaching_day
        
        teacherNameLbl.text = obj.p_name
        
        supervisorNameLbl.text = obj.s_name
        supervisorEmailLbl.text = obj.s_email
        supervisorPhoneLbl.text = obj.s_phone
        supervisorWorkLocationLbl.text = obj.s_work_location
        supervisorDutiesLbl.text = obj.s_duties
        supervisorTeacherRegistrationAuthorityLbl.text = obj.s_teacher_reg_authority
        
        goalLbl.text = obj.p_professional_goal.replacingOccurrences(of: "&amp", with: "\n")
        professionalLearningLbl.text = obj.p_learning
        evidenceLbl.text = obj.p_evidence
        implementLbl.text = obj.p_implement
        selfAssessmentLbl.text = obj.r_self_assessment
        annualReviewLbl.text = obj.r_annual_review
        optionalCommentLbl.text = obj.r_optional_comment
        supervisorSignatureCommentLbl.text = obj.comment  
                   
        personnalDetailsUIViewHeightConstraints.constant = 60
        supervisorDetailsUIViewHeightConstraints.constant = 60
        planUIViewHeightConstraints.constant = 60
        
        if obj.comment == "" {
            supervisorSignatureUIView.isHidden = true
            supervisorCommentUIView.isHidden = true
        }
        
        if isComingFromMore == true {
            editBtn.isHidden = true
            if self.obj.status == "0" {
                approveRejectUIView.isHidden = false
            }
            else {
                approveRejectUIView.isHidden = true
            }
        }
        else {
            if self.obj.status != "1" {
                editBtn.isHidden = false 
            }
            else {
                editBtn.isHidden = true
            }
            approveRejectUIView.isHidden = true
        }
        
        self.hideShowSuperVisorView()
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func hideShowSuperVisorView() {
        if isComingFromMore == true {
            supervisorDetailsUIViewHeightConstraints.constant = 0
        }
        else {
            supervisorDetailsUIViewHeightConstraints.constant = 245
        }
    }
    
    func pdpObservationUpdateStatusApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            
            let param1:[String:String] = [
                "id": obj.id,
                "status": self.isApproveClick == true ? "1" : "2", // 1 - accept, 2-  reject
                "comment" : self.commentTextStr
            ]
            print(param1)
            saveImageDocumentDirectory(usedImage: supervisorSignature, nameStr: "image.jpg")
            let userImageURL = URL(fileURLWithPath: (getDirectoryPath() as NSString).appendingPathComponent("image.jpg"))
            
            ServerClass.sharedInstance.sendImageMultipartRequestToServerWithToken(urlString: BASE_URL + PROJECT_URL.PDP_PLAN_OBSERVATION_UPDATE_STATUS_API, sendJson: param1, imageUrl: [userImageURL], imageKeyName: ["r_supervisor_sing"], successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    self.navigationController?.popViewController(animated: true)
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
    
    @IBAction func personnalDetailsBtnTap(_ sender: Any) {
        personnalDetailsUIViewHeightConstraints.constant = 328
        planUIViewHeightConstraints.constant = 60
        
        if isComingFromMore == true {
            supervisorDetailsUIViewHeightConstraints.constant = 0
        }
        else {
            supervisorDetailsUIViewHeightConstraints.constant = 60
        }
    }
    
    @IBAction func supervisorDetailsBtnTap(_ sender: Any) {
        self.hideShowSuperVisorView()
        personnalDetailsUIViewHeightConstraints.constant = 60
        planUIViewHeightConstraints.constant = 60
    }
    
    @IBAction func planBtnTap(_ sender: Any) {
        if obj.comment == "" {
            planUIViewHeightConstraints.constant = 1080 - 192
        }
        else {
            planUIViewHeightConstraints.constant = 1080
        }
        personnalDetailsUIViewHeightConstraints.constant = 60
        
        if isComingFromMore == true {
            supervisorDetailsUIViewHeightConstraints.constant = 0
        }
        else {
            supervisorDetailsUIViewHeightConstraints.constant = 60
        }
    }
    
    @IBAction func editBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createPDPPlanViewController()
        viewController.obj = obj
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    @IBAction func approveBtnTap(_ sender: Any) {
        isApproveClick = true
        let vc = UIStoryboard.supervisorSignaturePopUpViewController()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        self.present(vc, animated: false)
    }
    
    @IBAction func rejectBtnTap(_ sender: Any) {
        isApproveClick = false
        let vc = UIStoryboard.supervisorSignaturePopUpViewController()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        self.present(vc, animated: false)
    }
}
