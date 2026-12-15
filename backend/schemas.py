from datetime import date, time
from typing import List, Optional
from pydantic import BaseModel


# --- PATIENTS ---
class PatientBase(BaseModel):
    nom: str
    prenom: str
    date_nais: Optional[date] = None
    preferences: List[str] = []

class PatientCreate(PatientBase):
    pass

class PatientOut(PatientBase):
    id_patient: int

    class Config:
        from_attributes = True


# --- PRATICIENS ---
class PraticienBase(BaseModel):
    nom: str
    prenom: str
    specialite: str

class PraticienCreate(PraticienBase):
    pass

class PraticienOut(PraticienBase):
    id_praticien: int

    class Config:
        from_attributes = True


# --- SALLES & EQUIPEMENTS ---
class SalleBase(BaseModel):
    nom: Optional[str] = None
    capacite: int
    type_salle: str

class SalleOut(SalleBase):
    id_salle: int

    class Config:
        from_attributes = True


class EquipementBase(BaseModel):
    nom: Optional[str] = None
    categorie: str
    id_salle: Optional[int] = None

class EquipementOut(EquipementBase):
    id_equipement: int

    class Config:
        from_attributes = True


# --- RENDEZ-VOUS ---
class RendezVousBase(BaseModel):
    id_etape: int
    id_praticien: int
    id_salle: int
    id_equipement: Optional[int] = None
    date_rdv: date
    heure_debut: time
    heure_fin: time
    statut: str = "PLANIFIE_BROUILLON"

class RendezVousOut(RendezVousBase):
    id_rdv: int

    class Config:
        from_attributes = True

# --- AUTHENTIFICATION ---
class Token(BaseModel):
    access_token: str
    token_type: str


class UtilisateurCreate(BaseModel):
    nom_utilisateur: str
    mot_de_passe: str
    role: str  # 'PATIENT', 'PRATICIEN' ou 'ADMIN'
    id_patient: Optional[int] = None
    id_praticien: Optional[int] = None


class UtilisateurOut(BaseModel):
    id_utilisateur: int
    nom_utilisateur: str
    role: str
    id_patient: Optional[int] = None
    id_praticien: Optional[int] = None
    actif: bool

    class Config:
        from_attributes = True
