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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(40) NOT NULL,
    diameter_in_km integer,
    description text,
    nea boolean
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    diameter_in_km integer,
    description text,
    periodic boolean
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    type character varying(40),
    description text,
    number_of_stars_in_billion integer,
    diameter_in_light_year integer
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
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    diameter_in_km integer,
    average_distance_from_planet_in_km integer,
    planet_name character varying(40),
    planet_id integer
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
    name character varying(40) NOT NULL,
    type character varying(40),
    description text,
    has_rings boolean,
    has_life boolean,
    distance_from_earth character varying(40),
    orbital_period_in_earth_day integer,
    distance_from_star_in_au numeric(6,4),
    star_name character varying(40),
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
    name character varying(40) NOT NULL,
    type character varying(40),
    description text,
    age_in_milion_of_year integer,
    distance_from_sun_in_light_year integer,
    galaxy_name character varying(40),
    galaxy_id integer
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 940, 'Largest object in the asteroid belt; classified as a dwarf planet', false);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 525, 'Second largest asteroid; has a differentiated interior', false);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 512, 'Third largest asteroid in the main belt', false);
INSERT INTO public.asteroid VALUES (4, 'Hygiea', 434, 'Fourth largest main belt asteroid; nearly spherical', false);
INSERT INTO public.asteroid VALUES (5, 'Eros (433 Eros)', 17, 'First asteroid orbited by a spacecraft (NEAR Shoemaker)', true);
INSERT INTO public.asteroid VALUES (6, 'Apophis (99942 Apophis)', 0, 'Well-known NEA due to past concerns of Earth impact risk in 2029 (now ruled out)', true);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley’s Comet', 11, 'Most famous periodic comet; visible every ~76 years; last seen in 1986', true);
INSERT INTO public.comet VALUES (2, 'Hale–Bopp', 60, 'One of the brightest comets of the 20th century; visible for 18 months (1996–1997)', false);
INSERT INTO public.comet VALUES (3, 'Shoemaker–Levy 9', 2, 'Broke apart and collided with Jupiter in 1994', false);
INSERT INTO public.comet VALUES (4, 'Encke’s Comet', 5, 'Very short orbital period (3.3 years); belongs to Taurid meteor stream', true);
INSERT INTO public.comet VALUES (5, 'Hyakutake', 4, 'Bright comet in 1996; passed very close to Earth (0.1 AU)', false);
INSERT INTO public.comet VALUES (6, 'Lovejoy (C/2011 W3)', 1, 'Sungrazing comet; spectacular in 2011 before disintegrating', false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral (SBbc)', 'Our home galaxy; contains the Solar System; barred spiral with 4 arms', 400, 120000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda (M31)', 'Barred Spiral (SA(s)b)', 'Closest large galaxy to us; will merge with Milky Way in ~4.5 billion years', 1000, 220000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum (M33)', 'Spiral (SA(s)cd)', 'Third-largest galaxy in Local Group; rich in star-forming regions', 40, 60000);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud (LMC)', 'Irregular/Barred Spiral', 'Satellite of Milky Way; active star formation (e.g., Tarantula Nebula)', 30, 14000);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud (SMC)', 'Irregular', 'Smaller Milky Way satellite; distorted by tidal interactions', 7, 7000);
INSERT INTO public.galaxy VALUES (6, 'Messier 87 (M87)', 'Giant Elliptical (E0)', 'In Virgo Cluster; hosts a 6.5 billion solar mass black hole (first imaged)', 1000, 120000);
INSERT INTO public.galaxy VALUES (7, 'Whirlpool Galaxy (M51)', 'Spiral (SA(s)bc)', 'Famous grand-design spiral; interacting with smaller galaxy (NGC 5195)', 100, 76000);
INSERT INTO public.galaxy VALUES (8, 'Sombrero Galaxy (M104)', 'Spiral with large bulge (SA(s)a)', 'Bright central bulge; resembles a sombrero hat', 100, 50000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Our only natural satellite; influences tides and stabilizes Earth tilt', 3474, 384400, 'Earth', 3);
INSERT INTO public.moon VALUES (2, 'Io', 'Most volcanically active body in the Solar System', 3643, 421700, 'Jupiter', 5);
INSERT INTO public.moon VALUES (3, 'Europa', 'Icy moon with subsurface ocean; potential for life', 3122, 671100, 'Jupiter', 5);
INSERT INTO public.moon VALUES (4, 'Ganymede', 'Largest moon in the Solar System; has its own magnetic field', 5268, 1070400, 'Jupiter', 5);
INSERT INTO public.moon VALUES (5, 'Callisto', 'Heavily cratered, icy moon; ancient surface', 4820, 1882700, 'Jupiter', 5);
INSERT INTO public.moon VALUES (6, 'Amalthea', 'Irregularly shaped inner moon; reddish surface; fast orbit', 250, 181000, 'Jupiter', 5);
INSERT INTO public.moon VALUES (7, 'Titan', 'Thick nitrogen-rich atmosphere; has lakes of methane/ethane', 5151, 1222000, 'Saturn', 6);
INSERT INTO public.moon VALUES (8, 'Rhea', 'Second largest Saturn moon; icy surface with craters', 1527, 527000, 'Saturn', 6);
INSERT INTO public.moon VALUES (9, 'Iapetus', 'Distinctive two-tone coloration; equatorial ridge', 1471, 3561300, 'Saturn', 6);
INSERT INTO public.moon VALUES (10, 'Dione', 'Icy surface with bright streaks of ice', 1123, 377400, 'Saturn', 6);
INSERT INTO public.moon VALUES (11, 'Tethys', 'Contains large crater Odysseus and Ithaca Chasma canyon', 1062, 294700, 'Saturn', 6);
INSERT INTO public.moon VALUES (12, 'Enceladus', 'Geysers and potential subsurface ocean; icy', 504, 238000, 'Saturn', 6);
INSERT INTO public.moon VALUES (13, 'Mimas', 'Known for its giant Herschel crater; “Death Star” moon', 396, 185520, 'Saturn', 6);
INSERT INTO public.moon VALUES (14, 'Miranda', 'Small, heavily scarred and fractured surface', 471, 129900, 'Uranus', 7);
INSERT INTO public.moon VALUES (15, 'Ariel', 'Cratered icy surface with canyons and ridges', 1158, 191020, 'Uranus', 7);
INSERT INTO public.moon VALUES (16, 'Umbriel', 'Dark, heavily cratered surface', 1169, 266000, 'Uranus', 7);
INSERT INTO public.moon VALUES (17, 'Titania', 'Largest Uranian moon; canyons and craters', 1578, 436300, 'Uranus', 7);
INSERT INTO public.moon VALUES (18, 'Oberon', 'Heavily cratered and icy; outermost large moon', 1523, 583500, 'Uranus', 7);
INSERT INTO public.moon VALUES (19, 'Triton', 'Retrograde orbit; geysers and icy surface; largest Neptune moon', 2710, 354800, 'Neptune', 8);
INSERT INTO public.moon VALUES (20, 'Nereid', 'Highly eccentric orbit; small icy moon', 340, 5513400, 'Neptune', 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Terrestrial', 'Smallest planet; closest to Sun', false, false, '77M km (closest)', 88, 0.3900, 'Sun', 7);
INSERT INTO public.planet VALUES (2, 'Venus', 'Terrestrial', 'Thick CO₂ atmosphere; hottest planet', false, false, '38M km (closest)', 225, 0.7200, 'Sun', 7);
INSERT INTO public.planet VALUES (3, 'Earth', 'Terrestrial', 'Our home world; liquid water, biosphere', false, true, '—', 365, 1.0000, 'Sun', 7);
INSERT INTO public.planet VALUES (4, 'Mars', 'Terrestrial', 'Red planet; thin atmosphere; past water evidence', false, false, '56M km (closest)', 687, 1.5200, 'Sun', 7);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas Giant', 'Largest planet; strong magnetic field; >90 moons', true, false, '590M km (closest)', 4333, 5.2000, 'Sun', 7);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', 'Famous ring system; ~80 moons', true, false, '1.2B km (closest)', 10759, 9.5800, 'Sun', 7);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice Giant', 'Tilted on its side; faint rings', true, false, '2.6B km (closest)', 30687, 19.2000, 'Sun', 7);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice Giant', 'Windiest planet; faint rings', true, false, '4.3B km (closest)', 6019, 30.1000, 'Sun', 7);
INSERT INTO public.planet VALUES (9, '51 Pegasi b', 'Hot Jupiter (Exoplanet)', 'First exoplanet discovered around Sun-like star (1995)', false, NULL, '~50 ly', 4, 0.0520, '51 Pegasi', 8);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 'Super-Earth (Exoplanet)', 'In habitable zone; potential water', false, NULL, '~620 ly', 289, 0.8500, 'Kepler-22', 9);
INSERT INTO public.planet VALUES (11, 'Proxima Centauri b', 'Terrestrial (Exoplanet)', 'Closest exoplanet; habitable zone; tidally locked', false, NULL, '4.25 ly', 11, 0.0485, 'Proxima Centauri', 2);
INSERT INTO public.planet VALUES (12, 'Kepler-16b', 'Saturn-like (Exoplanet)', 'Orbits two stars (circumbinary planet)', true, false, '~245 ly', 229, 0.7000, 'Kepler-16', 10);
INSERT INTO public.planet VALUES (13, 'K2-18b', 'Mini-Neptune / Super-Earth (Exoplanet)', 'In habitable zone; atmosphere may contain water vapor', false, NULL, '~124 ly', 33, 0.1429, 'K2-18', 11);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sirius A', 'Main Sequence (A1V)', 'Brightest star in the night sky; binary with Sirius B', 242, 8, NULL, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Red Dwarf (M5.5Ve)', 'Closest star to the Sun; hosts exoplanet Proxima b', 4850, 424, NULL, 1);
INSERT INTO public.star VALUES (3, 'Vega', 'Main Sequence (A0V)', 'Bright star in Lyra; used as brightness reference', 455, 25, NULL, 1);
INSERT INTO public.star VALUES (4, 'RS Andromedae', 'Variable Star', 'Famous variable star in Andromeda Galaxy (M31)', 100, 2, NULL, 2);
INSERT INTO public.star VALUES (5, 'R136a1', 'Wolf–Rayet Star', 'Most massive known star in LMC', 2, 163000, NULL, 4);
INSERT INTO public.star VALUES (6, 'HD 5980', 'Binary System (WR/LBV)', 'Massive binary star system in SMC', 4, 200000, NULL, 5);
INSERT INTO public.star VALUES (7, 'Sun', 'G-Type Main Sequence (G2V)', 'Star at the center of our solar system', 4600, 0, NULL, 1);
INSERT INTO public.star VALUES (8, '51 Pegasi', 'G-Type Main Sequence (G2V)', 'Star hosting the first discovered exoplanet', 6700, 50, NULL, 1);
INSERT INTO public.star VALUES (9, 'Kepler-22', 'G-Type Main Sequence (G2V)', 'Star with habitable zone exoplanet Kepler-22b', 4000, 620, NULL, 1);
INSERT INTO public.star VALUES (10, 'Kepler-16', 'Binary Star System', 'Binary star system hosting Kepler-16b', 2000, 245, NULL, 1);
INSERT INTO public.star VALUES (11, 'K2-18', 'Red Dwarf (M-Type)', 'Star hosting the exoplanet K2-18b', 8000, 124, NULL, 1);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 6, true);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 6, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 11, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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
-- Name: planet planet_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key1 UNIQUE (name);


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
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

