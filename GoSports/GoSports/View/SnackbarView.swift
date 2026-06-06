//
//  SnackbarView.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 06/06/2026.
//


//
//  SnackbarView.swift
//  GoSports
//

import UIKit

class SnackbarView: UIView {
    
    private let messageLabel = UILabel()
    private let actionButton = UIButton(type: .system)
    private var dismissTimer: Timer?
    
    enum SnackbarDuration {
        case short
        case long
        case indefinite
        
        var timeInterval: TimeInterval {
            switch self {
            case .short: return 2.0
            case .long: return 3.5
            case .indefinite: return .infinity
            }
        }
    }
    
    init(message: String, 
         actionTitle: String? = nil, 
         duration: SnackbarDuration = .short,
         actionHandler: (() -> Void)? = nil) {
        super.init(frame: .zero)
        setupUI()
        configure(message: message, 
                 actionTitle: actionTitle, 
                 actionHandler: actionHandler)
        show(duration: duration)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        backgroundColor = UIColor(white: 0.1, alpha: 0.95)
        layer.cornerRadius = 8
        clipsToBounds = true
        
        // Message label
        messageLabel.textColor = .white
        messageLabel.font = .systemFont(ofSize: 14)
        messageLabel.numberOfLines = 0
        messageLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(messageLabel)
        
        // Action button
        actionButton.setTitleColor(.systemBlue, for: .normal)
        actionButton.titleLabel?.font = .systemFont(ofSize: 14, weight: .semibold)
        actionButton.translatesAutoresizingMaskIntoConstraints = false
        addSubview(actionButton)
        
        // Layout
        NSLayoutConstraint.activate([
            messageLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            messageLabel.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            messageLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12),
            
            actionButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            actionButton.centerYAnchor.constraint(equalTo: messageLabel.centerYAnchor),
            actionButton.leadingAnchor.constraint(greaterThanOrEqualTo: messageLabel.trailingAnchor, constant: 16)
        ])
    }
    
    private func configure(message: String, 
                          actionTitle: String?, 
                          actionHandler: (() -> Void)?) {
        messageLabel.text = message
        
        if let actionTitle = actionTitle, let handler = actionHandler {
            actionButton.setTitle(actionTitle, for: .normal)
            actionButton.isHidden = false
            actionButton.addAction(UIAction { _ in handler() }, for: .touchUpInside)
        } else {
            actionButton.isHidden = true
        }
    }
    
    private func show(duration: SnackbarDuration) {
        guard let window = UIApplication.shared.connectedScenes
            .compactMap({ ($0 as? UIWindowScene)?.windows.first(where: { $0.isKeyWindow }) })
            .first else { return }
        
        window.addSubview(self)
        translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            leadingAnchor.constraint(equalTo: window.leadingAnchor, constant: 16),
            trailingAnchor.constraint(equalTo: window.trailingAnchor, constant: -16),
            bottomAnchor.constraint(equalTo: window.safeAreaLayoutGuide.bottomAnchor, constant: -16)
        ])
        
        // Animate in
        alpha = 0
        transform = CGAffineTransform(translationX: 0, y: 100)
        
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5) {
            self.alpha = 1
            self.transform = .identity
        }
        
        // Auto dismiss
        if duration.timeInterval != .infinity {
            dismissTimer = Timer.scheduledTimer(withTimeInterval: duration.timeInterval, repeats: false) { _ in
                self.dismiss()
            }
        }
    }
    
    func dismiss() {
        dismissTimer?.invalidate()
        dismissTimer = nil
        
        UIView.animate(withDuration: 0.3, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(translationX: 0, y: 100)
        }) { _ in
            self.removeFromSuperview()
        }
    }
}