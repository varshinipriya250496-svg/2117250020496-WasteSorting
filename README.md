# EcoScan AI – Smart Waste Sorting System

A Java 17 + Spring Boot MVC starter for a camera-based waste sorting web application.

## Current project status

This ZIP contains a runnable Spring Boot application, responsive camera interface, reset flow, browser voice output, a classification API, and a waste-to-bin mapping service.

**Important:** A trained image-recognition model is not included. The camera works, but real AI predictions remain disabled until you train/export a TensorFlow.js model and connect it. The app deliberately does not invent detections. The sample waste mappings are starter guidance; local municipal rules may use different bin colours.

## Requirements

- Java 17 or newer
- Eclipse IDE for Enterprise Java and Web Developers (or Eclipse with Maven support)
- Maven (Eclipse can use the included `pom.xml`)
- A modern browser; camera access requires `localhost` or HTTPS

## Import into Eclipse

1. Extract `EcoScan-AI.zip`.
2. Open Eclipse.
3. Select **File → Import → Maven → Existing Maven Projects**.
4. Browse to the extracted `EcoScan-AI` folder.
5. Select the project and click **Finish**.
6. Wait for Maven dependencies to download.
7. Open `EcoScanApplication.java`.
8. Right-click → **Run As → Java Application** (or Spring Boot App if available).
9. Open `http://localhost:8080`.

## Camera and scan

1. Press **Start camera** and allow permission.
2. Place one item clearly in the camera view.
3. Press **Scan item**.
4. Press **Reset** before scanning the next item.

Until a trained model is connected, the app displays a clear setup message instead of making a false prediction.

## Connect a real AI model

You must create a labelled dataset and train a model with classes in this exact order, or update the class list in `static/js/app.js` to match your model:

1. banana peel
2. paper
3. cardboard
4. steel can
5. plastic bottle
6. glass bottle
7. vegetable waste

Recommended workflow:
1. Collect many varied, correctly labelled images per class (different lighting, backgrounds, angles, and item conditions).
2. Split images into training, validation, and test sets. Keep test images separate.
3. Train an image classifier using a suitable image-training workflow (for example, TensorFlow/Keras).
4. Export the trained model to TensorFlow.js Layers format (`model.json` plus weight files).
5. Host the model files at a public HTTPS URL with CORS enabled.
6. In `src/main/resources/static/js/app.js`, set `MODEL_URL` to the hosted `model.json` URL.
7. Verify the input size and preprocessing in `predictWaste()` match your model.
8. Test on real objects not used during training. Adjust the confidence threshold in `WasteSortingService.java` after validation.

A confidence score is not a guarantee of correctness. For unknown or low-confidence items the application asks the user to rescan.

## API

`POST /api/classify`

Example request:
```json
{
  "label": "banana peel",
  "confidence": 0.93
}
```

## Project structure

```text
src/main/java/com/ecoscan/
  controller/   Web and REST controllers
  model/        Request and response models
  service/      Waste classification and bin mapping
  EcoScanApplication.java
src/main/resources/
  templates/    Thymeleaf page
  static/css/   Styles
  static/js/    Camera, model integration, voice, reset
```

## GitHub upload

1. Create a new repository at https://github.com/new.
2. Choose a repository name such as `EcoScan-AI`.
3. Set visibility to **Public** if you want everyone to view the source.
4. Upload the extracted project contents (not just the ZIP), or use Git.
5. Keep the README and source folders in the repository.

## Public website deployment

A public GitHub repository is source code, not a running website. Deploy the Spring Boot application to a Java-capable hosting provider. Configure the deployed site for HTTPS; browser camera access generally requires HTTPS (or localhost). Add your hosted AI model URL and confirm CORS/model file access before sharing the website link.

## Future enhancements

- Tamil speech wording improvements and voice selection
- Persistent scan history and dashboard
- Multiple-object detection
- AR-style bin overlay
- User feedback to report incorrect classifications
