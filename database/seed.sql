--
-- PostgreSQL database dump
--

\restrict bpWJsVnkik7bblkAWgYEp85K49SG9wG44aeeMaSjapRBJokXLkKlT0XnuRJZbhF

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-12-08 11:29:14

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

--
-- TOC entry 5184 (class 0 OID 17394)
-- Dependencies: 224
-- Data for Name: competences; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.competences (id_comp, nom_comp) FROM stdin;
1	Consultation generale
2	Imagerie
3	Suivi post-examen
\.


--
-- TOC entry 5199 (class 0 OID 17522)
-- Dependencies: 239
-- Data for Name: disponibilite_equipement; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.disponibilite_equipement (id_dispo_equipement, id_equipement, date_dispo, heure_debut, heure_fin) FROM stdin;
1	1	2026-12-10	08:30:00	16:30:00
2	2	2026-12-10	09:00:00	17:00:00
\.


--
-- TOC entry 5193 (class 0 OID 17462)
-- Dependencies: 233
-- Data for Name: disponibilite_patient; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.disponibilite_patient (id_dispo_patient, id_patient, date_dispo, heure_debut, heure_fin) FROM stdin;
1	1	2026-12-10	08:30:00	12:30:00
2	2	2026-12-10	13:00:00	17:30:00
3	3	2026-12-10	09:00:00	13:00:00
4	4	2026-12-10	08:00:00	16:00:00
5	5	2026-12-10	10:00:00	16:30:00
\.


--
-- TOC entry 5195 (class 0 OID 17482)
-- Dependencies: 235
-- Data for Name: disponibilite_praticien; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.disponibilite_praticien (id_dispo_praticien, id_praticien, date_dispo, heure_debut, heure_fin) FROM stdin;
1	1	2026-12-10	08:00:00	17:00:00
2	2	2026-12-10	08:30:00	16:30:00
3	3	2026-12-10	09:00:00	17:30:00
\.


--
-- TOC entry 5197 (class 0 OID 17502)
-- Dependencies: 237
-- Data for Name: disponibilite_salle; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.disponibilite_salle (id_dispo_salle, id_salle, date_dispo, heure_debut, heure_fin) FROM stdin;
1	1	2026-12-10	08:00:00	18:00:00
2	2	2026-12-10	08:30:00	17:00:00
\.


--
-- TOC entry 5189 (class 0 OID 17433)
-- Dependencies: 229
-- Data for Name: equipement; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.equipement (id_equipement, nom, categorie, id_salle) FROM stdin;
1	Echographe 1	Echographie	2
2	Scanner mobile 1	Scanner	\N
\.


--
-- TOC entry 5203 (class 0 OID 17561)
-- Dependencies: 243
-- Data for Name: etapes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.etapes (id_etape, id_parcours, id_type_rdv, ordre, dependances) FROM stdin;
1	1	1	1	\N
2	1	2	2	etape_ordre:1;delai_min:15;delai_max:90
3	1	3	3	etape_ordre:2;delai_min:15;delai_max:60
4	3	1	1	\N
5	3	3	2	etape_ordre:1;delai_min:15;delai_max:45
6	4	1	1	\N
7	4	2	2	etape_ordre:1;delai_min:15;delai_max:90
8	4	3	3	etape_ordre:2;delai_min:15;delai_max:60
9	5	2	1	\N
10	5	3	2	etape_ordre:1;delai_min:20;delai_max:60
\.


--
-- TOC entry 5201 (class 0 OID 17542)
-- Dependencies: 241
-- Data for Name: parcours; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.parcours (id_parcours, id_patient, statut) FROM stdin;
1	1	EN_COURS
2	2	EN_COURS
3	3	EN_COURS
4	4	EN_COURS
5	5	EN_COURS
\.


--
-- TOC entry 5180 (class 0 OID 17369)
-- Dependencies: 220
-- Data for Name: patient; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.patient (id_patient, nom, prenom, date_nais, preferences) FROM stdin;
1	Patient_01	Camille	1988-04-12	{matin,meme_praticien}
2	Patient_02	Lucas	1975-09-23	{apres_midi}
3	Patient_03	Emma	1994-01-17	{matin}
4	Patient_04	Noah	1962-11-05	{meme_praticien}
5	Patient_05	Lea	1983-06-30	{}
\.


--
-- TOC entry 5182 (class 0 OID 17383)
-- Dependencies: 222
-- Data for Name: praticien; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.praticien (id_praticien, nom, prenom, specialite) FROM stdin;
1	Dupont	Alice	Medecine generale
2	Martin	Bernard	Imagerie medicale
3	Lefevre	Claire	Medecine interne
\.


--
-- TOC entry 5185 (class 0 OID 17404)
-- Dependencies: 225
-- Data for Name: praticien_comp; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.praticien_comp (id_praticien, id_competence) FROM stdin;
1	1
1	3
2	2
3	1
3	3
\.


--
-- TOC entry 5205 (class 0 OID 17587)
-- Dependencies: 245
-- Data for Name: rendezvous; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rendezvous (id_rdv, id_etape, id_praticien, id_salle, id_equipement, date_rdv, heure_debut, heure_fin, statut) FROM stdin;
\.


--
-- TOC entry 5187 (class 0 OID 17422)
-- Dependencies: 227
-- Data for Name: salle; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.salle (id_salle, nom, capacite, type_salle) FROM stdin;
1	Salle A	1	Consultation
2	Salle B	1	Imagerie
\.


--
-- TOC entry 5191 (class 0 OID 17447)
-- Dependencies: 231
-- Data for Name: typerendezvous; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.typerendezvous (id_type_rdv, libelle, duree, besoins, compatibilites) FROM stdin;
1	Consultation initiale	30	Medecin + salle consultation	comp:Consultation generale;salle:Consultation
2	Imagerie	45	Praticien imagerie + salle + equipement	comp:Imagerie;salle:Imagerie;equip:Echographie|Scanner
3	Consultation de suivi	20	Medecin + salle consultation	comp:Suivi post-examen;salle:Consultation
\.


--
-- TOC entry 5207 (class 0 OID 17634)
-- Dependencies: 247
-- Data for Name: utilisateur; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.utilisateur (id_utilisateur, nom_utilisateur, mot_de_passe_hash, role, id_patient, id_praticien, date_creation, actif) FROM stdin;
\.


--
-- TOC entry 5227 (class 0 OID 0)
-- Dependencies: 223
-- Name: competences_id_comp_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.competences_id_comp_seq', 4, true);


--
-- TOC entry 5228 (class 0 OID 0)
-- Dependencies: 238
-- Name: disponibilite_equipement_id_dispo_equipement_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.disponibilite_equipement_id_dispo_equipement_seq', 2, true);


--
-- TOC entry 5229 (class 0 OID 0)
-- Dependencies: 232
-- Name: disponibilite_patient_id_dispo_patient_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.disponibilite_patient_id_dispo_patient_seq', 5, true);


--
-- TOC entry 5230 (class 0 OID 0)
-- Dependencies: 234
-- Name: disponibilite_praticien_id_dispo_praticien_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.disponibilite_praticien_id_dispo_praticien_seq', 3, true);


--
-- TOC entry 5231 (class 0 OID 0)
-- Dependencies: 236
-- Name: disponibilite_salle_id_dispo_salle_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.disponibilite_salle_id_dispo_salle_seq', 2, true);


--
-- TOC entry 5232 (class 0 OID 0)
-- Dependencies: 228
-- Name: equipement_id_equipement_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.equipement_id_equipement_seq', 2, true);


--
-- TOC entry 5233 (class 0 OID 0)
-- Dependencies: 242
-- Name: etapes_id_etape_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.etapes_id_etape_seq', 11, true);


--
-- TOC entry 5234 (class 0 OID 0)
-- Dependencies: 240
-- Name: parcours_id_parcours_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.parcours_id_parcours_seq', 5, true);


--
-- TOC entry 5235 (class 0 OID 0)
-- Dependencies: 219
-- Name: patient_id_patient_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.patient_id_patient_seq', 5, true);


--
-- TOC entry 5236 (class 0 OID 0)
-- Dependencies: 221
-- Name: praticien_id_praticien_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.praticien_id_praticien_seq', 3, true);


--
-- TOC entry 5237 (class 0 OID 0)
-- Dependencies: 244
-- Name: rendezvous_id_rdv_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rendezvous_id_rdv_seq', 1, false);


--
-- TOC entry 5238 (class 0 OID 0)
-- Dependencies: 226
-- Name: salle_id_salle_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.salle_id_salle_seq', 2, true);


--
-- TOC entry 5239 (class 0 OID 0)
-- Dependencies: 230
-- Name: typerendezvous_id_type_rdv_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.typerendezvous_id_type_rdv_seq', 3, true);


--
-- TOC entry 5240 (class 0 OID 0)
-- Dependencies: 246
-- Name: utilisateur_id_utilisateur_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.utilisateur_id_utilisateur_seq', 1, false);


-- Completed on 2026-12-08 11:29:15

--
-- PostgreSQL database dump complete
--

\unrestrict bpWJsVnkik7bblkAWgYEp85K49SG9wG44aeeMaSjapRBJokXLkKlT0XnuRJZbhF

