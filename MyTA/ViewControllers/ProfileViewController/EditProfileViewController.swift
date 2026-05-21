//
//  EditProfileViewController.swift
//  Tactical Taylor
//
//  Created by admin on 12/11/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import DropDown

class EditProfileViewController: UIViewController {
    @IBOutlet weak var profleImgView: UIImageView!
    @IBOutlet weak var userNameLbl: UILabel!
    @IBOutlet weak var firstNameTextField: UITextField!
    @IBOutlet weak var lastNameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var stateTextField: UITextField!
    @IBOutlet weak var schoolTextField: UITextField!
    var schoolList : [SchoolStruct] = []
    var stateList : [String] = []
    var selectedSchoolIdStr : String!
    var roleIdStr : String!

    let imagePicker = UIImagePickerController()
    let dropDown = DropDown()
    var timer: Timer? = nil

    override func viewDidLoad() {
        super.viewDidLoad()
        
        imagePicker.delegate = self
        
        self.getProfileAPI()
        self.getStateApi()
        self.customizeDropDown()
    }
    
    @IBAction func backBtnTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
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
        if textfield == self.schoolTextField {
            for i in 0..<self.schoolList.count {
                if self.schoolList[i].name == self.schoolTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        if textfield == self.stateTextField {
            for i in 0..<self.stateList.count {
                if self.stateList[i] == self.stateTextField.text {
                    dropDown.selectRow(at: i)
                }
            }
        }
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index, item) in
            if textfield == self.schoolTextField {
                self.schoolTextField.text = item
                selectedSchoolIdStr = self.schoolList[index].id
            }
            if textfield == self.stateTextField {
                self.stateTextField.text = item
            }
        }
    }
   
    func getSchoolApi(searchTextStr: String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let urlStr = BASE_URL + PROJECT_URL.SCHOOL_API + "?name=\(searchTextStr)"
            let validUrlStr = urlStr.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: validUrlStr!, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.schoolList.removeAll()
                    var schoolNameList : [String] = []
                    for i in 0..<json["data"].count {
                        self.schoolList.append(SchoolStruct.init(name: json["data"][i]["name"].stringValue, id: json["data"][i]["id"].stringValue))
                        schoolNameList.append(json["data"][i]["name"].stringValue)
                    }
                    
                    self.setupDropDown(arr: schoolNameList,textfield: self.schoolTextField)
                    self.dropDown.reloadAllComponents()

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

    @IBAction func cameraBtnTap(_ sender: Any) {
        let alert = UIAlertController(title: "Choose An Image", message: nil, preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Camera", style: .default, handler: { _ in
            self.openCamera()
        }))
        
        alert.addAction(UIAlertAction(title: "Gallery", style: .default, handler: { _ in
            self.openGallary()
        }))  
        
        alert.addAction(UIAlertAction.init(title: "Cancel", style: .cancel, handler: nil))
        alert.popoverPresentationController?.sourceView = self.profleImgView
        self.present(alert, animated: true, completion: nil)  
    }
    
    @IBAction func selectStateBtnTap(_ sender: Any) {
        self.setupDropDown(arr: stateList, textfield: self.stateTextField)
    }
    
    func getProfileAPI() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GET_PROFILE_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.profleImgView.sd_setImage(with: URL.init(string: json["data"]["image"].stringValue.trimURLString()), placeholderImage: #imageLiteral(resourceName: "profile_picture"))
                    self.userNameLbl.text = json["data"]["fname"].stringValue + " " + json["data"]["lname"].stringValue
                    self.firstNameTextField.text = json["data"]["fname"].stringValue
                    self.lastNameTextField.text = json["data"]["lname"].stringValue
                    self.emailTextField.text = json["data"]["email"].stringValue
                    self.schoolTextField.text = json["data"]["school_info"]["name"].stringValue
                    self.stateTextField.text = json["data"]["state"].stringValue
                    self.roleIdStr = json["data"]["role"].stringValue
                    self.selectedSchoolIdStr = json["data"]["school_info"]["id"].stringValue
                    UserDefaults.standard.setValue(json["data"]["school_info"]["name"].stringValue, forKey: USER_DEFAULTS_KEYS.SCHOOL_NAME)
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
    
    @IBAction func updateProfileBtnTap(_ sender: Any) {
        if (firstNameTextField.text?.isEmpty)! {
            showInvalidInputAlert("First Name")
        }
        else if (lastNameTextField.text?.isEmpty)! {
            showInvalidInputAlert("Last Name")
        }
        else if (schoolTextField.text?.isEmpty)! {
            showInvalidInputAlert("School")
        }
        else if (stateTextField.text?.isEmpty)! {
            showInvalidInputAlert("State")
        }
        else if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)

            let param1:[String:String] = [
                "fname": self.firstNameTextField.text!,
                "lname": self.lastNameTextField.text!,
                "role" : self.roleIdStr,
                "school_id" : selectedSchoolIdStr,
                "phone" : "",
                "state" : self.stateTextField.text!
            ]
            print(param1)
            saveImageDocumentDirectory(usedImage: profleImgView.image!, nameStr: "image.jpg")
            let userImageURL = URL(fileURLWithPath: (getDirectoryPath() as NSString).appendingPathComponent("image.jpg"))
            
            ServerClass.sharedInstance.sendImageMultipartRequestToServerWithToken(urlString: BASE_URL + PROJECT_URL.UPDATE_PROFILE_API, sendJson: param1, imageUrl: [userImageURL], imageKeyName: ["image"], successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    self.getProfileAPI()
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

extension EditProfileViewController : UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func openCamera() {
        if(UIImagePickerController .isSourceTypeAvailable(UIImagePickerController.SourceType.camera)) {
            imagePicker.sourceType = UIImagePickerController.SourceType.camera
            imagePicker.allowsEditing = true
            self.present(imagePicker, animated: true, completion: nil)
        }
        else{
            iToast.show("Your device have not camera")
        }
    }
    
    func openGallary() {
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
        imagePicker.allowsEditing = true
        self.present(imagePicker, animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let pickedImage = info[.originalImage] as? UIImage {
            profleImgView.contentMode = .scaleAspectFill
            profleImgView.image = pickedImage
        }
        dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: true, completion: nil)
    }
}

extension EditProfileViewController : UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        if textField == schoolTextField{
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
        if userInfo.count > 2 {
            self.getSchoolApi(searchTextStr: userInfo)
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == schoolTextField {
//            textField.text = ""
        }
    }
}
