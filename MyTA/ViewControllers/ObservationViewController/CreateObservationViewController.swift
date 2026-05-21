//
//  CreateLessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 15/01/21.
//  Copyright © 2020 admin. All rights reserved.  
//

import UIKit
import DropDown

class CreateObservationViewController: UIViewController, closeAPST {
    func closeAPST(list: [String]) {
        self.myGoalList = list
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * apstRowHeight)
        self.apstTextField.text = ""
        self.apstTableView.reloadData()
    }
    
    @IBOutlet weak var apstTableView: UITableView!
    @IBOutlet weak var apstTableViewHeightConstraints: NSLayoutConstraint!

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
    @IBOutlet weak var checkBoxImageView : UIImageView!
   
    let datePicker: UIDatePicker = UIDatePicker()
    let timePicker: UIDatePicker = UIDatePicker()
    var activeField :UITextField!
    let dropDown = DropDown()
    var selectedDayList : [String] = []
    var goalList : [String] = []
    var myGoalList : [String] = []
    var timer: Timer? = nil
    var observerList : [SupervisorStruct] = []
    let apstRowHeight = 95

    var obj : ObserverPlanStruct!
    var supervisorIdStr = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    
        let date = Date()
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        dateTextField.text = formatter.string(from: date)
     
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "hh:mm a"
        lessonBeginTextField.text = formatter1.string(from: date)
        lessonEndTextField.text = formatter1.string(from: date)
        
        dayTextField.text = date.dayOfWeek()
        
        
        self.customizeDropDown()
        
//        self.getGoalListApi()
        self.getTeacherListApi(urlStr: BASE_URL + PROJECT_URL.OBSERVERATION_TEACHER_LIST_API)
        
        if obj != nil {
            self.subjectTextField.text = obj.subject
            self.dateTextField.text = obj.date
            self.lessonBeginTextField.text = obj.lesson_begin
            self.lessonEndTextField.text = obj.lesson_end
            self.dayTextField.text = obj.day
            self.classTextField.text = obj.classStr
            self.subjectTextField.text = obj.subject
            self.topicTextField.text = obj.topic
            self.syllabusTextField.text = obj.syllabus
            self.myLessonOutcomesTextField.text = obj.my_lesson_outcome
            self.myGoalList = obj.apst.components(separatedBy: "&amp")
            apstTextField.text = ""
            self.supervisorIdStr = obj.observer_id
        }
        
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * apstRowHeight)
        self.apstTableView.reloadData()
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
    
    @IBAction func apstBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.aPSTReferenceViewController()
        viewController.showCheckBoxBool = true
        viewController.list = self.myGoalList
        viewController.delegate = self
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    func getTeacherListApi(urlStr : String) {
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
                        
                        if self.supervisorIdStr == json["data"][i]["id"].stringValue {
                            self.supervisorNameTextField.text = json["data"][i]["fname"].stringValue + " " + json["data"][i]["lname"].stringValue
                            self.supervisorEmailTextField.text = json["data"][i]["email"].stringValue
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
        if textfield == self.supervisorNameTextField {
            for i in 0..<self.observerList.count {
                if self.observerList[i].name == self.supervisorNameTextField.text {
                    supervisorIdStr = self.observerList[i].id
                    dropDown.selectRow(at: i)
                }  
            }
        }
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.classTextField {
                self.classTextField.text = item
            }
            if textfield == self.supervisorNameTextField {
                self.supervisorNameTextField.text = self.observerList[index].name
                self.supervisorEmailTextField.text = self.observerList[index].email
                supervisorIdStr = self.observerList[index].id
            }
        }
    }
 
    @IBAction func selectObserverBtnTap(_ sender: Any) {
        var list : [String] = []
        for obj in observerList {
            list.append(obj.name)
        }
        self.setupDropDown(arr: list, textfield: self.supervisorNameTextField)
    }
    
    @IBAction func emailBtnTap(_ sender: Any) {
        let appURL = URL(string: "mailto:\(supervisorEmailTextField.text ?? "")")!
        UIApplication.shared.open(appURL, options: [:], completionHandler: nil)
    }
    
    @IBAction func acknowledgeBtnTap(_ sender: Any) {
        if checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
            checkBoxImageView.image = UIImage(named: "checkBoxSelected")
        }
        else {
            checkBoxImageView.image = UIImage(named: "checkBoxUnselected")
        }
    }
    
    @IBAction func saveStep1BtnTap(_ sender: Any) {
        self.saveObservationPlanApi()
    }
    
    @IBAction func inviteObserverBtnTap(_ sender: Any) {
        let vc = UIStoryboard.inviteSupervisorViewController()
        vc.modalPresentationStyle = .overFullScreen
        vc.isObserver = true
        self.present(vc, animated: false)
    }
    
    func saveObservationPlanApi() {
        if (dateTextField.text?.isEmpty)! {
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
        else if Reachability.isConnectedToNetwork() {
            
            var goalStr = ""
            for apst in self.myGoalList {
                goalStr = goalStr + apst + "&amp"
            }
            goalStr.removeLast(4)
                        
            
            var statusStr = ""
            if checkBoxImageView.image?.pngData() == UIImage(named: "checkBoxUnselected")?.pngData() {
                statusStr = "1"
            }
            else {
                statusStr = "2"
            }
            
            if statusStr == "2" {
                if (supervisorNameTextField.text?.isEmpty)! {
                    iToast.show("Please select Observer")
                    return
                }
                else if (supervisorEmailTextField.text?.isEmpty)! {
                    iToast.show("Supervisor email can't be empty")
                    return
                }
            }
              
            showProgressOnView(self.view)
            var param1:[String:String] = [
                "date" : dateTextField.text!,
                "lesson_begin" : lessonBeginTextField.text!,
                "lesson_end" : lessonEndTextField.text!,
                "day" : dayTextField.text!,
                "class" : classTextField.text!,
                "subject" : subjectTextField.text!,
                "topic" : topicTextField.text!,
                "syllabus" : syllabusTextField.text!,
                "my_lesson_outcome": myLessonOutcomesTextField.text!,
                "apst" : goalStr,
                "observer_id" : supervisorIdStr,
                "o_email" : supervisorEmailTextField.text!,
                "o_phone" : "",
                "save_status" : statusStr,
                "step_status" : "1",
                "by_user" : UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.USER_ID) as! String
            ]
            
            if obj != nil {
                param1.updateValue(obj.id, forKey: "id")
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

extension CreateObservationViewController {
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
        dayTextField.text = sender.date.dayOfWeek()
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

//extension CreateObservationViewController : UITextFieldDelegate {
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

extension CreateObservationViewController : UITableViewDataSource, UITableViewDelegate {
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
