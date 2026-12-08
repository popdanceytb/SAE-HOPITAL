--
-- PostgreSQL database dump
--

\restrict EA7naEMGrRbm8GD8xgZimCt3RUf3CvvZG7IMe4YuEHULby47PGqHvz8whzjyhwe

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-12-08 11:28:16

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 224 (class 1259 OID 17394)
-- Name: competences; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competences (
    id_comp integer NOT NULL,
    nom_comp character varying(100) NOT NULL
);


ALTER TABLE public.competences OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17393)
-- Name: competences_id_comp_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.competences_id_comp_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.competences_id_comp_seq OWNER TO postgres;

--
-- TOC entry 5213 (class 0 OID 0)
-- Dependencies: 223
-- Name: competences_id_comp_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.competences_id_comp_seq OWNED BY public.competences.id_comp;


--
-- TOC entry 239 (class 1259 OID 17522)
-- Name: disponibilite_equipement; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.disponibilite_equipement (
    id_dispo_equipement integer NOT NULL,
    id_equipement integer NOT NULL,
    date_dispo date NOT NULL,
    heure_debut time without time zone NOT NULL,
    heure_fin time without time zone NOT NULL,
    CONSTRAINT disponibilite_equipement_check CHECK ((heure_fin > heure_debut))
);


ALTER TABLE public.disponibilite_equipement OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 17521)
-- Name: disponibilite_equipement_id_dispo_equipement_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.disponibilite_equipement_id_dispo_equipement_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.disponibilite_equipement_id_dispo_equipement_seq OWNER TO postgres;

--
-- TOC entry 5214 (class 0 OID 0)
-- Dependencies: 238
-- Name: disponibilite_equipement_id_dispo_equipement_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.disponibilite_equipement_id_dispo_equipement_seq OWNED BY public.disponibilite_equipement.id_dispo_equipement;


--
-- TOC entry 233 (class 1259 OID 17462)
-- Name: disponibilite_patient; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.disponibilite_patient (
    id_dispo_patient integer NOT NULL,
    id_patient integer NOT NULL,
    date_dispo date NOT NULL,
    heure_debut time without time zone NOT NULL,
    heure_fin time without time zone NOT NULL,
    CONSTRAINT disponibilite_patient_check CHECK ((heure_fin > heure_debut))
);


ALTER TABLE public.disponibilite_patient OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 17461)
-- Name: disponibilite_patient_id_dispo_patient_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.disponibilite_patient_id_dispo_patient_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.disponibilite_patient_id_dispo_patient_seq OWNER TO postgres;

--
-- TOC entry 5215 (class 0 OID 0)
-- Dependencies: 232
-- Name: disponibilite_patient_id_dispo_patient_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.disponibilite_patient_id_dispo_patient_seq OWNED BY public.disponibilite_patient.id_dispo_patient;


--
-- TOC entry 235 (class 1259 OID 17482)
-- Name: disponibilite_praticien; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.disponibilite_praticien (
    id_dispo_praticien integer NOT NULL,
    id_praticien integer NOT NULL,
    date_dispo date NOT NULL,
    heure_debut time without time zone NOT NULL,
    heure_fin time without time zone NOT NULL,
    CONSTRAINT disponibilite_praticien_check CHECK ((heure_fin > heure_debut))
);


ALTER TABLE public.disponibilite_praticien OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 17481)
-- Name: disponibilite_praticien_id_dispo_praticien_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.disponibilite_praticien_id_dispo_praticien_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.disponibilite_praticien_id_dispo_praticien_seq OWNER TO postgres;

--
-- TOC entry 5216 (class 0 OID 0)
-- Dependencies: 234
-- Name: disponibilite_praticien_id_dispo_praticien_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.disponibilite_praticien_id_dispo_praticien_seq OWNED BY public.disponibilite_praticien.id_dispo_praticien;


--
-- TOC entry 237 (class 1259 OID 17502)
-- Name: disponibilite_salle; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.disponibilite_salle (
    id_dispo_salle integer NOT NULL,
    id_salle integer NOT NULL,
    date_dispo date NOT NULL,
    heure_debut time without time zone NOT NULL,
    heure_fin time without time zone NOT NULL,
    CONSTRAINT disponibilite_salle_check CHECK ((heure_fin > heure_debut))
);


ALTER TABLE public.disponibilite_salle OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 17501)
-- Name: disponibilite_salle_id_dispo_salle_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.disponibilite_salle_id_dispo_salle_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.disponibilite_salle_id_dispo_salle_seq OWNER TO postgres;

--
-- TOC entry 5217 (class 0 OID 0)
-- Dependencies: 236
-- Name: disponibilite_salle_id_dispo_salle_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.disponibilite_salle_id_dispo_salle_seq OWNED BY public.disponibilite_salle.id_dispo_salle;


--
-- TOC entry 229 (class 1259 OID 17433)
-- Name: equipement; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.equipement (
    id_equipement integer NOT NULL,
    nom character varying(100),
    categorie character varying(100) NOT NULL,
    id_salle integer
);


ALTER TABLE public.equipement OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 17432)
-- Name: equipement_id_equipement_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.equipement_id_equipement_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.equipement_id_equipement_seq OWNER TO postgres;

--
-- TOC entry 5218 (class 0 OID 0)
-- Dependencies: 228
-- Name: equipement_id_equipement_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.equipement_id_equipement_seq OWNED BY public.equipement.id_equipement;


--
-- TOC entry 243 (class 1259 OID 17561)
-- Name: etapes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.etapes (
    id_etape integer NOT NULL,
    id_parcours integer NOT NULL,
    id_type_rdv integer NOT NULL,
    ordre integer NOT NULL,
    dependances text,
    CONSTRAINT etapes_ordre_check CHECK ((ordre > 0))
);


ALTER TABLE public.etapes OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 17560)
-- Name: etapes_id_etape_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.etapes_id_etape_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.etapes_id_etape_seq OWNER TO postgres;

--
-- TOC entry 5219 (class 0 OID 0)
-- Dependencies: 242
-- Name: etapes_id_etape_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.etapes_id_etape_seq OWNED BY public.etapes.id_etape;


--
-- TOC entry 241 (class 1259 OID 17542)
-- Name: parcours; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.parcours (
    id_parcours integer NOT NULL,
    id_patient integer NOT NULL,
    statut character varying(30) DEFAULT 'EN_COURS'::character varying NOT NULL,
    CONSTRAINT parcours_statut_check CHECK (((statut)::text = ANY ((ARRAY['EN_COURS'::character varying, 'TERMINE'::character varying, 'ANNULE'::character varying])::text[])))
);


ALTER TABLE public.parcours OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 17541)
-- Name: parcours_id_parcours_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.parcours_id_parcours_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.parcours_id_parcours_seq OWNER TO postgres;

--
-- TOC entry 5220 (class 0 OID 0)
-- Dependencies: 240
-- Name: parcours_id_parcours_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.parcours_id_parcours_seq OWNED BY public.parcours.id_parcours;


--
-- TOC entry 220 (class 1259 OID 17369)
-- Name: patient; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.patient (
    id_patient integer NOT NULL,
    nom character varying(100) NOT NULL,
    prenom character varying(100) NOT NULL,
    date_nais date,
    preferences text[] DEFAULT '{}'::text[] NOT NULL
);


ALTER TABLE public.patient OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17368)
-- Name: patient_id_patient_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.patient_id_patient_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.patient_id_patient_seq OWNER TO postgres;

--
-- TOC entry 5221 (class 0 OID 0)
-- Dependencies: 219
-- Name: patient_id_patient_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.patient_id_patient_seq OWNED BY public.patient.id_patient;


--
-- TOC entry 222 (class 1259 OID 17383)
-- Name: praticien; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.praticien (
    id_praticien integer NOT NULL,
    nom character varying(100) NOT NULL,
    prenom character varying(100) NOT NULL,
    specialite character varying(100) NOT NULL
);


ALTER TABLE public.praticien OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17404)
-- Name: praticien_comp; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.praticien_comp (
    id_praticien integer NOT NULL,
    id_competence integer NOT NULL
);


ALTER TABLE public.praticien_comp OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17382)
-- Name: praticien_id_praticien_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.praticien_id_praticien_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.praticien_id_praticien_seq OWNER TO postgres;

--
-- TOC entry 5222 (class 0 OID 0)
-- Dependencies: 221
-- Name: praticien_id_praticien_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.praticien_id_praticien_seq OWNED BY public.praticien.id_praticien;


--
-- TOC entry 245 (class 1259 OID 17587)
-- Name: rendezvous; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rendezvous (
    id_rdv integer NOT NULL,
    id_etape integer NOT NULL,
    id_praticien integer NOT NULL,
    id_salle integer NOT NULL,
    id_equipement integer,
    date_rdv date NOT NULL,
    heure_debut time without time zone NOT NULL,
    heure_fin time without time zone NOT NULL,
    statut character varying(30) DEFAULT 'PLANIFIE_BROUILLON'::character varying NOT NULL,
    CONSTRAINT rendezvous_check CHECK ((heure_fin > heure_debut)),
    CONSTRAINT rendezvous_statut_check CHECK (((statut)::text = ANY ((ARRAY['PLANIFIE_BROUILLON'::character varying, 'CONFIRME'::character varying, 'TERMINE'::character varying, 'ANNULE'::character varying])::text[])))
);


ALTER TABLE public.rendezvous OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 17586)
-- Name: rendezvous_id_rdv_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.rendezvous_id_rdv_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rendezvous_id_rdv_seq OWNER TO postgres;

--
-- TOC entry 5223 (class 0 OID 0)
-- Dependencies: 244
-- Name: rendezvous_id_rdv_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.rendezvous_id_rdv_seq OWNED BY public.rendezvous.id_rdv;


--
-- TOC entry 227 (class 1259 OID 17422)
-- Name: salle; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.salle (
    id_salle integer NOT NULL,
    nom character varying(100),
    capacite integer NOT NULL,
    type_salle character varying(100) NOT NULL,
    CONSTRAINT salle_capacite_check CHECK ((capacite > 0))
);


ALTER TABLE public.salle OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 17421)
-- Name: salle_id_salle_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.salle_id_salle_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.salle_id_salle_seq OWNER TO postgres;

--
-- TOC entry 5224 (class 0 OID 0)
-- Dependencies: 226
-- Name: salle_id_salle_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.salle_id_salle_seq OWNED BY public.salle.id_salle;


--
-- TOC entry 231 (class 1259 OID 17447)
-- Name: typerendezvous; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.typerendezvous (
    id_type_rdv integer NOT NULL,
    libelle character varying(100) NOT NULL,
    duree integer NOT NULL,
    besoins text,
    compatibilites text,
    CONSTRAINT typerendezvous_duree_check CHECK ((duree > 0))
);


ALTER TABLE public.typerendezvous OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 17446)
-- Name: typerendezvous_id_type_rdv_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.typerendezvous_id_type_rdv_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.typerendezvous_id_type_rdv_seq OWNER TO postgres;

--
-- TOC entry 5225 (class 0 OID 0)
-- Dependencies: 230
-- Name: typerendezvous_id_type_rdv_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.typerendezvous_id_type_rdv_seq OWNED BY public.typerendezvous.id_type_rdv;


--
-- TOC entry 247 (class 1259 OID 17634)
-- Name: utilisateur; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.utilisateur (
    id_utilisateur integer NOT NULL,
    nom_utilisateur character varying(50) NOT NULL,
    mot_de_passe_hash text NOT NULL,
    role character varying(20) NOT NULL,
    id_patient integer,
    id_praticien integer,
    date_creation timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actif boolean DEFAULT true NOT NULL,
    CONSTRAINT chk_utilisateur_profil CHECK (((((role)::text = 'PATIENT'::text) AND (id_patient IS NOT NULL) AND (id_praticien IS NULL)) OR (((role)::text = 'PRATICIEN'::text) AND (id_praticien IS NOT NULL) AND (id_patient IS NULL)) OR (((role)::text = 'ADMIN'::text) AND (id_patient IS NULL) AND (id_praticien IS NULL)))),
    CONSTRAINT utilisateur_role_check CHECK (((role)::text = ANY ((ARRAY['PATIENT'::character varying, 'PRATICIEN'::character varying, 'ADMIN'::character varying])::text[])))
);


ALTER TABLE public.utilisateur OWNER TO postgres;

--
-- TOC entry 246 (class 1259 OID 17633)
-- Name: utilisateur_id_utilisateur_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.utilisateur_id_utilisateur_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.utilisateur_id_utilisateur_seq OWNER TO postgres;

--
-- TOC entry 5226 (class 0 OID 0)
-- Dependencies: 246
-- Name: utilisateur_id_utilisateur_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.utilisateur_id_utilisateur_seq OWNED BY public.utilisateur.id_utilisateur;


--
-- TOC entry 4928 (class 2604 OID 17397)
-- Name: competences id_comp; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competences ALTER COLUMN id_comp SET DEFAULT nextval('public.competences_id_comp_seq'::regclass);


--
-- TOC entry 4935 (class 2604 OID 17525)
-- Name: disponibilite_equipement id_dispo_equipement; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_equipement ALTER COLUMN id_dispo_equipement SET DEFAULT nextval('public.disponibilite_equipement_id_dispo_equipement_seq'::regclass);


--
-- TOC entry 4932 (class 2604 OID 17465)
-- Name: disponibilite_patient id_dispo_patient; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_patient ALTER COLUMN id_dispo_patient SET DEFAULT nextval('public.disponibilite_patient_id_dispo_patient_seq'::regclass);


--
-- TOC entry 4933 (class 2604 OID 17485)
-- Name: disponibilite_praticien id_dispo_praticien; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_praticien ALTER COLUMN id_dispo_praticien SET DEFAULT nextval('public.disponibilite_praticien_id_dispo_praticien_seq'::regclass);


--
-- TOC entry 4934 (class 2604 OID 17505)
-- Name: disponibilite_salle id_dispo_salle; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_salle ALTER COLUMN id_dispo_salle SET DEFAULT nextval('public.disponibilite_salle_id_dispo_salle_seq'::regclass);


--
-- TOC entry 4930 (class 2604 OID 17436)
-- Name: equipement id_equipement; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipement ALTER COLUMN id_equipement SET DEFAULT nextval('public.equipement_id_equipement_seq'::regclass);


--
-- TOC entry 4938 (class 2604 OID 17564)
-- Name: etapes id_etape; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etapes ALTER COLUMN id_etape SET DEFAULT nextval('public.etapes_id_etape_seq'::regclass);


--
-- TOC entry 4936 (class 2604 OID 17545)
-- Name: parcours id_parcours; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcours ALTER COLUMN id_parcours SET DEFAULT nextval('public.parcours_id_parcours_seq'::regclass);


--
-- TOC entry 4925 (class 2604 OID 17372)
-- Name: patient id_patient; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patient ALTER COLUMN id_patient SET DEFAULT nextval('public.patient_id_patient_seq'::regclass);


--
-- TOC entry 4927 (class 2604 OID 17386)
-- Name: praticien id_praticien; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.praticien ALTER COLUMN id_praticien SET DEFAULT nextval('public.praticien_id_praticien_seq'::regclass);


--
-- TOC entry 4939 (class 2604 OID 17590)
-- Name: rendezvous id_rdv; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rendezvous ALTER COLUMN id_rdv SET DEFAULT nextval('public.rendezvous_id_rdv_seq'::regclass);


--
-- TOC entry 4929 (class 2604 OID 17425)
-- Name: salle id_salle; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salle ALTER COLUMN id_salle SET DEFAULT nextval('public.salle_id_salle_seq'::regclass);


--
-- TOC entry 4931 (class 2604 OID 17450)
-- Name: typerendezvous id_type_rdv; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.typerendezvous ALTER COLUMN id_type_rdv SET DEFAULT nextval('public.typerendezvous_id_type_rdv_seq'::regclass);


--
-- TOC entry 4941 (class 2604 OID 17637)
-- Name: utilisateur id_utilisateur; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.utilisateur ALTER COLUMN id_utilisateur SET DEFAULT nextval('public.utilisateur_id_utilisateur_seq'::regclass);


--
-- TOC entry 4961 (class 2606 OID 17403)
-- Name: competences competences_nom_comp_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competences
    ADD CONSTRAINT competences_nom_comp_key UNIQUE (nom_comp);


--
-- TOC entry 4963 (class 2606 OID 17401)
-- Name: competences competences_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competences
    ADD CONSTRAINT competences_pkey PRIMARY KEY (id_comp);


--
-- TOC entry 4990 (class 2606 OID 17535)
-- Name: disponibilite_equipement disponibilite_equipement_id_equipement_date_dispo_heure_deb_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_equipement
    ADD CONSTRAINT disponibilite_equipement_id_equipement_date_dispo_heure_deb_key UNIQUE (id_equipement, date_dispo, heure_debut, heure_fin);


--
-- TOC entry 4992 (class 2606 OID 17533)
-- Name: disponibilite_equipement disponibilite_equipement_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_equipement
    ADD CONSTRAINT disponibilite_equipement_pkey PRIMARY KEY (id_dispo_equipement);


--
-- TOC entry 4975 (class 2606 OID 17475)
-- Name: disponibilite_patient disponibilite_patient_id_patient_date_dispo_heure_debut_heu_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_patient
    ADD CONSTRAINT disponibilite_patient_id_patient_date_dispo_heure_debut_heu_key UNIQUE (id_patient, date_dispo, heure_debut, heure_fin);


--
-- TOC entry 4977 (class 2606 OID 17473)
-- Name: disponibilite_patient disponibilite_patient_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_patient
    ADD CONSTRAINT disponibilite_patient_pkey PRIMARY KEY (id_dispo_patient);


--
-- TOC entry 4980 (class 2606 OID 17495)
-- Name: disponibilite_praticien disponibilite_praticien_id_praticien_date_dispo_heure_debut_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_praticien
    ADD CONSTRAINT disponibilite_praticien_id_praticien_date_dispo_heure_debut_key UNIQUE (id_praticien, date_dispo, heure_debut, heure_fin);


--
-- TOC entry 4982 (class 2606 OID 17493)
-- Name: disponibilite_praticien disponibilite_praticien_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_praticien
    ADD CONSTRAINT disponibilite_praticien_pkey PRIMARY KEY (id_dispo_praticien);


--
-- TOC entry 4985 (class 2606 OID 17515)
-- Name: disponibilite_salle disponibilite_salle_id_salle_date_dispo_heure_debut_heure_f_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_salle
    ADD CONSTRAINT disponibilite_salle_id_salle_date_dispo_heure_debut_heure_f_key UNIQUE (id_salle, date_dispo, heure_debut, heure_fin);


--
-- TOC entry 4987 (class 2606 OID 17513)
-- Name: disponibilite_salle disponibilite_salle_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_salle
    ADD CONSTRAINT disponibilite_salle_pkey PRIMARY KEY (id_dispo_salle);


--
-- TOC entry 4969 (class 2606 OID 17440)
-- Name: equipement equipement_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipement
    ADD CONSTRAINT equipement_pkey PRIMARY KEY (id_equipement);


--
-- TOC entry 4999 (class 2606 OID 17575)
-- Name: etapes etapes_id_parcours_ordre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etapes
    ADD CONSTRAINT etapes_id_parcours_ordre_key UNIQUE (id_parcours, ordre);


--
-- TOC entry 5001 (class 2606 OID 17573)
-- Name: etapes etapes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etapes
    ADD CONSTRAINT etapes_pkey PRIMARY KEY (id_etape);


--
-- TOC entry 4995 (class 2606 OID 17554)
-- Name: parcours parcours_id_patient_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcours
    ADD CONSTRAINT parcours_id_patient_key UNIQUE (id_patient);


--
-- TOC entry 4997 (class 2606 OID 17552)
-- Name: parcours parcours_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcours
    ADD CONSTRAINT parcours_pkey PRIMARY KEY (id_parcours);


--
-- TOC entry 4957 (class 2606 OID 17381)
-- Name: patient patient_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patient
    ADD CONSTRAINT patient_pkey PRIMARY KEY (id_patient);


--
-- TOC entry 4965 (class 2606 OID 17410)
-- Name: praticien_comp praticien_comp_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.praticien_comp
    ADD CONSTRAINT praticien_comp_pkey PRIMARY KEY (id_praticien, id_competence);


--
-- TOC entry 4959 (class 2606 OID 17392)
-- Name: praticien praticien_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.praticien
    ADD CONSTRAINT praticien_pkey PRIMARY KEY (id_praticien);


--
-- TOC entry 5005 (class 2606 OID 17605)
-- Name: rendezvous rendezvous_id_etape_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rendezvous
    ADD CONSTRAINT rendezvous_id_etape_key UNIQUE (id_etape);


--
-- TOC entry 5007 (class 2606 OID 17603)
-- Name: rendezvous rendezvous_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rendezvous
    ADD CONSTRAINT rendezvous_pkey PRIMARY KEY (id_rdv);


--
-- TOC entry 4967 (class 2606 OID 17431)
-- Name: salle salle_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salle
    ADD CONSTRAINT salle_pkey PRIMARY KEY (id_salle);


--
-- TOC entry 4971 (class 2606 OID 17460)
-- Name: typerendezvous typerendezvous_libelle_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.typerendezvous
    ADD CONSTRAINT typerendezvous_libelle_key UNIQUE (libelle);


--
-- TOC entry 4973 (class 2606 OID 17458)
-- Name: typerendezvous typerendezvous_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.typerendezvous
    ADD CONSTRAINT typerendezvous_pkey PRIMARY KEY (id_type_rdv);


--
-- TOC entry 5011 (class 2606 OID 17653)
-- Name: utilisateur utilisateur_id_patient_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.utilisateur
    ADD CONSTRAINT utilisateur_id_patient_key UNIQUE (id_patient);


--
-- TOC entry 5013 (class 2606 OID 17655)
-- Name: utilisateur utilisateur_id_praticien_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.utilisateur
    ADD CONSTRAINT utilisateur_id_praticien_key UNIQUE (id_praticien);


--
-- TOC entry 5015 (class 2606 OID 17651)
-- Name: utilisateur utilisateur_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.utilisateur
    ADD CONSTRAINT utilisateur_pkey PRIMARY KEY (id_utilisateur);


--
-- TOC entry 4993 (class 1259 OID 17629)
-- Name: idx_dispo_equipement_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_dispo_equipement_date ON public.disponibilite_equipement USING btree (date_dispo, heure_debut, heure_fin);


--
-- TOC entry 4978 (class 1259 OID 17626)
-- Name: idx_dispo_patient_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_dispo_patient_date ON public.disponibilite_patient USING btree (date_dispo, heure_debut, heure_fin);


--
-- TOC entry 4983 (class 1259 OID 17627)
-- Name: idx_dispo_praticien_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_dispo_praticien_date ON public.disponibilite_praticien USING btree (date_dispo, heure_debut, heure_fin);


--
-- TOC entry 4988 (class 1259 OID 17628)
-- Name: idx_dispo_salle_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_dispo_salle_date ON public.disponibilite_salle USING btree (date_dispo, heure_debut, heure_fin);


--
-- TOC entry 5002 (class 1259 OID 17630)
-- Name: idx_rdv_date_praticien; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rdv_date_praticien ON public.rendezvous USING btree (date_rdv, id_praticien);


--
-- TOC entry 5003 (class 1259 OID 17631)
-- Name: idx_rdv_date_salle; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rdv_date_salle ON public.rendezvous USING btree (date_rdv, id_salle);


--
-- TOC entry 5008 (class 1259 OID 17667)
-- Name: idx_un_seul_admin; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX idx_un_seul_admin ON public.utilisateur USING btree (role) WHERE ((role)::text = 'ADMIN'::text);


--
-- TOC entry 5009 (class 1259 OID 17666)
-- Name: idx_utilisateur_nom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX idx_utilisateur_nom ON public.utilisateur USING btree (lower((nom_utilisateur)::text));


--
-- TOC entry 5022 (class 2606 OID 17536)
-- Name: disponibilite_equipement disponibilite_equipement_id_equipement_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_equipement
    ADD CONSTRAINT disponibilite_equipement_id_equipement_fkey FOREIGN KEY (id_equipement) REFERENCES public.equipement(id_equipement) ON DELETE CASCADE;


--
-- TOC entry 5019 (class 2606 OID 17476)
-- Name: disponibilite_patient disponibilite_patient_id_patient_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_patient
    ADD CONSTRAINT disponibilite_patient_id_patient_fkey FOREIGN KEY (id_patient) REFERENCES public.patient(id_patient) ON DELETE CASCADE;


--
-- TOC entry 5020 (class 2606 OID 17496)
-- Name: disponibilite_praticien disponibilite_praticien_id_praticien_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_praticien
    ADD CONSTRAINT disponibilite_praticien_id_praticien_fkey FOREIGN KEY (id_praticien) REFERENCES public.praticien(id_praticien) ON DELETE CASCADE;


--
-- TOC entry 5021 (class 2606 OID 17516)
-- Name: disponibilite_salle disponibilite_salle_id_salle_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disponibilite_salle
    ADD CONSTRAINT disponibilite_salle_id_salle_fkey FOREIGN KEY (id_salle) REFERENCES public.salle(id_salle) ON DELETE CASCADE;


--
-- TOC entry 5018 (class 2606 OID 17441)
-- Name: equipement equipement_id_salle_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipement
    ADD CONSTRAINT equipement_id_salle_fkey FOREIGN KEY (id_salle) REFERENCES public.salle(id_salle) ON DELETE SET NULL;


--
-- TOC entry 5024 (class 2606 OID 17576)
-- Name: etapes etapes_id_parcours_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etapes
    ADD CONSTRAINT etapes_id_parcours_fkey FOREIGN KEY (id_parcours) REFERENCES public.parcours(id_parcours) ON DELETE CASCADE;


--
-- TOC entry 5025 (class 2606 OID 17581)
-- Name: etapes etapes_id_type_rdv_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etapes
    ADD CONSTRAINT etapes_id_type_rdv_fkey FOREIGN KEY (id_type_rdv) REFERENCES public.typerendezvous(id_type_rdv);


--
-- TOC entry 5023 (class 2606 OID 17555)
-- Name: parcours parcours_id_patient_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcours
    ADD CONSTRAINT parcours_id_patient_fkey FOREIGN KEY (id_patient) REFERENCES public.patient(id_patient) ON DELETE CASCADE;


--
-- TOC entry 5016 (class 2606 OID 17416)
-- Name: praticien_comp praticien_comp_id_competence_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.praticien_comp
    ADD CONSTRAINT praticien_comp_id_competence_fkey FOREIGN KEY (id_competence) REFERENCES public.competences(id_comp) ON DELETE CASCADE;


--
-- TOC entry 5017 (class 2606 OID 17411)
-- Name: praticien_comp praticien_comp_id_praticien_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.praticien_comp
    ADD CONSTRAINT praticien_comp_id_praticien_fkey FOREIGN KEY (id_praticien) REFERENCES public.praticien(id_praticien) ON DELETE CASCADE;


--
-- TOC entry 5026 (class 2606 OID 17621)
-- Name: rendezvous rendezvous_id_equipement_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rendezvous
    ADD CONSTRAINT rendezvous_id_equipement_fkey FOREIGN KEY (id_equipement) REFERENCES public.equipement(id_equipement) ON DELETE SET NULL;


--
-- TOC entry 5027 (class 2606 OID 17606)
-- Name: rendezvous rendezvous_id_etape_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rendezvous
    ADD CONSTRAINT rendezvous_id_etape_fkey FOREIGN KEY (id_etape) REFERENCES public.etapes(id_etape) ON DELETE CASCADE;


--
-- TOC entry 5028 (class 2606 OID 17611)
-- Name: rendezvous rendezvous_id_praticien_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rendezvous
    ADD CONSTRAINT rendezvous_id_praticien_fkey FOREIGN KEY (id_praticien) REFERENCES public.praticien(id_praticien);


--
-- TOC entry 5029 (class 2606 OID 17616)
-- Name: rendezvous rendezvous_id_salle_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rendezvous
    ADD CONSTRAINT rendezvous_id_salle_fkey FOREIGN KEY (id_salle) REFERENCES public.salle(id_salle);


--
-- TOC entry 5030 (class 2606 OID 17656)
-- Name: utilisateur utilisateur_id_patient_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.utilisateur
    ADD CONSTRAINT utilisateur_id_patient_fkey FOREIGN KEY (id_patient) REFERENCES public.patient(id_patient) ON DELETE CASCADE;


--
-- TOC entry 5031 (class 2606 OID 17661)
-- Name: utilisateur utilisateur_id_praticien_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.utilisateur
    ADD CONSTRAINT utilisateur_id_praticien_fkey FOREIGN KEY (id_praticien) REFERENCES public.praticien(id_praticien) ON DELETE CASCADE;


-- Completed on 2026-12-08 11:28:17

--
-- PostgreSQL database dump complete
--

\unrestrict EA7naEMGrRbm8GD8xgZimCt3RUf3CvvZG7IMe4YuEHULby47PGqHvz8whzjyhwe

