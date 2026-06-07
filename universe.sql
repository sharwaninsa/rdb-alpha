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
    description text NOT NULL,
    galaxy_id integer NOT NULL,
    has_life boolean NOT NULL,
    galaxy_type character varying(50),
    name character varying(50),
    planet_count integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: has_water; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.has_water (
    has_water_id integer NOT NULL,
    water_available boolean NOT NULL,
    description text NOT NULL,
    name character varying(50),
    planet_id integer
);


ALTER TABLE public.has_water OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(255) NOT NULL,
    distance_from_earth numeric(4,1),
    planet_id integer,
    description text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50),
    has_life boolean NOT NULL,
    galaxy_id integer,
    star_count integer,
    moon_count integer,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_from_earth numeric(4,1),
    is_spherical boolean,
    galaxy_id integer,
    has_life boolean
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Large spiral galaxy', 1, true, 'Spiral', 'Milky Way', 100);
INSERT INTO public.galaxy VALUES ('Nearest major galaxy', 2, false, 'Spiral', 'Andromeda', 120);
INSERT INTO public.galaxy VALUES ('Satellite galaxy of Milky Way', 3, false, 'Irregular', 'Large Magellanic Cloud', 30);
INSERT INTO public.galaxy VALUES ('Small companion galaxy', 4, false, 'Irregular', 'Small Magellanic Cloud', 20);
INSERT INTO public.galaxy VALUES ('Active star-forming galaxy', 5, false, 'Spiral', 'Triangulum', 50);
INSERT INTO public.galaxy VALUES ('Elliptical giant galaxy', 6, false, 'Elliptical', 'Messier 87', 80);
INSERT INTO public.galaxy VALUES ('Ring-shaped galaxy', 7, false, 'Lenticular', 'Hoags Object', 40);
INSERT INTO public.galaxy VALUES ('Starburst galaxy', 8, false, 'Irregular', 'IC 10', 25);
INSERT INTO public.galaxy VALUES ('Dwarf galaxy', 9, false, 'Dwarf', 'Sagittarius Dwarf', 10);
INSERT INTO public.galaxy VALUES ('Barred spiral galaxy', 10, false, 'Spiral', 'NGC 1300', 60);


--
-- Data for Name: has_water; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.has_water VALUES (1, false, 'No significant water detected', 'jupiter', NULL);
INSERT INTO public.has_water VALUES (2, false, 'Extremely dry atmosphere', 'saturn', NULL);
INSERT INTO public.has_water VALUES (5, true, 'Water vapor detected', 'venus', NULL);
INSERT INTO public.has_water VALUES (3, true, 'Abundant liquid water on surface', 'neptune', NULL);
INSERT INTO public.has_water VALUES (4, true, 'Evidence of water ice', 'pluto', NULL);
INSERT INTO public.has_water VALUES (6, true, 'Ice and water compounds present', 'uranus', NULL);
INSERT INTO public.has_water VALUES (7, true, 'Possible subsurface water', 'asas-40', NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (26, 'Moon1', 1.0, 1, 'Natural satellite');
INSERT INTO public.moon VALUES (27, 'Moon2', 2.0, 1, 'Natural satellite');
INSERT INTO public.moon VALUES (28, 'Moon3', 3.0, 1, 'Natural satellite');
INSERT INTO public.moon VALUES (29, 'Moon4', 4.0, 1, 'Natural satellite');
INSERT INTO public.moon VALUES (30, 'Moon5', 5.0, 1, 'Natural satellite');
INSERT INTO public.moon VALUES (31, 'Moon6', 6.0, 2, 'Natural satellite');
INSERT INTO public.moon VALUES (32, 'Moon7', 7.0, 2, 'Natural satellite');
INSERT INTO public.moon VALUES (33, 'Moon8', 8.0, 2, 'Natural satellite');
INSERT INTO public.moon VALUES (34, 'Moon9', 9.0, 2, 'Natural satellite');
INSERT INTO public.moon VALUES (35, 'Moon10', 10.0, 2, 'Natural satellite');
INSERT INTO public.moon VALUES (36, 'Moon11', 11.0, 3, 'Natural satellite');
INSERT INTO public.moon VALUES (37, 'Moon12', 12.0, 3, 'Natural satellite');
INSERT INTO public.moon VALUES (38, 'Moon13', 13.0, 3, 'Natural satellite');
INSERT INTO public.moon VALUES (39, 'Moon14', 14.0, 3, 'Natural satellite');
INSERT INTO public.moon VALUES (40, 'Moon15', 15.0, 3, 'Natural satellite');
INSERT INTO public.moon VALUES (41, 'Moon16', 16.0, 4, 'Natural satellite');
INSERT INTO public.moon VALUES (42, 'Moon17', 17.0, 4, 'Natural satellite');
INSERT INTO public.moon VALUES (43, 'Moon18', 18.0, 4, 'Natural satellite');
INSERT INTO public.moon VALUES (44, 'Moon19', 19.0, 4, 'Natural satellite');
INSERT INTO public.moon VALUES (45, 'Moon20', 20.0, 4, 'Natural satellite');
INSERT INTO public.moon VALUES (46, 'Moon21', 21.0, 5, 'Natural satellite');
INSERT INTO public.moon VALUES (47, 'Moon22', 22.0, 5, 'Natural satellite');
INSERT INTO public.moon VALUES (48, 'Moon23', 23.0, 5, 'Natural satellite');
INSERT INTO public.moon VALUES (49, 'Moon24', 24.0, 5, 'Natural satellite');
INSERT INTO public.moon VALUES (50, 'Moon25', 25.0, 5, 'Natural satellite');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, 1, 1, 0, 1);
INSERT INTO public.planet VALUES (2, 'Venus', false, 1, 1, 0, 1);
INSERT INTO public.planet VALUES (3, 'Earth', true, 1, 1, 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', false, 1, 1, 2, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, 1, 1, 95, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', false, 2, 1, 146, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', false, 2, 1, 27, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', false, 2, 1, 14, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', false, 3, 1, 0, 1);
INSERT INTO public.planet VALUES (10, 'Proxima-b', false, 4, 1, 0, 1);
INSERT INTO public.planet VALUES (11, 'Gliese-581g', false, 5, 1, 0, 1);
INSERT INTO public.planet VALUES (12, 'HD-209458b', false, 6, 1, 0, 1);
INSERT INTO public.planet VALUES (13, 'TRAPPIST-1e', false, 7, 1, 0, 1);
INSERT INTO public.planet VALUES (14, 'TRAPPIST-1f', false, 8, 1, 0, 1);
INSERT INTO public.planet VALUES (15, 'TRAPPIST-1g', false, 9, 1, 0, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 0.0, true, 1, NULL);
INSERT INTO public.star VALUES (2, 'Sirius', 8.6, true, 1, NULL);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 4.4, true, 1, NULL);
INSERT INTO public.star VALUES (4, 'Alpha Centauri B', 4.4, true, 1, NULL);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 4.2, true, 2, NULL);
INSERT INTO public.star VALUES (6, 'Betelgeuse', 642.5, true, 2, NULL);
INSERT INTO public.star VALUES (7, 'Rigel', 863.0, true, 3, NULL);
INSERT INTO public.star VALUES (8, 'Vega', 25.0, true, 3, NULL);
INSERT INTO public.star VALUES (9, 'Altair', 16.7, true, 4, NULL);
INSERT INTO public.star VALUES (10, 'Deneb', 802.0, true, 4, NULL);
INSERT INTO public.star VALUES (11, 'Polaris', 433.0, true, 5, NULL);
INSERT INTO public.star VALUES (12, 'Arcturus', 36.7, true, 6, NULL);
INSERT INTO public.star VALUES (13, 'Antares', 550.0, true, 7, NULL);
INSERT INTO public.star VALUES (14, 'Spica', 250.0, true, 8, NULL);
INSERT INTO public.star VALUES (15, 'Aldebaran', 65.0, true, 9, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 10, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 50, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 15, true);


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
-- Name: has_water has_water_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.has_water
    ADD CONSTRAINT has_water_pkey PRIMARY KEY (has_water_id);


--
-- Name: has_water has_water_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.has_water
    ADD CONSTRAINT has_water_planet_id_key UNIQUE (has_water_id);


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
-- Name: has_water has_water_planet_id_fkey1; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.has_water
    ADD CONSTRAINT has_water_planet_id_fkey1 FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

