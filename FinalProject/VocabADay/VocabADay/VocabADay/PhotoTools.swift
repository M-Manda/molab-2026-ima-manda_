//
//  MarkupEditor.swift
//  VocabADay
//
//  Created by uurdmandakh munkhbayar on 2026.11.12.
// MARK: - MarkupEditor


import SwiftUI
import UIKit // for UIImage
import PaperKit
import PencilKit


class MarkupViewController: UIViewController {
    let image: UIImage // the photo to draw on
    var paperViewController: PaperMarkupViewController? // kept so the + button and Done can use it
    var toolPicker: PKToolPicker? // kept so it isn't thrown away
    var canvasBounds: CGRect = .zero // remembered so Done knows the canvas size

    let featureSet: FeatureSet = {
        var featureSet: FeatureSet = .latest
        featureSet.insert(.stickers)
        featureSet.insert(.loupes)
        featureSet.remove(.images)
        featureSet.remove(.links)
        return featureSet
    }()

    // UIKit class needs these to be created with a photo
    init(image: UIImage) {
        self.image = image
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    // needed for becomeFirstResponder() to work
    override var canBecomeFirstResponder: Bool { true }

    // Apple uses viewDidLoad, but inside SwiftUI the screen size is still 0 there.
    // viewDidLayoutSubviews runs once the size is known, so we set up here (only once).
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if paperViewController == nil && view.bounds.width > 0 {
            setUpPaperKit()
        }
    }

    func setUpPaperKit() {
        // canvas size = the photo shrunk to fit the screen width
        let width = view.bounds.width
        let height = width * image.size.height / image.size.width
        let canvasBounds = CGRect(x: 0, y: 0, width: width, height: height)
        self.canvasBounds = canvasBounds

        let markupModel = PaperMarkup(bounds: canvasBounds)
        let paperViewController = PaperMarkupViewController(markup: markupModel, supportedFeatureSet: featureSet)

        let photoView = UIImageView(image: image)
        photoView.frame = canvasBounds // photo the same size as the canvas
        paperViewController.contentView = photoView

        view.addSubview(paperViewController.view)
        addChild(paperViewController)
        paperViewController.didMove(toParent: self)
        becomeFirstResponder()
        paperViewController.view.frame = view.bounds // fill the screen
        self.paperViewController = paperViewController

        let toolPicker = PKToolPicker()
        toolPicker.addObserver(paperViewController)
        pencilKitResponderState.activeToolPicker = toolPicker
        pencilKitResponderState.toolPickerVisibility = .visible
        toolPicker.accessoryItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(plusButtonPressed(_:)))
        self.toolPicker = toolPicker
    }

    // this menu must use the same featureSet as the canvas
    @objc func plusButtonPressed(_ button: UIBarButtonItem) {
        let markupEditViewController = MarkupEditViewController(supportedFeatureSet: featureSet)
        markupEditViewController.delegate = paperViewController
        markupEditViewController.modalPresentationStyle = .popover
        markupEditViewController.popoverPresentationController?.barButtonItem = button
        present(markupEditViewController, animated: true)
    }
}

// Same pattern as ImagePicker.swift
struct MarkupEditor: UIViewControllerRepresentable {
    let image: UIImage
    let model: MarkupEditorModel

    func makeUIViewController(context: Context) -> MarkupViewController {
        let controller = MarkupViewController(image: image)
        model.controller = controller     // Glue: so the Done button can reach the drawing
        return controller
    }

    func updateUIViewController(_ uiViewController: MarkupViewController, context: Context) {
    }
}

@MainActor
class MarkupEditorModel {
    weak var controller: MarkupViewController?

    func finishedImage(photo original: UIImage) async -> UIImage {
        let photo = original.upright() // fix rotation before using cgImage
        guard let controller,
              let paperViewController = controller.paperViewController,
              let cgPhoto = photo.cgImage else { return photo }

        guard let markupModel = paperViewController.markup else { return photo }

        let photoWidth = CGFloat(cgPhoto.width) // W
        let photoHeight = CGFloat(cgPhoto.height) // H
        let canvasBounds = controller.canvasBounds // w

        guard let context = CGContext(data: nil,
                                      width: cgPhoto.width,
                                      height: cgPhoto.height,
                                      bitsPerComponent: 8,
                                      bytesPerRow: 0,
                                      space: CGColorSpaceCreateDeviceRGB(),
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
        else { return photo }

        // the photo, at full size
        context.draw(cgPhoto, in: CGRect(x: 0, y: 0, width: photoWidth, height: photoHeight))

        // turn the context into canvas coordinates
        let s = photoWidth / canvasBounds.width // enlargement
        context.translateBy(x: 0, y: photoHeight) // start measuring from the top
        context.scaleBy(x: s, y: -s) // enlarge, and flip y so it points down

        // the drawing, in its own canvas size. The context does the enlarging and flipping
        await markupModel.draw(in: context, frame: canvasBounds)

        guard let result = context.makeImage() else { return photo }
        return UIImage(cgImage: result)
    }
}

extension UIImage {
    // redraws the photo so the pixels are really upright (bakes in the rotation)
    func upright() -> UIImage {
        if imageOrientation == .up { return self } // already fine
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1 // keep the same pixel count (default would be 3x on iPhone = huge)
        let renderer = UIGraphicsImageRenderer(size: size, format: format)
        return renderer.image { _ in
            draw(in: CGRect(origin: .zero, size: size)) // draw() respects the rotation
        }
    }
}

//  Created by uurdmandakh munkhbayar on 2026.11.12.
// MARK: - CameraPicker

struct CameraPicker: UIViewControllerRepresentable { // lets SwiftUI show a UIKit screen
    var onCapture: (UIImage) -> Void // what to do with the photo. TodayVocabView decides
    @Environment(\.dismiss) var dismiss // closes this screen
    
    // SwiftUI calls this once to make the UIKit screen
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera // camera, not photo library
        picker.delegate = context.coordinator // the coordinator hears photo taken and cancel
        return picker
    }
    
    // required, but nothing changes after it's made
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) { }
    
    // SwiftUI calls this before makeUIViewController
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }
    
    // UIKit talks through delegates. SwiftUI structs can't be delegates, so a class does it
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: CameraPicker
        
        init(parent: CameraPicker) {
            self.parent = parent
        }
        
        // user pressed Use Photo
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage { // info is a dictionary. as? = try to treat it as UIImage
                parent.onCapture(image)
            }
            parent.dismiss()
        }
        
        // user pressed Cancel
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.dismiss()
        }
    }
    
}

//  Created by uurdmandakh munkhbayar on 2026.11.12.
// MARK: - PhotoEditorView

import SwiftUI
import UIKit // for UIImage

// The screen around the drawing canvas cancel done buttons
struct PhotoEditorView: View { // View = this struct conforms to the SwiftUI View protocol
    @Environment(VocabDocument.self) var document // Gets the shared VocabDocument from the SwiftUI environment
    @Environment(\.dismiss) var dismiss // dismiss() lets you close the current screen
    let image: UIImage // the photo to draw on, from TodayVocabView
    let date: Date // which day's entry the drawing belongs to, from TodayVocabView
    @State private var editorModel = MarkupEditorModel() // lets Done reach the drawing (MarkupEditor.swift)

    var body: some View {
        NavigationStack {
            MarkupEditor(image: image, model: editorModel)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button("Cancel") { dismiss() } // close without saving
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Done") {
                            Task { // finishedImage is async (it awaits the drawing)
                                let finished = await editorModel.finishedImage(photo: image) // photo + drawing -> one image
                                if let data = finished.jpegData(compressionQuality: 0.8) {   // UIImage -> Data for the JSON
                                    document.saveFilteredImage(data: data, date: date) // VocabDocument
                                }
                                dismiss()
                            }
                        }
                        .bold()
                    }
                }
        }
    }
}
