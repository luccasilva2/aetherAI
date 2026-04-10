import os
from fastapi import FastAPI, File, UploadFile, Depends
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import Optional
from dotenv import load_dotenv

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
async def process_receipt(file: UploadFile = File(...)):
    \"\"\"
    Recebe a imagem da nota fiscal (ou URL do Supabase Storage).
    Passa a imagem para o pipeline de extração de dados.
    \"\"\"
    # TODO: Implementar integração com LLM/Gemma
    return {"status": "success", "message": "Receipt processing mocked", "data": {"total": 150.0, "establishment": "Mock Market"}}

@app.post("/api/v1/process-ingredients", response_model=ExtractionResponse)
async def process_ingredients(file: UploadFile = File(...)):
    \"\"\"
    Recebe a imagem dos ingredientes.
    Retorna uma lista de itens detectados.
    \"\"\"
    # TODO: Implementar integração com LLM/Gemma
    return {"status": "success", "message": "Ingredients processing mocked", "data": {"items": ["Tomate", "Cebola", "Ovo"]}}

@app.post("/api/v1/process-audio", response_model=ExtractionResponse)
async def process_audio(file: UploadFile = File(...)):
    \"\"\"
    Recebe o arquivo de áudio.
    Faz STT (Whisper) -> Gera consulta estruturada -> Retorna resposta ou síntese de voz.
    \"\"\"
    # TODO: STT e RAG na memória do Supabase
    return {"status": "success", "message": "Audio processing mocked", "data": {"transcription": "Quanto eu gastei no mercado?", "answer": "Você gastou R$ 150 reais."}}
