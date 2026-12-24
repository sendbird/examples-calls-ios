//
//  ViewController.swift
//  LocalViewControl
//
//  Created by Minhyuk Kim on 2021/06/11.
//

import UIKit
import SendBirdCalls
import Commons

class ViewController: UIViewController {
    
    @IBOutlet weak var calleeIdTextField: UITextField!
    
    @IBOutlet weak var userIdTextField: UITextField!
    @IBOutlet weak var accessTokenTextField: UITextField!
    @IBOutlet weak var authenticateButton: UIButton!
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let callVC = segue.destination as? CallViewController,
              let call = sender as? DirectCall else { return }
        
        callVC.call = call
    }
    
    @IBAction func didTapAuthenticate() {
        guard let userId = userIdTextField.text?.collapsed else { return }
        
        if SendBirdCall.currentUser == nil {
            // In production, get the access token from your own server. Never put a Platform API token in the app.
            let token = accessTokenTextField.text?.collapsed
            let authenticateParams = AuthenticateParams(userId: userId, accessToken: token)
            SendBirdCall.authenticate(with: authenticateParams) { (user, error) in
                guard let user = user, error == nil else {
                    self.presentErrorAlert(title: "Sign-in failed", message: error?.localizedDescription)
                    return
                }
                
                SendBirdCall.registerVoIPPush(token: UserDefaults.standard.voipPushToken, completionHandler: nil)
                
                self.userIdTextField.isHidden = true
                self.accessTokenTextField.isHidden = true
                self.accessTokenTextField.text = nil
                self.authenticateButton.setTitle("Sign Out", for: .normal)
                
                print("Successfully authenticated with userId: \(user.userId)")
            }
        } else {
            SendBirdCall.deauthenticate { (error) in
                guard error == nil else { return }
                
                SendBirdCall.unregisterVoIPPush(token: UserDefaults.standard.voipPushToken, completionHandler: nil)
                
                self.userIdTextField.isHidden = false
                self.accessTokenTextField.isHidden = false
                self.authenticateButton.setTitle("Sign In", for: .normal)
                
                print("Successfully deauthenticated from SendBirdCalls")
            }
        }
    }
    
    @IBAction func didTapDialButton(_ sender: Any) {
        guard let calleeId = calleeIdTextField.text?.collapsed else { return }
        let callOptions = CallOptions(isAudioEnabled: true)
        let dialParams = DialParams(
            calleeId: calleeId,
            isVideoCall: true,
            callOptions: callOptions,
            customItems: [:]
        )
        SendBirdCall.dial(with: dialParams) { (call, error) in
            guard let call = call, error == nil else { return }
            self.performSegue(withIdentifier: "dial", sender: call)
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
    }
}

