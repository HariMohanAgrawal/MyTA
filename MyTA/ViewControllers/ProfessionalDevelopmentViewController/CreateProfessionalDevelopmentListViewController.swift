//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

class CreateProfessionalDevelopmentListViewController: UIViewController, closeAPST {
    func closeAPST(list: [String]) {
        self.myGoalList = list
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * apstRowHeight)
        if self.myGoalList.count == 0 {
            apstTableView.isHidden = true
        }
        else {
            apstTableView.isHidden = false
        }
        self.apstTextField.text = ""
        self.apstTableView.reloadData()
    }
    
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var createBtn: UIButton!
    @IBOutlet weak var headerTitleLbl: UILabel!
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var startTimeTextField: UITextField!
    @IBOutlet weak var endTimeTextField: UITextField!
    @IBOutlet weak var stateTextField: UITextField!
    @IBOutlet weak var professionalActivityTextField: UITextField!
    @IBOutlet weak var apstTextField: UITextField!
    @IBOutlet weak var apstTableView: UITableView!
    @IBOutlet weak var apstTableViewHeightConstraints: NSLayoutConstraint!
    @IBOutlet weak var summaryTextView: UITextView!

    let dropDown = DropDown()
    let timePicker: UIDatePicker = UIDatePicker()
    var stateList : [String] = []
    var professionalActivityList : [String] = []
    var obj : ProfessionEngagementStruct!
    var activeTextField : UITextField!
    var myGoalList : [String] = []
    let apstRowHeight = 95
  

    override func viewDidLoad() {
        super.viewDidLoad()  
        
        self.getStateApi()
        self.getProfessionalActivityApi()
        if obj != nil {
            headerTitleLbl.text = "Update Professional Engagements"
            titleTextField.text = obj.title
            startTimeTextField.text = obj.start_time
            endTimeTextField.text = obj.end_time
            stateTextField.text = obj.jurisdiction
            professionalActivityTextField.text = obj.professional_activity
            summaryTextView.text = obj.summary
            createBtn.setTitle("UPDATE", for: .normal)
            self.myGoalList = obj.add_apst.components(separatedBy: "&amp")
        }
        
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * apstRowHeight)
        
        if self.myGoalList.count == 0 {
            apstTableView.isHidden = true
        }
        else {
            apstTableView.isHidden = false
        }
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func startTimeBtnTap(_ sender: Any) {
        activeTextField = startTimeTextField
        self.createTimePicker()
    }
    
    @IBAction func endTimeBtnTap(_ sender: Any) {
        activeTextField = endTimeTextField
        self.createTimePicker()
    }
    
    @IBAction func apstBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.aPSTReferenceViewController()
        viewController.showCheckBoxBool = true
        viewController.list = self.myGoalList
        viewController.delegate = self
        self.navigationController?.pushViewController(viewController, animated: true)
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
        if textfield == self.stateTextField {
            for i in 0..<self.stateList.count {
                if self.stateList[i] == self.stateTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        if textfield == self.professionalActivityTextField {
            for i in 0..<self.professionalActivityList.count {
                if self.professionalActivityList[i] == self.professionalActivityTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.stateTextField {
                self.stateTextField.text = item
            }
            if textfield == self.professionalActivityTextField {
                self.professionalActivityTextField.text = item
            }
        }
    }
    
    @IBAction func selectStateBtnTap(_ sender: Any) {
        self.setupDropDown(arr: stateList, textfield: self.stateTextField)
    }
    
    @IBAction func selectProfessionalActivityBtnTap(_ sender: Any) {
        self.setupDropDown(arr: professionalActivityList, textfield: self.professionalActivityTextField)
    }
    
    func getStateApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.STATE_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.stateList.removeAll()
                    for i in 0..<json["data"].count {
                        self.stateList.append(json["data"][i]["name"].stringValue)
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
    
    func getProfessionalActivityApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.PROFESSIONAL_ACTIVITY_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.professionalActivityList.removeAll()
                    for i in 0..<json["data"].count {
                        self.professionalActivityList.append(json["data"][i]["name"].stringValue)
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
    
    @IBAction func createBtnTap(_ sender: Any) {
        if (titleTextField.text?.isEmpty)! {
            iToast.show("Please enter title")
        }
        else if (startTimeTextField.text?.isEmpty)! {
            iToast.show("Please enter start time")
        }
        else if (endTimeTextField.text?.isEmpty)! {
            iToast.show("Please enter end time")
        }
        else if (stateTextField.text?.isEmpty)! {
            iToast.show("Please select state / territory")
        }
        else if (professionalActivityTextField.text?.isEmpty)! {
            iToast.show("Please select professional activity")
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
        else if (summaryTextView.text?.isEmpty)! {
            iToast.show("Please enter Summary of Activity")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            
            var goalStr = ""
            for apst in self.myGoalList {
                goalStr = goalStr + apst + "&amp"
            }
            goalStr.removeLast(4)
            
            var param1:[String:String] = [
                "title" : titleTextField.text!,
                "date" : Date().toString(dateFormat: "dd-MM-yyyy"),
                "start_time" : startTimeTextField.text!,
                "end_time" : endTimeTextField.text!,
                "jurisdiction" : stateTextField.text!,
                "professional_activity" : professionalActivityTextField.text!,
                "add_apst" : goalStr,
                "summary" : summaryTextView.text!
            ]

            if obj != nil {
                param1.updateValue(obj.id, forKey: "id")
            }
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.CREATE_PROFESSIONAL_DEVELOPMENT_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    for controller in self.navigationController!.viewControllers as Array {
                        if controller.isKind(of: ProfessionalDevelopmentListViewController.self) {
                            self.navigationController!.popToViewController(controller, animated: true)
                            break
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
}

extension CreateProfessionalDevelopmentListViewController {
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
        
        activeTextField?.inputView = timePicker
        activeTextField?.inputAccessoryView = toolBar
        activeTextField?.becomeFirstResponder()
    }
    
    //MARK: Done Picker Method
    @objc func doneTimePicker() {
        let formatter = DateFormatter()
        formatter.dateFormat = "hh:mm"
        activeTextField?.resignFirstResponder() 
        timePicker.removeFromSuperview()
    }
    
    //MARK: DatePickerValueChanged Method
    @objc func timePickerValueChanged(_ sender: UIDatePicker) {
        let dateFormatter: DateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm"
        let selectedDate = dateFormatter.string(from: sender.date)
        print("Selected value \(selectedDate)")
        activeTextField?.text = selectedDate
    }
}

extension CreateProfessionalDevelopmentListViewController : UITableViewDataSource, UITableViewDelegate {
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
        if self.myGoalList.count == 0 {
            apstTableView.isHidden = true
        }
        else {
            apstTableView.isHidden = false
        }
        self.apstTableView.reloadData()
    }
}
