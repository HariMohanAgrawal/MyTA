//
//  CreateProfessionalMembershipViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

class CreateProfessionalMembershipViewController: UIViewController {
    @IBOutlet weak var apstTableView: UITableView!
    @IBOutlet weak var apstTableViewHeightConstraints: NSLayoutConstraint!

    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var apstTextField: UITextField!
    @IBOutlet weak var dateTextField: UITextField!
    @IBOutlet weak var roleTextField: UITextField!
    @IBOutlet weak var nationalProfessionalTextField: UITextField!
    @IBOutlet weak var subjectTextField: UITextField!
    @IBOutlet weak var activityTextField: UITextField!
    @IBOutlet weak var stateNameTextField: UITextField!
    @IBOutlet weak var stateSubjectTextField: UITextField!
    @IBOutlet weak var stateActivityTextField: UITextField!
    @IBOutlet weak var createBtn: UIButton!

    var roleList : [String] = ["Teacher", "Supervisor", "Observer"]
    var nationalList : [String] = []
    var subjectList : [String] = []

    let datePicker: UIDatePicker = UIDatePicker()
    let dropDown = DropDown()
    var goalList : [String] = []
    var myGoalList : [String] = []
    var timer: Timer? = nil
    var obj : ProfessionalMembershipStruct!  

    override func viewDidLoad() {
        super.viewDidLoad()  
        
        if obj != nil {
            dateTextField.text = obj.date
            roleTextField.text = obj.role
            nationalProfessionalTextField.text = obj.p_association
            subjectTextField.text = obj.subject
            activityTextField.text = obj.activity
            stateNameTextField.text = obj.t_association_name
            stateSubjectTextField.text = obj.t_association_subject
            stateActivityTextField.text = obj.t_association_activity  
  
            createBtn.setTitle("UPDATE", for: .normal)
            
            self.myGoalList = obj.apst.components(separatedBy: "&amp")
            apstTextField.text = ""
        }
        
        self.customizeDropDown()
        
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * 50)
        self.getGoalListApi()
        
        self.getSubjectListApi()
        self.getNationalProfessionalAssociationsListApi()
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
    
    func getNationalProfessionalAssociationsListApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.NATIONAL_PROFESSIONAL_ASSOCIATIONS_LIST_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.nationalList.removeAll()
                    for i in 0..<json["data"].count {
                        self.nationalList.append(json["data"][i]["name"].stringValue)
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
        if textfield == self.roleTextField {
            for i in 0..<self.roleList.count {
                if self.roleList[i] == self.roleTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        else if textfield == self.nationalProfessionalTextField {
            for i in 0..<self.nationalList.count {
                if self.nationalList[i] == self.nationalProfessionalTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        else if textfield == self.subjectTextField {
            for i in 0..<self.subjectList.count {
                if self.subjectList[i] == self.subjectTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        else if textfield == self.stateSubjectTextField {
            for i in 0..<self.subjectList.count {
                if self.subjectList[i] == self.stateSubjectTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.roleTextField {
                self.roleTextField.text = item
            }
            else if textfield == self.nationalProfessionalTextField {
                self.nationalProfessionalTextField.text = item
            }
            else if textfield == self.subjectTextField {
                self.subjectTextField.text = item
            }
            else if textfield == self.stateSubjectTextField {
                self.stateSubjectTextField.text = item
            }
            if textfield == self.apstTextField {
                self.myGoalList.append(item)
                self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * 50)
                self.apstTextField.text = ""
                self.apstTableView.reloadData()
            }
        }
    }
    
    @IBAction func selectRoleTypeBtnTap(_ sender: Any) {
        self.setupDropDown(arr: roleList, textfield: self.roleTextField)
    }
    
    @IBAction func selectNationalTypeBtnTap(_ sender: Any) {
        self.setupDropDown(arr: nationalList, textfield: self.nationalProfessionalTextField)
    }
    
    @IBAction func subjectTypeBtnTap(_ sender: Any) {
        self.setupDropDown(arr: subjectList, textfield: self.subjectTextField)
    }
    
    @IBAction func selectSubjectTypeBtnTap(_ sender: Any) {
        self.setupDropDown(arr: subjectList, textfield: self.stateSubjectTextField)
    }
    
    @IBAction func createBtnTap(_ sender: Any) {
        if self.myGoalList.count == 0 {
            iToast.show("Please enter APST")
        }
        else if self.myGoalList.count < 1 {
            iToast.show("Please select at least 1 Goal")
        }
        else if self.myGoalList.count > 3 {
            iToast.show("You can not select more than 3 goal")
        }  
        else if (dateTextField.text?.isEmpty)! {
            iToast.show("Please select date")
        }
        else if (roleTextField.text?.isEmpty)! {
            iToast.show("Please select role")
        }
        else if (nationalProfessionalTextField.text?.isEmpty)! {
            iToast.show("Please select national professional associations")
        }
        else if (subjectTextField.text?.isEmpty)! {
            iToast.show("Please select subject")
        }
        else if (activityTextField.text?.isEmpty)! {
            iToast.show("Please enter activity")
        }
        else if (stateNameTextField.text?.isEmpty)! {
            iToast.show("Please enter state name")
        }
        else if (stateSubjectTextField.text?.isEmpty)! {
            iToast.show("Please select state subject")
        }
        else if (stateActivityTextField.text?.isEmpty)! {
            iToast.show("Please enter state activity")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            
            var goalStr = ""
            for apst in self.myGoalList {
                goalStr = goalStr + apst + "&amp"
            }
            goalStr.removeLast(4)
 
            var param1:[String:String] = [
                "heading" : "",
                "apst" : goalStr,
                "date": dateTextField.text!,
                "role" : roleTextField.text!,
                "p_association": nationalProfessionalTextField.text!, 
                "activity" : activityTextField.text!,
                "subject" : stateSubjectTextField.text!,
                "t_association_name" : stateNameTextField.text!,
                "t_association_subject" : stateSubjectTextField.text!,
                "t_association_activity" : stateActivityTextField.text!
            ]
            
            if obj != nil {
                param1.updateValue(obj.id, forKey: "id")
            }
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.CREATE_PROFESSIONAL_MEMBERSHIP_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    for controller in self.navigationController!.viewControllers as Array {
                        if controller.isKind(of: ProfessionalMembershipListViewController.self) {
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

extension CreateProfessionalMembershipViewController {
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
}

extension CreateProfessionalMembershipViewController : UITextFieldDelegate {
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

extension CreateProfessionalMembershipViewController : UITableViewDataSource, UITableViewDelegate {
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
