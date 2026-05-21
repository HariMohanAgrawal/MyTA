//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

class CreateProfessionaJournalViewController: UIViewController {
    @IBOutlet weak var apstTableView: UITableView!
    @IBOutlet weak var apstTableViewHeightConstraints: NSLayoutConstraint!

    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var createBtn: UIButton!
    @IBOutlet weak var subjectTextField: UITextField!
    @IBOutlet weak var apstTextField: UITextField!
    @IBOutlet weak var journalTextView: UITextView!

    var goalList : [String] = []
    var myGoalList : [String] = []

    let dropDown = DropDown()
    var timer: Timer? = nil
    var obj : ProfessionJournalStruct!

    override func viewDidLoad() {
        super.viewDidLoad()  
        
        if obj != nil {
            subjectTextField.text = obj.heading
            journalTextView.text = obj.jounal_writing
            createBtn.setTitle("UPDATE JOURNAL MATTER", for: .normal)
            
            self.myGoalList = obj.apst.components(separatedBy: "&amp")
            apstTextField.text = ""
        }
        
        self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * 50)
        self.getGoalListApi()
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
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.apstTextField {
                self.myGoalList.append(item)
                self.apstTableViewHeightConstraints.constant = CGFloat(self.myGoalList.count * 50)
                self.apstTextField.text = ""
                self.apstTableView.reloadData()
            }
        }
    }
    
    @IBAction func createBtnTap(_ sender: Any) {
        if (subjectTextField.text?.isEmpty)! {
            iToast.show("Please enter Subject")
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
        else if (journalTextView.text?.isEmpty)! {
            iToast.show("Please enter Journal")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            
            var goalStr = ""
            for apst in self.myGoalList {
                goalStr = goalStr + apst + "&amp"
            }
            goalStr.removeLast(4)
            
            var param1:[String:String] = [
                "heading":self.subjectTextField.text!,
                "apst": goalStr,
                "jounal_writing": self.journalTextView.text!
            ]
            if obj != nil {
                param1.updateValue(obj.id, forKey: "id")
            }
                        
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.CREATE_PROFESSIONAL_JOURNAL_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    for controller in self.navigationController!.viewControllers as Array {
                        if controller.isKind(of: ProfessionalJournalListViewController.self) {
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

extension CreateProfessionaJournalViewController : UITextFieldDelegate {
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

extension CreateProfessionaJournalViewController : UITableViewDataSource, UITableViewDelegate {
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
