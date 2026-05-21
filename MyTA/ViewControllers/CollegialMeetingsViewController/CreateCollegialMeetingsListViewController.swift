//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

class CreateCollegialMeetingsListViewController: UIViewController {
    @IBOutlet weak var apstTableView: UITableView!
    @IBOutlet weak var apstTableViewHeightConstraints: NSLayoutConstraint!

    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var createBtn: UIButton!
    @IBOutlet weak var meetingTitleTextField: UITextField!
    @IBOutlet weak var dateTextField: UITextField!
    @IBOutlet weak var startTimeTextField: UITextField!
    @IBOutlet weak var endTimeTextField: UITextField!
    @IBOutlet weak var meetingTypeTextField: UITextField!
    @IBOutlet weak var apstTextField: UITextField!
    @IBOutlet weak var evidenceTextView: UITextView!
    @IBOutlet weak var meetingDescTextView: UITextView!

    let datePicker: UIDatePicker = UIDatePicker()
    let timePicker: UIDatePicker = UIDatePicker()
    var meetingTypeList : [String] = []

    var activeField :UITextField!
    let dropDown = DropDown()
    var goalList : [String] = []
    var myGoalList : [String] = []
    var timer: Timer? = nil
    var obj : CollegialMettingStruct!  

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if obj != nil {
            meetingTitleTextField.text = obj.heading
            dateTextField.text = obj.date
            startTimeTextField.text = obj.m_start
            endTimeTextField.text = obj.m_end
            meetingTypeTextField.text = obj.m_type
            evidenceTextView.text = obj.evidence
            meetingDescTextView.text = obj.m_description
            
            createBtn.setTitle("UPDATE MEETING", for: .normal)
            
            self.myGoalList = obj.apst.components(separatedBy: "&amp")
            apstTextField.text = ""
        }
        
        self.customizeDropDown()

        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * 50)
        self.getGoalListApi()
        
        self.getMeetingTypeListApi()
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func getGoalListApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GOAL_LIST_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.goalList.removeAll()
                    for i in 0..<json["data"].count {
                        self.goalList.append(json["data"][i]["name"].stringValue)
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
    
    @IBAction func dateBtnTap(_ sender: Any) {
        self.createDatePicker()
    }
    
    @IBAction func startTimeBtnTap(_ sender: Any) {
        activeField = startTimeTextField
        self.createTimePicker()
    }
    
    @IBAction func endTimeBtnTap(_ sender: Any) {
        activeField = endTimeTextField
        self.createTimePicker()
    }
    
    func getMeetingTypeListApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.MEETING_TYPE_LIST_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.meetingTypeList.removeAll()
                    for i in 0..<json["data"].count {
                        self.meetingTypeList.append(json["data"][i]["name"].stringValue)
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
        if textfield == self.meetingTypeTextField {
            for i in 0..<self.meetingTypeList.count {
                if self.meetingTypeList[i] == self.meetingTypeTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.meetingTypeTextField {
                self.meetingTypeTextField.text = item
            }
            if textfield == self.apstTextField {
                self.myGoalList.append(item)
                self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * 50)
                self.apstTextField.text = ""
                self.apstTableView.reloadData()
            }
        }
    }
    
    @IBAction func selectMettingTypeBtnTap(_ sender: Any) {
        self.setupDropDown(arr: meetingTypeList, textfield: self.meetingTypeTextField)
    }
    
    @IBAction func createBtnTap(_ sender: Any) {
        if (meetingTitleTextField.text?.isEmpty)! {
            iToast.show("Please enter Meeting Title")
        }
        else if (dateTextField.text?.isEmpty)! {
            iToast.show("Please select date")
        }
        else if (startTimeTextField.text?.isEmpty)! {
            iToast.show("Please select start Time")
        }
        else if (endTimeTextField.text?.isEmpty)! {
            iToast.show("Please select end Time")
        }
        else if (meetingTypeTextField.text?.isEmpty)! {
            iToast.show("Please select meeting type")
        }
        else if self.myGoalList.count == 0 {
            iToast.show("Please enter APST")
        }
        else if self.myGoalList.count < 1 {
            iToast.show("Please select at least 1 Goal")
        }
        else if self.myGoalList.count > 3 {
            iToast.show("You can not select more than 3 goal")
        }
        else if (evidenceTextView.text?.isEmpty)! {
            iToast.show("Please enter Evidence")
        }
        else if (meetingDescTextView.text?.isEmpty)! {
            iToast.show("Please enter meeting description")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            
            var goalStr = ""
            for apst in self.myGoalList {
                goalStr = goalStr + apst + "&amp"
            }
            goalStr.removeLast(4)
            
            var param1:[String:String] = [
                "heading": meetingTitleTextField.text!,
                "apst": goalStr,
                "date": dateTextField.text!,
                "m_start" : startTimeTextField.text!,
                "m_end" : endTimeTextField.text!,
                "m_type": meetingTypeTextField.text!,
                "evidence" : evidenceTextView.text!,
                "m_description" : meetingDescTextView.text!
            ]
            
            if obj != nil {
                param1.updateValue(obj.id, forKey: "id")
            }
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.CREATE_COLLEGIAL_METTING_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    for controller in self.navigationController!.viewControllers as Array {
                        if controller.isKind(of: CollegialMeetingsListViewController.self) {
                            self.navigationController!.popToViewController(controller, animated: true)
                            break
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
}

extension CreateCollegialMeetingsListViewController {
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

extension CreateCollegialMeetingsListViewController : UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        if textField == apstTextField {
            if self.myGoalList.count == 3 {
                textField.resignFirstResponder()
                iToast.show("You can not select more than 3 APST")
                return false
            }
            let placeTextFieldStr = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) ?? string
            timer?.invalidate()
            timer = Timer.scheduledTimer(
                timeInterval: 0.5,
                target: self,
                selector: #selector(getHints),
                userInfo: placeTextFieldStr,
                repeats: false)
        }
        return true
    }
    
    @objc func getHints(timer: Timer) {
        let userInfo = timer.userInfo as! String
        var searchList : [String] = []
        searchList = self.goalList.filter{ $0.lowercased().contains(userInfo.lowercased()) }
          
        if searchList.count>0{
            //                self.autoCompleteTableView.isHidden = false
            self.setupDropDown(arr: searchList,textfield: self.apstTextField)
            self.dropDown.reloadAllComponents()
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == apstTextField {
            textField.text = ""
        }
    }
}

extension CreateCollegialMeetingsListViewController : UITableViewDataSource, UITableViewDelegate {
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
        return 50
    }
    
    @objc func crossBtnTap(sender : UIButton) {
        self.myGoalList.remove(at: sender.tag)
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * 50)
        self.apstTableView.reloadData()
    }
}
