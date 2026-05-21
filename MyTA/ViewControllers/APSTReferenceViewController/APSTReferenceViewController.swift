//
//  PrivacyPolicyViewController.swift
//  SelfE
//
//  Created by admin on 31/07/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import ImageSlideshow

protocol closeAPST {
    func closeAPST(list : [String])  
}


struct TeachingStandardStrct {
    var name : String = ""
    var list : [APSTStruct] = []
}

struct APSTStruct {
    var name : String = ""
    var id : String = ""
    var selected : Bool = false
}
  
class APSTReferenceViewController: UIViewController {
    @IBOutlet weak var tblView : UITableView!
    @IBOutlet weak var searchTextField : UITextField!
    @IBOutlet weak var bottomUIView : UIView!
    @IBOutlet weak var countLbl : UILabel!
    var apstList : [TeachingStandardStrct] = []
    var searchList : [TeachingStandardStrct] = []
    var timer: Timer? = nil
    var showCheckBoxBool = false
    var delegate : closeAPST?
    var list : [String] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if showCheckBoxBool {
            bottomUIView.isHidden = false
        }
        else {
            bottomUIView.isHidden = true
        }
        
        self.getGoalListApi()
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func previewBtnTap(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.previewViewController(), animated: true)
    }
         
    @IBAction func addBtnTap(_ sender: Any) {
        var list : [String] = []
        for apstObj in searchList {
            for item in apstObj.list {
                if item.selected == true {
                    list.append(item.name)
                }
            }
        }
          
        self.delegate?.closeAPST(list: list)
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
                    self.apstList.removeAll()
                    self.searchList.removeAll()
                    
                    var list1 : [APSTStruct] = []
                    var list2 : [APSTStruct] = []
                    var list3 : [APSTStruct] = []
                    var list4 : [APSTStruct] = []
                    var list5 : [APSTStruct] = []
                    var list6 : [APSTStruct] = []
                    var list7 : [APSTStruct] = []
                    var count = 0
                    
                    for i in 0..<json["data"].count {
                        if json["data"][i]["name"].stringValue.first == "1" {
                            var bool : Bool = false
                            if self.list.contains(json["data"][i]["name"].stringValue) {
                                bool = true
                                count = count + 1
                            }
                            list1.append(APSTStruct.init(name: json["data"][i]["name"].stringValue, id: json["data"][i]["id"].stringValue, selected: bool))
                        }
                        
                        else if json["data"][i]["name"].stringValue.first == "2" {
                            var bool : Bool = false
                            if self.list.contains(json["data"][i]["name"].stringValue) {
                                bool = true
                                count = count + 1
                            }
                            list2.append(APSTStruct.init(name: json["data"][i]["name"].stringValue, id: json["data"][i]["id"].stringValue, selected: bool))
                        }
                        
                        else if json["data"][i]["name"].stringValue.first == "3" {
                            var bool : Bool = false
                            if self.list.contains(json["data"][i]["name"].stringValue) {
                                bool = true
                                count = count + 1
                            }
                            list3.append(APSTStruct.init(name: json["data"][i]["name"].stringValue, id: json["data"][i]["id"].stringValue, selected: bool))
                        }
                        
                        else if json["data"][i]["name"].stringValue.first == "4" {
                            var bool : Bool = false
                            if self.list.contains(json["data"][i]["name"].stringValue) {
                                bool = true
                                count = count + 1
                            }
                            list4.append(APSTStruct.init(name: json["data"][i]["name"].stringValue, id: json["data"][i]["id"].stringValue, selected: bool))
                        }
                        
                        else if json["data"][i]["name"].stringValue.first == "5" {
                            var bool : Bool = false
                            if self.list.contains(json["data"][i]["name"].stringValue) {
                                bool = true
                                count = count + 1
                            }
                            list5.append(APSTStruct.init(name: json["data"][i]["name"].stringValue, id: json["data"][i]["id"].stringValue, selected: bool))
                        }
                        
                        else if json["data"][i]["name"].stringValue.first == "6" {
                            var bool : Bool = false
                            if self.list.contains(json["data"][i]["name"].stringValue) {
                                bool = true
                                count = count + 1
                            }
                            list6.append(APSTStruct.init(name: json["data"][i]["name"].stringValue, id: json["data"][i]["id"].stringValue, selected: bool))
                        }
                          
                        else if json["data"][i]["name"].stringValue.first == "7" {
                            var bool : Bool = false
                            if self.list.contains(json["data"][i]["name"].stringValue) {
                                bool = true
                                count = count + 1
                            }
                            list7.append(APSTStruct.init(name: json["data"][i]["name"].stringValue, id: json["data"][i]["id"].stringValue, selected: bool))
                        }
                    }
                    
                    self.countLbl.text = "\(count)"
                
                    self.apstList.append(TeachingStandardStrct.init(name: "Standard 1 - Know Students and how they learn", list: list1))
                    self.apstList.append(TeachingStandardStrct.init(name: "Standard 2 - Know the content and how to teach it", list: list2))
                    self.apstList.append(TeachingStandardStrct.init(name: "Standard 3 - Plan for and implement effective teaching and learning", list: list3))
                    self.apstList.append(TeachingStandardStrct.init(name: "Standard 4 - Create and maintain supportive and safe learning environments", list: list4))
                    self.apstList.append(TeachingStandardStrct.init(name: "Standard 5 - Assess, Provide Feedback and report on student learning", list: list5))
                    self.apstList.append(TeachingStandardStrct.init(name: "Standard 6 - Engage in professional learning", list: list6))
                    self.apstList.append(TeachingStandardStrct.init(name: "Standard 7 - Engage professionally with colleagues, parents/careers and the community", list: list7))
                    
                    self.searchList = self.apstList
                    self.tblView.reloadData()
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

extension APSTReferenceViewController : UITableViewDataSource , UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        return self.searchList.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.searchList[section].list.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "APSTTableViewCell") as! APSTTableViewCell
        if showCheckBoxBool {
            cell.checkBoxImageView.isHidden = false
            cell.leadingConstraints.constant = 40
            if self.searchList[indexPath.section].list[indexPath.row].selected == true {
                cell.checkBoxImageView.image = UIImage.init(named: "checkBoxSelected")
            }
            else {
                cell.checkBoxImageView.image = UIImage.init(named: "checkBoxUnselected")
            }
        }
        else {
            cell.checkBoxImageView.isHidden = true
            cell.leadingConstraints.constant = 10
        }
        cell.lblTitle.text = self.searchList[indexPath.section].list[indexPath.row].name
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 75
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView: UIView = UIView.init(frame: CGRect.init(x: 20, y: 0, width: self.view.frame.size.width - 40, height: 75))
        headerView.backgroundColor = UIColor(red: 248/255.0, green: 161/255.0, blue: 92/255.0, alpha: 1.0)

        let labelView: UILabel = UILabel.init(frame: CGRect.init(x: 5, y: 5, width: self.view.frame.size.width - 50, height: 65))
        labelView.textColor = UIColor.white
        labelView.numberOfLines = 0
        labelView.lineBreakMode = .byWordWrapping
        labelView.text = self.searchList[section].name

        headerView.addSubview(labelView)
        return headerView
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.searchList[indexPath.section].list[indexPath.row].selected = !self.searchList[indexPath.section].list[indexPath.row].selected
        
        for i in 0..<apstList.count {
            for j in 0..<apstList[i].list.count {
                if apstList[i].list[j].name == self.searchList[indexPath.section].list[indexPath.row].name {
                    apstList[i].list[j].selected = !apstList[i].list[j].selected
                    break
                }
            }
        }
        
        var count = 0
        for apstObj in apstList {
            for item in apstObj.list {  
                if item.selected == true {
                    count = count + 1
                }
            }
        }
        self.countLbl.text = "\(count)"
        
        self.tblView.reloadData()
    }
}

extension APSTReferenceViewController : UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == searchTextField {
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
        if userInfo == "" {
            self.searchList = self.apstList
            var count = 0
            for apstObj in searchList {
                for item in apstObj.list {
                    if item.selected == true {
                        count = count + 1
                    }
                }
            }
            self.countLbl.text = "\(count)"
            
            self.tblView.reloadData()
            return
        }
        self.searchList.removeAll()
        
        for section in apstList {
            let filteredContent = section.list.filter { $0.name.range(of: userInfo) != nil
                || $0.name.range(of: userInfo) != nil
                || $0.name.range(of: userInfo) != nil
            }
            if !filteredContent.isEmpty {
                self.searchList.append(TeachingStandardStrct.init(name: section.name, list: filteredContent))
            }
        }
        self.tblView.reloadData()
    }
}
