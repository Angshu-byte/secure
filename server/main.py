from fastapi import FastAPI, HTTPException, Header
from pydantic import BaseModel
import uuid

app = FastAPI()

# Mock Database
users = {"+1234567890": {"otp": "123456"}}

class LoginRequest(BaseModel):
    phone: str
    otp: str

@app.post("/verify-otp")
def verify_otp(req: LoginRequest):
    if req.phone in users and users[req.phone]["otp"] == req.otp:
        return {
            "access_token": f"access_{uuid.uuid4()}",
            "refresh_token": f"refresh_{uuid.uuid4()}"
        }
    raise HTTPException(status_code=400, detail="Invalid OTP")

@app.post("/refresh")
def refresh_token(refresh_token: str = Header(...)):
    # In production, validate the refresh_token in DB
    return {"access_token": f"access_new_{uuid.uuid4()}"}