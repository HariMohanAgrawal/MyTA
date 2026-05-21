//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

struct LessonPlanStruct {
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
    var add_apst: String!
    var evaluation_q1: String!
    var evaluation_q2: String!
    var evaluation_q3: String!
    var better_time: String!
    var teacher_sign: String!
    var observer_sign: String!
    var r_optional_comment: String!
    var supervisor_comment: String!
    var status: String!
    var save_status: String!
    var created_on: String!
    var supervisor_id: String!
    var s_name: String!
    var s_email: String!
    var observer_id: String!
    var o_name: String!
    var o_email: String!
    var created_year: String!
}

class LessonPlanTableViewCell: UITableViewCell {
    @IBOutlet weak var headingLbl: UILabel!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var timeLbl: UILabel!
    @IBOutlet weak var statusLbl: UILabel!
    @IBOutlet weak var redAlertImageView: UIImageView!
}

class LessonPlanViewController: UIViewController {
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var yearTextField: UITextField!
    @IBOutlet weak var teacherTextField: UITextField!
    @IBOutlet weak var emptyTitleLbl: UILabel!
    @IBOutlet weak var createBtn: UIButton!
    @IBOutlet weak var tblView: UITableView!
    var isComingFromMore : Bool = false
    var yearList : [String] = []
    var listArr : [LessonPlanStruct] = []
    let dropDown = DropDown()
    var urlStr = ""
    var roleStr = ""
    var teacherList : [TeacherStruct] = []
    @IBOutlet weak var chooseYearUIView: UIView!
    @IBOutlet weak var chooseTeacherUIView: UIView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        tblView.tableFooterView = UIView()
        tblView.reloadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
        self.listArr.removeAll()
        self.tblView.reloadData()
        
        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
            createBtn.isHidden = false
            urlStr = BASE_URL + PROJECT_URL.LESSON_PLAN_LIST_API
            self.chooseYearUIView.isHidden = false
            self.chooseTeacherUIView.isHidden = true
            self.titleLbl.text = "My Lesson Plan"
            self.emptyTitleLbl.text = "Welcome to your Lesson Plan section. \n\n This section is designed for you to write down key elements of your lesson(s) for future reflection and self-assessment. \n\n Add the Teaching Standard(s) reflecting your Lesson \n\n Start by selecting the + button to add"

            let year = Calendar.current.component(.year, from: Date())
            self.yearTextField.text = "\(year)"
            self.getYearListApi()
            self.getLessonPlanListAPI(urlStr : urlStr, currentYear : year)
        }
        else if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "2" {
            createBtn.isHidden = true
            self.emptyTitleLbl.text = "Welcome to the Lesson Plan view section. \n\n Teacher(s) can share their Lesson Plan(s) with you. \n\n From this section you'll able to select them from drop down menu to view their Lesson Plan(s)."
            self.titleLbl.text = "View Lesson Plan"
            self.getTeacherListApi(urlStr: BASE_URL + PROJECT_URL.USER_LIST_PDP_PLAN_API + "?type=lesson")
            self.chooseYearUIView.isHidden = true
            self.chooseTeacherUIView.isHidden = false
            self.roleStr = "2"
        }
        else {
            createBtn.isHidden = true
            self.emptyTitleLbl.text =  "Welcome to your Lesson Plan section. \n\n This section is designed for you to write down key elements of your lesson(s) for future reflection and self-assessment. \n\n Add the Teaching Standard(s) reflecting your Lesson \n\n Start by selecting the + button to add"
            self.titleLbl.text = "View Lesson Plan"  
            self.getTeacherListApi(urlStr: BASE_URL + PROJECT_URL.OBSERVERATION_TEACHER_LIST_API + "?type=lesson")
            self.chooseYearUIView.isHidden = true
            self.chooseTeacherUIView.isHidden = false
            self.roleStr = "3"
        }
        
        self.customizeDropDown()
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
                self.getLessonPlanListAPI(urlStr: urlStr, currentYear: Int(item.prefix(4))!)
            }
            if textfield == self.teacherTextField {
                self.teacherTextField.text = item
                self.getLessonPlanByIdAPI(userId: self.teacherList[index].userid)
            }
        }
    }
    
    @IBAction func selectYearBtnTap(_ sender: Any) {
        self.setupDropDown(arr: yearList, textfield: self.yearTextField)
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
    
    @IBAction func createLessonPlanBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createLessonPlanViewController()
        viewController.yearStr = self.yearTextField.text!
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    @IBAction func selectTeacherBtnTap(_ sender: Any) {
        var teacherList : [String] = []
        for i in 0..<self.teacherList.count {
            teacherList.append(self.teacherList[i].fname + " " + self.teacherList[i].lname)
        }
        self.setupDropDown(arr: teacherList, textfield: self.teacherTextField)
    }
    
    func getLessonPlanListAPI(urlStr : String, currentYear : Int) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: urlStr + "?year=\(currentYear)", successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue  
                if success  == "true"  {
                    self.listArr.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.listArr.append(LessonPlanStruct.init(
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
                                                add_apst: data["add_apst"].stringValue,
                                                evaluation_q1: data["evaluation_q1"].stringValue,
                                                evaluation_q2: data["evaluation_q2"].stringValue,
                                                evaluation_q3: data["evaluation_q3"].stringValue,
                                                better_time: data["better_time"].stringValue,
                                                teacher_sign: data["teacher_sign"].stringValue,
                                                observer_sign: data["observer_sign"].stringValue,
                                                r_optional_comment: data["r_optional_comment"].stringValue,
                                                supervisor_comment: data["supervisor_comment"].stringValue,
                                                status: data["status"].stringValue,
                                                save_status: data["save_status"].stringValue,
                                                created_on: data["created_on"].stringValue,
                                                supervisor_id: data["supervisor_id"].stringValue,
                                                s_name: data["s_name"].stringValue,
                                                s_email: data["s_email"].stringValue,
                                                observer_id: data["observer_id"].stringValue,
                                                o_name: data["o_name"].stringValue,
                                                o_email: data["o_email"].stringValue,
                                                created_year: data["created_year"].stringValue))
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
    
    func getLessonPlanByIdAPI(userId : String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GET_LESSON_PLAN_BY_USER_ID_API + "?user_id=\(userId)&type=\(self.roleStr)", successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue  
                if success  == "true"  {
                    self.listArr.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.listArr.append(LessonPlanStruct.init(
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
                                                add_apst: data["add_apst"].stringValue,
                                                evaluation_q1: data["evaluation_q1"].stringValue,
                                                evaluation_q2: data["evaluation_q2"].stringValue,
                                                evaluation_q3: data["evaluation_q3"].stringValue,
                                                better_time: data["better_time"].stringValue,
                                                teacher_sign: data["teacher_sign"].stringValue,
                                                observer_sign: data["observer_sign"].stringValue,
                                                r_optional_comment: data["r_optional_comment"].stringValue,
                                                supervisor_comment: data["supervisor_comment"].stringValue,
                                                status: data["status"].stringValue,
                                                save_status: data["save_status"].stringValue,
                                                created_on: data["created_on"].stringValue,
                                                supervisor_id: data["supervisor_id"].stringValue,
                                                s_name: data["s_name"].stringValue,
                                                s_email: data["s_email"].stringValue,
                                                observer_id: data["observer_id"].stringValue,
                                                o_name: data["o_name"].stringValue,
                                                o_email: data["o_email"].stringValue,
                                                created_year: data["created_year"].stringValue))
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
    
    func  getTeacherListApi(urlStr : String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: urlStr, successBlock: { (json) in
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
}

extension LessonPlanViewController : UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LessonPlanTableViewCell") as! LessonPlanTableViewCell
        cell.headingLbl.text = self.listArr[indexPath.row].subject
        cell.nameLbl.text = "User name - " + self.listArr[indexPath.row].name + "  |  " + "Date - " + self.listArr[indexPath.row].date
        cell.timeLbl.text = "Start Time - " + self.listArr[indexPath.row].lesson_begin + "  |  " + "End Time - " + self.listArr[indexPath.row].lesson_end
        
        cell.statusLbl.text = ""
        
        
        if UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_CURRENT_ROLE) as! String == "1" {
        
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let viewController = UIStoryboard.lessonPlanDetailsViewController()
        viewController.obj = self.listArr[indexPath.row]
        viewController.isComingFromMore = isComingFromMore
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 95
    }
}
