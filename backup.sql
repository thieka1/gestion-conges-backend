--
-- PostgreSQL database dump
--

\restrict 3skWTonTN7kLbymCC3uLmmFrdRXwaCbQYCQzU4o0jyIfBI2PzifaYnyCMQ0jJT6

-- Dumped from database version 17.7
-- Dumped by pg_dump version 17.7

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
-- Name: calendrier_absences; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.calendrier_absences (
    id bigint NOT NULL,
    annee integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.calendrier_absences OWNER TO postgres;

--
-- Name: calendrier_absences_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.calendrier_absences_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.calendrier_absences_id_seq OWNER TO postgres;

--
-- Name: calendrier_absences_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.calendrier_absences_id_seq OWNED BY public.calendrier_absences.id;


--
-- Name: demandes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.demandes (
    id bigint NOT NULL,
    date_debut date NOT NULL,
    date_fin date NOT NULL,
    motif character varying(255) NOT NULL,
    statut character varying(255) DEFAULT 'en_attente'::character varying NOT NULL,
    commentaire text,
    employe_id bigint NOT NULL,
    type_id bigint NOT NULL,
    calendrier_absence_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT demandes_statut_check CHECK (((statut)::text = ANY ((ARRAY['en_attente'::character varying, 'approuve_par_manager'::character varying, 'refuse_par_manager'::character varying, 'approuve_par_drh'::character varying, 'refuse_par_drh'::character varying])::text[])))
);


ALTER TABLE public.demandes OWNER TO postgres;

--
-- Name: demandes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.demandes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.demandes_id_seq OWNER TO postgres;

--
-- Name: demandes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.demandes_id_seq OWNED BY public.demandes.id;


--
-- Name: departements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departements (
    id bigint NOT NULL,
    nom character varying(255) NOT NULL,
    manager_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.departements OWNER TO postgres;

--
-- Name: departements_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.departements_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.departements_id_seq OWNER TO postgres;

--
-- Name: departements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.departements_id_seq OWNED BY public.departements.id;


--
-- Name: employes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employes (
    id bigint NOT NULL,
    date_embauche date NOT NULL,
    solde_conge integer DEFAULT 26 NOT NULL,
    departement_id bigint,
    user_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.employes OWNER TO postgres;

--
-- Name: employes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.employes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.employes_id_seq OWNER TO postgres;

--
-- Name: employes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.employes_id_seq OWNED BY public.employes.id;


--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO postgres;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO postgres;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notifications (
    id bigint NOT NULL,
    message character varying(255) NOT NULL,
    lu boolean DEFAULT false NOT NULL,
    user_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.notifications OWNER TO postgres;

--
-- Name: notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.notifications_id_seq OWNER TO postgres;

--
-- Name: notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.notifications_id_seq OWNED BY public.notifications.id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO postgres;

--
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personal_access_tokens (
    id bigint NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    token character varying(64) NOT NULL,
    abilities text,
    last_used_at timestamp(0) without time zone,
    expires_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.personal_access_tokens OWNER TO postgres;

--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_access_tokens_id_seq OWNER TO postgres;

--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- Name: rapports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rapports (
    id bigint NOT NULL,
    type character varying(255) NOT NULL,
    periode_debut date NOT NULL,
    periode_fin date NOT NULL,
    format character varying(255) DEFAULT 'pdf'::character varying NOT NULL,
    user_id bigint NOT NULL,
    employe_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.rapports OWNER TO postgres;

--
-- Name: rapports_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.rapports_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rapports_id_seq OWNER TO postgres;

--
-- Name: rapports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.rapports_id_seq OWNED BY public.rapports.id;


--
-- Name: types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.types (
    id bigint NOT NULL,
    "typeAbsence" character varying(255) NOT NULL,
    type character varying(255),
    description character varying(255),
    impact_solde boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT "types_typeAbsence_check" CHECK ((("typeAbsence")::text = ANY ((ARRAY['conge'::character varying, 'permission'::character varying])::text[]))),
    CONSTRAINT types_type_check CHECK (((type)::text = ANY ((ARRAY['conge_annuel'::character varying, 'conge_maladie'::character varying, 'conge_maternite'::character varying, 'conge_paternite'::character varying])::text[])))
);


ALTER TABLE public.types OWNER TO postgres;

--
-- Name: types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.types_id_seq OWNER TO postgres;

--
-- Name: types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.types_id_seq OWNED BY public.types.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    nom character varying(255) NOT NULL,
    prenom character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    role character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    telephone character varying(255) NOT NULL,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['employe'::character varying, 'manager'::character varying, 'drh'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: calendrier_absences id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.calendrier_absences ALTER COLUMN id SET DEFAULT nextval('public.calendrier_absences_id_seq'::regclass);


--
-- Name: demandes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.demandes ALTER COLUMN id SET DEFAULT nextval('public.demandes_id_seq'::regclass);


--
-- Name: departements id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departements ALTER COLUMN id SET DEFAULT nextval('public.departements_id_seq'::regclass);


--
-- Name: employes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employes ALTER COLUMN id SET DEFAULT nextval('public.employes_id_seq'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: notifications id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications ALTER COLUMN id SET DEFAULT nextval('public.notifications_id_seq'::regclass);


--
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- Name: rapports id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rapports ALTER COLUMN id SET DEFAULT nextval('public.rapports_id_seq'::regclass);


--
-- Name: types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.types ALTER COLUMN id SET DEFAULT nextval('public.types_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: calendrier_absences; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.calendrier_absences (id, annee, created_at, updated_at) FROM stdin;
1	2025	2025-10-18 14:02:55	2025-10-18 14:02:55
2	2026	2025-10-21 17:17:19	2025-10-21 17:17:19
\.


--
-- Data for Name: demandes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.demandes (id, date_debut, date_fin, motif, statut, commentaire, employe_id, type_id, calendrier_absence_id, created_at, updated_at) FROM stdin;
24	2025-11-04	2025-11-08	quelque jours de congé	approuve_par_drh	Je prends mes congés annuels pour me reposer	4	2	1	2025-10-31 12:05:43	2025-10-31 19:24:43
29	2025-11-01	2025-11-06	besoin de quelques jours de conge	approuve_par_drh	Je prends mes congés annuels pour me reposer	4	1	1	2025-10-31 12:14:58	2025-10-31 19:24:51
33	2025-11-02	2025-11-04	j'ai besoin de deux jours de congés , je suis malade	approuve_par_drh	\N	4	2	1	2025-11-01 13:50:47	2025-11-01 13:55:07
31	2025-11-27	2025-11-29	j'ai besoin de deux jours d'absence pour un celebrer mon mariage	approuve_par_drh	\N	4	3	1	2025-10-31 19:27:48	2025-11-01 17:47:48
32	2025-11-04	2025-11-06	je besoins de quelque jours de vacance	approuve_par_drh	\N	2	1	1	2025-11-01 13:32:16	2025-11-01 17:48:34
34	2025-11-06	2025-11-12	je veux prendre 5 jours de congés	approuve_par_manager	\N	4	4	\N	2025-11-01 17:53:10	2025-11-01 17:55:26
1	2025-11-01	2025-11-05	Vacances annuelles	approuve_par_drh	Je prends mes congés annuels pour me reposer	1	1	1	2025-10-18 12:26:15	2025-10-31 10:56:00
\.


--
-- Data for Name: departements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departements (id, nom, manager_id, created_at, updated_at) FROM stdin;
1	informatique	16	2025-10-17 17:01:28	2025-10-21 23:34:49
2	Reseau	36	2025-10-22 13:51:04	2025-10-27 21:34:44
\.


--
-- Data for Name: employes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employes (id, date_embauche, solde_conge, departement_id, user_id, created_at, updated_at) FROM stdin;
1	2025-10-14	15	2	22	2025-10-17 17:35:55	2025-10-31 10:56:06
4	2025-10-22	4	2	17	2025-10-22 17:14:35	2025-10-31 19:02:12
2	2025-10-21	23	2	21	2025-10-21 16:10:36	2025-11-01 17:48:34
\.


--
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	2014_10_12_000000_create_users_table	1
2	2014_10_12_100000_create_password_reset_tokens_table	1
3	2019_08_19_000000_create_failed_jobs_table	1
4	2019_12_14_000001_create_personal_access_tokens_table	1
5	2025_10_03_220001_create_notifications_table	1
6	2025_10_04_105722_create_calendrier_absences_table	1
7	2025_10_13_102448_add_telephone_to_users_table	2
8	2025_10_13_203444_create_types_table	2
9	2025_10_16_194920_create_departements_table	2
10	2025_10_17_173406_create_employes_table	2
11	2025_10_18_121115_create_demandes_table	2
12	2025_10_21_163710_rename_employe_id_to_user_id_in_employes_table	2
13	2025_10_12_160647_create_rapports_table	3
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notifications (id, message, lu, user_id, created_at, updated_at) FROM stdin;
11	Votre demande de congé a été approuvée par le DRH.	t	17	2025-10-23 20:14:08	2025-10-23 22:09:45
22	Votre demande de congé a été approuvée par le DRH.	f	17	2025-10-25 12:38:52	2025-10-25 12:38:52
24	Votre demande de congé a été créée et est en attente.	t	17	2025-10-25 12:47:33	2025-10-25 13:16:15
23	Votre demande de congé a été approuvée par le DRH.	t	17	2025-10-25 12:38:57	2025-10-25 13:16:17
25	Votre demande de congé a été créée et est en attente.	f	17	2025-10-25 17:02:19	2025-10-25 17:02:19
26	Votre demande de congé a été approuvée par le DRH.	f	17	2025-10-25 17:04:34	2025-10-25 17:04:34
10	Votre demande de congé a été approuvée par le DRH.	t	17	2025-10-23 20:14:02	2025-10-25 20:49:57
9	Votre demande de congé a été approuvée par le manager.	t	17	2025-10-23 20:13:56	2025-10-25 20:49:59
8	Votre demande de congé a été créée et est en attente.	t	17	2025-10-23 19:00:31	2025-10-25 20:50:00
7	Votre demande de congé a été approuvée par le DRH.	t	22	2025-10-21 17:17:19	2025-10-25 20:50:01
6	Votre demande de congé a été approuvée par le DRH.	t	22	2025-10-21 17:08:00	2025-10-25 20:50:02
5	Votre demande de congé a été approuvée par le DRH.	t	22	2025-10-21 16:59:01	2025-10-25 20:50:04
4	Votre demande de congé a été approuvée par le DRH.	t	22	2025-10-21 16:48:17	2025-10-25 20:50:06
3	Votre demande de congé a été approuvée par le DRH.	t	22	2025-10-21 16:47:21	2025-10-25 20:50:07
2	Votre demande de congé a été créée et est en attente.	t	22	2025-10-21 16:44:32	2025-10-25 20:50:08
12	Votre demande de congé a été créée et est en attente.	t	17	2025-10-24 12:51:26	2025-10-25 20:50:11
13	Votre demande de congé a été approuvée par le manager.	t	17	2025-10-24 15:31:43	2025-10-25 20:50:13
14	Votre demande de congé a été approuvée par le DRH.	t	17	2025-10-24 15:31:48	2025-10-25 20:50:14
15	Votre demande de congé a été approuvée par le DRH.	t	17	2025-10-24 15:31:49	2025-10-25 20:50:16
41	Demande de congé a été approuvée par le DRH.	f	17	2025-10-31 19:02:12	2025-10-31 19:02:12
21	Votre demande de congé a été créée et est en attente.	t	17	2025-10-25 11:44:49	2025-10-25 20:50:22
30	Votre demande de congé a été créée et est en attente.	f	17	2025-10-26 09:27:10	2025-10-26 09:27:10
33	Demande de congé a été approuvée par le DRH.	f	17	2025-10-27 12:22:41	2025-10-27 12:22:41
34	Demande de congé a été approuvée par le DRH.	f	22	2025-10-31 10:56:00	2025-10-31 10:56:00
35	Demande de congé a été approuvée par le DRH.	f	22	2025-10-31 10:56:06	2025-10-31 10:56:06
36	Demande de congé a été approuvée par le DRH.	f	17	2025-10-31 10:56:13	2025-10-31 10:56:13
31	Nouvelle demande de congé	t	17	2025-10-26 09:31:17	2025-10-31 11:26:52
32	Nouvelle demande de congé	t	17	2025-10-27 12:21:20	2025-10-31 11:26:54
37	Nouvelle demande de congé	t	17	2025-10-31 12:05:43	2025-10-31 12:08:27
38	Demande de congé a été approuvée par le DRH.	t	17	2025-10-31 12:08:12	2025-10-31 12:09:30
39	Nouvelle demande de congé	t	17	2025-10-31 12:14:58	2025-10-31 12:17:21
40	Demande de congé a été approuvée par le DRH.	t	17	2025-10-31 12:17:07	2025-10-31 12:17:50
42	Nouvelle demande de congé	t	17	2025-10-31 19:12:28	2025-10-31 19:13:32
43	Nouvelle demande de congé	f	17	2025-10-31 19:27:48	2025-10-31 19:27:48
44	Nouvelle demande de congé	f	21	2025-11-01 13:32:16	2025-11-01 13:32:16
45	Nouvelle demande de congé	f	17	2025-11-01 13:50:47	2025-11-01 13:50:47
46	Demande de congé a été approuvée par le DRH.	f	17	2025-11-01 13:55:07	2025-11-01 13:55:07
47	Demande de congé a été approuvée par le DRH.	f	17	2025-11-01 17:47:48	2025-11-01 17:47:48
48	Demande de congé a été approuvée par le DRH.	f	21	2025-11-01 17:48:34	2025-11-01 17:48:34
49	Nouvelle demande de congé	f	17	2025-11-01 17:53:10	2025-11-01 17:53:10
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.password_reset_tokens (email, token, created_at) FROM stdin;
\.


--
-- Data for Name: personal_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personal_access_tokens (id, tokenable_type, tokenable_id, name, token, abilities, last_used_at, expires_at, created_at, updated_at) FROM stdin;
1	App\\Models\\User	12	auth_token	e321f84e0a0e31c4786af8dffb6a3afa62605cdb4f047dd136b0ed557aba14cd	["*"]	\N	\N	2025-10-13 12:20:10	2025-10-13 12:20:10
8	App\\Models\\User	8	auth_token	c358f9df5f1daed0ed996a2a4b63051d238d00fdba6199dbbd3af56415a82caa	["*"]	2025-10-26 14:05:24	\N	2025-10-21 16:10:14	2025-10-26 14:05:24
2	App\\Models\\User	12	auth_token	ad53ebad170749834ef49eac712b62ea9c81fe8730329f4e442f1cccd9acc668	["*"]	2025-10-21 16:43:29	\N	2025-10-13 12:20:36	2025-10-21 16:43:29
26	App\\Models\\User	8	auth_token	345ded8c9f42449bfa6dbc3f0cc8e94a61758b9eb9e5ea0700a7c6a0e6db762e	["*"]	2025-10-24 13:03:03	\N	2025-10-24 12:53:59	2025-10-24 13:03:03
3	App\\Models\\User	12	auth_token	681f81d9a43c17579b41724a8ab545b26b669461ec95651a6faa677d2f6cfb07	["*"]	\N	\N	2025-10-13 23:40:07	2025-10-13 23:40:07
4	App\\Models\\User	8	auth_token	72516b9646d68bfc534e11f482d4509f4ac12c49a4edb626e1ce3a45928df2da	["*"]	\N	\N	2025-10-13 23:41:39	2025-10-13 23:41:39
18	App\\Models\\User	8	auth_token	ebd4eae24c47956b984a4e271d869223e13bcdef1bc2c4a1229d60ef0b98ff40	["*"]	2025-10-24 11:31:03	\N	2025-10-24 11:30:41	2025-10-24 11:31:03
5	App\\Models\\User	8	auth_token	c98722964c18761a6249958ec6f81ac3ae064070e897d5719affd3b8de9604ab	["*"]	\N	\N	2025-10-17 16:58:29	2025-10-17 16:58:29
36	App\\Models\\User	24	auth_token	46dc5c18e70891202d9a4557e1ab064faf74c9dd21047ea0b84a4954f6d972fd	["*"]	2025-10-24 13:46:53	\N	2025-10-24 13:42:31	2025-10-24 13:46:53
23	App\\Models\\User	8	auth_token	a68d4d22270a2170494a3ed557212c9c191974abe891dd08d6af815d59aaad43	["*"]	2025-10-24 12:39:37	\N	2025-10-24 12:18:21	2025-10-24 12:39:37
7	App\\Models\\User	8	auth_token	c6c8d237f94ef847645b61d340c2b6c16d629765f9260862193060eb6bc84edf	["*"]	2025-10-21 17:17:19	\N	2025-10-17 17:09:00	2025-10-21 17:17:19
9	App\\Models\\User	8	auth_token	281016552439ec82b4478d12db0afdb45129b3fa0fc30904b34b7d878e579bc4	["*"]	\N	\N	2025-10-24 09:52:55	2025-10-24 09:52:55
10	App\\Models\\User	8	auth_token	e3b979a6a60ae7748b28d08f3095209144dcc71ca984178f095be0e61bca6bfe	["*"]	\N	\N	2025-10-24 09:55:39	2025-10-24 09:55:39
11	App\\Models\\User	8	auth_token	100d5f44843498a54673a6b68822163d1174ecb4531c2bb2c5a1a1e136923a76	["*"]	\N	\N	2025-10-24 09:57:32	2025-10-24 09:57:32
12	App\\Models\\User	8	auth_token	d39ba56db2e673210f6836dfeb8a7c060e85ec1d364977c1aaa7355c54913c03	["*"]	\N	\N	2025-10-24 10:17:24	2025-10-24 10:17:24
13	App\\Models\\User	8	auth_token	907aaeba458afb61f9a21c802361f2c182acc62a00c800dc4f0f50188aab5c88	["*"]	\N	\N	2025-10-24 10:18:39	2025-10-24 10:18:39
31	App\\Models\\User	8	auth_token	ca6af56094fbd55fe636ffe469d15fdeaefa8cd7ac35465b382356092ffd5871	["*"]	2025-10-24 13:26:57	\N	2025-10-24 13:17:52	2025-10-24 13:26:57
15	App\\Models\\User	8	auth_token	52917b381950373057a4505d26e53dde99064c567e28787f8a3dd97a742d76e8	["*"]	2025-10-24 11:15:41	\N	2025-10-24 10:37:25	2025-10-24 11:15:41
28	App\\Models\\User	24	auth_token	64e33484db5e5820d61613bb42bbaae3e42ca10825a9b297bc80dadf8eb0919d	["*"]	2025-10-24 13:08:04	\N	2025-10-24 13:07:48	2025-10-24 13:08:04
16	App\\Models\\User	8	auth_token	d94a907521b72b185002954238fc826f85ed92c40d12da8d74e8217bc6c3d9de	["*"]	2025-10-24 11:17:29	\N	2025-10-24 11:16:05	2025-10-24 11:17:29
24	App\\Models\\User	8	auth_token	b920a75faad15d4857a984f6fa6781adb0b915ac7ab94fc430e2cdb3da62efcc	["*"]	2025-10-24 12:42:06	\N	2025-10-24 12:40:04	2025-10-24 12:42:06
14	App\\Models\\User	8	auth_token	3f277e61c9666a88758cffcfd80f912ce2816c7816867c128e6cd632fe46093c	["*"]	2025-10-24 10:28:21	\N	2025-10-24 10:21:56	2025-10-24 10:28:21
20	App\\Models\\User	8	auth_token	667c7e81018dc013f2d33b666e7cd1e7513f21b3c1fab8bc82e576c2e0394825	["*"]	2025-10-24 12:06:51	\N	2025-10-24 12:06:42	2025-10-24 12:06:51
35	App\\Models\\User	25	auth_token	a80921fbb9792bc41b8700cffc880e5f27b34662000fdcb753b1d345dcc4cbae	["*"]	2025-10-24 13:42:16	\N	2025-10-24 13:41:49	2025-10-24 13:42:16
29	App\\Models\\User	16	auth_token	4d8add4207e9efd4b29605583681fc349e773fab198761d99d3f2cb5c51e10a1	["*"]	2025-10-24 13:16:35	\N	2025-10-24 13:12:14	2025-10-24 13:16:35
30	App\\Models\\User	24	auth_token	3ad4e3e2998213b2c53cda46a88e11d8f1fd68f3cbcea593f21bc626888f8741	["*"]	2025-10-24 13:17:17	\N	2025-10-24 13:17:03	2025-10-24 13:17:17
32	App\\Models\\User	25	auth_token	3c0b8227b4527b2ca0f1bb7c61b90f50138704ebda746f2c598c1121ce5b4deb	["*"]	2025-10-24 13:41:17	\N	2025-10-24 13:27:17	2025-10-24 13:41:17
33	App\\Models\\User	25	auth_token	e14143911c4962d294ecd80d4917085f3f4424b3a082fe85988bd86f0a613138	["*"]	2025-10-24 13:33:51	\N	2025-10-24 13:33:42	2025-10-24 13:33:51
42	App\\Models\\User	24	auth_token	3d74cdf515dedb01b8990776fe5df76774a7b98276b4cd3cd4a729072cc021af	["*"]	2025-10-24 13:54:19	\N	2025-10-24 13:54:17	2025-10-24 13:54:19
38	App\\Models\\User	8	auth_token	fa4ee2d20f33869937213035cc46df3a602eabab793f5a60bdce0deea8b0bb4f	["*"]	2025-10-24 13:48:58	\N	2025-10-24 13:48:53	2025-10-24 13:48:58
37	App\\Models\\User	24	auth_token	df5d2cd28841ad32c90d48ebe0597e89f015288bdb841ea03c5df8300981800f	["*"]	2025-10-24 13:48:30	\N	2025-10-24 13:47:17	2025-10-24 13:48:30
6	App\\Models\\User	8	auth_token	ee14351f09d91a0c30f151a86cbc84090aaf978762a6d2bb0d35ff53d0df813d	["*"]	2025-10-27 21:34:44	\N	2025-10-17 16:59:01	2025-10-27 21:34:44
41	App\\Models\\User	25	auth_token	5d5e71098bbebb71340121d26d80eaeb928925f35be8d1f0393b778ce296a5b5	["*"]	2025-10-24 13:53:51	\N	2025-10-24 13:53:43	2025-10-24 13:53:51
43	App\\Models\\User	24	auth_token	a7a972d287c986f51e9276c3d850ecfb51d8d599091fe1c7d2cceffc0755a8f2	["*"]	2025-10-24 13:54:28	\N	2025-10-24 13:54:18	2025-10-24 13:54:28
44	App\\Models\\User	8	auth_token	563c79d0ed81c82102b4cec9434ea511f121cdf004403d318d1f2032a9e7476e	["*"]	2025-10-24 13:55:20	\N	2025-10-24 13:54:58	2025-10-24 13:55:20
40	App\\Models\\User	24	auth_token	306b998e1bf9d8fca60db6426fb98a85d3bf98cc96ecbad2d6451eba0d64441b	["*"]	2025-10-24 13:56:11	\N	2025-10-24 13:50:03	2025-10-24 13:56:11
56	App\\Models\\User	16	auth_token	0ab348bdc14923419f6f642e688c827a685ab7c697eb1b71669a74b56bc6c67a	["*"]	2025-10-24 14:32:17	\N	2025-10-24 14:29:26	2025-10-24 14:32:17
45	App\\Models\\User	8	auth_token	1304b8c11f87568068a61d0974af45ffb08f29cdace6445543ad83562d7df9fe	["*"]	2025-10-24 14:05:07	\N	2025-10-24 13:56:30	2025-10-24 14:05:07
68	App\\Models\\User	26	auth_token	784bab764133776eadecf0abb73ad37e01d5100f77ab45e67477dbb39e1a6f43	["*"]	2025-10-24 16:00:15	\N	2025-10-24 15:59:42	2025-10-24 16:00:15
46	App\\Models\\User	25	auth_token	63c1994a9ab41dfbf7663254aff5b3f8e11bba0faf2f95bf52d8e735f7293ffd	["*"]	2025-10-24 14:05:48	\N	2025-10-24 14:05:37	2025-10-24 14:05:48
47	App\\Models\\User	24	auth_token	2179dd48d72afeaf9c8e900a639bafc40fe5a572160384ce97ccde0b44e3a664	["*"]	2025-10-24 14:06:38	\N	2025-10-24 14:06:31	2025-10-24 14:06:38
57	App\\Models\\User	24	auth_token	bf6f4e5141ca68b1d2f59ea9c5b9b6b5a56e8ac56d24d2bb514feb3500f17161	["*"]	2025-10-24 14:36:30	\N	2025-10-24 14:32:39	2025-10-24 14:36:30
48	App\\Models\\User	8	auth_token	dfa1ecb1a1bf4250a16cbdd9f487f90c4b63c952b29b757fc4632435ba3e6b1d	["*"]	2025-10-24 14:08:38	\N	2025-10-24 14:07:03	2025-10-24 14:08:38
49	App\\Models\\User	24	auth_token	8b9f769b7786277f6e9b0b43c7a14e241604782258778d23367c3f265897d161	["*"]	2025-10-24 14:09:23	\N	2025-10-24 14:09:16	2025-10-24 14:09:23
64	App\\Models\\User	8	auth_token	b79164e3929a10d59729a7cf196d74fa0c6c8ed8583af9db31b275ef1750e6e8	["*"]	2025-10-24 15:44:37	\N	2025-10-24 15:41:39	2025-10-24 15:44:37
58	App\\Models\\User	8	auth_token	f0edfe2713194ec96b69b37325da929aeaf745113710cc4a237c1f039193414f	["*"]	2025-10-24 14:37:09	\N	2025-10-24 14:36:59	2025-10-24 14:37:09
50	App\\Models\\User	8	auth_token	f418767dfe928a5f8778fb1a3311cedd639fc730e6101ed0ce5c486a32f71e8d	["*"]	2025-10-24 14:12:50	\N	2025-10-24 14:09:45	2025-10-24 14:12:50
51	App\\Models\\User	25	auth_token	652822d0322f937d6b120f4393ffd3dad5f67e677f5bb89242530003b2358cc6	["*"]	2025-10-24 14:13:31	\N	2025-10-24 14:13:10	2025-10-24 14:13:31
52	App\\Models\\User	24	auth_token	6075a2a459f77fef1f0f93f1639114125e6d7db73a7e839d84d811fda6600b84	["*"]	2025-10-24 14:25:44	\N	2025-10-24 14:13:59	2025-10-24 14:25:44
66	App\\Models\\User	26	auth_token	ccb265b3bf7c2eaea7d0ec192d2eedfacf777b5cf4bcb13cbf45613e32bb18cb	["*"]	2025-10-24 15:53:53	\N	2025-10-24 15:53:23	2025-10-24 15:53:53
53	App\\Models\\User	8	auth_token	272bc266ef04e96d9cf021e99730ab766771015bf4c034e21140b72d6668ca72	["*"]	2025-10-24 14:26:24	\N	2025-10-24 14:26:18	2025-10-24 14:26:24
54	App\\Models\\User	25	auth_token	786b7d770b5b83f3ba828f8447ff4c55bd657939f846cb5f62e22b3601ff952e	["*"]	2025-10-24 14:26:53	\N	2025-10-24 14:26:45	2025-10-24 14:26:53
59	App\\Models\\User	24	auth_token	3c5a8a67ec5b4569cbda7da849dfc3437900b890b1ad0c9987b3e8cc731dedf3	["*"]	2025-10-24 14:39:31	\N	2025-10-24 14:38:02	2025-10-24 14:39:31
55	App\\Models\\User	24	auth_token	cc711e61b00980deb5bb6f6e6e3622f04d4bac41c57e6a58f9f46796e2f7e6a0	["*"]	2025-10-24 14:27:25	\N	2025-10-24 14:27:19	2025-10-24 14:27:25
77	App\\Models\\User	8	auth_token	a3b348b61af2e05c6452ec6cb35a56cd9ce17241ed3b18ee62b2efa62ff7a6a4	["*"]	2025-10-25 10:58:06	\N	2025-10-25 10:57:48	2025-10-25 10:58:06
81	App\\Models\\User	8	auth_token	e34a03c42fe0a7db7091718c6daa5cc98e072092b2f2e8c5605587eda0c62b6d	["*"]	2025-10-25 11:14:08	\N	2025-10-25 11:14:01	2025-10-25 11:14:08
60	App\\Models\\User	8	auth_token	05445014b6dd231d6d5f35bda47e71341b2ce08ae34a77fda5fc1db4f135d93c	["*"]	2025-10-24 14:40:59	\N	2025-10-24 14:40:01	2025-10-24 14:40:59
69	App\\Models\\User	8	auth_token	f9b830e63ad7ed13ebc89e56f047b99cfe6622797da10ba0b09fe214e134238d	["*"]	2025-10-24 16:18:23	\N	2025-10-24 16:00:39	2025-10-24 16:18:23
61	App\\Models\\User	25	auth_token	e4603294ae4bfacb7f2eafc449bcde0741d0d1c10465fa4ae0a1989cb7f95bc1	["*"]	2025-10-24 14:41:33	\N	2025-10-24 14:41:20	2025-10-24 14:41:33
63	App\\Models\\User	8	auth_token	6db961ca91740b2323dcec8c85017d7c9a9a05b60745a13100042fcba213126f	["*"]	2025-10-24 15:41:18	\N	2025-10-24 15:31:16	2025-10-24 15:41:18
62	App\\Models\\User	24	auth_token	d5d703d41747a22a4253b418ff44a91a6725defef410302ec927c0840b2a3b52	["*"]	2025-10-24 15:30:57	\N	2025-10-24 14:41:52	2025-10-24 15:30:57
67	App\\Models\\User	8	auth_token	75c8b524f8752a0a9f01b10ec3a20315129e5f9010079894d8eb8bac2e6fe513	["*"]	2025-10-24 15:55:22	\N	2025-10-24 15:54:29	2025-10-24 15:55:22
76	App\\Models\\User	8	auth_token	d7f703f601780cbdea967d1e2e05bd7cc3fa08e11a4b7c6897bc4ac0e621e8c3	["*"]	2025-10-25 10:57:26	\N	2025-10-25 10:55:09	2025-10-25 10:57:26
71	App\\Models\\User	8	auth_token	136d4fb73229fdec6370351f54e09f10b3179a9ea949a3a927f8d879fceeebf8	["*"]	2025-10-24 16:32:24	\N	2025-10-24 16:26:30	2025-10-24 16:32:24
65	App\\Models\\User	8	auth_token	a989fde045e759b8760b07aeedce6d9f29a550bafc570e4218846c982278a785	["*"]	2025-10-24 15:52:45	\N	2025-10-24 15:45:44	2025-10-24 15:52:45
72	App\\Models\\User	8	auth_token	811541e15b98be0b461e19e543939a80acd5b46f4448f50f21a63cc3c1fd12dd	["*"]	2025-10-24 16:53:31	\N	2025-10-24 16:53:15	2025-10-24 16:53:31
70	App\\Models\\User	26	auth_token	1e64fdb1343a193d9bcd5ce3657da93706686979316ab9d5b83ed1112263b6af	["*"]	2025-10-24 16:26:08	\N	2025-10-24 16:24:50	2025-10-24 16:26:08
74	App\\Models\\User	8	auth_token	1a0ed81f76fd019a7d924f3cb65c085e0ea71d7f05535ac6021fc2c02ee063fd	["*"]	2025-10-25 10:31:49	\N	2025-10-24 17:56:23	2025-10-25 10:31:49
75	App\\Models\\User	8	auth_token	866be5abe9343a88d8b6aa369f916652d7f102e6b05952fe86597d0a13a5bb7f	["*"]	\N	\N	2025-10-25 10:55:02	2025-10-25 10:55:02
73	App\\Models\\User	8	auth_token	224af800435507ef8daaafcb0a07916bfcc838a53e68be70841108af5ae2ab52	["*"]	2025-10-24 17:15:43	\N	2025-10-24 16:56:48	2025-10-24 17:15:43
85	App\\Models\\User	24	auth_token	c6ed7c163bdcbfe6f86e1300c43c73a387087b638c92b04156d81d40e33bb681	["*"]	2025-10-25 11:33:56	\N	2025-10-25 11:25:49	2025-10-25 11:33:56
79	App\\Models\\User	8	auth_token	6c7aa43bcc428acd89c41cfba1fa350b532edb01138604544e41540e4d3ab3bd	["*"]	2025-10-25 11:09:26	\N	2025-10-25 11:08:57	2025-10-25 11:09:26
82	App\\Models\\User	24	auth_token	ff754d73ae4eda75e2740a7ba4395907c87429f0c9c40594a3bea42a3bb87050	["*"]	2025-10-25 11:20:05	\N	2025-10-25 11:14:49	2025-10-25 11:20:05
84	App\\Models\\User	8	auth_token	c2fcc268e2ba9426d52f85f8d5ccbdaa1d16ef37c189991ed6abf3dddc60619b	["*"]	2025-10-25 11:24:45	\N	2025-10-25 11:24:37	2025-10-25 11:24:45
86	App\\Models\\User	16	auth_token	4e1e35668ce670f29f6f6cc4d091c012fd21cdf62d323cea763a5b0a2e0bbe52	["*"]	2025-10-25 11:34:48	\N	2025-10-25 11:34:41	2025-10-25 11:34:48
110	App\\Models\\User	8	auth_token	02e25e7c7a217357805c33e2e872f349a75fdae18a734d8198b67b6ad8d5078e	["*"]	2025-10-25 15:49:50	\N	2025-10-25 15:49:40	2025-10-25 15:49:50
100	App\\Models\\User	24	auth_token	8d4d1a3c83d9985c5575b6386b8e9ffd96701efb2c841eaeae42f5b04fdf3d16	["*"]	2025-10-25 15:06:13	\N	2025-10-25 15:05:54	2025-10-25 15:06:13
101	App\\Models\\User	24	auth_token	502aef98d313b721078c1cde6d20e6eed920540938032328570c0e9cced22bc9	["*"]	2025-10-25 15:06:31	\N	2025-10-25 15:06:31	2025-10-25 15:06:31
95	App\\Models\\User	8	auth_token	9229d463f11fb004c30a1fe4891099bdd83579781dce984941b633a377d6f020	["*"]	2025-10-25 14:28:16	\N	2025-10-25 14:04:18	2025-10-25 14:28:16
87	App\\Models\\User	24	auth_token	e4d04cab66126c00a8401de94d2da9f891817dd5ef9654e94ba27fb765bfb157	["*"]	2025-10-25 11:43:10	\N	2025-10-25 11:36:14	2025-10-25 11:43:10
111	App\\Models\\User	8	auth_token	b403008d676bb6857e4a617a358f6d7e81210c83b24d57970fecb64eeb2a9e2c	["*"]	2025-10-25 15:49:54	\N	2025-10-25 15:49:42	2025-10-25 15:49:54
104	App\\Models\\User	24	auth_token	46176d5de01fb3d360baa4adb35e362623f5c4897edc10f8ec2bc5d0ee6a042d	["*"]	2025-10-25 15:39:02	\N	2025-10-25 15:39:02	2025-10-25 15:39:02
112	App\\Models\\User	8	auth_token	2f8ef5d257dd6500bc02763df44c241b66948b2b9ed2c02a7f3850963678373b	["*"]	2025-10-25 15:49:55	\N	2025-10-25 15:49:43	2025-10-25 15:49:55
113	App\\Models\\User	8	auth_token	3ea93a8b4ec8587ad6548967138ec782277f35bef713b477ab6e243cdf06babf	["*"]	2025-10-25 15:49:56	\N	2025-10-25 15:49:46	2025-10-25 15:49:56
114	App\\Models\\User	8	auth_token	d8d6b1f90d37988fee68ba1e17ba4d4026a3d12a4eff98a722dc8ee4637ae77c	["*"]	2025-10-25 15:49:56	\N	2025-10-25 15:49:47	2025-10-25 15:49:56
89	App\\Models\\User	24	auth_token	1196fc94864c3ed621644181bb662c77494375d1b417171d14640c30736c3937	["*"]	2025-10-25 11:54:53	\N	2025-10-25 11:45:10	2025-10-25 11:54:53
90	App\\Models\\User	8	auth_token	80eef18fc5e0aa3d49a4f1350d84aa586b2cd32b194cb7c86f9e507103090e10	["*"]	\N	\N	2025-10-25 12:30:08	2025-10-25 12:30:08
91	App\\Models\\User	8	auth_token	6d72363fa3e6f5d453e7acfc4104a4c67e306c4c7dd8b243ec4b096b1dd68761	["*"]	2025-10-25 12:37:14	\N	2025-10-25 12:33:21	2025-10-25 12:37:14
92	App\\Models\\User	24	auth_token	21ceaf5c439d7de4f4304f7d6715a4460008fa68c0419a363c1b69accce94223	["*"]	2025-10-25 12:37:48	\N	2025-10-25 12:37:47	2025-10-25 12:37:48
115	App\\Models\\User	8	auth_token	a74aafd6c927728d2139044f780afefe60dcfdc7c6a0fecc127f0a796582401e	["*"]	2025-10-25 15:49:57	\N	2025-10-25 15:49:49	2025-10-25 15:49:57
105	App\\Models\\User	24	auth_token	088936f8849b2f7efa916854436508e1519af43c0d906a971844d4a371d91fe5	["*"]	2025-10-25 15:47:04	\N	2025-10-25 15:39:22	2025-10-25 15:47:04
96	App\\Models\\User	8	auth_token	d77991fc93dcaf716aaf5618f0b70394fef7496687481f78493d5925836e931d	["*"]	2025-10-25 15:03:10	\N	2025-10-25 14:44:47	2025-10-25 15:03:10
94	App\\Models\\User	8	auth_token	b8c5ef1fca69d2169190d832551a963a6d9d9c5283abca838a20cef2440b758a	["*"]	2025-10-25 13:57:15	\N	2025-10-25 13:56:10	2025-10-25 13:57:15
97	App\\Models\\User	24	auth_token	92e8c6c42dbbb0d8bbb5b755f00bad4a8230884569963d1c897aa6d979f971dc	["*"]	\N	\N	2025-10-25 15:03:33	2025-10-25 15:03:33
98	App\\Models\\User	24	auth_token	ad096f69285380be2567b093058b09bdc3d1be0792e4de4644f5090858463246	["*"]	\N	\N	2025-10-25 15:03:45	2025-10-25 15:03:45
99	App\\Models\\User	24	auth_token	518f309ceb4ef7aa567655c9d1979aa5767fe0b7bbbda52a5bdf7eaa04084d15	["*"]	\N	\N	2025-10-25 15:04:10	2025-10-25 15:04:10
116	App\\Models\\User	8	auth_token	af528d3e079fedde7a470e45cdf6c7c17c438812f823c4cce1cbbff38c7dce4f	["*"]	2025-10-25 15:49:57	\N	2025-10-25 15:49:50	2025-10-25 15:49:57
107	App\\Models\\User	8	auth_token	f110a8b5617add704c5697bc032e36e60a2a6c17b1ab731b388244934ea71060	["*"]	2025-10-25 15:49:03	\N	2025-10-25 15:49:03	2025-10-25 15:49:03
108	App\\Models\\User	8	auth_token	dea03d52aae2ed0036c984761b0feee2aab38aed171d9bfec9eea73d0819387c	["*"]	2025-10-25 15:49:15	\N	2025-10-25 15:49:14	2025-10-25 15:49:15
109	App\\Models\\User	8	auth_token	9dcfa4d5f6d36b5a0fd249a982856076a325ae23f5dcd2da18126ecda580170c	["*"]	2025-10-25 15:49:33	\N	2025-10-25 15:49:32	2025-10-25 15:49:33
117	App\\Models\\User	8	auth_token	ea87cc278b7da3455b17bedc125360aa37d11207550bf5688f2476721b29389c	["*"]	2025-10-25 15:49:58	\N	2025-10-25 15:49:51	2025-10-25 15:49:58
118	App\\Models\\User	8	auth_token	bf28371c100083c5046aa7e8cd4198b5dc433832f6122a117228262e5916a26a	["*"]	2025-10-25 15:49:58	\N	2025-10-25 15:49:53	2025-10-25 15:49:58
119	App\\Models\\User	8	auth_token	1360c792d36f02603f912f29862cec9b751dc1bc07d4cad88dc7440c4e9731fe	["*"]	2025-10-25 15:50:04	\N	2025-10-25 15:50:03	2025-10-25 15:50:04
122	App\\Models\\User	24	auth_token	7221d5d30e28279d9bef303a4264385a07ed055feb0dcba22834a95a796e7764	["*"]	2025-10-25 15:58:46	\N	2025-10-25 15:58:39	2025-10-25 15:58:46
120	App\\Models\\User	8	auth_token	00aa7951e998fae2becc8c284d981588a4fc5935326d8013f4b676687cc6de14	["*"]	2025-10-25 15:54:42	\N	2025-10-25 15:51:26	2025-10-25 15:54:42
121	App\\Models\\User	24	auth_token	9d75690961d174609392e0fce5adf16c5f8192bccc55684709222c06bd24c1a7	["*"]	2025-10-25 15:57:22	\N	2025-10-25 15:57:18	2025-10-25 15:57:22
124	App\\Models\\User	8	auth_token	04ea462e91e18580e4ea2b1e4ec3a132009a0274cffa2726b8b11280cef832eb	["*"]	2025-10-25 17:04:34	\N	2025-10-25 17:04:16	2025-10-25 17:04:34
127	App\\Models\\User	23	auth_token	197095d2dfcfb29c1a91d05d1cadad02b38d2e06310d1a0a02d3b71e5dff6938	["*"]	2025-10-25 17:08:04	\N	2025-10-25 17:07:26	2025-10-25 17:08:04
126	App\\Models\\User	8	auth_token	7ad4e814b7e661380ddd5a337e76f699d0da6ddba0e7f78de8553fcaf6e5808b	["*"]	2025-10-25 17:06:46	\N	2025-10-25 17:06:08	2025-10-25 17:06:46
128	App\\Models\\User	8	auth_token	8681295c93ed438b21b4c63014638d6a7be3e0259cc94599eda92520befdb336	["*"]	2025-10-25 17:09:09	\N	2025-10-25 17:08:24	2025-10-25 17:09:09
129	App\\Models\\User	23	auth_token	f8aa95fce8a8c3899f4b1a7ec53a179d9e7318bbda7ff97c805df3635d2e6e63	["*"]	2025-10-25 17:09:40	\N	2025-10-25 17:09:36	2025-10-25 17:09:40
142	App\\Models\\User	24	auth_token	c4e8d5aa508e58f5f866ab65b3082a411bb0c390091681edd22a6ca61e4c6433	["*"]	2025-10-26 09:21:08	\N	2025-10-26 09:21:03	2025-10-26 09:21:08
131	App\\Models\\User	24	auth_token	d2312beeacf7736d630d2cea6cfe0dd4bd888684cda146726f951980ada4afe2	["*"]	2025-10-25 17:50:04	\N	2025-10-25 17:26:11	2025-10-25 17:50:04
130	App\\Models\\User	24	auth_token	28269e2ccc06a261e4e0bd7717d83c12d8e3259749120fe27de686b3a91ae42e	["*"]	2025-10-25 17:25:54	\N	2025-10-25 17:19:37	2025-10-25 17:25:54
132	App\\Models\\User	24	auth_token	b635f7eb38d796a217fdce4194ee77aa8cdfae4df6f87ebfc2b3dd58f0333520	["*"]	2025-10-25 19:59:53	\N	2025-10-25 17:50:27	2025-10-25 19:59:53
138	App\\Models\\User	8	auth_token	902d361ff0149d059a5b090ae65b152aeb799d0f27eb1ae2a534a05cc85cb9d6	["*"]	2025-10-25 21:20:15	\N	2025-10-25 20:36:21	2025-10-25 21:20:15
152	App\\Models\\User	8	auth_token	6fd3c8e7758d6e00b0f425d3b96e64ab99e4f2acef05129d1d09566b3bf68125	["*"]	2025-10-26 12:13:58	\N	2025-10-26 09:33:27	2025-10-26 12:13:58
134	App\\Models\\User	24	auth_token	30122c761c69f1ba59b440e9f9d7c2866873f1c916c4ba37270f2469ea5f15de	["*"]	2025-10-25 20:05:47	\N	2025-10-25 20:01:37	2025-10-25 20:05:47
139	App\\Models\\User	24	auth_token	5aacf0884ee68fc4ec4577db53de0f642c12a09a7e3611ba66df0d26af5ed2c1	["*"]	2025-10-25 21:20:55	\N	2025-10-25 21:20:51	2025-10-25 21:20:55
135	App\\Models\\User	24	auth_token	4e7e58a2f0aa0d77ff0b4f5c757c81ac2f058aae0918c317ff1df34ed8acba3e	["*"]	2025-10-25 20:16:50	\N	2025-10-25 20:06:06	2025-10-25 20:16:50
136	App\\Models\\User	24	auth_token	63e6988f44f356cada4ea0f1e2e93c35f9d9ee181e33201361395cd724796bf7	["*"]	2025-10-25 20:34:43	\N	2025-10-25 20:17:03	2025-10-25 20:34:43
140	App\\Models\\User	24	auth_token	84e13cd44c825b6bfccb8cf0867bf7d356fe5d4c5ff8e12b10a8d599c774c670	["*"]	2025-10-26 08:52:21	\N	2025-10-26 08:51:40	2025-10-26 08:52:21
158	App\\Models\\User	24	auth_token	4d719d6ba0ccb48314ec68213cbc5f9d3f2a1eeaa97ef33f33023193f7362f5e	["*"]	2025-10-27 10:35:14	\N	2025-10-27 10:34:30	2025-10-27 10:35:14
145	App\\Models\\User	23	auth_token	42e74d4cd8c9bf9fde4e43e8fd0155ae442c39c9e15c4a8b10c0bfe6a7beb83c	["*"]	2025-10-26 09:24:14	\N	2025-10-26 09:24:10	2025-10-26 09:24:14
151	App\\Models\\User	24	auth_token	268c18c4acab37561fba6065c9cc1344178905860c19498fad43da9926fb9a47	["*"]	2025-10-26 09:32:43	\N	2025-10-26 09:31:38	2025-10-26 09:32:43
148	App\\Models\\User	24	auth_token	18ecd7f7df2519f6979bf2dc70e724d3e0167c9f654954757765f276cd11e480	["*"]	2025-10-26 09:27:45	\N	2025-10-26 09:27:41	2025-10-26 09:27:45
154	App\\Models\\User	8	auth_token	c6f7674dfe0436ab834fc0786210051696339b5fb1b1e363b62c2336ccb4b563	["*"]	2025-10-26 14:13:14	\N	2025-10-26 14:07:54	2025-10-26 14:13:14
146	App\\Models\\User	24	auth_token	0825fd9bd6e16244a49ded7b241bcaf324861ab9f34209e8464b041516bc44d5	["*"]	2025-10-26 09:25:56	\N	2025-10-26 09:24:37	2025-10-26 09:25:56
141	App\\Models\\User	8	auth_token	0f9add1faf7ee251e5fc940864834f221aa37c7fc0606771afac0429dffef627	["*"]	2025-10-26 09:20:09	\N	2025-10-26 08:52:38	2025-10-26 09:20:09
159	App\\Models\\User	8	auth_token	4de8762ec57668069c5f85be0f2b8651473a5487d62a4c1ce58af95e6226315c	["*"]	2025-10-27 10:48:24	\N	2025-10-27 10:35:47	2025-10-27 10:48:24
153	App\\Models\\User	24	auth_token	db5975476f408b959e5a674aeeea844b8203051c267f9ef82667dfd97f55c49e	["*"]	2025-10-26 14:06:39	\N	2025-10-26 12:14:25	2025-10-26 14:06:39
156	App\\Models\\User	8	auth_token	1e83dafc2eef6887bdf1651a440abf31b1c8a10345c12ef7052814e830b4824a	["*"]	2025-10-27 10:32:16	\N	2025-10-26 14:30:02	2025-10-27 10:32:16
163	App\\Models\\User	8	auth_token	4c08f98f8123e384a6a6534e22502adc0476d1d956200f2161f83d2a3a28fedd	["*"]	2025-10-27 12:37:57	\N	2025-10-27 12:37:53	2025-10-27 12:37:57
164	App\\Models\\User	8	auth_token	0210fd9606cb48f640639272cfc8fcff22a5b54e59fca5b345acad5458c48180	["*"]	2025-10-27 12:37:59	\N	2025-10-27 12:37:56	2025-10-27 12:37:59
161	App\\Models\\User	8	auth_token	1eceb78b2572529c5f7e79e379d3b582aaebe335a61463bcb4b5e7285b2f02b2	["*"]	2025-10-27 12:22:42	\N	2025-10-27 12:22:03	2025-10-27 12:22:42
166	App\\Models\\User	8	auth_token	09103b27a9f4f4dc53570329e4b0b10a7c137612c8846c53c5de4c8c7a9bcd24	["*"]	2025-10-27 12:54:16	\N	2025-10-27 12:54:13	2025-10-27 12:54:16
165	App\\Models\\User	8	auth_token	8dbdb0c510ed73c91fbc082fd1f7b52776bc2612bc7fa89c3efcef9130ceb4e1	["*"]	2025-10-27 12:49:43	\N	2025-10-27 12:44:15	2025-10-27 12:49:43
168	App\\Models\\User	24	auth_token	f48beffafa2f044ddfd19d603b7d79e1835ef1c841416b34c09945991754af36	["*"]	2025-10-27 13:05:25	\N	2025-10-27 12:56:34	2025-10-27 13:05:25
170	App\\Models\\User	24	auth_token	5188f3a6ec842c21b07718813b1cea8593d9f8bdefe7dc4637518b56a4b2fb17	["*"]	2025-10-27 13:06:31	\N	2025-10-27 13:06:26	2025-10-27 13:06:31
172	App\\Models\\User	24	auth_token	501dc58fb52a01012fe65fce86fdb13ab329d77bcd0d37d840e61a8dab9e9c42	["*"]	2025-10-27 19:08:34	\N	2025-10-27 19:00:21	2025-10-27 19:08:34
202	App\\Models\\User	17	auth_token	70dd1980370bd6e6726df53bf30c55b463202deefc5019f500e1c7ae85bea81b	["*"]	2025-10-31 19:12:29	\N	2025-10-31 19:11:54	2025-10-31 19:12:29
176	App\\Models\\User	8	auth_token	8d7d62a09085c2a77a86379b99ddeabb6b448359217ac0e7e2e7f90fa35fc21a	["*"]	2025-10-27 22:35:23	\N	2025-10-27 21:37:06	2025-10-27 22:35:23
175	App\\Models\\User	36	auth_token	fbe5324c388fd7245524edf0f5f716771964d35fd59c1f01a0077d51fb22f133	["*"]	2025-10-27 21:35:52	\N	2025-10-27 21:35:26	2025-10-27 21:35:52
209	App\\Models\\User	8	auth_token	c988c1c39df732b4230077bc4174440c02b4fc9eb6ac6031f6571550c60e5edd	["*"]	2025-11-01 13:28:45	\N	2025-11-01 13:28:33	2025-11-01 13:28:45
198	App\\Models\\User	8	auth_token	7e1c522b9b2b0d60f99f7fa3b311dd636e05d6737b762adc82d9cb40b0bfa926	["*"]	2025-10-31 12:17:21	\N	2025-10-31 12:16:14	2025-10-31 12:17:21
191	App\\Models\\User	17	auth_token	dc60f2d91989469349b44887cc77a9597b4f72d4a3557738eecb9c185f32bc0e	["*"]	2025-10-31 12:05:44	\N	2025-10-31 12:04:52	2025-10-31 12:05:44
187	App\\Models\\User	8	auth_token	51cde86b1df051b50634b4cefeb52a27f7e002c155c31335c3cfbc04b4458928	["*"]	2025-10-31 11:34:41	\N	2025-10-31 11:29:49	2025-10-31 11:34:41
184	App\\Models\\User	8	auth_token	50dc06ec9e2d4e0eba5d4038991f409ef002d4f0e5ff42dc89c25944baa9445c	["*"]	2025-10-31 10:56:14	\N	2025-10-29 13:13:42	2025-10-31 10:56:14
181	App\\Models\\User	8	auth_token	2621e6a1b130211af3a99bf2a94ebbcf367b1d710ba69dd1265dcc71c2f4d047	["*"]	2025-10-29 12:52:05	\N	2025-10-29 12:08:25	2025-10-29 12:52:05
182	App\\Models\\User	36	auth_token	f5bd64b1146879ccce47fac050a64fdd0a38abb1cbbda959e4a13b733d4602e8	["*"]	2025-10-29 12:52:29	\N	2025-10-29 12:52:28	2025-10-29 12:52:29
197	App\\Models\\User	36	auth_token	0376f0ffdaaddd77ccdb2dd0c197593232018d9490bdd64e32169a9fed773054	["*"]	2025-10-31 12:15:52	\N	2025-10-31 12:15:20	2025-10-31 12:15:52
183	App\\Models\\User	17	auth_token	dc7cb989cbc0b6a2ed2e24cfddf77bf92e0742e9ed7b884cda9ed0abc629b9aa	["*"]	2025-10-29 12:54:51	\N	2025-10-29 12:53:11	2025-10-29 12:54:51
188	App\\Models\\User	17	auth_token	6cbda50dd5f6cb75b210d37a7d528a2d15f7f147acf200478cf3b4390c0d86ca	["*"]	2025-10-31 11:36:14	\N	2025-10-31 11:36:12	2025-10-31 11:36:14
185	App\\Models\\User	36	auth_token	9008b31848bb5e6719e5c75c370e365bc689881ecad572bc2f8e65515cd20cde	["*"]	2025-10-31 10:57:45	\N	2025-10-31 10:57:14	2025-10-31 10:57:45
195	App\\Models\\User	17	auth_token	0548a13397626cc4f3848d90e48289fb1d3bcaae30e81baa8b419f4484b46c47	["*"]	2025-10-31 12:13:29	\N	2025-10-31 12:12:35	2025-10-31 12:13:29
177	App\\Models\\User	8	auth_token	235e80378c07e06626ab6650cc0b1c27d2b0fd2c6a27f6dab463ab144c0fdb92	["*"]	2025-10-29 11:08:38	\N	2025-10-27 22:35:41	2025-10-29 11:08:38
178	App\\Models\\User	8	auth_token	403a96db95fb00df0c91120f634f7edb2e8f47182fa04574010ef4943841c2c6	["*"]	2025-10-29 11:50:13	\N	2025-10-29 11:15:09	2025-10-29 11:50:13
180	App\\Models\\User	8	auth_token	dd73a3b0ccb4152af81b099db494580e8148d13150eda0894f5d4d7d4b6b01b6	["*"]	2025-10-29 12:08:06	\N	2025-10-29 12:05:06	2025-10-29 12:08:06
174	App\\Models\\User	8	auth_token	9dd5e47e952a6e168e4513e3f9a8dda018e14e8349f8eac5b97675dc9e57e265	["*"]	2025-10-27 21:34:55	\N	2025-10-27 19:30:10	2025-10-27 21:34:55
200	App\\Models\\User	8	auth_token	fd6ec4cb0356939bd045bc655040694614b3d086c2da8485b6143c5ae5970822	["*"]	2025-10-31 19:02:13	\N	2025-10-31 12:18:09	2025-10-31 19:02:13
189	App\\Models\\User	36	auth_token	5d5c73d700ab901334b880c26d2da7f62fb09fbf3713293a7d32063005cb6134	["*"]	2025-10-31 11:58:37	\N	2025-10-31 11:40:18	2025-10-31 11:58:37
186	App\\Models\\User	36	auth_token	0420d679dca1e3e55dc5b802f92412d2a82b5c24218f322cd438f7dc334226c2	["*"]	2025-10-31 11:29:18	\N	2025-10-31 11:25:58	2025-10-31 11:29:18
199	App\\Models\\User	17	auth_token	3762238691143be480f4c4316738209f04f768ede14f273dc7ee694990345905	["*"]	2025-10-31 12:17:50	\N	2025-10-31 12:17:43	2025-10-31 12:17:50
193	App\\Models\\User	8	auth_token	56c5885d459925dc0bb48c7fe27cc831dc9b0b9ef4aa771c38ecfbec1fecd9e8	["*"]	2025-10-31 12:08:51	\N	2025-10-31 12:07:42	2025-10-31 12:08:51
192	App\\Models\\User	36	auth_token	dbd6d806e06be1aec5dc5abeb404aeab2c837ae80fded1e6ee80eb8eeee48124	["*"]	2025-10-31 12:07:17	\N	2025-10-31 12:06:02	2025-10-31 12:07:17
190	App\\Models\\User	17	auth_token	cb786eeca405fb7b11566fc3dabe8fae20cb5ea5650839f959de61244ff5e1b7	["*"]	2025-10-31 12:03:57	\N	2025-10-31 12:02:43	2025-10-31 12:03:57
206	App\\Models\\User	8	auth_token	10a87b8a76fa13b53728cbecfa70d7bc578320e043e360d6fdb05f2e6aef5017	["*"]	2025-11-01 13:14:30	\N	2025-10-31 23:04:04	2025-11-01 13:14:30
196	App\\Models\\User	17	auth_token	6b38cb999922dea16bd2c7ec28ff6976b5cbc414ab3b20581c76df2a7878b6cf	["*"]	2025-10-31 12:15:01	\N	2025-10-31 12:14:16	2025-10-31 12:15:01
201	App\\Models\\User	36	auth_token	bee709145801d6f19e4d416934a897200f1fa4655f6e3fce604695f21f1d7875	["*"]	2025-10-31 19:11:19	\N	2025-10-31 19:03:20	2025-10-31 19:11:19
194	App\\Models\\User	17	auth_token	9d6a7f2125700d8d07e59508661db1ba03a1f8568ff57a4469ff4187c4544ebf	["*"]	2025-10-31 12:09:33	\N	2025-10-31 12:09:13	2025-10-31 12:09:33
207	App\\Models\\User	8	auth_token	cfdfa22d1cae698c5987ad1a64fc418469b3874d1aee3a096cef2b918ff3c694	["*"]	2025-11-01 13:25:35	\N	2025-11-01 13:16:24	2025-11-01 13:25:35
203	App\\Models\\User	36	auth_token	e4b1d2446c25593d7c5aceef1e031c9a9805cd622f9fe98b7105aa8568306ee4	["*"]	2025-10-31 19:22:33	\N	2025-10-31 19:12:58	2025-10-31 19:22:33
205	App\\Models\\User	17	auth_token	80c0a410039231fea4d15a0376886ecac47efdb04edbbc1d3522cb71606a26ab	["*"]	2025-10-31 22:01:02	\N	2025-10-31 19:24:26	2025-10-31 22:01:02
204	App\\Models\\User	8	auth_token	e9f7a4f417cf3b376805d21edf8d1cb9d27ef8b19c9204b122e8ebd1fd070a0d	["*"]	2025-10-31 19:23:31	\N	2025-10-31 19:23:23	2025-10-31 19:23:31
212	App\\Models\\User	8	auth_token	ef893c38e295c39d010f7c2c34ad0184f8a10845c5b4490c17793b8a4101ec25	["*"]	2025-11-01 13:34:01	\N	2025-11-01 13:33:58	2025-11-01 13:34:01
208	App\\Models\\User	36	auth_token	9b72d0ff9798da45656900f33f52309dbcdf43a392fe063f07868f658008a7ef	["*"]	2025-11-01 13:27:15	\N	2025-11-01 13:27:12	2025-11-01 13:27:15
213	App\\Models\\User	36	auth_token	6322346b0e08c10570f4338c921be6e78cc24b74d95a60bd287c565b20f5331b	["*"]	2025-11-01 13:36:54	\N	2025-11-01 13:34:27	2025-11-01 13:36:54
211	App\\Models\\User	36	auth_token	83bd23a1289a46d9f8918f4c81aa4531b0a5f8fcb0b78b77614c23197878830d	["*"]	2025-11-01 13:33:11	\N	2025-11-01 13:33:08	2025-11-01 13:33:11
210	App\\Models\\User	21	auth_token	b137eeee76338af5d5d757685ce75e2d1756848c1db931cba1c6c24371152ce2	["*"]	2025-11-01 13:32:18	\N	2025-11-01 13:29:46	2025-11-01 13:32:18
215	App\\Models\\User	36	auth_token	c026d75f0ab1713bdd42270f652ca2ce494355903ea13799a9c968753c248be1	["*"]	2025-11-01 13:44:44	\N	2025-11-01 13:42:23	2025-11-01 13:44:44
214	App\\Models\\User	17	auth_token	5a2fc76e057f1036e6aff8ef2fcec676fa286c8480016b3a1ea7f56e9bbd878c	["*"]	2025-11-01 13:40:48	\N	2025-11-01 13:38:23	2025-11-01 13:40:48
217	App\\Models\\User	8	auth_token	780c20e85e7ba31cff4735f7da397be6b34df7b7a053e98347c1fb610d948164	["*"]	2025-11-01 13:51:37	\N	2025-11-01 13:51:28	2025-11-01 13:51:37
216	App\\Models\\User	17	auth_token	fe674eb25a3756ff5f97b9409bbcbe0a29ecd050afd9a947e88049fbd32b671c	["*"]	2025-11-01 13:50:49	\N	2025-11-01 13:45:56	2025-11-01 13:50:49
226	App\\Models\\User	8	auth_token	000a8552a95b8f8dd601782b1d3a4cc839b0f29a5366805ddda0936ab555515e	["*"]	2025-11-25 13:31:20	\N	2025-11-25 13:31:12	2025-11-25 13:31:20
219	App\\Models\\User	8	auth_token	2c4ce5825742ca521f520cb16670f681b4dccd4caa2f417a68a1e2adbee8b80a	["*"]	2025-11-01 17:48:35	\N	2025-11-01 13:54:35	2025-11-01 17:48:35
223	App\\Models\\User	8	auth_token	f66fa440a73f212be662a9571ce70a762258de6796de73b2006c19a60694cdf2	["*"]	2025-11-15 11:26:12	\N	2025-11-04 15:25:07	2025-11-15 11:26:12
229	App\\Models\\User	17	auth_token	c36959a51fb3e2d9895ffb7bc5fb3f8c94fba98b94eee5c9429b39caf2588ec9	["*"]	2025-11-25 16:06:16	\N	2025-11-25 16:05:52	2025-11-25 16:06:16
227	App\\Models\\User	8	auth_token	0b2907c4694822735e124c42264cb0a8dded39d6c102b88ccee7031182f1c06b	["*"]	2025-11-25 14:10:35	\N	2025-11-25 14:06:45	2025-11-25 14:10:35
221	App\\Models\\User	36	auth_token	604c0a78cbd6e6d350377040a4cd2d477a84e2c95934d8e60b2968ef47e24524	["*"]	2025-11-01 17:55:29	\N	2025-11-01 17:53:37	2025-11-01 17:55:29
218	App\\Models\\User	36	auth_token	8fc4335b49993883249bd4e3d2dfdd22c08c83fa36034ed5f4104d6c3a94ceca	["*"]	2025-11-01 13:53:16	\N	2025-11-01 13:52:04	2025-11-01 13:53:16
222	App\\Models\\User	8	auth_token	076a58514739628c7cbbc4139f2956042ddc26e9e7d853f4ef95481271afedfc	["*"]	2025-11-04 15:24:41	\N	2025-11-04 15:24:06	2025-11-04 15:24:41
220	App\\Models\\User	17	auth_token	c371b40b2bc53dd66a74e926f9161530f7d9cf881e05e98126f4c2c509277e17	["*"]	2025-11-01 17:53:12	\N	2025-11-01 17:50:42	2025-11-01 17:53:12
224	App\\Models\\User	17	auth_token	47810ad4fb5632f7646f4bf14a70ea829cf7d6145546da796ab2e743c49a18bf	["*"]	2025-11-25 12:26:47	\N	2025-11-15 11:27:14	2025-11-25 12:26:47
228	App\\Models\\User	8	auth_token	167d7888ba9304215a8fd9d869a8b0b2c9ea9db9214c013bd75f43ec9ca8ee49	["*"]	2025-11-25 14:18:24	\N	2025-11-25 14:18:14	2025-11-25 14:18:24
225	App\\Models\\User	8	auth_token	6f8973a4df42218b82fa81be2737a38bd39c31b81a8dae3d82e72ac68c532bab	["*"]	2025-11-25 13:29:27	\N	2025-11-25 13:29:19	2025-11-25 13:29:27
\.


--
-- Data for Name: rapports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rapports (id, type, periode_debut, periode_fin, format, user_id, employe_id, created_at, updated_at) FROM stdin;
3	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 13:37:58	2025-10-26 13:37:58
5	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 13:41:38	2025-10-26 13:41:38
6	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 13:42:31	2025-10-26 13:42:31
7	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 13:42:35	2025-10-26 13:42:35
8	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 13:46:04	2025-10-26 13:46:04
9	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 13:46:15	2025-10-26 13:46:15
10	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 13:46:17	2025-10-26 13:46:17
11	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 13:47:58	2025-10-26 13:47:58
12	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 13:54:33	2025-10-26 13:54:33
13	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 13:55:32	2025-10-26 13:55:32
14	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 14:03:37	2025-10-26 14:03:37
15	mensuel	2025-10-01	2025-10-31	pdf	8	2	2025-10-26 14:05:25	2025-10-26 14:05:25
17	mensuel	2025-10-27	2025-11-02	pdf	8	2	2025-10-27 10:41:36	2025-10-27 10:41:36
20	mensuel	2025-10-31	2025-11-08	pdf	8	4	2025-10-31 12:18:30	2025-10-31 12:18:30
\.


--
-- Data for Name: types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.types (id, "typeAbsence", type, description, impact_solde, created_at, updated_at) FROM stdin;
1	conge	conge_annuel	Congé annuel payé	t	2025-10-17 19:20:18	2025-10-17 19:20:18
2	conge	conge_maladie	je suis malade	f	2025-10-22 21:07:36	2025-10-22 21:08:07
3	permission	\N	gefgefyef	f	2025-10-23 19:07:23	2025-10-23 19:07:23
4	conge	conge_paternite	rtetrt	f	2025-10-25 13:21:31	2025-10-25 13:21:31
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, nom, prenom, email, password, role, created_at, updated_at, telephone) FROM stdin;
8	Sow	Thieka	sow@gmail.com	$2y$12$HvgU8G/Zv0CulcO.X7.4NOr7u/EY/G6Vu5ew/AHhCBCW6pRWSZvKe	drh	2025-10-13 10:39:06	2025-10-13 10:45:32	782831582
16	faye	mame fatou	sowthieka5@gmail.com	$2y$12$XVK9/pQQ48a98RNHc5su4.aBZadUuaIQpW0MIPmtyLDVzoPxTkiFe	manager	2025-10-13 11:52:17	2025-10-13 12:23:57	777858568
17	Faye	Ouseynou	ousinfaye4@gmail.com	$2y$12$l0Cy.oXhJsrmBBDcNnxsqezzzPP.xnakgh0spfoywN/86KZuVicre	employe	2025-10-13 23:05:13	2025-10-13 23:05:13	774006235
21	dieng	khadim	sowthieka4@gmail.com	$2y$12$ZFAu0nApoWx0viVni6czC.9d.mkJTpsr17Y0d8rnRea6/zpyMH1jK	employe	2025-10-21 16:06:51	2025-10-21 16:06:51	782569485
22	sow	thiaat	thiaat@gmail.com	$2y$12$/ZVkUxvxhvj63RuuNy3OL.2haHX2oVJvkwn0LPpQ/X8/w23BHT5ku	employe	2025-10-21 16:41:11	2025-10-21 16:41:11	782569785
36	Sow	mor talla	talla@gmail.com	$2y$12$wMc51ANkGKY2bh642vVAZuig5p9e8kZtZoiWkQ8dbllGcuoH2KA.6	manager	2025-10-27 20:28:27	2025-10-27 20:28:27	785254973
46	residence Soleil	nnee	fk@gmail.com	$2y$12$CiLlCDULJ2iejt1RUd5p7OMk17CRwIX2dpvxAYqIPGXX/n8X4amvK	manager	2025-10-27 23:01:24	2025-10-27 23:01:24	785649123
\.


--
-- Name: calendrier_absences_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.calendrier_absences_id_seq', 2, true);


--
-- Name: demandes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.demandes_id_seq', 34, true);


--
-- Name: departements_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departements_id_seq', 4, true);


--
-- Name: employes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employes_id_seq', 9, true);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 27, true);


--
-- Name: notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.notifications_id_seq', 49, true);


--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personal_access_tokens_id_seq', 229, true);


--
-- Name: rapports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rapports_id_seq', 20, true);


--
-- Name: types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.types_id_seq', 4, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 46, true);


--
-- Name: calendrier_absences calendrier_absences_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.calendrier_absences
    ADD CONSTRAINT calendrier_absences_pkey PRIMARY KEY (id);


--
-- Name: demandes demandes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.demandes
    ADD CONSTRAINT demandes_pkey PRIMARY KEY (id);


--
-- Name: departements departements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departements
    ADD CONSTRAINT departements_pkey PRIMARY KEY (id);


--
-- Name: employes employes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employes
    ADD CONSTRAINT employes_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- Name: rapports rapports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rapports
    ADD CONSTRAINT rapports_pkey PRIMARY KEY (id);


--
-- Name: types types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.types
    ADD CONSTRAINT types_pkey PRIMARY KEY (id);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_telephone_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_telephone_unique UNIQUE (telephone);


--
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- Name: demandes demandes_calendrier_absence_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.demandes
    ADD CONSTRAINT demandes_calendrier_absence_id_foreign FOREIGN KEY (calendrier_absence_id) REFERENCES public.calendrier_absences(id) ON DELETE SET NULL;


--
-- Name: demandes demandes_employe_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.demandes
    ADD CONSTRAINT demandes_employe_id_foreign FOREIGN KEY (employe_id) REFERENCES public.employes(id) ON DELETE CASCADE;


--
-- Name: demandes demandes_type_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.demandes
    ADD CONSTRAINT demandes_type_id_foreign FOREIGN KEY (type_id) REFERENCES public.types(id) ON DELETE CASCADE;


--
-- Name: departements departements_manager_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departements
    ADD CONSTRAINT departements_manager_id_foreign FOREIGN KEY (manager_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: employes employes_departement_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employes
    ADD CONSTRAINT employes_departement_id_foreign FOREIGN KEY (departement_id) REFERENCES public.departements(id) ON DELETE SET NULL;


--
-- Name: employes employes_employe_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employes
    ADD CONSTRAINT employes_employe_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: notifications notifications_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: rapports rapports_employe_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rapports
    ADD CONSTRAINT rapports_employe_id_foreign FOREIGN KEY (employe_id) REFERENCES public.employes(id) ON DELETE CASCADE;


--
-- Name: rapports rapports_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rapports
    ADD CONSTRAINT rapports_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict 3skWTonTN7kLbymCC3uLmmFrdRXwaCbQYCQzU4o0jyIfBI2PzifaYnyCMQ0jJT6

