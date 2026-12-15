import os
from datetime import datetime, timedelta, timezone
from typing import Optional

import jwt
from fastapi import Depends, HTTPException, status
from fastapi.security import OAuth2PasswordBearer
from pwdlib import PasswordHash
from sqlalchemy.orm import Session
from dotenv import load_dotenv

import models
from db import get_db

load_dotenv()

SECRET_KEY = os.getenv("SECRET_KEY")
ALGORITHM = os.getenv("ALGORITHM", "HS256")
ACCESS_TOKEN_EXPIRE_MINUTES = int(os.getenv("ACCESS_TOKEN_EXPIRE_MINUTES", 120))

# Outil de hachage Argon2
password_hash = PasswordHash.recommended()

# Indique à FastAPI où récupérer le token (route /api/login)
oauth2_scheme = OAuth2PasswordBearer(tokenUrl="/api/login")


def verifier_mot_de_passe(mot_de_passe_clair: str, mot_de_passe_hash: str) -> bool:
    return password_hash.verify(mot_de_passe_clair, mot_de_passe_hash)


def hacher_mot_de_passe(mot_de_passe_clair: str) -> str:
    return password_hash.hash(mot_de_passe_clair)


def creer_access_token(data: dict, expires_delta: Optional[timedelta] = None) -> str:
    to_encode = data.copy()
    expire = datetime.now(timezone.utc) + (expires_delta or timedelta(minutes=ACCESS_TOKEN_EXPIRE_MINUTES))
    to_encode.update({"exp": expire})
    return jwt.encode(to_encode, SECRET_KEY, algorithm=ALGORITHM)


# --- DÉPENDANCES POUR PROTÉGER LES ROUTES DE main.py ---

def get_current_user(token: str = Depends(oauth2_scheme), db: Session = Depends(get_db)) -> models.Utilisateur:
    credentials_exception = HTTPException(
        status_code=status.HTTP_401_UNAUTHORIZED,
        detail="Identifiants invalides ou session expirée",
        headers={"WWW-Authenticate": "Bearer"},
    )
    try:
        payload = jwt.decode(token, SECRET_KEY, algorithms=[ALGORITHM])
        nom_utilisateur: str = payload.get("sub")
        if nom_utilisateur is None:
            raise credentials_exception
    except jwt.PyJWTError:
        raise credentials_exception

    user = db.query(models.Utilisateur).filter(models.Utilisateur.nom_utilisateur == nom_utilisateur).first()
    if user is None or not user.actif:
        raise credentials_exception
    return user


def require_role(roles_autorises: list[str]):
    """Vérifie que l'utilisateur connecté possède l'un des rôles autorisés (ex: ['ADMIN', 'PRATICIEN'])"""
    def role_checker(current_user: models.Utilisateur = Depends(get_current_user)):
        if current_user.role not in roles_autorises:
            raise HTTPException(
                status_code=status.HTTP_403_FORBIDDEN,
                detail="Accès refusé : permissions insuffisantes"
            )
        return current_user
    return role_checker
