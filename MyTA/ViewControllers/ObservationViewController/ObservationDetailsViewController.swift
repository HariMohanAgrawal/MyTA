//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

class ObservationDetailsViewController: UIViewController {
    @IBOutlet weak var userNameLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
    @IBOutlet weak var lessonBeginLbl: UILabel!
    @IBOutlet weak var lessonEndLbl: UILabel!
    @IBOutlet weak var dayLbl: UILabel!
    @IBOutlet weak var objservationsHeaderLbl: UILabel!
    @IBOutlet weak var teacherNameLbl: UILabel!
    @IBOutlet weak var teacherEmailLbl: UILabel!

    @IBOutlet weak var observerNotesUIView: UIView!
    @IBOutlet weak var question1UIView: UIView!
    @IBOutlet weak var question2UIView: UIView!
    @IBOutlet weak var question3UIView: UIView!
    @IBOutlet weak var question4UIView: UIView!
    @IBOutlet weak var teacherNotesUIView: UIView!
    @IBOutlet weak var observerPostNotesUIView: UIView!
    
    @IBOutlet weak var observerNameLbl: UILabel!
    @IBOutlet weak var observerEmailLbl: UILabel!
    @IBOutlet weak var preObserverNotesHeaderLbl: UILabel!
    @IBOutlet weak var preObserverNotesLbl: UILabel!
    @IBOutlet weak var observerNotesLbl: UILabel!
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
    @IBOutlet weak var teacherNotesHeaderLbl: UILabel!
    @IBOutlet weak var teacherNotesLbl: UILabel!
    @IBOutlet weak var observerPostNotesHeaderLbl: UILabel!
    @IBOutlet weak var observerPostNotesLbl: UILabel!
    @IBOutlet weak var preBtn: UIButton!
    @IBOutlet weak var classroomObservationBtn: UIButton!
    @IBOutlet weak var postBtn: UIButton!
    @IBOutlet weak var finalBtn: UIButton!

    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var exportBtn: UIButton!
    var teacherNameStr = ""
    var teacherEmailStr = ""

    var obj : ObserverPlanStruct!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.teacherNameLbl.text = teacherNameStr
        self.teacherEmailLbl.text = teacherEmailStr  

        self.userNameLbl.text = obj.subject
        self.dateLbl.text = obj.date
        self.lessonBeginLbl.text = obj.lesson_begin
        self.lessonEndLbl.text = obj.lesson_end
        self.dayLbl.text = obj.day
        self.classLbl.text = obj.classStr
        self.subjectLbl.text = obj.subject
        self.topicLbl.text = obj.topic
        self.syllabusLbl.text = obj.syllabus
        self.myLessonOutcomesLbl.text = obj.my_lesson_outcome
        self.apstLbl.text = obj.apst.replacingOccurrences(of:"&amp", with:"\n\n")
        self.question1Lbl.text = obj.most_effect
        self.question2Lbl.text = obj.least_effect
        self.question3Lbl.text = obj.repeat_lesson
        self.question4Lbl.text = obj.better_next
        
        if obj.pre_observer_notes == "" {
            self.preObserverNotesHeaderLbl.text = ""
        }
        else {
            if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
                self.preObserverNotesHeaderLbl.text = "Observer's Pre-Classroom Observation meeting notes"
            }
            else {
                self.preObserverNotesHeaderLbl.text = "My Pre-Classroom Observation meeting notes"
            }
        }
            
        self.preObserverNotesLbl.text = obj.pre_observer_notes
        self.observerPostNotesLbl.text = obj.o_post_mortem
  
        self.observerNotesUIView.isHidden = true
        self.question1UIView.isHidden = true  
        self.question2UIView.isHidden = true
        self.question3UIView.isHidden = true
        self.question4UIView.isHidden = true
        self.teacherNotesUIView.isHidden = true
        self.observerPostNotesUIView.isHidden = true
        self.preBtn.isHidden = true
        self.postBtn.isHidden = true
        self.finalBtn.isHidden = true
        self.editBtn.isHidden = true
        
        if obj.teacher_note != "" {
            self.teacherNotesUIView.isHidden = false
            self.teacherNotesLbl.text = obj.teacher_note
        }
        
        if obj.step_status == "5" && obj.save_status == "2" && UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            exportBtn.isHidden = false
        }
        else {
            exportBtn.isHidden = true  
        }
        
        
        if obj.step_status == "1" {
            if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
                self.preBtn.isHidden = true
                self.classroomObservationBtn.isHidden = true
                self.postBtn.isHidden = true
                self.finalBtn.isHidden = true
                if obj.save_status == "1" {
                    editBtn.isHidden = false
                }
            }  
            else {
                self.preBtn.isHidden = false
                self.classroomObservationBtn.isHidden = true
                self.postBtn.isHidden = true
                self.finalBtn.isHidden = true
            }
        }
        else if obj.step_status == "6" {
            self.observerNotesUIView.isHidden = false
            if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
                self.classroomObservationBtn.isHidden = true
                self.preBtn.isHidden = true
                self.classroomObservationBtn.isHidden = true
                self.postBtn.isHidden = true
            }
            else {
                self.classroomObservationBtn.isHidden = false
                self.preBtn.isHidden = true
            }
        }
        else if obj.step_status == "2" {
            if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
                self.observerNotesUIView.isHidden = false
                self.classroomObservationBtn.isHidden = true
                self.postBtn.isHidden = false  
                self.preBtn.isHidden = true
            }
            else {
                self.observerNotesUIView.isHidden = false
                self.classroomObservationBtn.isHidden = true
                self.postBtn.isHidden = true
                self.preBtn.isHidden = true
            }
        }
        else if obj.step_status == "3" {
            if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
                self.finalBtn.setTitle("Add Final Post-Classroom Observation notes", for: .normal)
            }
            else {
                self.finalBtn.setTitle("Add Post-Classroom Observation notes", for: .normal)
            }
  
            self.observerNotesUIView.isHidden = false
            self.question1UIView.isHidden = false
            self.question2UIView.isHidden = false
            self.question3UIView.isHidden = false
            self.question4UIView.isHidden = false
            self.classroomObservationBtn.isHidden = true
            self.finalBtn.isHidden = false
            self.preBtn.isHidden = true
        }
        else if (obj.step_status == "4" || obj.step_status == "5") {
            self.observerNotesUIView.isHidden = false
            self.question1UIView.isHidden = false
            self.question2UIView.isHidden = false
            self.question3UIView.isHidden = false
            self.question4UIView.isHidden = false
            self.preBtn.isHidden = true
            self.postBtn.isHidden = true
            self.classroomObservationBtn.isHidden = true
            self.finalBtn.isHidden = true

            if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" && obj.teacher_checked == "0" {
                self.finalBtn.isHidden = false
            }
            
            if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "3" && obj.observer_checked == "0" {
                self.finalBtn.isHidden = false
                self.finalBtn.setTitle("Add Post-Classroom Observations notes", for: .normal)
            }
            
            if obj.teacher_checked == "1" && obj.observer_checked == "1" {
                self.observerPostNotesUIView.isHidden = false
            }
        }
        
        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            if obj.is_read == "0" {
                self.updateReadStatusApi()
            }  
            
            if obj.observer_note == "" {
                objservationsHeaderLbl.text = ""
                observerNotesLbl.text = ""
            }
            else {
                objservationsHeaderLbl.text = "Observer's Classroom Observation notes"
                observerNotesLbl.text = obj.observer_note  
            }
            self.observerNameLbl.text = "Observer's name : " + obj.o_name
            self.observerEmailLbl.text = "Observer's email : " + obj.o_email
            self.teacherNotesHeaderLbl.text = "My Final Post-Classroom Observation notes"
            self.observerPostNotesHeaderLbl.text = "Observer's Post-Classroom Observation notes"
        }
        else {
            if obj.observer_note == "" {
                objservationsHeaderLbl.text = ""
                observerNotesLbl.text = ""
            }
            else {
                objservationsHeaderLbl.text = "My Classroom Observation notes"
                observerNotesLbl.text = obj.observer_note
            }
            self.observerNameLbl.text = ""
            self.observerEmailLbl.text = ""
            self.teacherNotesHeaderLbl.text = "Teacher's Final Post-Classroom Observation notes"
            self.observerPostNotesHeaderLbl.text = "My Post-Classroom Observation notes"
        }
        
        
        
        
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func editBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createObservationViewController()
        viewController.obj = obj
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    @IBAction func preBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createObservationSixViewController()
        viewController.obj = obj
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    @IBAction func classroomObservationBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createObservationTwoViewController()
        viewController.obj = obj
        self.navigationController?.pushViewController(viewController, animated: true)
    }  
     
    @IBAction func postBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createObservationThreeViewController()
        viewController.obj = obj
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    @IBAction func finalBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createObservationFourViewController()
        viewController.obj = obj
        viewController.teacherNameStr = self.teacherNameStr
        self.navigationController?.pushViewController(viewController, animated: true)  
    }
    
    @IBAction func exportBtnBtnTap(_ sender: Any) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GENERATE_INVOICE_API + "?id=\(obj.id ?? "")&type=observation", successBlock: { (json) in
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
    
    func updateReadStatusApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let param1:[String:String] = ["id":self.obj.id,
                                          "type": "observation"
            ]
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.UPDATE_ISREAD_API, sendJson: param1, successBlock: { (json) in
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
}
