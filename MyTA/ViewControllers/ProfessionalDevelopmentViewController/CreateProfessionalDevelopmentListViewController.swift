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
    @IBOutlet weak var startTimeTextField: UITextField!
    @IBOutlet weak var endTimeTextField: UITextField!
    @IBOutlet weak var summaryTextView: UITextView!

    let timePicker: UIDatePicker = UIDatePicker()
    var obj : ProfessionEngagementStruct!
    var activeTextField : UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()  
        
        if obj != nil {
            headerTitleLbl.text = "Update Professional Engagements"
            titleTextField.text = obj.title
            startTimeTextField.text = obj.start_time
            endTimeTextField.text = obj.end_time
            summaryTextView.text = obj.summary
            createBtn.setTitle("UPDATE", for: .normal)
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
        else if (summaryTextView.text?.isEmpty)! {
            iToast.show("Please enter Summary of Activity")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            var param1:[String:String] = [
                "title" : titleTextField.text!,
                "date" : Date().toString(dateFormat: "dd-MM-yyyy"),
                "start_time" : startTimeTextField.text!,
                "end_time" : endTimeTextField.text!,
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
        formatter.dateFormat = "hh:mm a"
        activeTextField?.resignFirstResponder()
        timePicker.removeFromSuperview()
    }
    
    //MARK: DatePickerValueChanged Method
    @objc func timePickerValueChanged(_ sender: UIDatePicker) {
        let dateFormatter: DateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm a"
        let selectedDate = dateFormatter.string(from: sender.date)
        print("Selected value \(selectedDate)")
        activeTextField?.text = selectedDate
    }
}
