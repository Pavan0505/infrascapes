--
-- PostgreSQL database dump
--

-- Dumped from database version 14.19
-- Dumped by pg_dump version 14.13 (Homebrew)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: Role; Type: TYPE; Schema: public; Owner: doadmin
--

CREATE TYPE public."Role" AS ENUM (
    'USER',
    'ADMIN'
);


ALTER TYPE public."Role" OWNER TO doadmin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Brand; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public."Brand" (
    id text NOT NULL,
    name text NOT NULL,
    logo text NOT NULL,
    "lightLogo" text,
    tagline text NOT NULL,
    subtitle text NOT NULL,
    description text NOT NULL,
    "heroImage" text NOT NULL,
    gradient text NOT NULL,
    "accentColor" text NOT NULL,
    "primaryButton" text NOT NULL,
    "primaryButtonLink" text NOT NULL,
    "secondaryButton" text NOT NULL,
    "secondaryButtonLink" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Brand" OWNER TO doadmin;

--
-- Name: Category; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public."Category" (
    id text NOT NULL,
    name text NOT NULL,
    slug text NOT NULL,
    description text NOT NULL,
    image text NOT NULL,
    href text NOT NULL,
    "brandId" text NOT NULL,
    count text,
    subcategories text[],
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Category" OWNER TO doadmin;

--
-- Name: ContactInquiry; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public."ContactInquiry" (
    id text NOT NULL,
    name text NOT NULL,
    company text,
    email text NOT NULL,
    phone text NOT NULL,
    "projectType" text NOT NULL,
    location text,
    budget text,
    timeline text,
    message text,
    source text,
    status text DEFAULT 'NEW'::text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."ContactInquiry" OWNER TO doadmin;

--
-- Name: Product; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public."Product" (
    id text NOT NULL,
    name text NOT NULL,
    slug text NOT NULL,
    "categoryId" text NOT NULL,
    "brandId" text NOT NULL,
    price text NOT NULL,
    image text NOT NULL,
    description text,
    specifications jsonb,
    features text[],
    "inStock" boolean DEFAULT true NOT NULL,
    images text[],
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "brochureUrl" text,
    "subcategoryId" text,
    "displayOrder" integer
);


ALTER TABLE public."Product" OWNER TO doadmin;

--
-- Name: Project; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public."Project" (
    id text NOT NULL,
    name text NOT NULL,
    slug text NOT NULL,
    client text NOT NULL,
    location text NOT NULL,
    area text NOT NULL,
    year text NOT NULL,
    category text NOT NULL,
    description text NOT NULL,
    challenge text NOT NULL,
    solution text NOT NULL,
    impact text NOT NULL,
    "mainImage" text NOT NULL,
    "beforeImage" text,
    "afterImage" text,
    images text[],
    features text[],
    specifications jsonb,
    testimonial text,
    "testimonialAuthor" text,
    featured boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Project" OWNER TO doadmin;

--
-- Name: QuoteRequest; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public."QuoteRequest" (
    id text NOT NULL,
    name text NOT NULL,
    company text,
    email text NOT NULL,
    phone text NOT NULL,
    quantity text,
    message text,
    "productId" text NOT NULL,
    "productName" text NOT NULL,
    status text DEFAULT 'NEW'::text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."QuoteRequest" OWNER TO doadmin;

--
-- Name: Subcategory; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public."Subcategory" (
    id text NOT NULL,
    name text NOT NULL,
    slug text NOT NULL,
    description text,
    "categoryId" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    image text
);


ALTER TABLE public."Subcategory" OWNER TO doadmin;

--
-- Name: User; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public."User" (
    id text NOT NULL,
    email text NOT NULL,
    password text NOT NULL,
    name text,
    role public."Role" DEFAULT 'USER'::public."Role" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."User" OWNER TO doadmin;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO doadmin;

--
-- Data for Name: Brand; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public."Brand" (id, name, logo, "lightLogo", tagline, subtitle, description, "heroImage", gradient, "accentColor", "primaryButton", "primaryButtonLink", "secondaryButton", "secondaryButtonLink", "createdAt", "updatedAt") FROM stdin;
f3b15c93-e018-4b81-b8bd-30911a228b5e	OUTOPIA	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/brands/logos/main/outopia-logo-1758008274430-hbczzwiuxas.webp		Premium Outdoor Living	From elegant seating to exciting shades, we offer comprehensive solutions for every outdoor space	Transform spaces with elegant seating, innovative shades, and contemporary outdoor elements designed for modern lifestyles	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tridasa/4.jpg	from-emerald-600 to-teal-700	text-emerald-600	Explore Outopia Collection	#products	Download Outopia Catalog	/contact	2025-08-08 22:02:45.536	2025-09-16 07:38:44.495
a8b8c04e-8419-4785-af3f-f64e3a6b73e4	PLAY AND FITNESS	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/brands/logos/main/play-and-fitness-logo-01-01-1757999640908-31n48injqs5.webp	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/brands/logos/main/play-and-fitness-logo-1758008345720-squurxo00x.webp	Active Living Solutions	Apart from standard outdoor furniture, we specialize in custom products for waterfront parks, outdoor play areas and Fitness Equipment.	Creating extraordinary outdoor experiences with world-class play equipment, fitness installations, and aquatic adventures	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/2.jpg	from-blue-600 to-indigo-700	text-blue-600	View Projects	/projects	Get Quote	/contact	2025-08-08 22:02:45.791	2025-09-16 07:39:07.719
\.


--
-- Data for Name: Category; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public."Category" (id, name, slug, description, image, href, "brandId", count, subcategories, "createdAt", "updatedAt") FROM stdin;
753eceeb-5ae2-48b1-aad7-f438939d5c61	Outdoor Elements	outdoor-elements	Contemporary outdoor fixtures including planters, dustbins, bollards, and decorative elements	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/40s-infra/1.jpeg	/premium-category/outdoor-elements	f3b15c93-e018-4b81-b8bd-30911a228b5e	35+ Products	{Planters,Dustbins,"Cycle Racks",Bollards,"Lamp Posts"}	2025-08-08 22:03:33.652	2025-08-08 22:03:33.652
211b5207-4c2a-45d8-ade1-b205dc06ec8a	Shades	shades	Innovative shade solutions including pergolas, gazebos, and canopy structures for outdoor comfort	/images/UPDATE-1.jpg.jpeg	/premium-category/shades	f3b15c93-e018-4b81-b8bd-30911a228b5e	25+ Products	{Pergolas,Gazebos,"Canopy Structures","Shade Sails","Umbrella Systems"}	2025-08-08 22:03:33.802	2025-08-08 22:03:33.802
a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	Play Equipment	play-equipment	Safe, engaging play structures designed to inspire imagination and active play	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/2.jpg	/premium-category/play-equipment	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	50+ Products	{"Multi-Play Systems","Swings & Slides","Climbing Structures","Spring Riders & Seesaws","Sand & Water Play"}	2025-08-08 22:03:33.959	2025-08-08 22:03:33.959
812d7488-5f0f-420b-9051-46fbd231408a	Fitness Equipment	fitness-equipment	Professional-grade outdoor gym equipment for public spaces and community wellness	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/botinical-garden/5.jpg	/premium-category/fitness-equipment	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	45+ Products	{"Cardio Stations","Strength Training","Flexibility & Balance","Multi-Station Units","Calisthenics Equipment"}	2025-08-08 22:03:34.119	2025-08-08 22:03:34.119
4aa4e282-a431-4e2e-a27c-350f59185141	Water Park Equipment	water-park-equipment	Exciting aquatic play features and water attractions for unforgettable experiences	https://images.unsplash.com/photo-1472805911884-dc4c5797ee37?q=80&w=2070	/premium-category/water-park-equipment	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	30+ Products	{"Water Slides","Splash Pads","Water Features","Interactive Play Systems","Pool Accessories"}	2025-08-08 22:03:34.277	2025-08-08 22:03:34.277
bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	Seating and Benches	seating-and-benches	Premium seating, tables, and modular solutions designed to transform any outdoor space	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/categories/main/1-1761632681993-nvhfowy383r.webp	/premium-category/seating-and-benches	f3b15c93-e018-4b81-b8bd-30911a228b5e	40+ Products	{"Park Benches","Garden Seating","Modular Seating Systems","Picnic Tables","Outdoor Chairs"}	2025-08-08 22:03:33.396	2025-10-28 06:24:45.08
\.


--
-- Data for Name: ContactInquiry; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public."ContactInquiry" (id, name, company, email, phone, "projectType", location, budget, timeline, message, source, status, "createdAt", "updatedAt") FROM stdin;
8b99745f-8b2e-48af-a520-9d126ac00389	RAM TEJA JAKKA	Tech Arion pvt ltd	info@techarion.com	09550757904	Outdoor Furniture	asdfasdf	₹5-10 Lakhs	1-3 months	kjblknasdf	adsfadsf	CONTACTED	2025-08-09 00:18:05.721	2025-08-09 00:18:52.999
ae5f9601-29f9-4e2d-bd0d-31539ea5ce85	RAM TEJA JAKKA	Tech Arion pvt ltd	info@techarion.com	09550757904	Fitness Equipment	dafgvdv	Under ₹5 Lakhs	1-3 months	adsfadsf	asdf	CONTACTED	2025-08-09 05:04:54.646	2025-08-09 05:07:22.813
66353b32-1be8-4817-b030-0879fc28ba6d	Sudheer	Tech Arion pvt ltd	sudheer@techarion.com	09182436313	Playground Equipment	GREATER RICHMOND CONVENTION CENTER	₹10-25 Lakhs	1-3 months	i want tables can you please call me asap	google	NEW	2025-08-09 05:07:11.655	2025-08-14 11:16:47.616
3c1f0a15-e7f2-45e6-9f93-54840c5bc09b	Infrascapes Factory	Infrascapes llp	vijay@infrascapes.in	09866073900	Outdoor Furniture	hyderabad	Under ₹5 Lakhs	Immediate (Within 1 month)	hello i want to know more	\N	IN_PROGRESS	2025-08-14 11:17:15.399	2025-08-14 11:18:30.863
\.


--
-- Data for Name: Product; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public."Product" (id, name, slug, "categoryId", "brandId", price, image, description, specifications, features, "inStock", images, "createdAt", "updatedAt", "brochureUrl", "subcategoryId", "displayOrder") FROM stdin;
d5c97e35-ed9c-4888-8581-912a5a429f68	Integrated Planter	planter-01	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹25,000	https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=600&h=400&fit=crop	Modern planter with built-in irrigation system	{"weight": "45 kg", "material": "Corten steel", "warranty": "5 years", "dimensions": "1000mm x 1000mm x 600mm"}	{}	t	{https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=600&h=400&fit=crop}	2025-08-08 22:03:35.81	2025-10-09 08:15:28.054	\N	\N	2
8effec62-0a5c-477a-b98b-854d94cf388a	Large Square Planter	planter-02	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹32,000	https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=600&h=400&fit=crop	Contemporary square planter for trees	{"weight": "38 kg", "material": "Fiberglass", "warranty": "6 years", "dimensions": "1200mm x 1200mm x 800mm"}	{}	t	{https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=600&h=400&fit=crop}	2025-08-08 22:03:36.267	2025-10-09 08:15:28.054	\N	\N	5
87b8f971-ea37-4532-a1e2-c529dbacfbb0	Victorian Style Lamp Post	lamp-post-01	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹68,000	https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=600&h=400&fit=crop	Classic design lamp post with modern LED	{}	{}	t	{}	2025-08-08 22:03:36.572	2025-10-09 08:15:28.054	\N	\N	6
0e29d0d5-31a6-4e4e-9e69-f4bd1795c5be	LED Illuminated Bollard	bollard-01	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹15,000	https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=600&h=400&fit=crop	Solar-powered LED bollard for pathways	{}	{}	t	{https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=600&h=400&fit=crop}	2025-08-08 22:03:36.42	2025-10-09 08:15:28.054		\N	7
fd296134-8e16-493e-8287-9b9db8bd6ca4	DUSTBIN	dustbin	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/dustbin-render-image-min-1756466147636-7j0ukjwbr.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/bin---02-min-1756466196609-2wmwxcykn4e.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/bin---01-min-1756466196208-b2x2ywqbgoq.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/bin---03-min-1756466196012-6ziu0duth6.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/bin---04-min-1756466196423-qdhq955fhx.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/dustbin-render-image-min-1756466226217-4rm4omjmnhi.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/dustbin-render-image--1--min-1756466226118-i0885d11i97.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/dustbin-render-image--2--min-1756466225607-j33kl133uim.webp}	2025-08-29 11:17:20.318	2025-10-09 08:15:28.054		\N	12
117dc5b3-4e03-45b1-9869-b9ec1f8ef9fc	Contemporary Metal Bench	bench-03	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹42,000	https://images.unsplash.com/photo-1490312278390-ab64016e0aa9?w=600&h=400&fit=crop	Sleek metal bench for modern spaces	{"weight": "48 kg", "material": "Stainless steel", "warranty": "8 years", "dimensions": "1600mm x 450mm x 750mm"}	{}	t	{https://images.unsplash.com/photo-1490312278390-ab64016e0aa9?w=600&h=400&fit=crop}	2025-08-08 22:03:35.195	2025-10-30 10:26:34.381	\N	\N	23
6e9d85f1-8d75-4a75-81c3-053c731ea821	Adjustable Sun Lounger	lounger-01	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹58,000	https://images.unsplash.com/photo-1519225421980-715cb0215aed?w=600&h=400&fit=crop	Reclining sun lounger with multiple positions	{"weight": "22 kg", "material": "Aluminum frame & Textilene fabric", "warranty": "4 years", "dimensions": "2000mm x 700mm x 300-900mm"}	{}	t	{https://images.unsplash.com/photo-1519225421980-715cb0215aed?w=600&h=400&fit=crop}	2025-08-08 22:03:35.658	2025-10-30 10:26:34.381		\N	19
ff865b35-dff6-4273-8913-3d8cbf4417a8	Round Dining Table	table-02	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹72,000	https://images.unsplash.com/photo-1581428982868-e410dd047a90?w=600&h=400&fit=crop	Circular outdoor dining table for 6 people	{"weight": "95 kg", "material": "Aluminum & Glass top", "warranty": "6 years", "dimensions": "1500mm diameter x 750mm height"}	{}	t	{https://images.unsplash.com/photo-1581428982868-e410dd047a90?w=600&h=400&fit=crop}	2025-08-08 22:03:35.348	2025-10-30 10:26:34.381	\N	\N	24
a2e6d95a-64e6-4639-a2bf-999d014e8151	Triple Compartment Recycling Bin	dustbin-02	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹28,000	https://images.unsplash.com/photo-1563725911583-7d108f720483?w=600&h=400&fit=crop	Three-section recycling station	{"weight": "45 kg", "material": "Powder-coated steel", "warranty": "7 years", "dimensions": "1200mm x 400mm x 900mm"}	{}	t	{https://images.unsplash.com/photo-1563725911583-7d108f720483?w=600&h=400&fit=crop}	2025-08-08 22:03:36.725	2025-10-09 08:15:28.054	\N	\N	8
50a2c566-5f68-485c-b51b-1bc402a16c37	SPORT FLOORING	sport-flooring	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/sport-flooring-min-1756465786538-s8r7oobjot.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/sport-flooring-min-1756465798521-31jx5wo1c0v.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/sport-flooring--1--min-1756465798508-zvm04dtay5b.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/sport-flooring--2--min-1756465798624-nflg60zlk3c.webp}	2025-08-29 11:10:19.985	2025-10-09 08:15:28.054		\N	9
c4b66508-6ac5-42cc-83ac-a9af5404fcad	PALLET SEATING DANGLE	pallet-seating-dangle	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/pallet-seating-on-site-image--1---1--1756467996415-vc64zlimh7.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761806303220-lh30obc1di.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761806303296-opvwj0rvewf.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761806303092-zwht1pvi1h.webp}	2025-08-29 11:47:40.082	2025-10-30 10:26:34.381		\N	8
f95f09af-0e69-4f5b-b8f5-c603c1408dff	CAR PORT	car-port	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/car-port-min--1---1--1756472657716-lfyrqb15ta.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/car-port-min--1---1--1756472662744-vbwipirg2vo.webp}	2025-08-29 13:04:29.372	2025-10-30 12:03:15.245		\N	11
7b392f21-81cb-45dd-86cf-0599805c75e6	Adventure Slide System	slide-01	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	₹85,000	https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&h=400&fit=crop	Multi-level slide system with safety features	{"color": "", "weight": "180 kg", "capacity": "", "material": "HDPE & galvanized steel", "warranty": "10 years", "dimensions": "3000mm x 2000mm x 2500mm"}	{}	t	{https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&h=400&fit=crop}	2025-08-08 22:03:37.182	2025-10-07 06:57:19.9		\N	1
7f60c2d6-7960-43aa-abe7-029416dd8dff	BIG PLAY-GROUND	big-play-ground	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/big-play-ground--2---1--1756476096210-ar7vg05tgyr.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/big-play-ground--3---1--1756476136224-ibua327jpn.webp}	2025-08-29 14:02:27.15	2025-10-07 06:57:19.9		\N	2
d2adaa76-76fb-419a-b592-ed0a123520d3	Double Wave Slide	slide-02	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	₹92,000	https://images.unsplash.com/photo-1575783970733-1aaedde1db74?w=600&h=400&fit=crop	Dual-lane wave slide for exciting play	{"color": "", "weight": "220 kg", "capacity": "", "material": "HDPE with steel support", "warranty": "10 years", "dimensions": "4000mm x 2500mm x 2800mm"}	{}	t	{https://images.unsplash.com/photo-1575783970733-1aaedde1db74?w=600&h=400&fit=crop}	2025-08-08 22:03:37.792	2025-10-07 06:57:19.9		\N	3
fb330952-7c1a-477a-b16f-b385b5264d35	LAMPS	lamps	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/shade-with-lamp-render-image-min--2--1756466082552-imb7jpg6vzo.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/lamp---02-min-1756466099834-ryxn0eks1s.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/lamp---01--min-1756466099807-z1cq0rp17i.webp}	2025-08-29 11:15:10.576	2025-10-09 08:15:28.054		\N	11
0c073cbf-3d0d-436b-9789-427eef9f86f5	DECKING & CLADDING	decking-&-cladding	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/decking--1--min-1756466292116-mwwszy9gqib.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/cladding-min-1756466305921-uwz2ex98c8o.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/decking-min-1756466305716-d7a3pe6n9x.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/decking--1--min-1756466305820-7xjrr1j7jno.webp}	2025-08-29 11:18:33.523	2025-10-09 08:15:28.054		\N	13
7718690b-5c91-49c5-b159-3650ac0fd296	SMALL PLAYGROUND	small-playground	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/small-playground-1756476242209-fbgof01oqf.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/small-playground-1756476245917-x4fumlrqked.webp}	2025-08-29 14:04:15.84	2025-10-07 06:57:19.9		\N	4
e029c952-85ab-47e9-86ac-c8a26b796afa	BOLLARD AND LAMPOST	bollard-and-lampost	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/bollard-render-image--1--min-1756466382331-663nlwutnr.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/lampost--1--min-1756466443814-yon7du82l6f.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/light-bollard-min-1756466444514-nk9gtqosws.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/bollard-min-1756466444639-f8azpz0059.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/lampost-render-image-min-1756466489023-h0vn02rbh49.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/light-bollard-render-image-min-1756466501949-2s0rt4u0enm.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/bollard-render-image--1--min-1756466515111-v9m4vu34i5p.webp}	2025-08-29 11:22:05.83	2025-10-09 08:15:28.054		\N	14
aed6dbed-504b-40fe-9d16-cd2aeffdd7d7	LOOP BENCH	loop-bench	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/loop-render-image--2--1756468234347-83sst5a0zol.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761810719301-ehxnog8uaew.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761810719503-yh8stdr4fmc.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761810719098-60cz4219sco.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761810719396-u7ej0d2m07g.webp}	2025-08-29 11:51:17.005	2025-10-30 10:26:34.381		\N	12
898ac974-083e-4198-9295-f8acb9678cdd	BUS SHELTER	bus-shelter	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/bus-shelter-min--1---1--1756472688149-rghpesyl7ms.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/bus-shelter-min--1---1--1756472693146-txd5z1hn32.webp}	2025-08-29 13:05:07.604	2025-10-30 12:03:15.245		\N	13
568669ec-67ed-4374-9edc-2dc611b8d56a	Ergonomic Garden Chair	garden-chair-01	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹25,000	https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=600&h=400&fit=crop	Comfortable outdoor chair with ergonomic design	{}	{}	f	{}	2025-08-08 22:03:34.89	2025-10-30 10:26:34.381	\N	\N	21
205dbd7b-8dc2-4ba7-8541-e9909c823663	Classic Wooden Bench	bench-02	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹38,000	https://images.unsplash.com/photo-1519947486511-46149fa0a254?w=600&h=400&fit=crop	Traditional wooden bench with modern durability	{"weight": "55 kg", "material": "Treated hardwood", "warranty": "5 years", "dimensions": "1500mm x 500mm x 800mm"}	{}	t	{https://images.unsplash.com/photo-1519947486511-46149fa0a254?w=600&h=400&fit=crop}	2025-08-08 22:03:35.043	2025-10-30 10:26:34.381	\N	\N	22
a9c83882-bd47-40ac-b545-16e6fe8b00ff	STEAD BENCH GROUT	stead-bench-grout	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/sd---01---with-backrest----1--min-1756467169031-1f771js3xnh.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761808930679-a4t2zxnjvhn.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-06-1761808932380-uv8kpo6rl5f.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-07-1761808932486-fy1cnww9jd.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-08-1761808932579-d7ci0rx67z9.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-09-1761808932789-2vzk8uitl7u.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-10-1761808932984-5l9khd7duj.webp}	2025-08-29 11:33:25.58	2025-10-30 10:26:34.381		\N	11
006b1e91-4cca-4575-91ad-1889f260ef4b	LAZE	laze	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/img-20230909-130000--1---1--1756468358327-tsd6je726mg.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761819990992-mmci07m49x.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761819991002-mnqgi79vu.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761819991116-flm8margf6v.webp}	2025-08-29 11:54:11.63	2025-10-30 10:26:34.381		\N	18
9db1826b-8321-4025-ab4c-80d7d711d376	PLANTER	planter	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/planter-image--2--min-1756465873028-3edf66njd15.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/pl---02-1756465896440-nts7t7te18c.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/pl---03-1756465907438-c1d6n4mrpl.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/pl---01-1756465914351-fsfot3zoa44.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/planter-image--1--min-1756465923829-ptunwl4tmso.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/planter-image--2--min-1756465924736-6kqv6e56vsw.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/planter-image-min-1756465924008-07g5n5p7k4bg.webp}	2025-08-29 11:12:18.886	2025-10-09 08:15:28.054		\N	10
f4e404aa-ee55-474a-acae-71abb54ec64a	STEAD MODERN	stead-modern	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/stead-modern-1756472805032-f36ave1gsfl.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761824991621-f0sj8wpl7g.webp}	2025-08-29 13:07:02.707	2025-10-30 12:03:15.245		\N	3
98c08e81-a1ac-4751-b02e-37e150e9f685	EVOKE BENCH ( CURVE )	evoke-bench-(-curve-)	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/evoke-curve-render-image--1---1---1--1756468726124-cmv2ex9ort.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761638350692-s42fzdo0h09.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761638350593-5fqy3glumd.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761638349894-y744aghmzgf.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761638350702-20pwa6g5443.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761638351796-bwvkf9pgytp.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-06-1761638351898-0k43vcqh4afa.webp}	2025-08-29 12:03:07.561	2025-10-30 10:26:34.381		\N	3
9feb5763-55e4-4a0e-ad9d-7e4f88891b37	PICNIC BENCH	picnic-bench	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/picnic-bench-render-image--1---1---1--1756467804355-ntjec9nlpkd.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761816578208-r7p8fu0nf7h.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761816578492-0mcticd3glpg.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761816578399-vthx8w0vmvd.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761816578499-mmp6bofylzo.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761816579403-81qmfz3e715.webp}	2025-08-29 11:43:59.628	2025-10-30 10:26:34.381		\N	14
2b7052f6-2363-475a-b4f8-0ac43db26d1b	STEAD CLASSIC	stead-classic	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/stead-classic--1---1---1--1756472976243-spkcnu9ddk.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761822136737-rqsxdyhflg.webp}	2025-08-29 13:09:48.112	2025-10-30 12:03:15.245		\N	1
da85d011-858a-4eb8-a272-7c3d40b4a128	STEAD CONTEMPORARY	stead-contemporary	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/1-02-1761824944540-69bo8sxdl8o.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761824913709-i6bvaaeml4.webp}	2025-08-29 13:08:17.169	2025-10-30 12:03:15.245		\N	2
eb872d01-5313-4028-a38a-1cf53866bd38	EVOKE BENCH ( STRAIGHT )	evoke-bench-(-straight-)	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/evoke-straight-compressed-1761632810104-qbos5t1gwa.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761637320400-6kx9cht0cqd.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761637321006-ugbwa0yxtqg.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761637320899-cfvujdae44.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761637320600-7d0a47k37ur.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761637322696-d6rpyh5p7hb.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-06-1761637322907-yerb7u6l5b.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-07-1761637323002-r6irm3ggix.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-08-1761637323198-6zzkxwonyv8.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-09-1761637324893-cdk7f5y2r1.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-10-1761637325395-0xlbzndzjtbl.webp}	2025-08-29 12:06:03.451	2025-10-30 10:26:34.381		\N	1
d2efc797-43b1-46ac-bb34-6061cb542b9a	QUAD BENCH ( CURVE )	quad-bench-(-curve-)	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/quad-curve-bench--1--1756467324982-d41pliwetkn.webp		{"color": "-", "weight": "-", "capacity": "-", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761803169303-6hn9ke8ls4a.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761803169898-99hkpuf7g9d.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761803169792-mc31tf52or.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761803169599-vp6430vnidf.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761803171004-rw81x71h43.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-06-1761803171202-dkxenrxvz44.webp}	2025-08-29 11:35:53.198	2025-10-30 10:26:34.381		\N	5
68adb446-9661-4ba6-b2fc-8e333bfaff16	IN - STEAD CLASSIC	in---stead-classic	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/instead-classic--1---1---1--1756473110016-uflpwxo6tzk.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761825007817-lmgd9i499a9.webp}	2025-08-29 13:12:03.167	2025-10-30 12:03:15.245		\N	4
6d956ce6-e092-49a0-b170-269fdff09384	IN - STEAD MODERN	in---stead-modern	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/in---stead-modern-1756473033740-swlwqsh7jm.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-06-1761825100612-t6w2p53ocqb.webp}	2025-08-29 13:10:50.957	2025-10-30 12:03:15.245		\N	6
758cab90-d40b-4cd1-ba2c-df2f43d6fecf	BAMBOO MAT CEILING	bamboo-mat-ceiling	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/pergola-with-bamboo-mat-min-minu9u--2--1761631632801-xkt41ltyax9.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-07----06-1761825791300-j5lamjm3rb.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-07-1761825791197-dmr86cpozt.webp}	2025-08-29 13:14:02.436	2025-10-30 12:03:15.245		\N	7
ff4c5156-b604-465f-8daa-454ce2281ebc	TREE-SURROUND	tree-surround	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/tree-surround-site-image--1---1--1756466727913-rffb5q13sy.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761818907991-e6f6z0573ys.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761818908303-ubm3wsy0hxp.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761818907499-nuaudq7mg9.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761818908207-wan73ojliyk.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761818909392-wol6f8d5uqr.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-06-1761818909409-efzor7s6rjs.webp}	2025-08-29 11:27:51.786	2025-10-30 10:26:34.381		\N	16
e1334dda-bd8a-4700-ae11-9f12f590d99c	IN - STEAD CONTEMPORARY	in---stead-contemporary	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/in---stead-contemporary--1---1---1--1756473075036-metlu40ni2.webp		{"color": "", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761825032732-ozad607jo28.webp}	2025-08-29 13:11:28.122	2025-10-30 12:03:15.245		\N	5
07bc4bea-3ddd-48e2-b21f-fff177713807	CHAISE	chaise	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/chair-render-image-min--2--1756469449932-mtjcgbzcsoc.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761819319399-cnabh1oeyfa.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761819320108-hpih7tbifkb.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761819320100-lrthnkg7xb.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761819319800-d646i88esqb.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761819320918-m2nngwbkqvm.webp}	2025-08-29 12:11:39.902	2025-10-30 10:26:34.381		\N	17
02780950-a22b-485a-bdff-d85c664877ae	Stackable Chair Set (4)	chair-set-01	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹48,000	https://images.unsplash.com/photo-1549637642-90187f64f420?w=600&h=400&fit=crop	Set of 4 stackable outdoor chairs	{"weight": "6 kg per chair", "material": "Polypropylene", "warranty": "3 years", "dimensions": "550mm x 500mm x 850mm each"}	{}	t	{https://images.unsplash.com/photo-1549637642-90187f64f420?w=600&h=400&fit=crop}	2025-08-08 22:03:35.505	2025-10-30 10:26:34.381		\N	20
aab89363-007a-4b7f-8c06-3683951523ca	QUAD BENCH ( STRAIGHT )	quad-bench-(-straight-)	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/quad-bench-render-image--3---1--1756467405647-yyogehdrw4.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761802483493-zhk7git8dxo.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761802483707-m9j764nxpdi.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761802482902-620qfpp2j1k.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761802483111-ujj4ofurqfh.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761802485393-0uzx6sfjfp.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-06-1761802485495-fcviy1xa1d.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-07-1761802485816-nm8r22x9tms.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-08-1761802485700-vk7q596p6ae.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-09-1761802487392-7es89yq9dbt.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-10-1761802487797-son2verhb7.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-11-1761802487607-ucat6u3e8cs.webp}	2025-08-29 11:41:07.859	2025-10-30 10:26:34.381		\N	4
a6f8aee0-3036-49d9-9b06-7941a7f688ec	BELVEDERE	belvedere	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/belvedere--1--min-1756473154723-mdmnvo7fko9.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/belvedere--1--min-1756473162124-gau2ijyhvc.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/belvedere-min-1756473161721-gse0y7pilcm.webp}	2025-08-29 13:12:52.792	2025-10-30 12:03:15.245		\N	8
81b1a47a-240f-4001-add7-b606d7a9ff1f	LOUVER	louver	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/louver--1---1---1--1756473269544-4338qff8694.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/louver--1---1---1--1756473274533-uxcq5msc6th.webp}	2025-08-29 13:14:48.512	2025-10-30 12:03:15.245		\N	10
a34e8319-9b1c-49a2-b3bd-5cd94d482ba2	EVOKE PLUS- STAINLESS SEATING	evoke-plus--stainless-seating	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/evoke-plus-stainless-seating-compressed-1761540503209-rgrk5fpj1gi.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-01-1761728534398-rd6xqd41pss.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-02-1761728534107-4nps1q2i0zs.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-03-1761728534292-v81zgl8eno.webp}	2025-08-29 12:10:00.502	2025-10-30 10:26:34.381		\N	2
52deb48a-4dda-4ec9-bc02-7e53fda88847	STEAD BENCH CLASSIC	stead-bench-classic	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/st---01--2--min-1756467024307-sk652cm24jq.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761808766606-x9i1854hsk.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761808766292-fmtpq1rvnmu.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761808766506-iti9x2zqsh.webp}	2025-08-29 11:31:17.026	2025-10-30 10:26:34.381		\N	10
225139b5-dffb-4d81-bf27-2031f6a12e6f	FOLIO BENCH	folio-bench	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/fl---01---with-perforated-backrest---min-1756468548416-9fhmlfjcm6.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761811408079-f20y2g8ah9o.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761811409287-5c96gg0iu87.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761811409393-kbb1y2a5tg.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761811409487-n3k4xeh9eda.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761811410281-461aqstxsa7.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-06-1761811410785-odjvixcpqed.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-07-1761811410987-t5c93f9507f.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-08-1761811410589-csa66ocebr.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-09-1761811412484-s8hqdawlfsn.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-10-1761811412881-63jmy8cr47n.webp}	2025-08-29 11:57:35.866	2025-10-30 10:26:34.381		\N	13
11052ee6-4184-453a-984d-883020b4aee8	Dual Compartment Dustbin	dustbin-01	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹18,000	https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&h=400&fit=crop	Segregated waste collection system for public spaces	{"weight": "25 kg", "material": "Stainless steel", "warranty": "5 years", "dimensions": "450mm x 450mm x 900mm"}	{}	t	{https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&h=400&fit=crop}	2025-08-08 22:03:35.962	2025-10-09 08:15:28.054	\N	\N	3
30dce08b-a89d-4035-8270-b2c82e79b4ad	Wave Cycle Rack	cycle-rack-01	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	₹35,000	https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&h=400&fit=crop	Artistic cycle parking solution for 6 bicycles	{"weight": "50 kg", "material": "Galvanized steel", "warranty": "10 years", "dimensions": "2000mm x 800mm x 850mm"}	{}	t	{https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&h=400&fit=crop}	2025-08-08 22:03:36.115	2025-10-09 08:15:28.054	\N	\N	4
a04b4e18-f614-43c1-88d0-4128e83fefb9	PLAY-GROUND 	play-ground-	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/playground-01-min-1756476472823-dlc3nt9604l.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/playground-01-min-1756476498751-3gcuurr4359.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/playground-03-min-1756476517318-028id2etk6nl.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/playground-02-min-1756476586732-ie7vtgp8ccc.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/playground-04-min-1756476586713-nrucqz27wy.webp}	2025-08-29 14:09:54.582	2025-10-07 06:57:19.9		39e2b69e-ba5f-4b8d-9263-3d80893d36f1	5
f59042ee-7504-4c14-8a11-8c096b0ca36b	GAZEBO	gazebo	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/shade-min-1756473348813-i0xymu17wz8.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/gazebo--3--min-1756473358211-odeqbr9986.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/shade-min-1756473363657-kwerrj3i2c.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/gazebo--1--min-1756473369014-tpzqf6pkl7j.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/gazebo--2--min-1756473375660-179f3jyxo8f.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/gazebo-1756473381410-x3ie3prs1o.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/gazebo-min-1756473386445-fzolt27uq7f.webp}	2025-08-29 13:16:34.318	2025-10-30 12:03:15.245		\N	9
880b27bf-cc23-42dd-bd94-ba66917041e6	WOODEN FITNESS EQUIPMENT	wooden-fitness-equipment	812d7488-5f0f-420b-9051-46fbd231408a	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/wooden-fitness-01-1756475597719-uv3zld3137.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/wooden-fitness-02-1756475620637-33sw1pn5ejg.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/wooden-fitness-01-1756475620608-tb5814m5l0j.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/wooden-fitness-02-min-1756475652323-3mof75nnhju.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/wooden-fitness-01-min-1756475652308-we111ipn0f.webp}	2025-08-29 13:54:51.726	2025-08-29 13:54:51.726		\N	\N
a57f3fc0-bb78-4588-a697-0d5800832d8e	ATHLETE BENCH	athlete-bench	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/athlete-bench-image-min-min--2--1756469835410-9ja3u2bkjx.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761818287495-0fdj72k52u7p.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761818287613-kt51wamqb47.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761818287606-ulp1yhqjhu9.webp}	2025-08-29 12:18:20.504	2025-10-30 10:26:34.381		\N	15
8c982766-0088-412e-8515-af2317885237	STAKE LIGHT BOLLARDS	stake-light-bollards	753eceeb-5ae2-48b1-aad7-f438939d5c61	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/shade-with-lamp-render-image-min--2--1756465623555-1k7pu0rxrt8.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/stake---01-min-1756465684518-xahyyuhrfu.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/stake---02-min-1756465684526-0ad5it2eijz6.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/stake---03-min-1756465684506-7cmyw8skoyf.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/stake---04-min-1756465684619-lgz7ryc7i8.webp}	2025-08-29 11:08:35.909	2025-10-09 08:15:28.054		\N	1
76bd6070-0b39-4764-a3c5-1289685d917d	SHELTER	shelter	211b5207-4c2a-45d8-ade1-b205dc06ec8a	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/shelter-min-1756472622740-e86v9bwqnhf.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/shelter-min-1756472628631-d2cmregwdj.webp}	2025-08-29 13:03:55.592	2025-10-30 12:03:15.245		\N	12
a5108024-aa60-435d-b1ca-90e49fd0d427	STANDARD FITNESS	standard-fitness	812d7488-5f0f-420b-9051-46fbd231408a	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/fitness-equipment-01-1756475756646-cbczlr9vbru.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/fitness-equipment-01-min-1756475806050-3t7tfvel0kx.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/fitness-equipment-02-min--1--1756475814854-27k7y7cliw1j.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/fitness-equipment-03-min-1756475844419-axke5nbc9el.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/fitness-equipment-04-min--1---1--1756475916362-6q1xwi7f85x.webp}	2025-08-29 13:58:46.19	2025-08-29 13:58:46.19		\N	\N
32fe3794-a809-41ca-8358-d7e20dd91a4c	SINGLE PLAY EQUIPMENT	single-play-equipment	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	a8b8c04e-8419-4785-af3f-f64e3a6b73e4	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/play-equipment-1-min-1756476398322-9u5omuijyae.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/play-equipment-2-min-1756476417712-rh3c9qa8ufg.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/play-equipment-1-min-1756476417807-67q2yh9y0zu.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/play-equipment-3-min-1756476427822-kb38cqw1k2.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/play-equipment-4-min-1756476427919-3zw193y7p1a.webp}	2025-08-29 14:07:17.558	2025-10-07 06:57:19.9		\N	6
43027115-7190-4065-b7a7-64fbcffc6e1d	ALLURE BENCH	allure-bench	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/allure-bench-1761804287006-8q2dtenrbis.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761804213093-0d9bbo0g5n9u.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761804212691-c6rs61qorii.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761804212799-w0gevnzqbjb.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761804210694-7tsnbz6m4xn.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761804213105-qkxc1d4mnuf.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-06-1761804213794-9pxpv7i9uss.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-07-1761804213392-lrn0aoj1yh.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-08-1761804213402-3opj8ef2vrq.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-09-1761804215099-doxuzsaap2.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-10-1761804215396-cfbrrmp4db.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-11-1761804215800-xr6s15v51rf.webp}	2025-08-29 12:21:51.886	2025-10-30 10:26:34.381		\N	6
38b5dd34-6588-41fd-bd2a-7857a619b852	BOHEMIAN BENCH	bohemian-bench	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/bohemian-render-image-min--2--1756469681845-jwxpm6p4qo.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-01-1761804819701-bexs5020r5n.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-02-1761804819505-wyxy4u8d14q.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-03-1761804819395-fo2ochui8bl.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-04-1761804819693-xsogjoaeu3n.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-05-1761804821092-f73thbcfn8r.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-06-1761804821120-a969q2u9xka.webp}	2025-08-29 12:15:24.183	2025-10-30 10:26:34.381		\N	7
d336e9a0-357d-4da8-806c-c89e5d2cc714	PALLET SEATING PERCH	pallet-seating-perch	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	f3b15c93-e018-4b81-b8bd-30911a228b5e	00	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/main/perch--2--1761806659531-0ts57ewq8wj9.webp		{"color": "-", "weight": "-", "capacity": "", "material": "-", "warranty": "3", "dimensions": "-"}	{}	t	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-07-1761806379811-afc8rthmvo4.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-08-1761806379792-zc51vsnftwq.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/products/gallery/1-09-1761806379805-2kh00vw2lvn.webp}	2025-08-29 11:45:43.561	2025-10-30 10:26:34.381		\N	9
\.


--
-- Data for Name: Project; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public."Project" (id, name, slug, client, location, area, year, category, description, challenge, solution, impact, "mainImage", "beforeImage", "afterImage", images, features, specifications, testimonial, "testimonialAuthor", featured, "createdAt", "updatedAt") FROM stdin;
fa111c77-ae03-492a-9625-68ba9f0bb770	EIPL Square Commercial Complex	eipl	EIPL Developers	Bangalore	3 months	2021	Commercial Spaces	Modern outdoor amenities for a premium commercial complex focusing on employee wellness and visitor experience.	Designing versatile outdoor spaces that serve both corporate employees during work hours and public visitors during weekends.	We created flexible zones with modular equipment that can accommodate different user groups, including fitness areas, relaxation zones, and interactive installations.	Corporate wellness equipment, Outdoor seating solutions, Interactive art installations, Shade structures, Landscaping elements	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/eipl/1.jpg	\N	\N	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/eipl/2.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/eipl/3.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/eipl/4.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/eipl/5.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/eipl/6.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/eipl/7.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/eipl/8.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/eipl/9.jpg}	{"Corporate wellness equipment","Outdoor seating solutions","Interactive art installations","Shade structures","Landscaping elements"}	\N	\N	\N	f	2025-08-08 22:03:40.506	2025-08-08 23:02:00.315
d7b2d8e6-e2b8-4f32-8471-2dae19f6de8c	Muppa Melody Residential Township	muppa-melody	Muppa Projects	Hyderabad	4 months	2023	Residential Community	Premium outdoor amenities for a luxury residential township emphasizing wellness and community interaction.	Creating distinct recreational zones within a large township while maintaining visual cohesion and premium aesthetics.	We developed themed zones connected by a central design language, featuring premium materials and smart equipment placement for optimal flow and usage.	Themed play areas, Yoga and meditation deck, Outdoor gym equipment, Senior citizen corners, Adventure play zone	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/1.JPG	\N	\N	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/2.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/3.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/4.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/5.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/6.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/7.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/8.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/muppa-melody/9.jpg}	{"Themed play areas","Yoga and meditation deck","Outdoor gym equipment","Senior citizen corners","Adventure play zone"}	\N	\N	\N	f	2025-08-08 22:03:40.811	2025-08-08 23:02:00.376
49f725ea-aafa-4ca5-859b-538314d33d3f	My Home Avatar Luxury Apartments	my-home-avatar	My Home Constructions	Hyderabad	5 months	2021	Premium Residential	Ultra-premium outdoor amenities befitting a luxury residential development with focus on exclusivity and sophistication.	Delivering world-class recreational facilities that match the premium positioning of the property while ensuring child safety.	We curated premium imported equipment with sophisticated design aesthetics, incorporating smart features and sustainable materials throughout.	Designer playground, Luxury fitness pavilion, Water play features, Sculpture garden furniture, Rooftop recreation deck	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-avatar/1.JPG	\N	\N	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-avatar/2.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-avatar/3.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-avatar/4.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-avatar/5.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-avatar/6.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-avatar/7.JPG}	{"Designer playground","Luxury fitness pavilion","Water play features","Sculpture garden furniture","Rooftop recreation deck"}	\N	\N	\N	f	2025-08-08 22:03:40.963	2025-08-08 23:02:00.408
d86919f9-5d0b-4ead-94e0-01dfd9a35b06	KOTHWALGUDA	kothwalguda	GHMC	HYDERABAD	2000	2022	Public Parks	INFRASCAPES	INFRASCAPES	INFRASCAPES		https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/projects/main/whatsapp-image-2024-07-13-at-6-1757922756832-sckyxctnaf.webp			{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/projects/gallery/whatsapp-image-2024-07-13-at-6-1757921818014-gb450nkhxcp.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/projects/gallery/whatsappimage2024-07-13at6-1757921827715-9yehj934b4o.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/projects/gallery/img-20250407-173419--1--1757921835333-qo41bvioxg9.webp,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/projects/gallery/img-20250407-175752--1--1757921842345-zeam9uuj7vn.webp}	{}	{}	INFRASCAPES	INFRASCAPES	f	2025-08-08 22:03:40.657	2025-09-15 08:48:33.797
7b0ef558-1d13-4bbb-8d04-3d55e544896c	My Home Mangala Residential Project	my-home-mangala	My Home Constructions	Hyderabad	4 months	2023	Residential Community	Family-focused outdoor amenities for a mid-segment residential project emphasizing safety and inclusive design.	Creating engaging recreational spaces for families with varying budgets while maintaining quality and safety standards.	We selected durable, value-engineered equipment that doesn't compromise on safety or play value, with inclusive design features for children of all abilities.	Inclusive playground, Family fitness zone, Toddler play area, Basketball court, Community pavilion	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-mangala/1.jpg	\N	\N	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-mangala/2.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-mangala/3.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-mangala/4.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-mangala/5.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-mangala/6.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-mangala/7.jpg}	{"Inclusive playground","Family fitness zone","Toddler play area","Basketball court","Community pavilion"}	\N	\N	\N	f	2025-08-08 22:03:41.267	2025-08-08 23:02:00.472
ca780d76-4193-4fe3-9f72-917b0459ba01	Phoenix Aquila Business Park	phoenix-aquila	Phoenix Mills	Hyderabad	6 months	2021	Corporate Campus	State-of-the-art outdoor wellness and recreational facilities for a premium IT business park.	Creating world-class amenities that promote employee wellness while reflecting the corporate brand's premium positioning.	We designed futuristic fitness installations and relaxation zones with smart technology integration, creating Instagram-worthy spaces that enhance corporate culture.	Smart fitness equipment, Zen gardens, Outdoor collaboration spaces, Running track amenities, Tech-integrated play areas	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/phoenix-aquila/1.png	\N	\N	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/phoenix-aquila/2.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/phoenix-aquila/3.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/phoenix-aquila/4.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/phoenix-aquila/6.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/phoenix-aquila/7.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/phoenix-aquila/8.jpg}	{"Smart fitness equipment","Zen gardens","Outdoor collaboration spaces","Running track amenities","Tech-integrated play areas"}	\N	\N	\N	f	2025-08-08 22:03:41.42	2025-08-08 23:02:00.503
f2ecfab2-2580-4457-9dd4-f3e886acf21e	Ramky One Galaxia Township	ramky	Ramky Estates	Hyderabad	8 months	2022	Residential Communities	Comprehensive outdoor infrastructure for a large integrated township serving 2000+ families.	Developing diverse recreational facilities across multiple zones while maintaining consistent quality and creating distinct neighborhood identities.	We created themed recreational clusters with unique identities while maintaining overall design coherence through consistent materials and color schemes.	Multiple playgrounds, Central sports complex, Neighborhood fitness pods, Adventure park, Amphitheater seating	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/ramky/1.jpg			{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/ramky/2.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/ramky/3.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/ramky/4.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/ramky/5.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/ramky/6.jpeg}	{"Multiple playgrounds","Central sports complex","Neighborhood fitness pods","Adventure park","Amphitheater seating"}	{}			t	2025-08-08 22:03:41.572	2025-09-15 14:29:59.978
8cd5f746-f278-45f6-9d70-4ae99ce4059a	Botanical Garden Public Park	botinical-garden	Municipal Corporation	Hyderabad	4 months	2023	Public Parks	Comprehensive outdoor fitness and recreational equipment installation for a major botanical garden renovation project.	Creating modern recreational facilities while preserving the natural botanical environment and heritage trees.	We designed equipment with earth-tone colors and organic forms that blend seamlessly with the natural landscape, using eco-friendly materials and minimal ground disturbance installation methods.	Nature-themed playground, Outdoor fitness stations, Interpretive signage, Accessible pathways, Rest area furniture	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/botinical-garden/1.jpg	\N	\N	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/botinical-garden/2.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/botinical-garden/3.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/botinical-garden/4.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/botinical-garden/5.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/botinical-garden/6.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/botinical-garden/7.jpg}	{"Nature-themed playground","Outdoor fitness stations","Interpretive signage","Accessible pathways","Rest area furniture"}	\N	\N	\N	t	2025-08-08 22:03:40.262	2025-08-08 23:02:00.248
da820e66-16c7-4267-9b20-a8908d52165c	My Home Booja Residential Complex	my-home-booja	My Home Constructions	Hyderabad	3 months	2022	Residential Community	Contemporary outdoor recreational facilities for a modern residential complex focusing on active lifestyle amenities.	Maximizing recreational options in compact spaces while ensuring smooth traffic flow and minimal noise for residents.	We implemented space-efficient equipment with noise-dampening features and strategic placement to create distinct activity zones without interference.	Compact play systems, Calisthenics equipment, Reflexology path, Meditation corners, Multi-sport courts	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-booja/1.JPG	\N	\N	{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-booja/2.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-booja/3.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-booja/4.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-booja/5.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-booja/6.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-booja/7.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/my-home-booja/8.JPG}	{"Compact play systems","Calisthenics equipment","Reflexology path","Meditation corners","Multi-sport courts"}	\N	\N	\N	f	2025-08-08 22:03:41.115	2025-08-08 23:02:00.444
84a9a624-0128-49ba-93d7-43e6550bb480	Tank Bund Beautification Project	tank-bund	HMDA	Hyderabad	7 months	2023	Corporate Campuses	Iconic waterfront development featuring recreational facilities along Hyderabad's historic Tank Bund.	Preserving historical significance while adding modern recreational amenities that can withstand heavy public use and weather conditions.	We installed weather-resistant, culturally-themed equipment that celebrates local heritage while providing modern recreational experiences for citizens.	Heritage-themed playground, Waterfront fitness trail, Public art installations, Viewing deck furniture, Cultural activity zones	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tank-bund/6.jpg			{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tank-bund/1.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tank-bund/3.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tank-bund/4.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tank-bund/5.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tank-bund/2.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tank-bund/7.jpeg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tank-bund/8.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tank-bund/9.JPG,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tank-bund/10.JPG}	{"Heritage-themed playground","Waterfront fitness trail","Public art installations","Viewing deck furniture","Cultural activity zones"}	{}			t	2025-08-08 22:03:41.724	2025-09-15 14:56:00.278
35ba3550-6b76-4364-a6df-5d918ea3c932	Tridasa Aspira Gated Community	tridasa	Tridasa Builders	Tellapur, Hyderabad	5 months	2021	Public Parks	Boutique recreational amenities for an exclusive gated community focusing on wellness and sustainable living.	Creating unique recreational experiences that align with the community's eco-conscious philosophy while meeting luxury expectations.	We integrated sustainable materials and nature-inspired designs, creating recreational spaces that promote both physical wellness and environmental consciousness.	Eco-friendly playground, Natural fitness trail, Organic gardens furniture, Sustainable sports facilities, Nature play elements	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/projects/main/1-1754862582502-ms5hrproxa.webp			{https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tridasa/2.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tridasa/3.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tridasa/4.jpg,https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/assets/projects/tridasa/5.jpeg}	{"integrated sustainable"}	{}	Infrascapes delivered exceptional outdoor furniture solutions for our community. Their attention to detail and quality of work exceeded our expectations.	Rajesh Kumar, Project Director	t	2025-08-08 22:03:41.876	2025-09-15 14:28:40.53
\.


--
-- Data for Name: QuoteRequest; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public."QuoteRequest" (id, name, company, email, phone, quantity, message, "productId", "productName", status, "createdAt", "updatedAt") FROM stdin;
6ec28833-bd3d-4831-aed6-58267664bd17	Tech Arion	\N	info@techarion.com	09550757904	10	i want this product	dcdac64b-f6e4-47c0-8492-4a31a034c1dd	Animal Spring Riders (Set of 4)	CONTACTED	2025-08-09 00:14:18.215	2025-08-09 00:14:45.922
8b925016-fe13-43be-82b4-1c9954987676	prem tej jakka	Tech Arion pvt ltd	pemteja@techarion.com	9550757904	10	i want this peroduct 	4f0f8cb1-2e35-4e67-86e2-a06751d98fdb	fasdfasd	CONTACTED	2025-08-09 05:07:54.864	2025-08-09 05:10:06.961
b5275747-508a-4dab-a4b3-9a0200afb08c	Tech Arion	Tech Arion pvt ltd	info@techarion.com	09550757904	10	hello	4f0f8cb1-2e35-4e67-86e2-a06751d98fdb	fasdfasd	CONTACTED	2025-08-09 05:04:11.211	2025-08-09 05:10:08.554
8bd42da9-e685-4c02-b3ff-a885a8cc395a	Tech Arion	Tech Arion pvt ltd	info@techarion.com	9550757904	10	i want this projduct asap please 	43027115-7190-4065-b7a7-64fbcffc6e1d	ALLURE BENCH	NEW	2025-10-06 20:31:13.601	2025-10-06 20:31:13.601
821b1b67-dadc-47de-abb4-67a673e2680a	Tech Arion	Tech Arion pvt ltd	info@techarion.com	09182436313	10	i want ten products plesase 	c6115b97-8427-4b7d-bd4f-00c42ec1abcf	Outdoor Elliptical	NEW	2025-08-10 22:40:02.305	2025-10-06 20:59:38.891
4b3be86e-59a1-44a9-ac28-6489595eb996	Siddardha 	9roofs	siddardha.v@9roofs.com	8885915959	\N	Looking for a custom solution	6d956ce6-e092-49a0-b170-269fdff09384	IN - STEAD MODERN	NEW	2025-10-28 11:27:06.289	2025-10-28 11:27:06.289
\.


--
-- Data for Name: Subcategory; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public."Subcategory" (id, name, slug, description, "categoryId", "createdAt", "updatedAt", image) FROM stdin;
7baa9e7d-40bf-4d9e-b53a-6fd8acac6f80	Park Benches	park-benches	\N	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	2025-09-12 19:15:56.182	2025-09-12 19:15:56.182	\N
278a482b-66d1-4a87-8493-f181ebee845b	Garden Seating	garden-seating	\N	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	2025-09-12 19:15:56.289	2025-09-12 19:15:56.289	\N
7ae4d585-fe43-4259-9f58-12696a5fc64d	Modular Seating Systems	modular-seating-systems	\N	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	2025-09-12 19:15:56.347	2025-09-12 19:15:56.347	\N
1eb29493-1287-462a-8337-b94ad0aa5904	Picnic Tables	picnic-tables	\N	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	2025-09-12 19:15:56.396	2025-09-12 19:15:56.396	\N
218af926-ee31-4d3f-8e93-43df528ed631	Outdoor Chairs	outdoor-chairs	\N	bd6f0fbf-2e3f-4406-b87d-fcf72427c78b	2025-09-12 19:15:56.45	2025-09-12 19:15:56.45	\N
beaf1419-7298-4fa3-a2db-726d0fe04138	Planters	planters	\N	753eceeb-5ae2-48b1-aad7-f438939d5c61	2025-09-12 19:15:56.512	2025-09-12 19:15:56.512	\N
7969d70c-7f46-4794-aced-fab7a0736a1b	Dustbins	dustbins	\N	753eceeb-5ae2-48b1-aad7-f438939d5c61	2025-09-12 19:15:56.584	2025-09-12 19:15:56.584	\N
03371d75-bb2d-42f8-9135-4ecda4dc1e87	Cycle Racks	cycle-racks	\N	753eceeb-5ae2-48b1-aad7-f438939d5c61	2025-09-12 19:15:56.643	2025-09-12 19:15:56.643	\N
6ad5d1be-8e94-4efb-ad12-50ce23a4368c	Lamp Posts	lamp-posts	\N	753eceeb-5ae2-48b1-aad7-f438939d5c61	2025-09-12 19:15:56.747	2025-09-12 19:15:56.747	\N
4c813926-aeb5-484d-ac20-05649740e6f3	Pergolas	pergolas	\N	211b5207-4c2a-45d8-ade1-b205dc06ec8a	2025-09-12 19:15:56.797	2025-09-12 19:15:56.797	\N
03d239f4-0e5b-4f1f-89b7-1110feb64754	Gazebos	gazebos	\N	211b5207-4c2a-45d8-ade1-b205dc06ec8a	2025-09-12 19:15:56.85	2025-09-12 19:15:56.85	\N
0b4db5dc-53da-4d2c-bb12-223afe825d5e	Canopy Structures	canopy-structures	\N	211b5207-4c2a-45d8-ade1-b205dc06ec8a	2025-09-12 19:15:56.903	2025-09-12 19:15:56.903	\N
df7da951-9dc1-47b9-90bf-ff76d122d0b3	Shade Sails	shade-sails	\N	211b5207-4c2a-45d8-ade1-b205dc06ec8a	2025-09-12 19:15:56.956	2025-09-12 19:15:56.956	\N
ceebc9bf-03d3-4b47-a99d-e42b6e2f0d59	Umbrella Systems	umbrella-systems	\N	211b5207-4c2a-45d8-ade1-b205dc06ec8a	2025-09-12 19:15:57.006	2025-09-12 19:15:57.006	\N
c50e5167-7c81-4702-a04d-91f479a0c8a1	Multi-Play Systems	multi-play-systems	\N	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	2025-09-12 19:15:57.059	2025-09-12 19:15:57.059	\N
e44f29b6-4a9e-4489-9ece-dddb452d4b1b	Swings & Slides	swings-&-slides	\N	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	2025-09-12 19:15:57.108	2025-09-12 19:15:57.108	\N
39e2b69e-ba5f-4b8d-9263-3d80893d36f1	Climbing Structures	climbing-structures	\N	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	2025-09-12 19:15:57.156	2025-09-12 19:15:57.156	\N
ddd9ccf4-737c-448d-a407-7c336cf7f183	Spring Riders & Seesaws	spring-riders-&-seesaws	\N	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	2025-09-12 19:15:57.207	2025-09-12 19:15:57.207	\N
b02e74ad-2c7d-471e-b3d7-fb77cac7f44d	Sand & Water Play	sand-&-water-play	\N	a4adfe75-2e5e-437f-9e8e-1e7c93ab2442	2025-09-12 19:15:57.261	2025-09-12 19:15:57.261	\N
7fe86c61-5cb2-413b-afa5-db74db01a8af	Cardio Stations	cardio-stations	\N	812d7488-5f0f-420b-9051-46fbd231408a	2025-09-12 19:15:57.325	2025-09-12 19:15:57.325	\N
af019e1f-3bd9-45db-9f4c-5bebcf241d5f	Strength Training	strength-training	\N	812d7488-5f0f-420b-9051-46fbd231408a	2025-09-12 19:15:57.379	2025-09-12 19:15:57.379	\N
98f10581-0489-46bc-8522-a4ed92340ae2	Flexibility & Balance	flexibility-&-balance	\N	812d7488-5f0f-420b-9051-46fbd231408a	2025-09-12 19:15:57.434	2025-09-12 19:15:57.434	\N
5f105a6c-4e51-4105-884c-2ffc21c07041	Multi-Station Units	multi-station-units	\N	812d7488-5f0f-420b-9051-46fbd231408a	2025-09-12 19:15:57.491	2025-09-12 19:15:57.491	\N
29ea236f-2a5e-4119-b42f-9b741af61ce7	Calisthenics Equipment	calisthenics-equipment	\N	812d7488-5f0f-420b-9051-46fbd231408a	2025-09-12 19:15:57.543	2025-09-12 19:15:57.543	\N
684cebbc-abc6-4ff2-90c3-1baab1cc5dde	Water Slides	water-slides	\N	4aa4e282-a431-4e2e-a27c-350f59185141	2025-09-12 19:15:57.592	2025-09-12 19:15:57.592	\N
52c14649-77eb-4a3c-9094-69fd7ee96026	Splash Pads	splash-pads	\N	4aa4e282-a431-4e2e-a27c-350f59185141	2025-09-12 19:15:57.642	2025-09-12 19:15:57.642	\N
a9e26e67-e6f3-4594-b380-1e5fe5c7ffa6	Water Features	water-features	\N	4aa4e282-a431-4e2e-a27c-350f59185141	2025-09-12 19:15:57.696	2025-09-12 19:15:57.696	\N
eadc8523-9955-46cd-9ccd-1d7c553d861a	Interactive Play Systems	interactive-play-systems	\N	4aa4e282-a431-4e2e-a27c-350f59185141	2025-09-12 19:15:57.744	2025-09-12 19:15:57.744	\N
e51718bb-2c99-40b2-941c-1cb1ffeea533	Pool Accessories	pool-accessories	\N	4aa4e282-a431-4e2e-a27c-350f59185141	2025-09-12 19:15:57.796	2025-09-12 19:15:57.796	\N
d24a781d-709c-47ae-88d2-9840fe3e5dfc	Bollards	bollards	\N	753eceeb-5ae2-48b1-aad7-f438939d5c61	2025-09-12 19:15:56.7	2025-09-12 20:24:50.838	https://infrascapes-website.blr1.cdn.digitaloceanspaces.com/subcategories/main/al---01---without-backrest---min-1756470079913-pzg-1757708688954-o0kaacnxy4e.webp
\.


--
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public."User" (id, email, password, name, role, "createdAt", "updatedAt") FROM stdin;
a1a0e31c-a1dc-4fe3-91e3-6224746a5222	admin@infrascapes.com	$2b$12$/nLInMiy1dkUfhhniBxU7OnwMO0bpwTX6wa6kpcZVSkVyvxl4sqbW	Admin	ADMIN	2025-08-08 22:00:13.325	2025-08-08 22:00:13.325
\.


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
8950e4b0-58f1-42e1-ba0b-c59bb085ce29	e35cc7894818877bff2ba1a0ab9db562d22e29a1789b1c3e6eaa13aad03a27a5	2025-08-08 21:54:50.555484+00	20250808215450_init	\N	\N	2025-08-08 21:54:50.360739+00	1
\.


--
-- Name: Brand Brand_pkey; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."Brand"
    ADD CONSTRAINT "Brand_pkey" PRIMARY KEY (id);


--
-- Name: Category Category_pkey; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."Category"
    ADD CONSTRAINT "Category_pkey" PRIMARY KEY (id);


--
-- Name: ContactInquiry ContactInquiry_pkey; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."ContactInquiry"
    ADD CONSTRAINT "ContactInquiry_pkey" PRIMARY KEY (id);


--
-- Name: Product Product_pkey; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."Product"
    ADD CONSTRAINT "Product_pkey" PRIMARY KEY (id);


--
-- Name: Project Project_pkey; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."Project"
    ADD CONSTRAINT "Project_pkey" PRIMARY KEY (id);


--
-- Name: QuoteRequest QuoteRequest_pkey; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."QuoteRequest"
    ADD CONSTRAINT "QuoteRequest_pkey" PRIMARY KEY (id);


--
-- Name: Subcategory Subcategory_pkey; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."Subcategory"
    ADD CONSTRAINT "Subcategory_pkey" PRIMARY KEY (id);


--
-- Name: User User_pkey; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_pkey" PRIMARY KEY (id);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: Brand_name_key; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE UNIQUE INDEX "Brand_name_key" ON public."Brand" USING btree (name);


--
-- Name: Category_slug_key; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE UNIQUE INDEX "Category_slug_key" ON public."Category" USING btree (slug);


--
-- Name: ContactInquiry_createdAt_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "ContactInquiry_createdAt_idx" ON public."ContactInquiry" USING btree ("createdAt");


--
-- Name: ContactInquiry_status_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "ContactInquiry_status_idx" ON public."ContactInquiry" USING btree (status);


--
-- Name: Product_brandId_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "Product_brandId_idx" ON public."Product" USING btree ("brandId");


--
-- Name: Product_categoryId_displayOrder_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "Product_categoryId_displayOrder_idx" ON public."Product" USING btree ("categoryId", "displayOrder");


--
-- Name: Product_categoryId_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "Product_categoryId_idx" ON public."Product" USING btree ("categoryId");


--
-- Name: Product_slug_key; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE UNIQUE INDEX "Product_slug_key" ON public."Product" USING btree (slug);


--
-- Name: Product_subcategoryId_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "Product_subcategoryId_idx" ON public."Product" USING btree ("subcategoryId");


--
-- Name: Project_category_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "Project_category_idx" ON public."Project" USING btree (category);


--
-- Name: Project_featured_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "Project_featured_idx" ON public."Project" USING btree (featured);


--
-- Name: Project_slug_key; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE UNIQUE INDEX "Project_slug_key" ON public."Project" USING btree (slug);


--
-- Name: QuoteRequest_createdAt_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "QuoteRequest_createdAt_idx" ON public."QuoteRequest" USING btree ("createdAt");


--
-- Name: QuoteRequest_status_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "QuoteRequest_status_idx" ON public."QuoteRequest" USING btree (status);


--
-- Name: Subcategory_categoryId_idx; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE INDEX "Subcategory_categoryId_idx" ON public."Subcategory" USING btree ("categoryId");


--
-- Name: Subcategory_slug_key; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE UNIQUE INDEX "Subcategory_slug_key" ON public."Subcategory" USING btree (slug);


--
-- Name: User_email_key; Type: INDEX; Schema: public; Owner: doadmin
--

CREATE UNIQUE INDEX "User_email_key" ON public."User" USING btree (email);


--
-- Name: Category Category_brandId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."Category"
    ADD CONSTRAINT "Category_brandId_fkey" FOREIGN KEY ("brandId") REFERENCES public."Brand"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Product Product_brandId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."Product"
    ADD CONSTRAINT "Product_brandId_fkey" FOREIGN KEY ("brandId") REFERENCES public."Brand"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Product Product_categoryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."Product"
    ADD CONSTRAINT "Product_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES public."Category"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Product Product_subcategoryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."Product"
    ADD CONSTRAINT "Product_subcategoryId_fkey" FOREIGN KEY ("subcategoryId") REFERENCES public."Subcategory"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Subcategory Subcategory_categoryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."Subcategory"
    ADD CONSTRAINT "Subcategory_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES public."Category"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

