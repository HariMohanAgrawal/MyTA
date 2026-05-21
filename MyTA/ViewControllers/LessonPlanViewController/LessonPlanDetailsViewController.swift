//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class LessonPlanDetailsViewController: UIViewController, closeSuperVisorSignaturePopUpTransparent {
    func closeSignaturePopUpView(comment: String, image: UIImage) {
        self.supervisorSignature = image
        self.commentTextStr = comment
        
        self.lessonObservationUpdateStatusApi()
    }
    
    @IBOutlet weak var userNameLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
    @IBOutlet weak var lessonBeginLbl: UILabel!
    @IBOutlet weak var lessonEndLbl: UILabel!
    @IBOutlet weak var dayLbl: UILabel!
    @IBOutlet weak var classLbl: UILabel!
    @IBOutlet weak var subjectLbl: UILabel!
    @IBOutlet weak var topicLbl: UILabel!
    @IBOutlet weak var syllabusLbl: UILabel!
    @IBOutlet weak var myLessonOutcomesLbl: UILabel!
    @IBOutlet weak var apstLbl: UILabel!
    @IBOutlet weak var question1Lbl: UILabel!
    @IBOutlet weak var question2Lbl: UILabel!
    @IBOutlet weak var question3Lbl: UILabel!
    @IBOutlet weak var question4Lbl: UILabel!
    @IBOutlet weak var supervisorCommentLbl: UILabel!
    @IBOutlet weak var supervisorCommentUIView: UIView!
    @IBOutlet weak var supervisorNameLbl: UILabel!
    @IBOutlet weak var observerNameLbl: UILabel!

    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var deleteBtn: UIButton!
    @IBOutlet weak var approveRejectUIView: UIView!

    var obj : LessonPlanStruct!
    var isComingFromMore : Bool = false
    var commentTextStr = ""
    var supervisorSignature : UIImage!
    var isApproveClick : Bool = false

    override func viewDidLoad() {
        super.viewDidLoad()
        
        userNameLbl.text = obj.name
        dateLbl.text = obj.date
        lessonBeginLbl.text = obj.lesson_begin
        lessonEndLbl.text = obj.lesson_end
        dayLbl.text = obj.day
        classLbl.text = obj.classStr
        subjectLbl.text = obj.subject
        topicLbl.text = obj.topic
        syllabusLbl.text = obj.syllabus
        myLessonOutcomesLbl.text = obj.my_lesson_outcome

        apstLbl.text = obj.add_apst.replacingOccurrences(of:"&amp", with:"\n")  
        question1Lbl.text = obj.evaluation_q1
        question2Lbl.text = obj.evaluation_q2
        question3Lbl.text = obj.evaluation_q3
        question4Lbl.text = obj.better_time
        supervisorCommentLbl.text = obj.supervisor_comment
     
        approveRejectUIView.isHidden = true

        if obj.supervisor_comment == "" {
            self.supervisorCommentUIView.isHidden = true
        }
        
        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            supervisorNameLbl.text = "Supervisor's name : " + obj.s_name
            observerNameLbl.text = "Observer's Name : " + obj.o_name
        
            if self.obj.save_status != "2" {
                self.editBtn.isHidden = false
            }
            else {
                self.editBtn.isHidden = true
            }
            deleteBtn.isHidden = false
        }
        else {
            supervisorNameLbl.text = ""
            observerNameLbl.text = ""
            editBtn.isHidden = true
            deleteBtn.isHidden = true 
        }   
    }
    
    func lessonObservationUpdateStatusApi() {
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
            
            ServerClass.sharedInstance.sendImageMultipartRequestToServerWithToken(urlString: BASE_URL + PROJECT_URL.LESSON_PLAN_OBSERVATION_UPDATE_STATUS_API, sendJson: param1, imageUrl: [userImageURL], imageKeyName: ["observer_sign"], successBlock: { (json) in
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
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func editBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createLessonPlanViewController()
        viewController.obj = obj
        viewController.yearStr = obj.created_year
        self.navigationController?.pushViewController(viewController, animated: true) 
    }
    
    @IBAction func deleteBtnTap(_ sender: Any) {
        let alert = UIAlertController(title: "Are you sure you want to delete?", message: nil, preferredStyle: .alert)
        let noAction = UIAlertAction(title: "No", style: .cancel, handler: { (action) in })
        let yesAction = UIAlertAction(title: "Yes", style: .default, handler: { (action) in
            self.deleteLessonPlanApi()
        })
        alert.addAction(noAction)
        alert.addAction(yesAction)
        DispatchQueue.main.async {
            self.present(alert, animated: true, completion: nil)
        }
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
    
    func deleteLessonPlanApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let param1:[String:String] = ["id":obj.id]
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.DELETE_LESSON_PLAN_API, sendJson: param1, successBlock: { (json) in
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
}
