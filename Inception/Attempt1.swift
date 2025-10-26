//
//  Untitled.swift
//  Inception
//
//  Created by Sofia Diniz Melo Santos on 26/10/25.
//  Copyright © 2025 iostreamh. All rights reserved.
//

import SwiftUI
import AVFoundation
import Vision
import CoreML

@MainActor
final class CameraViewModel: NSObject, ObservableObject, AVCaptureVideoDataOutputSampleBufferDelegate {
    @Published var predictionLabel: String = "Starting prediction 🚀"
    @Published var resizedImage: UIImage?
    
    private let cameraSession = AVCaptureSession()
    private let sessionQueue = DispatchQueue(label: "camera.session.queue")
    private let model = Inceptionv3()
    
    private var previewLayer: AVCaptureVideoPreviewLayer?
    
    override init() {
        super.init()
        setupCamera()
    }
    
    func setupCamera() {
        sessionQueue.async {
            guard let captureDevice = AVCaptureDevice.default(for: .video),
                  let deviceInput = try? AVCaptureDeviceInput(device: captureDevice)
            else {
                print("❌ Could not access camera")
                return
            }
            
            self.cameraSession.beginConfiguration()
            self.cameraSession.sessionPreset = .high
            
            if self.cameraSession.canAddInput(deviceInput) {
                self.cameraSession.addInput(deviceInput)
            }
            
            let dataOutput = AVCaptureVideoDataOutput()
            dataOutput.videoSettings = [kCVPixelBufferPixelFormatTypeKey as String:
                                        NSNumber(value: kCVPixelFormatType_420YpCbCr8BiPlanarFullRange)]
            dataOutput.alwaysDiscardsLateVideoFrames = true
            
            let outputQueue = DispatchQueue(label: "video-output-queue")
            dataOutput.setSampleBufferDelegate(self, queue: outputQueue)
            
            if self.cameraSession.canAddOutput(dataOutput) {
                self.cameraSession.addOutput(dataOutput)
            }
            
            self.cameraSession.commitConfiguration()
            self.cameraSession.startRunning()
        }
    }
    
    func makePreviewLayer() -> AVCaptureVideoPreviewLayer {
        let preview = AVCaptureVideoPreviewLayer(session: cameraSession)
        preview.videoGravity = .resizeAspectFill
        preview.connection?.videoOrientation = .portrait
        self.previewLayer = preview
        return preview
    }
    
    func stopSession() {
        cameraSession.stopRunning()
    }
    
    // MARK: - Capture delegate
    func captureOutput(_ output: AVCaptureOutput,
                       didOutput sampleBuffer: CMSampleBuffer,
                       from connection: AVCaptureConnection) {
        connection.videoOrientation = .portrait
        
        guard let imageBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
        
        let ciImage = CIImage(cvImageBuffer: imageBuffer)
        let uiImage = UIImage(ciImage: ciImage).resizeTo(CGSize(width: 299, height: 299))
        
        guard let pixelBuffer = uiImage?.buffer() else { return }
        
        if let output = try? model.prediction(image: pixelBuffer) {
            DispatchQueue.main.async {
                self.resizedImage = uiImage
                self.predictionLabel = output.classLabel
                print(self.predictionLabel)
            }
        }
    }
}

struct CameraPreviewView: UIViewRepresentable {
    @ObservedObject var viewModel: CameraViewModel
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView(frame: .zero)
        let previewLayer = viewModel.makePreviewLayer()
        previewLayer.frame = UIScreen.main.bounds
        view.layer.addSublayer(previewLayer)
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) { }
}


struct InceptionCameraView: View {
    @StateObject private var viewModel = CameraViewModel()
    @State private var gameManager = GameManager()
    @State private var appear: Bool = false
    
    var body: some View {
        GeometryReader {geo in
            ZStack(alignment: .bottom) {
                CameraPreviewView(viewModel: viewModel)
                    .ignoresSafeArea()
                
                VStack {
                    HStack{
                        Image("Points")
                            .resizable()
                            .scaledToFit()
                            .frame(width: geo.size.width * 0.5)
                    }
                    Spacer()
                    if appear {
                        Image("Chat")
                            .resizable()
                            .scaledToFit()
                    }
                    Spacer()
                    
                }
                .foregroundStyle(.white)
            }
        }
        .onDisappear {
            viewModel.stopSession()
        }
        .onChange(of: viewModel.predictionLabel) { oldValue, newValue in
            if newValue == "spatula" {
                appear = true
            }
        }
    }
}
