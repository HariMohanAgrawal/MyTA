//
//  CreateLessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 15/01/21.
//  Copyright © 2020 admin. All rights reserved.  
//

import UIKit
import DropDown

class APSTTableViewCell: UITableViewCell {
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var checkBoxImageView: UIImageView!
    @IBOutlet weak var leadingConstraints: NSLayoutConstraint!
    @IBOutlet weak var crossBtn: UIButton!
}

class CreateLessonPlanViewController: UIViewController, closePlanPopUpTransparent, closeLessonPlanInfoPopUpTransparent, closeAPST {
    func closeAPST(list: [String]) {
        self.myGoalList = list
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * apstRowHeight)
        self.apstTextField.text = ""
        self.apstTableView.reloadData()  
    }
    
    func closeTimePopUpView() {
        for controller in self.navigationController!.viewControllers as Array {
            if controller.isKind(of: LessonPlanViewController.self) {
                self.navigationController!.popToViewController(controller, animated: true)
                break
            }
        }
    }
    
    func closeInfoPopUpView() {
        //        self.navigationController?.popViewController(animated: true)
    }
    @IBOutlet weak var apstTableView: UITableView!
    @IBOutlet weak var apstTableViewHeightConstraints: NSLayoutConstraint!

    @IBOutlet weak var userNameTextField: UITextField!
    @IBOutlet weak var dateTextField: UITextField!
    @IBOutlet weak var lessonBeginTextField: UITextField!
    @IBOutlet weak var lessonEndTextField: UITextField!
    @IBOutlet weak var dayTextField: UITextField!
    @IBOutlet weak var classTextField: UITextField!
    @IBOutlet weak var subjectTextField: UITextField!
    @IBOutlet weak var topicTextField: UITextField!
    @IBOutlet weak var syllabusTextField: UITextField!
    @IBOutlet weak var myLessonOutcomesTextField: UITextField!
    @IBOutlet weak var apstTextField: UITextField!
    @IBOutlet weak var supervisorNameTextField: UITextField!
    @IBOutlet weak var supervisorEmailTextField: UITextField!
    @IBOutlet weak var observerNameTextField: UITextField!
    @IBOutlet weak var observerEmailTextField: UITextField!
    @IBOutlet weak var question1TextView: UITextView!
    @IBOutlet weak var question2TextView: UITextView!
    @IBOutlet weak var question3TextView: UITextView!
    @IBOutlet weak var question4TextField: UITextView!
    @IBOutlet weak var checkBoxImageView : UIImageView!
    let datePicker: UIDatePicker = UIDatePicker()
    let timePicker: UIDatePicker = UIDatePicker()
    var activeField :UITextField!
    let dropDown = DropDown()
    let multiDropDown = DropDown()
    var dayList : [String] = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
    var selectedDayList : [String] = []
    var subjectList : [String] = []
    var syllabusList : [String] = ["syllabus 1", "syllabus 2"]
    var teachingInstitutionList : [String] = []
    var goalList : [String] = []
    var myGoalList : [String] = []
    var supervisorList : [SupervisorStruct] = []
    var observerList : [SupervisorStruct] = []
    var myLessonOutcomesList : [String] = ["Lesson Outcomes 1", "Lesson Outcomes 2"]
    var timer: Timer? = nil

    var obj : LessonPlanStruct!
    var supervisorIdStr = "0"
    var observerIdStr = "0" 
   
    var yearStr : String = ""
    let apstRowHeight = 95

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.userNameTextField.text = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_NAME) as? String
  
        if obj != nil {
            userNameTextField.text = obj.name
            dateTextField.text = obj.date
            lessonBeginTextField.text = obj.lesson_begin
            lessonEndTextField.text = obj.lesson_end
            dayTextField.text = obj.day
            classTextField.text = obj.classStr
            subjectTextField.text = obj.subject
            topicTextField.text = obj.topic
            syllabusTextField.text = obj.syllabus
            myLessonOutcomesTextField.text = obj.my_lesson_outcome
            apstTextField.text = obj.add_apst
            question1TextView.text = obj.evaluation_q1
            question2TextView.text = obj.evaluation_q2
            question3TextView.text = obj.evaluation_q3
            question4TextField.text = obj.better_time
            supervisorIdStr = obj.supervisor_id
            supervisorNameTextField.text = obj.s_name
            supervisorEmailTextField.text = obj.s_email
            observerIdStr = obj.observer_id
            observerNameTextField.text = obj.o_name
            observerEmailTextField.text = obj.o_email  
            self.selectedDayList = obj.day.components(separatedBy: ",")

            self.myGoalList = obj.add_apst.components(separatedBy: "&amp")  
            
            apstTextField.text = ""
        }
        else {
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "dd-MM-yyyy"
            dateTextField.text = formatter.string(from: date)
            
            dayTextField.text = date.dayOfWeek()

            let formatter1 = DateFormatter()
            formatter1.dateFormat = "hh:mm a"
            lessonBeginTextField.text = formatter1.string(from: date)
            lessonEndTextField.text = formatter1.string(from: date)
        }
        
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * apstRowHeight)
        
        self.getSubjectListApi()
        self.getTeachingInstitutionApi()
        self.getSupervisorListApi()
        self.getObserverListApi()

        self.customizeDropDown()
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
    
    @IBAction func dateBtnTap(_ sender: Any) {
        self.createDatePicker()
    }
    
    @IBAction func startTimeBtnTap(_ sender: Any) {
        activeField = lessonBeginTextField
        self.createTimePicker()
    }
    
    @IBAction func endTimeBtnTap(_ sender: Any) {
        activeField = lessonEndTextField
        self.createTimePicker()
    }
    
    func getSubjectListApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.SUBJECT_LIST_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.subjectList.removeAll()
                    for i in 0..<json["data"].count {
                        self.subjectList.append(json["data"][i]["name"].stringValue)
                    }
                }
                else {
                    iToast.show(json["message"].stringValue)
                    if json["status"].stringValue == "Subscription Expired" {
                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
                    }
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
    
    func getTeachingInstitutionApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.TEACHING_INSTITUTION_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.teachingInstitutionList.removeAll()
                    for i in 0..<json["data"].count {
                        self.teachingInstitutionList.append(json["data"][i]["name"].stringValue)
                    }
                }
                else {
                    iToast.show(json["message"].stringValue)
                    if json["status"].stringValue == "Subscription Expired" {
                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
                    }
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
                        
                        if self.obj != nil {
                            if json["data"][i]["id"].stringValue == self.obj.supervisor_id {
                                self.supervisorIdStr = json["data"][i]["id"].stringValue
                                self.supervisorNameTextField.text = json["data"][i]["fname"].stringValue + " " + json["data"][i]["lname"].stringValue
                            }
                        }
                    }
                }
                else {
                    iToast.show(json["message"].stringValue)
                    if json["status"].stringValue == "Subscription Expired" {
                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
                    }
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
    
    func getObserverListApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let schoolIdStr = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.SCHOOL_ID) as! String
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.SUPERVISOR_LIST_API + "?school_id=\(schoolIdStr)&role=\(3)", successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.observerList.removeAll()
                    for i in 0..<json["data"].count {
                        self.observerList.append(SupervisorStruct.init(id: json["data"][i]["id"].stringValue, name: json["data"][i]["fname"].stringValue + " " + json["data"][i]["lname"].stringValue, email: json["data"][i]["email"].stringValue, phone: json["data"][i]["phone"].stringValue))
                    }
                }
                else {
                    iToast.show(json["message"].stringValue)
                    if json["status"].stringValue == "Subscription Expired" {
                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
                    }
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
        if textfield == self.subjectTextField {
            for i in 0..<self.subjectList.count {
                if self.subjectList[i] == self.subjectTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        if textfield == self.syllabusTextField {
            for i in 0..<self.syllabusList.count {
                if self.syllabusList[i] == self.syllabusTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        if textfield == self.myLessonOutcomesTextField {
            for i in 0..<self.myLessonOutcomesList.count {
                if self.myLessonOutcomesList[i] == self.myLessonOutcomesTextField.text {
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
        if textfield == self.observerNameTextField {
            for i in 0..<self.observerList.count {
                if self.observerList[i].name == self.observerNameTextField.text {
                    observerIdStr = self.observerList[i].id
                    dropDown.selectRow(at: i)
                }
            }
        }
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.classTextField {
                self.classTextField.text = item
            }
            if textfield == self.subjectTextField {
                self.subjectTextField.text = item
            }
            if textfield == self.syllabusTextField {
                self.syllabusTextField.text = item
            }
            if textfield == self.myLessonOutcomesTextField {
                self.myLessonOutcomesTextField.text = item
            }
            if textfield == self.supervisorNameTextField {
                self.supervisorNameTextField.text = self.supervisorList[index].name
                supervisorIdStr = self.supervisorList[index].id
                self.supervisorEmailTextField.text = self.supervisorList[index].email
            }
            if textfield == self.observerNameTextField {
                self.observerNameTextField.text = self.observerList[index].name
                observerIdStr = self.observerList[index].id
                self.observerEmailTextField.text = self.observerList[index].email
            }
        }
    }

    lazy var multidropDowns: [DropDown] = {
        return [
            self.multiDropDown
        ]
    }()
    
    func setupMultiDropDown(arr:[String],textfield:UITextField) {
        if textfield == self.dayTextField {
            multiDropDown.anchorView = textfield
            multiDropDown.selectionBackgroundColor = UIColor.lightGray
            multiDropDown.bottomOffset = CGPoint(x: 0, y: textfield.bounds.height+10)
            multiDropDown.dataSource = arr
            if textfield == self.dayTextField {
                for i in 0..<dayList.count {
                    if selectedDayList.contains(dayList[i]) {
                        multiDropDown.selectRow(at: i)
                    }
                }
            }
            
            multiDropDown.show()
            multiDropDown.multiSelectionAction = { [unowned self] (index, item) in
                if textfield == self.dayTextField {
                    var str : String! = ""
                    self.selectedDayList.removeAll()
                    for i in 0..<index.count {
                        self.selectedDayList.append(self.dayList[index[i]])
                        str = str + "\(item[i])" + ","
                    }
                    self.dayTextField.text = String(str.dropLast(1))
                }
            }
        }
    }
    
    @IBAction func selectDayBtnTap(_ sender: Any) {
        self.setupMultiDropDown(arr: dayList, textfield: self.dayTextField)  
    }
   
    @IBAction func selectSubjectBtnTap(_ sender: Any) {
        self.setupDropDown(arr: subjectList, textfield: self.subjectTextField)
    }
    
    @IBAction func selectSyllabusBtnTap(_ sender: Any) {
        self.setupDropDown(arr: syllabusList, textfield: self.syllabusTextField)
    }
    
    @IBAction func selectMyLessonOutcomesBtnTap(_ sender: Any) {
        self.setupDropDown(arr: myLessonOutcomesList, textfield: self.myLessonOutcomesTextField)
    }
    
    @IBAction func selectSupervisorBtnTap(_ sender: Any) {
        var list : [String] = []
        for obj in supervisorList {
            list.append(obj.name)
        }
        self.setupDropDown(arr: list, textfield: self.supervisorNameTextField)
    }
    
    @IBAction func selectObserverBtnTap(_ sender: Any) {
        var list : [String] = []
        for obj in observerList {
            list.append(obj.name)
        }
        self.setupDropDown(arr: list, textfield: self.observerNameTextField)
    }
    
    @IBAction func acknowledgeBtnTap(_ sender: Any) {
        if checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
            checkBoxImageView.image = UIImage(named: "checkBoxSelected")
        }
        else {
            checkBoxImageView.image = UIImage(named: "checkBoxUnselected")
        }
    }
    
    @IBAction func saveLessonPlanBtnTap(_ sender: Any) {
        if checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
            self.saveLessonPlanApi(status: "1")
        }
        else {
            self.saveLessonPlanApi(status: "2")
        }
    }
    
    @IBAction func saveAndEmailDraftPdfBtnTap(_ sender: Any) {
        self.saveLessonPlanApi(status: "1")
    }  
    
    func saveLessonPlanApi(status : String) {
        if (userNameTextField.text?.isEmpty)! {
            iToast.show("Please enter User name")
        }
        else if (dateTextField.text?.isEmpty)! {
            iToast.show("Please select date")
        }
        else if (lessonBeginTextField.text?.isEmpty)! {
            iToast.show("Please select lesson begin time")
        }
        else if (lessonEndTextField.text?.isEmpty)! {
            iToast.show("Please select lesson end time")
        }
        else if (dayTextField.text?.isEmpty)! {
            iToast.show("Please select day")
        }
        else if (classTextField.text?.isEmpty)! {
            iToast.show("Please enter class")
        }
        else if (subjectTextField.text?.isEmpty)! {
            iToast.show("Please enter subject")
        }
        else if (topicTextField.text?.isEmpty)! {
            iToast.show("Please enter topic")
        }
        else if (syllabusTextField.text?.isEmpty)! { 
            iToast.show("Please enter syllabus")
        }
        else if (myLessonOutcomesTextField.text?.isEmpty)! {
            iToast.show("Please enter my lesson outcomes")
        }
        else if self.myGoalList.count == 0 {
            iToast.show("Please enter Teaching Standard")
        }
        else if self.myGoalList.count < 1 {
            iToast.show("Please select at least 1 Teaching Standard")
        }
        else if self.myGoalList.count > 3 {
            iToast.show("You can not select more than 3 Teaching Standard")
        }
        else if (question1TextView.text?.isEmpty)! {
            iToast.show("Please enter answer for first question")
        }
        else if (question2TextView.text?.isEmpty)! {
            iToast.show("Please enter answer for second question")
        }
        else if (question2TextView.text?.isEmpty)! {
            iToast.show("Please enter answer for third question")
        }
        else if (question4TextField.text?.isEmpty)! {
            iToast.show("Please enter answer for fourth question")
        }
        else if (supervisorNameTextField.text?.isEmpty)! && status == "2" && (observerNameTextField.text?.isEmpty)! && status == "2" {
            iToast.show("Please select supervisor / observer")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            
            if status == "1" && self.obj != nil {
                self.getLessonInvoiceApi(idStr: self.obj.id)
            }
            
            var goalStr = ""
            for apst in self.myGoalList {
                goalStr = goalStr + apst + "&amp"
            }
            goalStr.removeLast(4)
            
            var param1:[String:String] = [
                "name" : userNameTextField.text!,
                "date" : dateTextField.text!,
                "lesson_begin" : lessonBeginTextField.text!,
                "lesson_end" : lessonEndTextField.text!,
                "day" : dayTextField.text!,
                "class" : classTextField.text!,
                "subject" : subjectTextField.text!,
                "topic" : topicTextField.text!,
                "syllabus" : syllabusTextField.text!,
                "my_lesson_outcome": myLessonOutcomesTextField.text!,
                "add_apst" : goalStr,
                "evaluation_q1" : question1TextView.text!,
                "evaluation_q2" : question2TextView.text!,
                "evaluation_q3" : question3TextView.text!,
                "better_time" : question4TextField.text!,
                "teaching_instution" : "",
                "supervisor_id" : supervisorIdStr,
                "s_name" : supervisorNameTextField.text!,
                "s_email" : supervisorEmailTextField.text!,
                "observer_id" : observerIdStr,
                "o_name" : observerNameTextField.text!,
                "o_email" : observerEmailTextField.text!,
                "status" : "0",
                "year" : yearStr,
                "save_status" : status
            ]
            
            if obj != nil {
                param1.updateValue(obj.id, forKey: "id")
            }
            
            print(param1)
            
            ServerClass.sharedInstance.sendImageMultipartRequestToServerWithToken(urlString: BASE_URL + PROJECT_URL.CREATE_LESSON_PLAN_API, sendJson: param1, imageUrl: [], imageKeyName: [], successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    let vc = UIStoryboard.successfullyCreatedPopUpViewController()
                    vc.modalPresentationStyle = .overFullScreen
                    vc.delegate = self
                    vc.messageStr = json["message"].stringValue // "Lesson Plan created successfully and submitted to Observer for approval."
                    self.present(vc, animated: false)
                }
                else {
                    iToast.show(json["message"].stringValue)
                    if json["status"].stringValue == "Subscription Expired" {
                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
                    }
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
    
    func getLessonInvoiceApi(idStr:String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GENERATE_INVOICE_API + "?id=\(idStr)&type=lesson", successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                }
                else {
                    iToast.show(json["message"].stringValue)
                    if json["status"].stringValue == "Subscription Expired" {
                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
                    }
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
    
    @IBAction func infoBtnTap(_ sender: Any) {
        let vc = UIStoryboard.lessonPlanInfoViewController()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        vc.messageStr = "PDP Plan created successfully and submitted to supervisor for approval."
        self.present(vc, animated: false)
    }
}

extension CreateLessonPlanViewController {
    func createDatePicker() {
        // Posiiton date picket within a view
        datePicker.frame = CGRect(x: 10, y: 50, width: self.view.frame.width, height: 220)
        // Set some of UIDatePicker properties
        datePicker.datePickerMode = UIDatePicker.Mode.date
        datePicker.backgroundColor = UIColor.white
        datePicker.minimumDate = Date()
        // Add an event to call onDidChangeDate function when value is changed.
        datePicker.addTarget(self, action: #selector(datePickerValueChanged(_:)), for: .valueChanged)
        // Add DataPicker to the view
        let toolBar = UIToolbar()
        toolBar.barStyle = UIBarStyle.default
        toolBar.isTranslucent = true
        toolBar.tintColor = UIColor.black
        toolBar.backgroundColor = UIColor.black
        toolBar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: UIBarButtonItem.Style.plain, target: self, action: #selector(donePicker))
        let spaceButton = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        toolBar.setItems([spaceButton, doneButton], animated: false)
        toolBar.isUserInteractionEnabled = true
        dateTextField?.inputView = datePicker
        dateTextField?.inputAccessoryView = toolBar
        dateTextField?.becomeFirstResponder()
    }
    
    //MARK: Done Picker Method
    @objc func donePicker() {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        dateTextField?.resignFirstResponder()
        datePicker.removeFromSuperview()
    }
    
    //MARK: DatePickerValueChanged Method
    @objc func datePickerValueChanged(_ sender: UIDatePicker){
        let dateFormatter: DateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        let selectedDate = dateFormatter.string(from: sender.date)
        print("Selected value \(selectedDate)")
        dateTextField?.text = selectedDate
        
        self.dayTextField.text = sender.date.dayOfWeek()
    }
    
    func createTimePicker() {
        // Posiiton date picket within a view
        timePicker.frame = CGRect(x: 10, y: 50, width: self.view.frame.width, height: 220)
        DispatchQueue.main.async {
            self.timePicker.datePickerMode = UIDatePicker.Mode.countDownTimer
            self.timePicker.minuteInterval = 5
            self.timePicker.countDownDuration = 15
        }
        timePicker.backgroundColor = UIColor.white
        // Add an event to call onDidChangeDate function when value is changed.
        timePicker.addTarget(self, action: #selector(timePickerValueChanged(_:)), for: .valueChanged)
        // Add DataPicker to the view
        let toolBar = UIToolbar()
        toolBar.barStyle = UIBarStyle.default
        toolBar.isTranslucent = true
        toolBar.tintColor = UIColor.black
        toolBar.backgroundColor = UIColor.black
        toolBar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: UIBarButtonItem.Style.plain, target: self, action: #selector(doneTimePicker))
        let spaceButton = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        toolBar.setItems([spaceButton, doneButton], animated: false)
        toolBar.isUserInteractionEnabled = true
        
        activeField?.inputView = timePicker
        activeField?.inputAccessoryView = toolBar
        activeField?.becomeFirstResponder()
    }
    
    //MARK: Done Picker Method
    @objc func doneTimePicker() {
        let formatter = DateFormatter()
        formatter.dateFormat = "hh:mm a"
        activeField?.resignFirstResponder()
        timePicker.removeFromSuperview()
    }
    
    //MARK: DatePickerValueChanged Method
    @objc func timePickerValueChanged(_ sender: UIDatePicker) {
        let dateFormatter: DateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm a"
        let selectedDate = dateFormatter.string(from: sender.date)
        print("Selected value \(selectedDate)")
        activeField?.text = selectedDate
    }
}

//extension CreateLessonPlanViewController : UITextFieldDelegate {
//    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange,
//                   replacementString string: String) -> Bool {
//        if textField == apstTextField {
//            if self.myGoalList.count == 3 {
//                textField.resignFirstResponder()
//                iToast.show("You can not select more than 3 APST")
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
//            self.setupDropDown(arr: searchList,textfield: self.apstTextField)
//            self.dropDown.reloadAllComponents()
//        }
//    }
//
//    func textFieldDidEndEditing(_ textField: UITextField) {
//        if textField == apstTextField {
//            textField.text = ""
//        }
//    }
//}

extension CreateLessonPlanViewController : UITableViewDataSource, UITableViewDelegate {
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
        self.apstTableView.reloadData()
    }
}
