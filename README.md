# 🌾 Kisan Voice AI (ਕਿਸਾਨ ਵਾਇਸ ਏ.ਆਈ.)

**Kisan Voice AI** is a multilingual, voice-first agricultural assistant built for **LightHouse Hackathon**. It empowers farmers in Punjab and North India to get instant crop recommendations and per-acre fertilizer calculations in **Punjabi, Hindi, and English**—with zero typing required.
🎥 **Watch Full Live Demo Video (3:35):** https://youtu.be/pFbfXvsebfo
---

## ✨ Key Features

* **🗣️ Multilingual Voice-First Interface:** Powered by **Gnani.ai** Indic STT/TTS for natural speech recognition and voice responses in Punjabi, Hindi, and English.
* **🌱 Smart Agronomy Rule Engine:** Recommends the Top-3 suitable crops based on soil nutrients (**N, P, K, pH**) and weather parameters (**Temperature, Rainfall**).
* **🤖 Native Dart Machine Learning (97.27% Accuracy):** A **Random Forest Classifier** (100 Decision Trees) trained on 2,200 crop samples, converted to JSON and executed natively inside **Serverpod (Dart)** with zero external Python microservice latency.
* **🧮 Per-Acre Fertilizer Calculator:** Calculates exact **Urea, DAP, and MOP** requirements in kilograms and bags based on land size (acres/killas) and reads the result aloud.
* **🔒 Zero-Trust Security:** All API keys and database credentials are isolated on the Serverpod backend (`passwords.yaml`), never exposed to the client app.

---

## 🛠️ Tech Stack

* **Frontend:** Flutter (Mobile & Web)
* **Backend:** Serverpod (Dart)
* **Voice AI:** Gnani.ai (Indic Speech-to-Text & Text-to-Speech)
* **Machine Learning:** Python (Scikit-learn Random Forest) → Native Dart JSON Inference
* **Database:** PostgreSQL

---

## 📂 Project Structure

* `kisan_voice_ai_flutter/` — Cross-platform Flutter UI with voice controls, GPS location, and sliders.
* `kisan_voice_ai_server/` — Serverpod backend, Gnani AI integration, Agronomy Engine, and native Dart Random Forest inference.
* `kisan_voice_ai_client/` — Auto-generated type-safe Dart client protocol.
* `ml/` — Dataset, training scripts, and exported `crop_forest.json` model.
*
