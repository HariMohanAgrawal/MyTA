//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

struct ObserverPlanStruct {
    var id: String!
    var name: String!
    var date: String!
    var lesson_begin: String!
    var lesson_end: String!
    var day: String!
    var teaching_instution: String!
    var classStr: String!
    var subject: String!
    var topic: String!
    var syllabus: String!
    var my_lesson_outcome: String!
    var apst: String!
    var most_effect: String!
    var least_effect: String!
    var better_next: String!
    var repeat_lesson: String!
    var better_time: String!
    var o_post_mortem: String!
    var observer_note: String!
    var teacher_note: String!
    var teacher_checked: String!
    var save_status: String!
    var observer_checked: String!
    var created_year: String!
    var step_status: String!
    var observer_id: String!
    var o_name: String!
    var o_email: String!
    var o_phone: String!
    var pre_observer_notes: String!
    var is_read: String!
}

class ObservationViewController: UIViewController {
    @IBOutlet weak var titleLbl: UILabel!  
    @IBOutlet weak var teacherTextField: UITextField!
    @IBOutlet weak var emptyTitleLbl: UILabel!
    @IBOutlet weak var topConstraints: NSLayoutConstraint!
    @IBOutlet weak var createBtn: UIButton!
    @IBOutlet weak var chooseTeacherUIView: UIView!

    @IBOutlet weak var tblView: UITableView!
    
    var listArr : [ObserverPlanStruct] = []
    let dropDown = DropDown()
    var teacherList : [TeacherStruct] = []
    var selectedUserId = ""
    var teacherEmailStr = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        
        tblView.tableFooterView = UIView()
        tblView.reloadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
                
//        observerBottomUIView.isHidden = true
        
        emptyTitleLbl.isHidden = true
          
        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            self.emptyTitleLbl.text = "Welcome to your Classroom Observations section. \n\n This section is designed for you and your classroom observer capturing your identified outcomes during the lesson whilst matching it to the Standards in your PDP. \n\n Start by selecting the + button to add classroom observations \n\n AND \n\n Add a class observer"
            self.titleLbl.text = "My Classroom Observations"
            topConstraints.constant = 0
            chooseTeacherUIView.isHidden = true
            self.createBtn.isHidden = false
            self.getObservationListAPI()
        } 
        else {  
            self.emptyTitleLbl.text = "Welcome to your Classroom Observations section. \n\n Once a Teacher has nominated you as the Observer from this section you'll be able to select them from a drop down menu to access, review, comment on the three-stage process of the classroom observation: \n\n -Pre-classroom observation \n -Observation itself \n -Post-observation meeting"
            self.titleLbl.text = "Review Classroom Observation(s)"  
            topConstraints.constant = 80
            chooseTeacherUIView.isHidden = false
            self.createBtn.isHidden = true
            self.getTeacherListApi()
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
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.teacherTextField {
                self.teacherTextField.text = item
                self.selectedUserId = self.teacherList[index].userid
//                self.teacherNameLbl.text = self.teacherList[index].fname + " " + self.teacherList[index].lname
//                self.teacherEmailLbl.text = self.teacherList[index].email
                teacherEmailStr = self.teacherList[index].email
                self.getObservationDetailsAPI(userId: selectedUserId)
            }
        }
    }
  
    @IBAction func createObservationBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createObservationViewController()
        self.navigationController?.pushViewController(viewController, animated: true)
    }
   
    @IBAction func selectTeacherBtnTap(_ sender: Any) {
        var teacherList : [String] = []
        for i in 0..<self.teacherList.count {
            teacherList.append(self.teacherList[i].fname + " " + self.teacherList[i].lname)
        }
        self.setupDropDown(arr: teacherList, textfield: self.teacherTextField)
    }    
    
    @IBAction func proceedStepTwoBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createObservationTwoViewController()
        viewController.obj = self.listArr[0]
        self.navigationController?.pushViewController(viewController, animated: true)
    }
        
    @IBAction func proceedStepFourBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createObservationFourViewController()
        viewController.obj = self.listArr[0]
        viewController.teacherNameStr = self.teacherTextField.text!
        self.navigationController?.pushViewController(viewController, animated: true)
    }
        
    func getObservationListAPI() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.OBSERVATION_LIST_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue  
                if success  == "true"  {
                    self.listArr.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.listArr.append(ObserverPlanStruct.init(
                                                id: data["id"].stringValue,
                                                name: data["name"].stringValue,
                                                date: data["date"].stringValue,
                                                lesson_begin: data["lesson_begin"].stringValue,
                                                lesson_end: data["lesson_end"].stringValue,
                                                day: data["day"].stringValue,
                                                teaching_instution: data["teaching_instution"].stringValue,
                                                classStr: data["class"].stringValue,
                                                subject: data["subject"].stringValue,
                                                topic: data["topic"].stringValue,
                                                syllabus: data["syllabus"].stringValue,
                                                my_lesson_outcome: data["my_lesson_outcome"].stringValue,
                                                apst: data["apst"].stringValue,
                                                most_effect : data["most_effect"].stringValue,
                                                least_effect : data["least_effect"].stringValue,
                                                better_next : data["better_next"].stringValue,
                                                repeat_lesson: data["repeat_lesson"].stringValue,
                                                better_time: data["better_time"].stringValue,
                                                o_post_mortem: data["o_post_mortem"].stringValue,
                                                observer_note: data["observer_note"].stringValue,
                                                teacher_note: data["teacher_note"].stringValue,
                                                teacher_checked: data["teacher_checked"].stringValue,
                                                save_status: data["save_status"].stringValue,
                                                observer_checked: data["observer_checked"].stringValue,
                                                created_year: data["created_year"].stringValue, 
                                                step_status: data["step_status"].stringValue,
                                                observer_id: data["observer_id"].stringValue,
                                                o_name: data["o_name"].stringValue,
                                                o_email: data["o_email"].stringValue,
                                                o_phone: data["o_phone"].stringValue,
                                                pre_observer_notes: data["pre_observer_notes"].stringValue,
                                                is_read: data["is_read"].stringValue))
                    }
                    self.tblView.reloadData()
//                    self.proceedStep2Btn.isHidden = true

                    if self.listArr.count == 0 {
                        self.emptyTitleLbl.isHidden = false
                    }
                    else {
                        self.emptyTitleLbl.isHidden = true
                        if self.listArr[0].step_status == "1" && self.listArr[0].save_status == "2" {
//                            self.proceedStep2Btn.isHidden = false
                        }
                        
                        if self.listArr[0].step_status == "5" && self.listArr[0].save_status == "2" {
//                            self.proceedToStep4Btn.isHidden = true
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
    
    func getTeacherListApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.OBSERVERATION_TEACHER_LIST_API + "?type=observer", successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.teacherList.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.teacherList.append(TeacherStruct.init(id: data["id"].stringValue, lname: data["lname"].stringValue, fname: data["fname"].stringValue, userid: data["userid"].stringValue, year: data["year"].stringValue, email: data["email"].stringValue, phone: data["phone"].stringValue))
                    }
                    self.listArr.removeAll()
                    self.tblView.reloadData()
                    
                    self.teacherTextField.text = ""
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
    
    
    func getObservationDetailsAPI(userId : String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)  
            let param1 = ["id" : userId]
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.OBSERVERATION_DETAILS_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue 
                if success  == "true"  {
                    self.listArr.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.listArr.append(ObserverPlanStruct.init(
                                                id: data["id"].stringValue,
                                                name: data["name"].stringValue,
                                                date: data["date"].stringValue,
                                                lesson_begin: data["lesson_begin"].stringValue,
                                                lesson_end: data["lesson_end"].stringValue,
                                                day: data["day"].stringValue,
                                                teaching_instution: data["teaching_instution"].stringValue,
                                                classStr: data["class"].stringValue,
                                                subject: data["subject"].stringValue,
                                                topic: data["topic"].stringValue,
                                                syllabus: data["syllabus"].stringValue,
                                                my_lesson_outcome: data["my_lesson_outcome"].stringValue,
                                                apst: data["apst"].stringValue,
                                                most_effect : data["most_effect"].stringValue,
                                                least_effect : data["least_effect"].stringValue,
                                                better_next : data["better_next"].stringValue,
                                                repeat_lesson: data["repeat_lesson"].stringValue,
                                                better_time: data["better_time"].stringValue,
                                                o_post_mortem: data["o_post_mortem"].stringValue,
                                                observer_note: data["observer_note"].stringValue,
                                                teacher_note: data["teacher_note"].stringValue,
                                                teacher_checked: data["teacher_checked"].stringValue,
                                                save_status: data["save_status"].stringValue,
                                                observer_checked: data["observer_checked"].stringValue,
                                                created_year: data["created_year"].stringValue,
                                                step_status: data["step_status"].stringValue,
                                                observer_id: data["observer_id"].stringValue,
                                                o_name: data["o_name"].stringValue,
                                                o_email: data["o_email"].stringValue,
                                                o_phone: data["o_phone"].stringValue,
                                                pre_observer_notes: data["pre_observer_notes"].stringValue,
                                                is_read: data["is_read"].stringValue))
                    }
                    self.tblView.reloadData()

                    if self.listArr.count == 0 {
                        self.emptyTitleLbl.isHidden = false
                    }
                    else {
                        self.emptyTitleLbl.isHidden = true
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
    
}

extension ObservationViewController : UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LessonPlanTableViewCell") as! LessonPlanTableViewCell
        cell.headingLbl.text = self.listArr[indexPath.row].subject
        cell.nameLbl.text = self.listArr[indexPath.row].day + "  |  " + "Date - " + self.listArr[indexPath.row].date
        cell.timeLbl.text = "Start Time - " + self.listArr[indexPath.row].lesson_begin + "  |  " + "End Time - " + self.listArr[indexPath.row].lesson_end  
        
        cell.statusLbl.text = ""

        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" && self.listArr[indexPath.row].is_read == "0" {
            cell.redAlertImageView.isHidden = false
        }
        else {
            cell.redAlertImageView.isHidden = true
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let viewController = UIStoryboard.observationDetailsViewController()
        viewController.obj = self.listArr[indexPath.row]
        viewController.teacherNameStr = teacherTextField.text!
        viewController.teacherEmailStr = teacherEmailStr
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 95
    }
}
