//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

class CreateProfessionalDevelopmentListViewController: UIViewController {
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var createBtn: UIButton!
    @IBOutlet weak var headerTitleLbl: UILabel!
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var durationTextField: UITextField!
    @IBOutlet weak var stateTextField: UITextField!
    @IBOutlet weak var professionalActivityTextField: UITextField!
    @IBOutlet weak var summaryTextView: UITextView!

    let dropDown = DropDown()
    let timePicker: UIDatePicker = UIDatePicker()
    var stateList : [String] = []
    var professionalActivityList : [String] = []
    var obj : ProfessionEngagementStruct!

    override func viewDidLoad() {
        super.viewDidLoad()  
        
        self.getStateApi()
        self.getProfessionalActivityApi()
        
       // self.customizeDropDown()
        
        if obj != nil {
            headerTitleLbl.text = "Update Professional Engagements"
            titleTextField.text = obj.title
            durationTextField.text = obj.start_time
            stateTextField.text = obj.jurisdiction
            professionalActivityTextField.text = obj.professional_activity
            summaryTextView.text = obj.summary
            createBtn.setTitle("UPDATE", for: .normal)
        }
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func previewBtnTap(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.previewViewController(), animated: true)
    }
    
    @IBAction func durationBtnTap(_ sender: Any) {
        self.createTimePicker()
    }
   
    func customizeDropDown() {
        dropDowns.forEach {
            /*** FOR CUSTOM CELLS ***/
            $0.cellNib = UINib(nibName: "MyCell", bundle: nil)
            $0.customCellConfiguration = { (index: Index, item: String, cell: DropDownCell) -> Void in
                guard cell is MyCell else { return }
                // Setup your custom UI components
                cell.optionLabel.numberOfLines = 0
                cell.optionLabel.lineBreakMode = .byWordWrapping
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
        dropDown.bottomOffset = CGPoint(x: 0, y:(dropDown.anchorView?.plainView.bounds.height)!)
        dropDown.direction = .bottom
        dropDown.dataSource = arr
        if textfield == self.stateTextField {
            //dropDown.cellHeight = 44
            for i in 0..<self.stateList.count {
                if self.stateList[i] == self.stateTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        if textfield == self.professionalActivityTextField {
            //dropDown.cellHeight = 70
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
        if (stateTextField.text?.isEmpty)! {
            iToast.show("Please select state / territory")
        }
        else {
            self.setupDropDown(arr: professionalActivityList, textfield: self.professionalActivityTextField)
        }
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
        else if (stateTextField.text?.isEmpty)! {
            iToast.show("Please select state / territory")
        }
        else if (professionalActivityTextField.text?.isEmpty)! {
            iToast.show("Please select professional activity")
        }
        else if (durationTextField.text?.isEmpty)! {
            iToast.show("Please enter duration")
        }
        else if (summaryTextView.text?.isEmpty)! {
            iToast.show("Please enter Summary of Activity")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            
            var param1:[String:String] = [
                "title" : titleTextField.text!,
                "date" : Date().toString(dateFormat: "dd-MM-yyyy"),
                "start_time" : durationTextField.text!,
                "end_time" : "",
                "jurisdiction" : stateTextField.text!,
                "professional_activity" : professionalActivityTextField.text!,
                "add_apst" : "",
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
        durationTextField?.inputView = timePicker
        durationTextField?.inputAccessoryView = toolBar
        durationTextField?.becomeFirstResponder()
    }
    
    //MARK: Done Picker Method
    @objc func doneTimePicker() {
        let formatter = DateFormatter()
        formatter.dateFormat = "hh:mm"
        durationTextField?.resignFirstResponder()
        timePicker.removeFromSuperview()
    }
    
    //MARK: DatePickerValueChanged Method
    @objc func timePickerValueChanged(_ sender: UIDatePicker) {
        let dateFormatter: DateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm"
        let selectedDate = dateFormatter.string(from: sender.date)
        print("Selected value \(selectedDate)")
        durationTextField?.text = selectedDate
    }
}

extension CreateProfessionalDevelopmentListViewController : UITextViewDelegate {
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        if textView == summaryTextView {
            let isAtLimit = textView.text.count + text.count <= 200
            return isAtLimit
        }
        return true
    }
}
