/*
See the LICENSE.txt file for this sample's licensing information.

Abstract:
Contains the TV channel recognition view controller that identifies TV screens and channels using Vision AI.
*/

import UIKit
import AVFoundation
import Vision
import CoreHaptics

class VisionObjectRecognitionViewController: ViewController {
    
    private var detectionOverlay: CALayer! = nil
    
    // Vision parts
    private var requests = [VNRequest]()
    
    // Haptic feedback
    private var hapticEngine: CHHapticEngine?
    private var lastDetectionTime: Date = Date()
    private var lastChannelIdentificationTime: Date = Date()
    
    @discardableResult
    func setupVision() -> NSError? {
        // Setup Vision parts
        let error: NSError! = nil
        
        guard let modelURL = Bundle.main.url(forResource: "ObjectDetector", withExtension: "mlmodelc") else {
            return NSError(domain: "VisionObjectRecognitionViewController", code: -1, userInfo: [NSLocalizedDescriptionKey: "Model file is missing"])
        }
        do {
            let visionModel = try VNCoreMLModel(for: MLModel(contentsOf: modelURL))
            let imageClassificationRequest = VNCoreMLRequest(model: visionModel, completionHandler: { (request, error) in
                DispatchQueue.main.async(execute: {
                    // perform all the UI updates on the main queue
                    if let results = request.results {
                        self.drawVisionRequestResults(results)
                    }
                })
            })
            self.requests = [imageClassificationRequest]
        } catch let error as NSError {
            print("Model loading went wrong: \(error)")
        }
        
        return error
    }
    
    func drawVisionRequestResults(_ results: [Any]) {
        CATransaction.begin()
        CATransaction.setValue(kCFBooleanTrue, forKey: kCATransactionDisableActions)
        detectionOverlay.sublayers = nil // remove all the old recognized objects
        
        // Process image classification results
        for observation in results where observation is VNClassificationObservation {
            guard let classificationObservation = observation as? VNClassificationObservation else {
                continue
            }
            
            // Get the top classification result
            guard let topLabelObservation = classificationObservation.topLabelObservations.first else {
                continue
            }
            
            // Only process if confidence is above 50%
            if topLabelObservation.confidence > 0.5 {
                // Check if this is a specific channel identification
                if isChannelName(topLabelObservation.identifier) {
                    triggerChannelIdentificationHaptic()
                    
                    // Display channel identification result
                    let textLayer = self.createClassificationTextLayer(identifier: topLabelObservation.identifier, confidence: topLabelObservation.confidence)
                    detectionOverlay.addSublayer(textLayer)
                } else if topLabelObservation.identifier.lowercased().contains("tv") || topLabelObservation.identifier.lowercased().contains("screen") {
                    triggerScreenDetectionHaptic()
                    
                    // Display TV screen detection result
                    let textLayer = self.createClassificationTextLayer(identifier: topLabelObservation.identifier, confidence: topLabelObservation.confidence)
                    detectionOverlay.addSublayer(textLayer)
                }
            }
        }
        
        self.updateLayerGeometry()
        CATransaction.commit()
    }
    
    override func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else {
            return
        }
        
        let exifOrientation = exifOrientationFromDeviceOrientation()
        
        let imageRequestHandler = VNImageRequestHandler(cvPixelBuffer: pixelBuffer, orientation: exifOrientation, options: [:])
        do {
            try imageRequestHandler.perform(self.requests)
        } catch {
            print(error)
        }
    }
    
    override func setupAVCapture() {
        super.setupAVCapture()
        
        // setup Vision parts
        setupLayers()
        updateLayerGeometry()
        setupVision()
        
        // setup haptic feedback
        setupHapticFeedback()
        
        // start the capture
        startCaptureSession()
    }
    
    func setupHapticFeedback() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else {
            print("Haptic feedback not supported on this device")
            return
        }
        
        do {
            hapticEngine = try CHHapticEngine()
            try hapticEngine?.start()
        } catch {
            print("Failed to start haptic engine: \(error)")
        }
    }
    
    func triggerScreenDetectionHaptic() {
        let now = Date()
        // Only trigger haptic if enough time has passed since last detection
        if now.timeIntervalSince(lastDetectionTime) > 0.5 {
            lastDetectionTime = now
            
            guard let hapticEngine = hapticEngine else { return }
            
            do {
                let hapticEvent = CHHapticEvent(eventType: .hapticTransient, parameters: [
                    CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.6),
                    CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.3)
                ], relativeTime: 0)
                
                let pattern = try CHHapticPattern(events: [hapticEvent], parameters: [])
                let player = try hapticEngine.makePlayer(with: pattern)
                try player.start(atTime: 0)
            } catch {
                print("Failed to play screen detection haptic: \(error)")
            }
        }
    }
    
    func triggerChannelIdentificationHaptic() {
        let now = Date()
        // Only trigger haptic if enough time has passed since last identification
        if now.timeIntervalSince(lastChannelIdentificationTime) > 1.0 {
            lastChannelIdentificationTime = now
            
            guard let hapticEngine = hapticEngine else { return }
            
            do {
                // Create a pattern with two quick haptic events for channel identification
                let hapticEvent1 = CHHapticEvent(eventType: .hapticTransient, parameters: [
                    CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.8),
                    CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.7)
                ], relativeTime: 0)
                
                let hapticEvent2 = CHHapticEvent(eventType: .hapticTransient, parameters: [
                    CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.8),
                    CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.7)
                ], relativeTime: 0.1)
                
                let pattern = try CHHapticPattern(events: [hapticEvent1, hapticEvent2], parameters: [])
                let player = try hapticEngine.makePlayer(with: pattern)
                try player.start(atTime: 0)
            } catch {
                print("Failed to play channel identification haptic: \(error)")
            }
        }
    }
    
    func isChannelName(_ identifier: String) -> Bool {
        let channelNames = ["cnn", "fox", "msnbc", "abc", "nbc", "cbs", "espn", "discovery", "history", "national geographic"]
        let lowercasedIdentifier = identifier.lowercased()
        return channelNames.contains { lowercasedIdentifier.contains($0) }
    }
    
    func setupLayers() {
        detectionOverlay = CALayer() // container layer for classification results
        detectionOverlay.name = "ClassificationOverlay"
        detectionOverlay.bounds = CGRect(x: 0.0,
                                         y: 0.0,
                                         width: UIScreen.main.bounds.width,
                                         height: UIScreen.main.bounds.height)
        detectionOverlay.position = CGPoint(x: UIScreen.main.bounds.midX, y: UIScreen.main.bounds.midY)
        rootLayer.addSublayer(detectionOverlay)
    }
    
    func updateLayerGeometry() {
        // Simplified for classification - no complex transformations needed
        CATransaction.begin()
        CATransaction.setValue(kCFBooleanTrue, forKey: kCATransactionDisableActions)
        
        // Keep the overlay centered and full screen
        detectionOverlay.bounds = CGRect(x: 0.0,
                                         y: 0.0,
                                         width: UIScreen.main.bounds.width,
                                         height: UIScreen.main.bounds.height)
        detectionOverlay.position = CGPoint(x: UIScreen.main.bounds.midX, y: UIScreen.main.bounds.midY)
        
        CATransaction.commit()
    }
    
    func createClassificationTextLayer(identifier: String, confidence: VNConfidence) -> CATextLayer {
        let textLayer = CATextLayer()
        textLayer.name = "Classification Result"
        
        // Format the text as "CHANNEL: [NAME] ([CONFIDENCE%])"
        let confidencePercentage = Int(confidence * 100)
        let displayText: String
        
        if isChannelName(identifier) {
            displayText = "CHANNEL: \(identifier.uppercased()) (\(confidencePercentage)%)"
        } else {
            displayText = "DETECTED: \(identifier.uppercased()) (\(confidencePercentage)%)"
        }
        
        let formattedString = NSMutableAttributedString(string: displayText)
        let largeFont = UIFont(name: "Helvetica-Bold", size: 24.0)!
        formattedString.addAttributes([
            NSAttributedString.Key.font: largeFont,
            NSAttributedString.Key.foregroundColor: UIColor.white
        ], range: NSRange(location: 0, length: displayText.count))
        
        textLayer.string = formattedString
        
        // Position text at the top of the screen
        let screenBounds = UIScreen.main.bounds
        textLayer.bounds = CGRect(x: 0, y: 0, width: screenBounds.width - 40, height: 60)
        textLayer.position = CGPoint(x: screenBounds.midX, y: 100)
        
        textLayer.shadowOpacity = 0.8
        textLayer.shadowOffset = CGSize(width: 2, height: 2)
        textLayer.shadowColor = UIColor.black.cgColor
        textLayer.foregroundColor = CGColor(colorSpace: CGColorSpaceCreateDeviceRGB(), components: [1.0, 1.0, 1.0, 1.0])
        textLayer.contentsScale = 2.0 // retina rendering
        textLayer.alignmentMode = .center
        
        // Add a background for better readability
        let backgroundLayer = CALayer()
        backgroundLayer.backgroundColor = CGColor(colorSpace: CGColorSpaceCreateDeviceRGB(), components: [0.0, 0.0, 0.0, 0.7])
        backgroundLayer.cornerRadius = 8
        backgroundLayer.frame = CGRect(x: -10, y: -10, width: screenBounds.width - 20, height: 80)
        textLayer.insertSublayer(backgroundLayer, at: 0)
        
        return textLayer
    }
    
}
