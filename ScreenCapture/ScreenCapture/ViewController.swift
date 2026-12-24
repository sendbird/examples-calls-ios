//
//  ViewController.swift
//  ScreenCaptureExample
//
//  Created by Minhyuk Kim on 2020/12/03.
//

import UIKit
import SendBirdCalls
import Commons

class ViewController: UIViewController {
    
    @IBOutlet weak var calleeIdTextField: UITextField!
    
    @IBOutlet weak var userIdTextField: UITextField!
    @IBOutlet weak var accessTokenTextField: UITextField!
    @IBOutlet weak var authenticateButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.authenticateButton.addTarget(self, action: #selector(authenticate), for: .touchUpInside)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let callVC = segue.destination as? CallingViewController,
              let call = sender as? DirectCall else { return }
        
        callVC.call = call
    }
    
    @IBAction func didTapDialButton(_ sender: Any) {
        guard let calleeId = calleeIdTextField.text?.collapsed else {
            return
        }
        
        let dialParams = DialParams(
            calleeId: calleeId,
            isVideoCall: true,
            callOptions: CallOptions(isAudioEnabled: true),
            customItems: [:])
        SendBirdCall.dial(with: dialParams) { (call, error) in
            guard let call = call, error == nil else { return }
            
            DispatchQueue.main.async {
                self.performSegue(withIdentifier: "dial", sender: call)
            }
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
    }
    
    @objc
    func authenticate() {
        guard let userId = userIdTextField.text?.collapsed else { return }
        
        // In production, get the access token from your own server. Never put a Platform API token in the app.
        let token = accessTokenTextField.text?.collapsed
        let authenticateParams = AuthenticateParams(userId: userId, accessToken: token)
        SendBirdCall.authenticate(with: authenticateParams) { (user, error) in
            guard let user = user, error == nil else {
                self.presentErrorAlert(title: "Sign-in failed", message: error?.localizedDescription)
                return
            }
            
            self.userIdTextField.isHidden = true
            self.accessTokenTextField.isHidden = true
            self.accessTokenTextField.text = nil
            self.authenticateButton.setTitle("Sign Out", for: .normal)
            self.authenticateButton.removeTarget(self, action: #selector(self.authenticate), for: .touchUpInside)
            self.authenticateButton.addTarget(self, action: #selector(self.deauthenticate), for: .touchUpInside)
            print("Successfully authenticated with userId: \(user.userId)")
        }
    }
    
    @objc
    func deauthenticate() {
        SendBirdCall.deauthenticate { (error) in
            guard error == nil else { return }
            
            self.userIdTextField.isHidden = false
            self.accessTokenTextField.isHidden = false
            self.authenticateButton.setTitle("Sign In", for: .normal)
            self.authenticateButton.removeTarget(self, action: #selector(self.deauthenticate), for: .touchUpInside)
            self.authenticateButton.addTarget(self, action: #selector(self.authenticate), for: .touchUpInside)
            print("Successfully deauthenticated from SendBirdCalls")
        }
    }
}

