from sqlalchemy import (
    Column, Integer, String, Date, Time, Text, Boolean,
    ForeignKey, ARRAY, TIMESTAMP, func
)
from sqlalchemy.orm import relationship
from db import Base



class Patient(Base):
    __tablename__ = "patient"

    id_patient = Column(Integer, primary_key=True, index=True)
    nom = Column(String(100), nullable=False)
    prenom = Column(String(100), nullable=False)
    date_nais = Column(Date, nullable=True)
    preferences = Column(ARRAY(Text), nullable=False, default=list)

    disponibilites = relationship("DisponibilitePatient", back_populates="patient", cascade="all, delete-orphan")
    parcours = relationship("Parcours", back_populates="patient", uselist=False, cascade="all, delete-orphan")


class Praticien(Base):
    __tablename__ = "praticien"

    id_praticien = Column(Integer, primary_key=True, index=True)
    nom = Column(String(100), nullable=False)
    prenom = Column(String(100), nullable=False)
    specialite = Column(String(100), nullable=False)

    disponibilites = relationship("DisponibilitePraticien", back_populates="praticien", cascade="all, delete-orphan")
    competences = relationship("Competence", secondary="praticien_comp", back_populates="praticiens")


class Competence(Base):
    __tablename__ = "competences"

    id_comp = Column(Integer, primary_key=True, index=True)
    nom_comp = Column(String(100), unique=True, nullable=False)

    praticiens = relationship("Praticien", secondary="praticien_comp", back_populates="competences")


class PraticienComp(Base):
    __tablename__ = "praticien_comp"

    id_praticien = Column(Integer, ForeignKey("praticien.id_praticien", ondelete="CASCADE"), primary_key=True)
    id_competence = Column(Integer, ForeignKey("competences.id_comp", ondelete="CASCADE"), primary_key=True)


class Salle(Base):
    __tablename__ = "salle"

    id_salle = Column(Integer, primary_key=True, index=True)
    nom = Column(String(100), nullable=True)
    capacite = Column(Integer, nullable=False)
    type_salle = Column(String(100), nullable=False)

    equipements = relationship("Equipement", back_populates="salle")
    disponibilites = relationship("DisponibiliteSalle", back_populates="salle", cascade="all, delete-orphan")


class Equipement(Base):
    __tablename__ = "equipement"

    id_equipement = Column(Integer, primary_key=True, index=True)
    nom = Column(String(100), nullable=True)
    categorie = Column(String(100), nullable=False)
    id_salle = Column(Integer, ForeignKey("salle.id_salle", ondelete="SET NULL"), nullable=True)

    salle = relationship("Salle", back_populates="equipements")
    disponibilites = relationship("DisponibiliteEquipement", back_populates="equipement", cascade="all, delete-orphan")


class TypeRendezVous(Base):
    __tablename__ = "typerendezvous"

    id_type_rdv = Column(Integer, primary_key=True, index=True)
    libelle = Column(String(100), unique=True, nullable=False)
    duree = Column(Integer, nullable=False)
    besoins = Column(Text, nullable=True)
    compatibilites = Column(Text, nullable=True)


class DisponibilitePatient(Base):
    __tablename__ = "disponibilite_patient"

    id_dispo_patient = Column(Integer, primary_key=True, index=True)
    id_patient = Column(Integer, ForeignKey("patient.id_patient", ondelete="CASCADE"), nullable=False)
    date_dispo = Column(Date, nullable=False)
    heure_debut = Column(Time, nullable=False)
    heure_fin = Column(Time, nullable=False)

    patient = relationship("Patient", back_populates="disponibilites")


class DisponibilitePraticien(Base):
    __tablename__ = "disponibilite_praticien"

    id_dispo_praticien = Column(Integer, primary_key=True, index=True)
    id_praticien = Column(Integer, ForeignKey("praticien.id_praticien", ondelete="CASCADE"), nullable=False)
    date_dispo = Column(Date, nullable=False)
    heure_debut = Column(Time, nullable=False)
    heure_fin = Column(Time, nullable=False)

    praticien = relationship("Praticien", back_populates="disponibilites")


class DisponibiliteSalle(Base):
    __tablename__ = "disponibilite_salle"

    id_dispo_salle = Column(Integer, primary_key=True, index=True)
    id_salle = Column(Integer, ForeignKey("salle.id_salle", ondelete="CASCADE"), nullable=False)
    date_dispo = Column(Date, nullable=False)
    heure_debut = Column(Time, nullable=False)
    heure_fin = Column(Time, nullable=False)

    salle = relationship("Salle", back_populates="disponibilites")


class DisponibiliteEquipement(Base):
    __tablename__ = "disponibilite_equipement"

    id_dispo_equipement = Column(Integer, primary_key=True, index=True)
    id_equipement = Column(Integer, ForeignKey("equipement.id_equipement", ondelete="CASCADE"), nullable=False)
    date_dispo = Column(Date, nullable=False)
    heure_debut = Column(Time, nullable=False)
    heure_fin = Column(Time, nullable=False)

    equipement = relationship("Equipement", back_populates="disponibilites")


class Parcours(Base):
    __tablename__ = "parcours"

    id_parcours = Column(Integer, primary_key=True, index=True)
    id_patient = Column(Integer, ForeignKey("patient.id_patient", ondelete="CASCADE"), unique=True, nullable=False)
    statut = Column(String(30), nullable=False, default="EN_COURS")

    patient = relationship("Patient", back_populates="parcours")
    etapes = relationship("Etape", back_populates="parcours", cascade="all, delete-orphan")


class Etape(Base):
    __tablename__ = "etapes"

    id_etape = Column(Integer, primary_key=True, index=True)
    id_parcours = Column(Integer, ForeignKey("parcours.id_parcours", ondelete="CASCADE"), nullable=False)
    id_type_rdv = Column(Integer, ForeignKey("typerendezvous.id_type_rdv"), nullable=False)
    ordre = Column(Integer, nullable=False)
    dependances = Column(Text, nullable=True)

    parcours = relationship("Parcours", back_populates="etapes")
    type_rdv = relationship("TypeRendezVous")
    rendezvous = relationship("RendezVous", back_populates="etape", uselist=False)


class RendezVous(Base):
    __tablename__ = "rendezvous"

    id_rdv = Column(Integer, primary_key=True, index=True)
    id_etape = Column(Integer, ForeignKey("etapes.id_etape", ondelete="CASCADE"), unique=True, nullable=False)
    id_praticien = Column(Integer, ForeignKey("praticien.id_praticien"), nullable=False)
    id_salle = Column(Integer, ForeignKey("salle.id_salle"), nullable=False)
    id_equipement = Column(Integer, ForeignKey("equipement.id_equipement"), nullable=True)
    date_rdv = Column(Date, nullable=False)
    heure_debut = Column(Time, nullable=False)
    heure_fin = Column(Time, nullable=False)
    statut = Column(String(30), nullable=False, default="PLANIFIE_BROUILLON")

    etape = relationship("Etape", back_populates="rendezvous")
    praticien = relationship("Praticien")
    salle = relationship("Salle")
    equipement = relationship("Equipement")


class Utilisateur(Base):
    __tablename__ = "utilisateur"

    id_utilisateur = Column(Integer, primary_key=True, index=True)
    nom_utilisateur = Column(String(50), nullable=False)
    mot_de_passe_hash = Column(Text, nullable=False)
    role = Column(String(20), nullable=False)
    id_patient = Column(Integer, ForeignKey("patient.id_patient", ondelete="CASCADE"), unique=True, nullable=True)
    id_praticien = Column(Integer, ForeignKey("praticien.id_praticien", ondelete="CASCADE"), unique=True, nullable=True)
    date_creation = Column(TIMESTAMP(timezone=True), server_default=func.now(), nullable=False)
    actif = Column(Boolean, nullable=False, default=True)
