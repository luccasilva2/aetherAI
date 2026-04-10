import os
import io
from PIL import Image
import google.generativeai as genai
import ollama
import json

class AIService:
    def __init__(self):
        # Configure Gemini
        gemini_api_key = os.getenv("GEMINI_API_KEY")
        if gemini_api_key:
            genai.configure(api_key=gemini_api_key)
        else:
            print("WARNING: GEMINI_API_KEY not found in environment.")
            
        # We will use gemini-1.5-flash for speed/multimodality by default
        self.gemini_vision_model = "gemini-1.5-flash"
        self.gemini_text_model = "gemini-1.5-flash"
        
        # We will use gemma locally via ollama
        self.gemma_model = "gemma:2b"

    async def analyze_receipt(self, file_bytes: bytes, is_offline: bool = False) -> dict:
        \"\"\"
        Analyzes a receipt image returning structured JSON data.
        \"\"\"
        prompt = \"\"\"You are an expert OCR and financial data extractor. 
Extract the total amount and establishment name from this receipt.
Return ONLY a valid JSON with this structure:
{
    "total": 0.0,
    "establishment": "Name",
    "items": ["Item1", "Item2"]
}
\"\"\"
        if is_offline:
            # For offline, Gemma (text-only) can't inherently process images directly via Ollama out of the box
            # unless a multimodal local model (like llava) is used. 
            # We'll return a mock for offline vision, or optionally call a local OCR engine if we add one later.
            return {
                "status": "error",
                "message": "Offline vision processing not yet supported with Gemma. Switch to online mode.",
                "data": None
            }
        else:
            try:
                model = genai.GenerativeModel(self.gemini_vision_model)
                image = Image.open(io.BytesIO(file_bytes))
                response = model.generate_content([prompt, image])
                
                # Cleanup the response slightly to extract json
                text = response.text.strip()
                if text.startswith("```json"):
                    text = text.replace("```json", "").replace("```", "").strip()
                elif text.startswith("```"):
                   text = text.replace("```", "").strip()

                try:
                    data = json.loads(text)
                    return {"status": "success", "message": "Extracted with Gemini", "data": data}
                except json.JSONDecodeError:
                    return {"status": "partial_success", "message": "Failed to parse json. Raw text returned.", "data": {"raw": text}}
                
            except Exception as e:
                return {"status": "error", "message": str(e), "data": None}

    async def analyze_ingredients(self, file_bytes: bytes, is_offline: bool = False) -> dict:
        \"\"\"
        Analyzes an image of food ingredients.
        \"\"\"
        prompt = "List all food ingredients you see in this image. Return ONLY a JSON array of strings. Example: ['Tomato', 'Onion']"
        
        if is_offline:
            return {
                "status": "error",
                "message": "Offline vision processing not yet supported. Switch to online mode.",
                "data": None
            }
        else:
            try:
                model = genai.GenerativeModel(self.gemini_vision_model)
                image = Image.open(io.BytesIO(file_bytes))
                response = model.generate_content([prompt, image])
                
                text = response.text.strip()
                if text.startswith("```json"):
                    text = text.replace("```json", "").replace("```", "").strip()
                elif text.startswith("```"):
                   text = text.replace("```", "").strip()

                try:
                    items = json.loads(text)
                    return {"status": "success", "message": "Ingredients extracted", "data": {"items": items}}
                except:
                     return {"status": "success", "message": "Ingredients extracted (raw)", "data": {"items": [text]}}
            except Exception as e:
                 return {"status": "error", "message": str(e), "data": None}

    async def chat(self, prompt: str, is_offline: bool = False) -> dict:
        \"\"\"
        Handles conversation requests.
        \"\"\"
        if is_offline:
            try:
                # Call local Gemma via Ollama
                response = ollama.chat(model=self.gemma_model, messages=[
                  {
                    'role': 'user',
                    'content': prompt,
                  },
                ])
                answer = response['message']['content']
                return {"status": "success", "message": "Reply from local Gemma", "data": {"answer": answer}}
            except Exception as e:
                return {"status": "error", "message": f"Ollama error (Ensure Ollama is running and gemma model is pulled): {str(e)}", "data": None}
        else:
            try:
                model = genai.GenerativeModel(self.gemini_text_model)
                response = model.generate_content(prompt)
                return {"status": "success", "message": "Reply from Gemini API", "data": {"answer": response.text}}
            except Exception as e:
                return {"status": "error", "message": str(e), "data": None}

ai_service = AIService()
