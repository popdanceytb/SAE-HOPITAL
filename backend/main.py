from typing import List
from fastapi import FastAPI, Depends, HTTPException, status
from fastapi.middleware.cors import CORSMiddleware
from fastapi.security import OAuth2PasswordRequestForm
from sqlalchemy.orm import Session

import models
import schemas
import security
from db import get_db


app = FastAPI(title="API SAE - Planification Médicale")

# Autorise uniquement le front React en local (ajoute d'autres ports si besoin)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:5173", "http://127.0.0.1:5173", "http://localhost:3000"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/api/health")
def health_check():
    return {"status": "ok"}


# ==========================================
# AUTHENTIFICATION & UTILISATEURS
# ==========================================

@app.post("/api/register", response_model=schemas.UtilisateurOut, status_code=201)
def inscrire_utilisateur(user_in: schemas.UtilisateurCreate, db: Session = Depends(get_db)):
    existe = db.query(models.Utilisateur).filter(
        models.Utilisateur.nom_utilisateur == user_in.nom_utilisateur
    ).first()
    if existe:
        raise HTTPException(status_code=400, detail="Ce nom d'utilisateur est déjà pris")

    nouvel_utilisateur = models.Utilisateur(
        nom_utilisateur=user_in.nom_utilisateur,
        mot_de_passe_hash=security.hacher_mot_de_passe(user_in.mot_de_passe),
        role=user_in.role,
        id_patient=user_in.id_patient,
        id_praticien=user_in.id_praticien,
    )
    db.add(nouvel_utilisateur)
    db.commit()
    db.refresh(nouvel_utilisateur)
    return nouvel_utilisateur


@app.post("/api/login", response_model=schemas.Token)
def connecter_utilisateur(
    form_data: OAuth2PasswordRequestForm = Depends(),
    db: Session = Depends(get_db)
):
    user = db.query(models.Utilisateur).filter(
        models.Utilisateur.nom_utilisateur == form_data.username
    ).first()

    if not user or not security.verifier_mot_de_passe(form_data.password, user.mot_de_passe_hash):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Nom d'utilisateur ou mot de passe incorrect",
            headers={"WWW-Authenticate": "Bearer"},
        )

    if not user.actif:
        raise HTTPException(status_code=403, detail="Compte désactivé")

    access_token = security.creer_access_token(
        data={"sub": user.nom_utilisateur, "role": user.role}
    )
    return {"access_token": access_token, "token_type": "bearer"}


@app.get("/api/users/me", response_model=schemas.UtilisateurOut)
def lire_profil_connecte(current_user: models.Utilisateur = Depends(security.get_current_user)):
    return current_user


# ==========================================
# PATIENTS
# ==========================================

@app.get("/api/patients", response_model=List[schemas.PatientOut])
def lister_patients(
    db: Session = Depends(get_db),
    current_user: models.Utilisateur = Depends(security.require_role(["ADMIN", "PRATICIEN"]))
):
    return db.query(models.Patient).all()


@app.post("/api/patients", response_model=schemas.PatientOut, status_code=201)
def creer_patient(
    patient: schemas.PatientCreate,
    db: Session = Depends(get_db),
    current_user: models.Utilisateur = Depends(security.require_role(["ADMIN"]))
):
    nouveau_patient = models.Patient(**patient.model_dump())
    db.add(nouveau_patient)
    db.commit()
    db.refresh(nouveau_patient)
    return nouveau_patient


@app.get("/api/patients/{id_patient}", response_model=schemas.PatientOut)
def lire_patient(
    id_patient: int,
    db: Session = Depends(get_db),
    current_user: models.Utilisateur = Depends(security.get_current_user)
):
    # Protection anti-IDOR : un patient ne peut consulter que sa propre fiche
    if current_user.role == "PATIENT" and current_user.id_patient != id_patient:
        raise HTTPException(status_code=403, detail="Accès interdit au dossier d'un autre patient")

    patient = db.query(models.Patient).filter(models.Patient.id_patient == id_patient).first()
    if not patient:
        raise HTTPException(status_code=404, detail="Patient introuvable")
    return patient


# ==========================================
# PRATICIENS
# ==========================================

@app.get("/api/praticiens", response_model=List[schemas.PraticienOut])
def lister_praticiens(
    db: Session = Depends(get_db),
    current_user: models.Utilisateur = Depends(security.get_current_user)
):
    return db.query(models.Praticien).all()


@app.post("/api/praticiens", response_model=schemas.PraticienOut, status_code=201)
def creer_praticien(
    praticien: schemas.PraticienCreate,
    db: Session = Depends(get_db),
    current_user: models.Utilisateur = Depends(security.require_role(["ADMIN"]))
):
    nouveau_praticien = models.Praticien(**praticien.model_dump())
    db.add(nouveau_praticien)
    db.commit()
    db.refresh(nouveau_praticien)
    return nouveau_praticien


# ==========================================
# SALLES & EQUIPEMENTS
# ==========================================

@app.get("/api/salles", response_model=List[schemas.SalleOut])
def lister_salles(
    db: Session = Depends(get_db),
    current_user: models.Utilisateur = Depends(security.get_current_user)
):
    return db.query(models.Salle).all()


@app.get("/api/equipements", response_model=List[schemas.EquipementOut])
def lister_equipements(
    db: Session = Depends(get_db),
    current_user: models.Utilisateur = Depends(security.get_current_user)
):
    return db.query(models.Equipement).all()


# ==========================================
# RENDEZ-VOUS
# ==========================================

@app.get("/api/rendezvous", response_model=List[schemas.RendezVousOut])
def lister_rendezvous(
    db: Session = Depends(get_db),
    current_user: models.Utilisateur = Depends(security.get_current_user)
):
    query = db.query(models.RendezVous)

    # Filtrage automatique selon le rôle de l'utilisateur connecté
    if current_user.role == "PRATICIEN":
        return query.filter(models.RendezVous.id_praticien == current_user.id_praticien).all()
    if current_user.role == "PATIENT":
        return (
            query.join(models.Etape)
            .join(models.Parcours)
            .filter(models.Parcours.id_patient == current_user.id_patient)
            .all()
        )

    # L'ADMIN voit tous les rendez-vous
    return query.all()
