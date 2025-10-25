//
//  ViewController.swift
//  TextWavyLine
//
//  Created by linghugoogle on 2025/10/24.
//

import UIKit

class ViewController: UIViewController {
    
    private var textView: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        setupWavyTextView()
    }
    
    private func setupWavyTextView() {
        let textStorage = NSTextStorage()
        
        let layoutManager = WavyLayoutManager()
        
        let textContainer = NSTextContainer()
        textContainer.widthTracksTextView = true
        textContainer.heightTracksTextView = true
        
        textStorage.addLayoutManager(layoutManager)
        layoutManager.addTextContainer(textContainer)
        
        textView = UITextView(frame: .zero, textContainer: textContainer)
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.font = UIFont.systemFont(ofSize: 18)
        textView.backgroundColor = .clear
        textView.textColor = .black
        
        let sampleText = """
        你爱我，我爱你，蜜雪冰城甜蜜蜜。
        你爱我，波浪线，蜜雪冰城甜蜜蜜。
        你爱我，我爱你，波浪线波浪线。
        """
        
        textView.text = sampleText
        
        view.addSubview(textView)
        NSLayoutConstraint.activate([
            textView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            textView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            textView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            textView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
        
        addWavyLinesToKeywords(text: sampleText, layoutManager: layoutManager)
    }
    
    private func addWavyLinesToKeywords(text: String, layoutManager: WavyLayoutManager) {
        let nsText = text as NSString
        
        let keywords = ["波浪线"]
        
        for keyword in keywords {
            var searchRange = NSRange(location: 0, length: nsText.length)
            
            while searchRange.location < nsText.length {
                let foundRange = nsText.range(of: keyword, options: [], range: searchRange)
                
                if foundRange.location != NSNotFound {
                    layoutManager.addWavyRange(foundRange)
                    
                    searchRange.location = foundRange.location + foundRange.length
                    searchRange.length = nsText.length - searchRange.location
                } else {
                    break
                }
            }
        }
    }
}

