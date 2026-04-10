import os
from fastapi import FastAPI, File, UploadFile, Depends
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import Optional
from dotenv import load_dotenv
from services.ai_service import ai_service


load_dotenv()

app = FastAPI(title="Aether AI - Multimodal Backend API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

class ExtractionResponse(BaseModel):
    status: str
    message: str
    data: Optional[dict] = None

@app.get("/")
def health_check():
    return {"status": "ok", "message": "Aether AI Backend running"}

@app.post("/api/v1/process-receipt", response_model=ExtractionResponse)
async def process_receipt(file: UploadFile = File(...), is_offline: bool = False):
    \"\"\"
    Recebe a imagem da nota fiscal (ou URL do Supabase Storage).
    Passa a imagem para o pipeline de extração de dados.
    \"\"\"
    file_bytes = await file.read()
    result = await ai_service.analyze_receipt(file_bytes, is_offline)
    return result

@app.post("/api/v1/process-ingredients", response_model=ExtractionResponse)
async def process_ingredients(file: UploadFile = File(...), is_offline: bool = False):
    \"\"\"
    Recebe a imagem dos ingredientes.
    Retorna uma lista de itens detectados.
    \"\"\"
    file_bytes = await file.read()
    result = await ai_service.analyze_ingredients(file_bytes, is_offline)
    return result

class ChatRequest(BaseModel):
    message: str
    is_offline: bool = False

@app.post("/api/v1/chat", response_model=ExtractionResponse)
async def process_chat(request: ChatRequest):
    \"\"\"
    Recebe a mensagem de texto do chat.
    \"\"\"
    result = await ai_service.chat(request.message, request.is_offline)
    return result

@app.post("/api/v1/process-audio", response_model=ExtractionResponse)
async def process_audio(file: UploadFile = File(...), is_offline: bool = False):
    \"\"\"
    Recebe o arquivo de áudio.
    Faz STT -> Gera consulta estruturada -> Retorna resposta ou síntese de voz.
    \"\"\"
    # TODO: Implementar STT real com Whisper (offline) ou Gemini (online) e repassar pro chat
    return {"status": "success", "message": "Audio processing not yet integrated with ai_service", "data": {"transcription": "Mock transcription", "answer": "Mock Answer"}}

