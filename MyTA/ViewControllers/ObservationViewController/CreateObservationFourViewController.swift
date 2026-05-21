//
//  CreateLessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 15/01/21.
//  Copyright © 2020 admin. All rights reserved.  
//

import UIKit
import DropDown

class CreateObservationFourViewController: UIViewController {
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var teacherNotesTextView: UITextView!
    @IBOutlet weak var checkBoxImageView: UIImageView!
    @IBOutlet weak var acknowledgeLbl: UILabel!
    @IBOutlet weak var headingOneLbl: UILabel!
    var teacherNameStr : String = ""
    var obj : ObserverPlanStruct!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if obj != nil && UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            titleLbl.text = "Add Final Post-Classroom Observation notes"
            headingOneLbl.text = "My Final Post-Classroom Observation notes"
            teacherNotesTextView.text = obj.teacher_note
            acknowledgeLbl.text = "By ticking this box and selecting Save, I acknowledge that this Classroom Observation activity is complete and closed. You will be able to access in view-only under My Classroom Observations."
            if obj.teacher_checked == "1" {
                checkBoxImageView.image = UIImage(named: "checkBoxSelected")  
            }
        }
        else if obj != nil && UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "3" {
            titleLbl.text = "Add Post-Classroom Observation notes"
            headingOneLbl.text = "Observer's Post-Classroom Observations notes"
            teacherNotesTextView.text = obj.o_post_mortem
            acknowledgeLbl.text = "By ticking this box and selecting Save, I acknowledge that this Classroom Observation activity for \(teacherNameStr) is complete and closed. You will be able to access in view-only this Classroom Observation activity."
            if obj.observer_checked == "1" {
                checkBoxImageView.image = UIImage(named: "checkBoxSelected")
            }
        }
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)  
    }
    
    @IBAction func acknowledgeBtnTap(_ sender: Any) {
        if checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
            checkBoxImageView.image = UIImage(named: "checkBoxSelected")
        }
        else {
            checkBoxImageView.image = UIImage(named: "checkBoxUnselected")
        }
    }
    
    @IBAction func saveBtnTap(_ sender: Any) {
        if checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
            self.saveObservationApi(statusStr: "1")
        }
        else {
            self.saveObservationApi(statusStr: "2")
        }
    }
    
    func saveObservationApi(statusStr : String) {
        if (teacherNotesTextView.text?.isEmpty)! {
            iToast.show("Please enter your notes")
        }
//        else if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" && checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
//            iToast.show("Please agree acknowledge")
//        }
//        else if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "3" && checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
//            iToast.show("Please agree acknowledge")
//        }
        else if obj.teacher_checked != "1" && UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "3" {
            iToast.show("Teacher should complete first")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
                        
            var param1:[String:String] = [:]
            if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
                param1 = [
                    "teacher_note" : teacherNotesTextView.text!,
                    "id" : obj.id,
                    "save_status" : statusStr,
                    "step_status" : "4",
                    "teacher_checked" : statusStr == "1" ? "0" : "1"
                ]
            }
            else {
                param1 = [
                    "o_post_mortem" : teacherNotesTextView.text!,  
                    "id" : obj.id,
                    "save_status" : statusStr,
                    "step_status" : "5",
                    "observer_checked" : "1"
                ]
            }
               
            print(param1)
            ServerClass.sharedInstance.sendImageMultipartRequestToServerWithToken(urlString: BASE_URL + PROJECT_URL.ADD_OBSERVATION_API, sendJson: param1, imageUrl: [], imageKeyName: [], successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    self.navigationController?.popToRootViewController(animated: true)  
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
