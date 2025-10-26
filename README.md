# 🕵️‍♀️ 5Detect

**5Detect** is a **gamified augmented reality experience** built with **SwiftUI**, **CoreML**, and **AVFoundation** for **iOS**, **iPadOS**, and **visionOS**.  
It helps pre-teens become *active bystanders* in the fight against **cyberbullying**, teaching them how to recognize, interpret, and safely intervene in harmful online situations — all through immersive gameplay.

---

## 🧠 Concept

In 2025, 84% of young Italians use the internet every day (Statista, 2025).  
Social networks, chats, and online games are part of their daily lives — but so are the risks of **cyberbullying**. Too often, adolescents witness online cruelty without knowing *how* to help.

**5Detect** transforms these passive spectators into **active defenders**, using the **Bystander Intervention Model (BIM)** — a framework created by psychologists at the University of British Columbia — to teach clear, evidence-based strategies for safe and effective online intervention.

---

## 🎮 Gameplay Overview

Players take on the role of a **digital detective**, tasked with investigating and stopping online bullying attacks.

### 1. Mission Briefing  
The player receives their mission as a secret agent in charge of detecting online threats.  
They are introduced to the **5Ds of Bystander Intervention** — tools to help victims and stop attacks safely:

- 🗣️ **Direct:** Intervene directly.  
- 🙋 **Delegate:** Ask a trusted figure for help.  
- ⏳ **Delay:** Support the victim afterward.  
- 📸 **Document:** Save evidence responsibly.  
- 🎭 **Distract:** Shift attention to interrupt the attack.  

### 2. Exploration & Detection  
The player explores their environment to find real-world objects listed in the app.  
Scanning these objects triggers **AR pop-ups** that reveal cyberbullying scenarios.

- Each object symbolizes a theme (e.g., scanning a fork leads to a scene about body-shaming).  
- The player must identify the problem and use the correct **5D strategy** to respond.  

### 3. Decision-Making & Scoring  
Within each AR scenario, the player chooses between possible actions:

| Action Type | Description | Points |
|--------------|--------------|---------|
| ✅ Optimal Action | Most contextually appropriate | +10 |
| 🟡 Good Action | Partially effective | +5 |
| ❌ Wrong Action | Ineffective or harmful | 1 strike |

- Getting **3 strikes** fails the mission.  
- Acting fast and making coherent decisions increases the final score.  

### 4. Progress & Rewards  
At the end of each game, the player’s score is calculated based on:

- Accuracy and coherence of chosen actions  
- Speed and number of scenes discovered  
- Strikes received  

A **progressive reward system** encourages replaying, reinforcing learning and mastery.

---

## 🧩 Learning Approach

**5Detect** is not just a game — it’s an **educational tool** grounded in psychology and pedagogy.

Through *game-based learning* and *role-playing*, users:

- Develop empathy and critical thinking  
- Learn practical ways to intervene online  
- Understand the consequences of inaction  
- Gain confidence to act in real-life scenarios  

As studies show, when a bystander intervenes in bullying cases, **57%** of attacks stop immediately (stopbullying.gov, 2021).  
Our mission is to turn every bystander into an *active defender*.

---

## 🛠️ Technologies Used

- **SwiftUI** — Declarative UI for iPad and visionOS  
- **CoreML** — Object detection and AR interaction  
- **AVFoundation** — Live camera capture and frame analysis  
- **RealityKit / ARKit** *(optional depending on configuration)* — Augmented Reality rendering  
- **Combine / Swift Concurrency** — Reactive data flow and camera stream processing  

---

## 📱 Platforms

- 🧩 iPadOS  
- 🥽 visionOS  

Both versions are optimized for touch and spatial interactions.

---

## 🚀 Features

- Real-time object detection through the device camera  
- Augmented reality scenes triggered by real-world objects  
- Interactive decision-making system using the 5Ds  
- Time-based challenges to simulate urgency  
- Score and reward mechanics that reinforce learning  
- Cross-platform support for iPad and Apple Vision Pro  

---

## 🧰 Installation & Setup

1. **Clone this repository:**
   ```bash
   git clone https://github.com/yourusername/5Detect.git
   cd 5Detect
   ```
2. **Open the project in Xcode (v16 or later).**
3. **Ensure the following requirements are met:**
   - 📱 iOS / iPadOS 18.0 or visionOS 2.0 SDK  
   - 🔑 Developer certificate configured  
   - 🎥 Camera access permissions enabled in *Info.plist*:
     ```xml
     <key>NSCameraUsageDescription</key>
     <string>The camera is used to detect objects and trigger AR scenarios.</string>
     ```
4. **Build and run** on a **physical device** (camera access required).

---

## 🧑‍🏫 Credits & Research

- **Bystander Intervention Model (BIM)** — University of British Columbia  
- **Cyberbullying statistics** — Statista (2025), stopbullying.gov (2021)  
- **Concept & Development:** Sofia, Maya, Samuel, Luca & Alex

---

## ❤️ Vision

> *"If 80% of bullying cases have a bystander, imagine the world we could build if every one of them acted."*  

**5Detect** empowers the next generation to make that difference — one choice at a time.

---

## 🪄 License

This project is licensed under the [MIT License](LICENSE).

