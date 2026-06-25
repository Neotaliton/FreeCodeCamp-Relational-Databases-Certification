--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(30) NOT NULL,
    galaxy_id integer NOT NULL,
    age_in_million_years integer,
    width_in_light_years integer,
    structure text,
    galaxy_group character varying(60)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(30) NOT NULL,
    moon_id integer NOT NULL,
    age_in_million_years integer,
    distance_from_planet_in_km integer,
    average_surface_gravity_in_g double precision,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    age_in_million_years integer,
    distance_from_star_in_million_km integer,
    average_surface_temp_in_celsius integer,
    average_surface_gravity_in_g double precision,
    has_life boolean,
    has_star boolean,
    atm numeric(6,3),
    star_id integer,
    solar_system_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: solar_system; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.solar_system (
    name character varying(30) NOT NULL,
    solar_system_id integer NOT NULL,
    age_in_million_years integer,
    width_in_au integer,
    amount_of_planets integer,
    galaxy_id integer
);


ALTER TABLE public.solar_system OWNER TO freecodecamp;

--
-- Name: solar_system_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.solar_system_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.solar_system_id_seq OWNER TO freecodecamp;

--
-- Name: solar_system_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.solar_system_id_seq OWNED BY public.solar_system.solar_system_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(30) NOT NULL,
    star_id integer NOT NULL,
    age_in_million_years integer,
    average_surface_gravity_in_g double precision,
    star_type character varying(30),
    galaxy_id integer,
    solar_system_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: solar_system solar_system_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system ALTER COLUMN solar_system_id SET DEFAULT nextval('public.solar_system_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Ursa Major III', 2, 12000, 20, 'Dwarf spherodial', 'Local Group');
INSERT INTO public.galaxy VALUES ('The Milky Way', 1, 13600, 87400, 'Barred spiral', 'Local Group');
INSERT INTO public.galaxy VALUES ('Draco II', 3, 13500, 120, 'Dwarf spherodial', 'Local Group');
INSERT INTO public.galaxy VALUES ('Tucana III', 4, 13500, 220, 'Dwarf spherodial', 'Local Group');
INSERT INTO public.galaxy VALUES ('Carina III', 6, 12000, 200, 'A highly elongated and compact morphology', 'Local Group');
INSERT INTO public.galaxy VALUES ('Hydrus I', 5, 12000, 348, 'The "White Rose" galaxy, an elliptical galaxy with petal-like shells of stars', 'Local Group');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Luna', 2, 4500, 384400, 0.165, 3);
INSERT INTO public.moon VALUES ('Phobos', 3, 4500, 9376, 0.0057, 4);
INSERT INTO public.moon VALUES ('Deimos', 4, 4500, 23463, 0.003, 4);
INSERT INTO public.moon VALUES ('Io', 5, 4600, 421700, 0.183, 5);
INSERT INTO public.moon VALUES ('Europa', 6, 4600, 670900, 0.134, 5);
INSERT INTO public.moon VALUES ('Ganymede', 7, 4600, 1070400, 0.146, 5);
INSERT INTO public.moon VALUES ('Callisto', 8, 4600, 1882700, 0.126, 5);
INSERT INTO public.moon VALUES ('Amalthea', 9, 4600, 181000, 0.002, 5);
INSERT INTO public.moon VALUES ('Thebe', 10, 4600, 222000, 0.0015, 5);
INSERT INTO public.moon VALUES ('TRAPPIST-1 b I', 11, 7600, 200000, 0.25, 6);
INSERT INTO public.moon VALUES ('TRAPPIST-1 e I', 12, 7600, 500000, 0.35, 7);
INSERT INTO public.moon VALUES ('TRAPPIST-1 e II', 13, 7600, 900000, 0.2, 7);
INSERT INTO public.moon VALUES ('Kepler-90 b I', 14, 3000, 300000, 0.3, 8);
INSERT INTO public.moon VALUES ('Kepler-90 b II', 15, 3000, 600000, 0.28, 8);
INSERT INTO public.moon VALUES ('Kepler-90 h I', 16, 3000, 1200000, 0.4, 9);
INSERT INTO public.moon VALUES ('HR 8799 c I', 17, 40, 1000000, 0.45, 10);
INSERT INTO public.moon VALUES ('HR 8799 c II', 18, 40, 2200000, 0.5, 10);
INSERT INTO public.moon VALUES ('HR 8799 e I', 19, 40, 800000, 0.42, 11);
INSERT INTO public.moon VALUES ('Proxima b I', 20, 4800, 100000, 0.22, 12);
INSERT INTO public.moon VALUES ('47 Ursae Majoris b I', 21, 6500, 2000000, 0.38, 13);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', 1, 4600, 58, 167, 0.38, false, true, 0.000, 1, 1);
INSERT INTO public.planet VALUES ('Venus', 2, 4600, 108, 464, 0.9, false, true, 92.000, 1, 1);
INSERT INTO public.planet VALUES ('Earth', 3, 4600, 150, 15, 1, true, true, 1.000, 1, 1);
INSERT INTO public.planet VALUES ('Mars', 4, 4600, 228, -60, 0.38, false, true, 0.006, 1, 1);
INSERT INTO public.planet VALUES ('Jupiter', 5, 4600, 779, -145, 2.53, false, true, 0.000, 1, 1);
INSERT INTO public.planet VALUES ('TRAPPIST-1 b', 6, 7600, 2, 127, 0.8, false, true, 0.000, 5, 2);
INSERT INTO public.planet VALUES ('TRAPPIST-1 e', 7, 7600, 4, -23, 0.9, false, true, 0.000, 5, 2);
INSERT INTO public.planet VALUES ('Kepler-90 b', 8, 3000, 11, 157, 1.1, false, true, 0.000, 4, 3);
INSERT INTO public.planet VALUES ('Kepler-90 h', 9, 3000, 150, -200, 1.2, false, true, 0.000, 4, 3);
INSERT INTO public.planet VALUES ('HR 8799 c', 10, 40, 5681, -153, 1.2, false, true, 0.000, 6, 4);
INSERT INTO public.planet VALUES ('HR 8799 e', 11, 40, 2094, -123, 1.2, false, true, 0.000, 6, 4);
INSERT INTO public.planet VALUES ('Proxima b', 12, 4800, 7, -40, 1.1, false, true, 0.000, 7, 5);
INSERT INTO public.planet VALUES ('47 UMa b', 13, 6500, 315, -100, 2, false, true, 0.000, 8, 7);


--
-- Data for Name: solar_system; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.solar_system VALUES ('The Solar System', 1, 4600, 100, 8, 1);
INSERT INTO public.solar_system VALUES ('TRAPPIST-1', 2, 7600, 0, 7, 1);
INSERT INTO public.solar_system VALUES ('Kepler-90', 3, 3000, 1, 8, 1);
INSERT INTO public.solar_system VALUES ('HR 8799', 4, 50, 70, 4, 1);
INSERT INTO public.solar_system VALUES ('Proxima Centauri', 5, 4800, 1, 1, 1);
INSERT INTO public.solar_system VALUES ('47 Ursae Majoris System', 7, 6500, 4, 3, 2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Kepler-90', 4, 3000, 22, 'G3V', 1, 3);
INSERT INTO public.star VALUES ('TRAPPIST-1', 5, 7600, 173, 'M8V', 1, 2);
INSERT INTO public.star VALUES ('The Sun', 1, 4600, 28, 'G2V', 1, 1);
INSERT INTO public.star VALUES ('HR 8799', 6, 50, 2238, 'A5V', 1, 4);
INSERT INTO public.star VALUES ('Proxima Centauri', 7, 4800, 162, 'MV5.5V', 1, 5);
INSERT INTO public.star VALUES ('47 Ursae Majoris ', 8, 6500, 20, 'G1V', 2, 7);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 21, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 13, true);


--
-- Name: solar_system_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.solar_system_id_seq', 7, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 8, true);


--
-- Name: galaxy galaxy_galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_name_key UNIQUE (name);


--
-- Name: solar_system solar_system_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_name_key UNIQUE (name);


--
-- Name: solar_system solar_system_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_pkey PRIMARY KEY (solar_system_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_name_key UNIQUE (name);


--
-- Name: moon fk_moon_planet_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet_id FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_solar_system_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_solar_system_id FOREIGN KEY (solar_system_id) REFERENCES public.solar_system(solar_system_id);


--
-- Name: planet fk_planet_star_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: solar_system fk_solar_system_galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT fk_solar_system_galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star fk_star_galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star fk_star_solar_system_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_solar_system_id FOREIGN KEY (solar_system_id) REFERENCES public.solar_system(solar_system_id);


--
-- PostgreSQL database dump complete
--

