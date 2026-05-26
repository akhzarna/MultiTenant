import soundfile as sf
import speech_recognition as sr
import os

ogg_file = "WhatsApp Audio 2026-05-19 at 8.49.55 PM.ogg"
wav_file = "temp_audio.wav"

try:
    print(f"Reading {ogg_file}...")
    data, samplerate = sf.read(ogg_file)
    print(f"Writing {wav_file} (samplerate={samplerate})...")
    sf.write(wav_file, data, samplerate)
    print("Conversion successful.")
except Exception as e:
    print(f"Error during audio conversion: {e}")
    exit(1)

# Now transcribe using SpeechRecognition
recognizer = sr.Recognizer()
try:
    print("Loading WAV file for transcription...")
    with sr.AudioFile(wav_file) as source:
        audio_data = recognizer.record(source)
    print("Transcribing with Google Speech Recognition...")
    text = recognizer.recognize_google(audio_data)
    print("Transcription complete!")
    print("\n--- Transcription ---")
    print(text)
    print("----------------------\n")
    with open("transcription.txt", "w", encoding="utf-8") as f:
        f.write(text)
    print("Saved transcription to transcription.txt")
except sr.UnknownValueError:
    print("Google Speech Recognition could not understand the audio.")
except sr.RequestError as e:
    print(f"Could not request results from Google Speech Recognition service; {e}")
except Exception as e:
    print(f"An error occurred during transcription: {e}")
finally:
    if os.path.exists(wav_file):
        try:
            os.remove(wav_file)
        except Exception:
            pass
