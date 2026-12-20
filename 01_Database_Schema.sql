--
-- PostgreSQL database dump
--

\restrict bMqf6wZoybzorJdFZqeddPrWbnvOX2jTO5d1GTafLWWIJlYLOIOeJ9OgrubGeKt

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

-- Started on 2026-12-20 10:26:00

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

SET default_table_access_method = heap;

--
-- TOC entry 225 (class 1259 OID 16447)
-- Name: static_calendar; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.static_calendar (
    service_id text NOT NULL,
    monday integer,
    tuesday integer,
    wednesday integer,
    thursday integer,
    friday integer,
    saturday integer,
    sunday integer,
    start_date date,
    end_date date
);


--
-- TOC entry 226 (class 1259 OID 16455)
-- Name: static_calendar_dates; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.static_calendar_dates (
    service_id text NOT NULL,
    date date NOT NULL,
    exception_type integer NOT NULL,
    CONSTRAINT chk_exception_type CHECK ((exception_type = ANY (ARRAY[1, 2])))
);


--
-- TOC entry 223 (class 1259 OID 16424)
-- Name: static_routes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.static_routes (
    route_id text NOT NULL,
    agency_id text,
    route_short_name text,
    route_long_name text,
    route_desc text,
    route_type integer,
    route_url text,
    route_color text,
    route_text_color text,
    route_sort_order integer
);


--
-- TOC entry 227 (class 1259 OID 16466)
-- Name: static_stop_times; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.static_stop_times (
    trip_id text NOT NULL,
    stop_id text NOT NULL,
    arrival_time text,
    departure_time text,
    stop_sequence integer NOT NULL
);


--
-- TOC entry 222 (class 1259 OID 16414)
-- Name: static_stops; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.static_stops (
    stop_id text NOT NULL,
    stop_name text NOT NULL,
    stop_lat double precision,
    stop_lon double precision,
    location_type integer,
    parent_station text
);


--
-- TOC entry 228 (class 1259 OID 16487)
-- Name: static_transfers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.static_transfers (
    from_stop_id text NOT NULL,
    to_stop_id text NOT NULL,
    transfer_type integer NOT NULL,
    min_transfer_time integer
);


--
-- TOC entry 224 (class 1259 OID 16432)
-- Name: static_trips; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.static_trips (
    route_id text NOT NULL,
    trip_id text NOT NULL,
    service_id text NOT NULL,
    trip_headsign text,
    direction_id integer,
    shape_id text
);


--
-- TOC entry 221 (class 1259 OID 16399)
-- Name: stop_times; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stop_times (
    stop_time_id bigint NOT NULL,
    trip_uid text NOT NULL,
    stop_id text,
    track text,
    arrival_time bigint,
    departure_time bigint,
    last_observed bigint,
    marked_past bigint
);


--
-- TOC entry 220 (class 1259 OID 16398)
-- Name: stop_times_stop_time_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.stop_times ALTER COLUMN stop_time_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.stop_times_stop_time_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 219 (class 1259 OID 16390)
-- Name: trips; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.trips (
    trip_uid text NOT NULL,
    trip_id text,
    route_id text,
    direction_id integer,
    start_time bigint,
    vehicle_id text,
    last_observed bigint,
    marked_past bigint,
    num_updates integer,
    num_schedule_changes integer,
    num_schedule_rewrites integer
);


--
-- TOC entry 4902 (class 2606 OID 16465)
-- Name: static_calendar_dates static_calendar_dates_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_calendar_dates
    ADD CONSTRAINT static_calendar_dates_pkey PRIMARY KEY (service_id, date);


--
-- TOC entry 4900 (class 2606 OID 16454)
-- Name: static_calendar static_calendar_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_calendar
    ADD CONSTRAINT static_calendar_pkey PRIMARY KEY (service_id);


--
-- TOC entry 4896 (class 2606 OID 16431)
-- Name: static_routes static_routes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_routes
    ADD CONSTRAINT static_routes_pkey PRIMARY KEY (route_id);


--
-- TOC entry 4904 (class 2606 OID 16475)
-- Name: static_stop_times static_stop_times_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_stop_times
    ADD CONSTRAINT static_stop_times_pkey PRIMARY KEY (trip_id, stop_sequence);


--
-- TOC entry 4894 (class 2606 OID 16422)
-- Name: static_stops static_stops_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_stops
    ADD CONSTRAINT static_stops_pkey PRIMARY KEY (stop_id);


--
-- TOC entry 4906 (class 2606 OID 16496)
-- Name: static_transfers static_transfers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_transfers
    ADD CONSTRAINT static_transfers_pkey PRIMARY KEY (from_stop_id, to_stop_id);


--
-- TOC entry 4898 (class 2606 OID 16441)
-- Name: static_trips static_trips_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_trips
    ADD CONSTRAINT static_trips_pkey PRIMARY KEY (trip_id);


--
-- TOC entry 4892 (class 2606 OID 16407)
-- Name: stop_times stop_times_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stop_times
    ADD CONSTRAINT stop_times_pkey PRIMARY KEY (stop_time_id);


--
-- TOC entry 4890 (class 2606 OID 16397)
-- Name: trips trips_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.trips
    ADD CONSTRAINT trips_pkey PRIMARY KEY (trip_uid);


--
-- TOC entry 4908 (class 2606 OID 16442)
-- Name: static_trips fk_static_route; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_trips
    ADD CONSTRAINT fk_static_route FOREIGN KEY (route_id) REFERENCES public.static_routes(route_id);


--
-- TOC entry 4909 (class 2606 OID 16482)
-- Name: static_stop_times fk_static_stop_times_stop; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_stop_times
    ADD CONSTRAINT fk_static_stop_times_stop FOREIGN KEY (stop_id) REFERENCES public.static_stops(stop_id);


--
-- TOC entry 4910 (class 2606 OID 16477)
-- Name: static_stop_times fk_static_stop_times_trip; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_stop_times
    ADD CONSTRAINT fk_static_stop_times_trip FOREIGN KEY (trip_id) REFERENCES public.static_trips(trip_id);


--
-- TOC entry 4911 (class 2606 OID 16502)
-- Name: static_transfers fk_static_transfers_destination; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_transfers
    ADD CONSTRAINT fk_static_transfers_destination FOREIGN KEY (to_stop_id) REFERENCES public.static_stops(stop_id);


--
-- TOC entry 4912 (class 2606 OID 16497)
-- Name: static_transfers fk_static_transfers_origin; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.static_transfers
    ADD CONSTRAINT fk_static_transfers_origin FOREIGN KEY (from_stop_id) REFERENCES public.static_stops(stop_id);


--
-- TOC entry 4907 (class 2606 OID 16408)
-- Name: stop_times fk_trip; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stop_times
    ADD CONSTRAINT fk_trip FOREIGN KEY (trip_uid) REFERENCES public.trips(trip_uid);


-- Completed on 2026-12-20 10:26:00

--
-- PostgreSQL database dump complete
--

\unrestrict bMqf6wZoybzorJdFZqeddPrWbnvOX2jTO5d1GTafLWWIJlYLOIOeJ9OgrubGeKt

