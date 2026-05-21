import UIKit

class APSTInfoViewController: UIViewController {
    
    @IBOutlet weak var popUpView: UIView!
    @IBOutlet weak var textView: UITextView!   // connect your UITextView here
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // background dim
        let dimAlphaRedColor = UIColor.black.withAlphaComponent(0.5)
        self.view.backgroundColor = dimAlphaRedColor
        view.isOpaque = true
        
        // 🔹 Normal + Link configuration
        textView.isEditable = false
        textView.isSelectable = true
        textView.dataDetectorTypes = [.link]
        textView.delegate = self
        
        // Create paragraph style for line spacing
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 6   // 👈 adjust spacing as you like
        
        // Build attributed string with paragraph style
        let text = """
              © 2011 Australian Institute for Teaching and School Leadership Limited (AITSL).
              Australian Professional Standards for Teachers, AITSL, Melbourne.
              ISBN 978-1-925192-64-3
              First published 2011, Revised 2018
              Content in this document is licensed under a Creative Commons Attribution Non-Commercial, No Derivatives 4.0 International Licence.
              http://creativecommons.org/licenses/by-nc-nd/4.0/
              """
        
        let attributes: [NSAttributedString.Key: Any] = [
            .paragraphStyle: paragraphStyle
        ]
        
        textView.attributedText = NSAttributedString(string: text, attributes: attributes)
        
        // 🔹 Link style (applied separately)
        textView.linkTextAttributes = [
            .foregroundColor: default_ThemeColor,
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
    }
    
    @IBAction func closeBtnClicked(_ sender: Any) {
        self.dismiss(animated: false, completion: nil)
    }
}

// MARK: - UITextViewDelegate
extension APSTInfoViewController: UITextViewDelegate {
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        // Open the link in Safari
        UIApplication.shared.open(URL)
        return false  // returning false means "don’t open inside the app’s text view"
    }
}
