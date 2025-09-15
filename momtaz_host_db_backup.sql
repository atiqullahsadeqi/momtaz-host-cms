--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.5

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
-- Name: admin_permissions; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.admin_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    action_parameters jsonb,
    subject character varying(255),
    properties jsonb,
    conditions jsonb,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.admin_permissions OWNER TO momtaz_user;

--
-- Name: admin_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.admin_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admin_permissions_id_seq OWNER TO momtaz_user;

--
-- Name: admin_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.admin_permissions_id_seq OWNED BY public.admin_permissions.id;


--
-- Name: admin_permissions_role_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.admin_permissions_role_lnk (
    id integer NOT NULL,
    permission_id integer,
    role_id integer,
    permission_ord double precision
);


ALTER TABLE public.admin_permissions_role_lnk OWNER TO momtaz_user;

--
-- Name: admin_permissions_role_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.admin_permissions_role_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admin_permissions_role_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: admin_permissions_role_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.admin_permissions_role_lnk_id_seq OWNED BY public.admin_permissions_role_lnk.id;


--
-- Name: admin_roles; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.admin_roles (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    code character varying(255),
    description character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.admin_roles OWNER TO momtaz_user;

--
-- Name: admin_roles_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.admin_roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admin_roles_id_seq OWNER TO momtaz_user;

--
-- Name: admin_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.admin_roles_id_seq OWNED BY public.admin_roles.id;


--
-- Name: admin_users; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.admin_users (
    id integer NOT NULL,
    document_id character varying(255),
    firstname character varying(255),
    lastname character varying(255),
    username character varying(255),
    email character varying(255),
    password character varying(255),
    reset_password_token character varying(255),
    registration_token character varying(255),
    is_active boolean,
    blocked boolean,
    prefered_language character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.admin_users OWNER TO momtaz_user;

--
-- Name: admin_users_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.admin_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admin_users_id_seq OWNER TO momtaz_user;

--
-- Name: admin_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.admin_users_id_seq OWNED BY public.admin_users.id;


--
-- Name: admin_users_roles_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.admin_users_roles_lnk (
    id integer NOT NULL,
    user_id integer,
    role_id integer,
    role_ord double precision,
    user_ord double precision
);


ALTER TABLE public.admin_users_roles_lnk OWNER TO momtaz_user;

--
-- Name: admin_users_roles_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.admin_users_roles_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admin_users_roles_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: admin_users_roles_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.admin_users_roles_lnk_id_seq OWNED BY public.admin_users_roles_lnk.id;


--
-- Name: components_sections_company_logos; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_company_logos (
    id integer NOT NULL
);


ALTER TABLE public.components_sections_company_logos OWNER TO momtaz_user;

--
-- Name: components_sections_company_logos_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_company_logos_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_sections_company_logos_cmps OWNER TO momtaz_user;

--
-- Name: components_sections_company_logos_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_company_logos_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_company_logos_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_company_logos_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_company_logos_cmps_id_seq OWNED BY public.components_sections_company_logos_cmps.id;


--
-- Name: components_sections_company_logos_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_company_logos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_company_logos_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_company_logos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_company_logos_id_seq OWNED BY public.components_sections_company_logos.id;


--
-- Name: components_sections_domain_search; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_domain_search (
    id integer NOT NULL,
    heading character varying(255),
    description text,
    placeholder character varying(255)
);


ALTER TABLE public.components_sections_domain_search OWNER TO momtaz_user;

--
-- Name: components_sections_domain_search_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_domain_search_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_sections_domain_search_cmps OWNER TO momtaz_user;

--
-- Name: components_sections_domain_search_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_domain_search_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_domain_search_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_domain_search_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_domain_search_cmps_id_seq OWNED BY public.components_sections_domain_search_cmps.id;


--
-- Name: components_sections_domain_search_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_domain_search_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_domain_search_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_domain_search_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_domain_search_id_seq OWNED BY public.components_sections_domain_search.id;


--
-- Name: components_sections_enhanced_ctas; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_enhanced_ctas (
    id integer NOT NULL,
    heading character varying(255),
    description text
);


ALTER TABLE public.components_sections_enhanced_ctas OWNER TO momtaz_user;

--
-- Name: components_sections_enhanced_ctas_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_enhanced_ctas_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_sections_enhanced_ctas_cmps OWNER TO momtaz_user;

--
-- Name: components_sections_enhanced_ctas_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_enhanced_ctas_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_enhanced_ctas_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_enhanced_ctas_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_enhanced_ctas_cmps_id_seq OWNED BY public.components_sections_enhanced_ctas_cmps.id;


--
-- Name: components_sections_enhanced_ctas_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_enhanced_ctas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_enhanced_ctas_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_enhanced_ctas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_enhanced_ctas_id_seq OWNED BY public.components_sections_enhanced_ctas.id;


--
-- Name: components_sections_google_workspace; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_google_workspace (
    id integer NOT NULL,
    heading character varying(255),
    description text
);


ALTER TABLE public.components_sections_google_workspace OWNER TO momtaz_user;

--
-- Name: components_sections_google_workspace_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_google_workspace_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_sections_google_workspace_cmps OWNER TO momtaz_user;

--
-- Name: components_sections_google_workspace_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_google_workspace_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_google_workspace_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_google_workspace_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_google_workspace_cmps_id_seq OWNED BY public.components_sections_google_workspace_cmps.id;


--
-- Name: components_sections_google_workspace_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_google_workspace_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_google_workspace_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_google_workspace_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_google_workspace_id_seq OWNED BY public.components_sections_google_workspace.id;


--
-- Name: components_sections_hero_sections; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_hero_sections (
    id integer NOT NULL,
    badge character varying(255),
    heading text,
    description text
);


ALTER TABLE public.components_sections_hero_sections OWNER TO momtaz_user;

--
-- Name: components_sections_hero_sections_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_hero_sections_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_sections_hero_sections_cmps OWNER TO momtaz_user;

--
-- Name: components_sections_hero_sections_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_hero_sections_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_hero_sections_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_hero_sections_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_hero_sections_cmps_id_seq OWNED BY public.components_sections_hero_sections_cmps.id;


--
-- Name: components_sections_hero_sections_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_hero_sections_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_hero_sections_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_hero_sections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_hero_sections_id_seq OWNED BY public.components_sections_hero_sections.id;


--
-- Name: components_sections_pricing_sections; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_pricing_sections (
    id integer NOT NULL,
    heading character varying(255),
    description text,
    cta_text character varying(255)
);


ALTER TABLE public.components_sections_pricing_sections OWNER TO momtaz_user;

--
-- Name: components_sections_pricing_sections_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_pricing_sections_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_sections_pricing_sections_cmps OWNER TO momtaz_user;

--
-- Name: components_sections_pricing_sections_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_pricing_sections_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_pricing_sections_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_pricing_sections_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_pricing_sections_cmps_id_seq OWNED BY public.components_sections_pricing_sections_cmps.id;


--
-- Name: components_sections_pricing_sections_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_pricing_sections_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_pricing_sections_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_pricing_sections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_pricing_sections_id_seq OWNED BY public.components_sections_pricing_sections.id;


--
-- Name: components_sections_services_sections; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_services_sections (
    id integer NOT NULL,
    heading character varying(255),
    description text
);


ALTER TABLE public.components_sections_services_sections OWNER TO momtaz_user;

--
-- Name: components_sections_services_sections_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_services_sections_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_sections_services_sections_cmps OWNER TO momtaz_user;

--
-- Name: components_sections_services_sections_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_services_sections_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_services_sections_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_services_sections_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_services_sections_cmps_id_seq OWNED BY public.components_sections_services_sections_cmps.id;


--
-- Name: components_sections_services_sections_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_services_sections_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_services_sections_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_services_sections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_services_sections_id_seq OWNED BY public.components_sections_services_sections.id;


--
-- Name: components_sections_testimonials; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_testimonials (
    id integer NOT NULL,
    heading character varying(255),
    description text
);


ALTER TABLE public.components_sections_testimonials OWNER TO momtaz_user;

--
-- Name: components_sections_testimonials_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_testimonials_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_sections_testimonials_cmps OWNER TO momtaz_user;

--
-- Name: components_sections_testimonials_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_testimonials_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_testimonials_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_testimonials_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_testimonials_cmps_id_seq OWNED BY public.components_sections_testimonials_cmps.id;


--
-- Name: components_sections_testimonials_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_testimonials_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_testimonials_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_testimonials_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_testimonials_id_seq OWNED BY public.components_sections_testimonials.id;


--
-- Name: components_sections_why_choose_us; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_why_choose_us (
    id integer NOT NULL,
    heading character varying(255),
    description text
);


ALTER TABLE public.components_sections_why_choose_us OWNER TO momtaz_user;

--
-- Name: components_sections_why_choose_us_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_sections_why_choose_us_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_sections_why_choose_us_cmps OWNER TO momtaz_user;

--
-- Name: components_sections_why_choose_us_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_why_choose_us_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_why_choose_us_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_why_choose_us_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_why_choose_us_cmps_id_seq OWNED BY public.components_sections_why_choose_us_cmps.id;


--
-- Name: components_sections_why_choose_us_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_sections_why_choose_us_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_sections_why_choose_us_id_seq OWNER TO momtaz_user;

--
-- Name: components_sections_why_choose_us_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_sections_why_choose_us_id_seq OWNED BY public.components_sections_why_choose_us.id;


--
-- Name: components_shared_avatars; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_avatars (
    id integer NOT NULL,
    initials character varying(255),
    background_color character varying(255)
);


ALTER TABLE public.components_shared_avatars OWNER TO momtaz_user;

--
-- Name: components_shared_avatars_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_avatars_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_avatars_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_avatars_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_avatars_id_seq OWNED BY public.components_shared_avatars.id;


--
-- Name: components_shared_buttons; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_buttons (
    id integer NOT NULL,
    text character varying(255),
    variant character varying(255),
    size character varying(255),
    href character varying(255),
    on_click character varying(255),
    icon character varying(255)
);


ALTER TABLE public.components_shared_buttons OWNER TO momtaz_user;

--
-- Name: components_shared_buttons_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_buttons_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_buttons_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_buttons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_buttons_id_seq OWNED BY public.components_shared_buttons.id;


--
-- Name: components_shared_company_logos; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_company_logos (
    id integer NOT NULL,
    name character varying(255)
);


ALTER TABLE public.components_shared_company_logos OWNER TO momtaz_user;

--
-- Name: components_shared_company_logos_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_company_logos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_company_logos_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_company_logos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_company_logos_id_seq OWNED BY public.components_shared_company_logos.id;


--
-- Name: components_shared_feature_cards; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_feature_cards (
    id integer NOT NULL,
    title character varying(255),
    description text,
    icon character varying(255),
    icon_color character varying(255)
);


ALTER TABLE public.components_shared_feature_cards OWNER TO momtaz_user;

--
-- Name: components_shared_feature_cards_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_feature_cards_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_feature_cards_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_feature_cards_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_feature_cards_id_seq OWNED BY public.components_shared_feature_cards.id;


--
-- Name: components_shared_feature_items; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_feature_items (
    id integer NOT NULL,
    text character varying(255),
    icon character varying(255)
);


ALTER TABLE public.components_shared_feature_items OWNER TO momtaz_user;

--
-- Name: components_shared_feature_items_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_feature_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_feature_items_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_feature_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_feature_items_id_seq OWNED BY public.components_shared_feature_items.id;


--
-- Name: components_shared_final_ctas; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_final_ctas (
    id integer NOT NULL,
    heading character varying(255),
    description text
);


ALTER TABLE public.components_shared_final_ctas OWNER TO momtaz_user;

--
-- Name: components_shared_final_ctas_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_final_ctas_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_shared_final_ctas_cmps OWNER TO momtaz_user;

--
-- Name: components_shared_final_ctas_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_final_ctas_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_final_ctas_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_final_ctas_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_final_ctas_cmps_id_seq OWNED BY public.components_shared_final_ctas_cmps.id;


--
-- Name: components_shared_final_ctas_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_final_ctas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_final_ctas_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_final_ctas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_final_ctas_id_seq OWNED BY public.components_shared_final_ctas.id;


--
-- Name: components_shared_overall_ratings; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_overall_ratings (
    id integer NOT NULL,
    rating numeric(10,2),
    max_rating integer,
    review_count character varying(255),
    description character varying(255),
    cta_text character varying(255)
);


ALTER TABLE public.components_shared_overall_ratings OWNER TO momtaz_user;

--
-- Name: components_shared_overall_ratings_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_overall_ratings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_overall_ratings_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_overall_ratings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_overall_ratings_id_seq OWNED BY public.components_shared_overall_ratings.id;


--
-- Name: components_shared_pricing_plans; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_pricing_plans (
    id integer NOT NULL,
    name character varying(255),
    description character varying(255),
    price character varying(255),
    period character varying(255),
    is_popular boolean,
    badge_text character varying(255)
);


ALTER TABLE public.components_shared_pricing_plans OWNER TO momtaz_user;

--
-- Name: components_shared_pricing_plans_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_pricing_plans_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_shared_pricing_plans_cmps OWNER TO momtaz_user;

--
-- Name: components_shared_pricing_plans_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_pricing_plans_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_pricing_plans_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_pricing_plans_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_pricing_plans_cmps_id_seq OWNED BY public.components_shared_pricing_plans_cmps.id;


--
-- Name: components_shared_pricing_plans_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_pricing_plans_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_pricing_plans_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_pricing_plans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_pricing_plans_id_seq OWNED BY public.components_shared_pricing_plans.id;


--
-- Name: components_shared_seos; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_seos (
    id integer NOT NULL,
    meta_title character varying(255),
    meta_description text,
    keywords text,
    og_title character varying(255),
    og_description text
);


ALTER TABLE public.components_shared_seos OWNER TO momtaz_user;

--
-- Name: components_shared_seos_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_seos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_seos_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_seos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_seos_id_seq OWNED BY public.components_shared_seos.id;


--
-- Name: components_shared_service_cards; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_service_cards (
    id integer NOT NULL,
    title character varying(255),
    description text,
    icon character varying(255),
    animation_delay character varying(255)
);


ALTER TABLE public.components_shared_service_cards OWNER TO momtaz_user;

--
-- Name: components_shared_service_cards_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_service_cards_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_service_cards_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_service_cards_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_service_cards_id_seq OWNED BY public.components_shared_service_cards.id;


--
-- Name: components_shared_social_proofs; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_social_proofs (
    id integer NOT NULL,
    stat_number character varying(255),
    stat_label character varying(255)
);


ALTER TABLE public.components_shared_social_proofs OWNER TO momtaz_user;

--
-- Name: components_shared_social_proofs_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_social_proofs_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_shared_social_proofs_cmps OWNER TO momtaz_user;

--
-- Name: components_shared_social_proofs_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_social_proofs_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_social_proofs_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_social_proofs_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_social_proofs_cmps_id_seq OWNED BY public.components_shared_social_proofs_cmps.id;


--
-- Name: components_shared_social_proofs_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_social_proofs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_social_proofs_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_social_proofs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_social_proofs_id_seq OWNED BY public.components_shared_social_proofs.id;


--
-- Name: components_shared_stat_items; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_stat_items (
    id integer NOT NULL,
    number character varying(255),
    label character varying(255)
);


ALTER TABLE public.components_shared_stat_items OWNER TO momtaz_user;

--
-- Name: components_shared_stat_items_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_stat_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_stat_items_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_stat_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_stat_items_id_seq OWNED BY public.components_shared_stat_items.id;


--
-- Name: components_shared_stats_sections; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_stats_sections (
    id integer NOT NULL
);


ALTER TABLE public.components_shared_stats_sections OWNER TO momtaz_user;

--
-- Name: components_shared_stats_sections_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_stats_sections_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_shared_stats_sections_cmps OWNER TO momtaz_user;

--
-- Name: components_shared_stats_sections_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_stats_sections_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_stats_sections_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_stats_sections_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_stats_sections_cmps_id_seq OWNED BY public.components_shared_stats_sections_cmps.id;


--
-- Name: components_shared_stats_sections_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_stats_sections_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_stats_sections_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_stats_sections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_stats_sections_id_seq OWNED BY public.components_shared_stats_sections.id;


--
-- Name: components_shared_testimonials; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_testimonials (
    id integer NOT NULL,
    quote text,
    author character varying(255),
    "position" character varying(255),
    rating integer
);


ALTER TABLE public.components_shared_testimonials OWNER TO momtaz_user;

--
-- Name: components_shared_testimonials_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_testimonials_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.components_shared_testimonials_cmps OWNER TO momtaz_user;

--
-- Name: components_shared_testimonials_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_testimonials_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_testimonials_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_testimonials_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_testimonials_cmps_id_seq OWNED BY public.components_shared_testimonials_cmps.id;


--
-- Name: components_shared_testimonials_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_testimonials_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_testimonials_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_testimonials_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_testimonials_id_seq OWNED BY public.components_shared_testimonials.id;


--
-- Name: components_shared_tld_options; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_tld_options (
    id integer NOT NULL,
    value character varying(255),
    label character varying(255)
);


ALTER TABLE public.components_shared_tld_options OWNER TO momtaz_user;

--
-- Name: components_shared_tld_options_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_tld_options_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_tld_options_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_tld_options_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_tld_options_id_seq OWNED BY public.components_shared_tld_options.id;


--
-- Name: components_shared_trust_indicators; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.components_shared_trust_indicators (
    id integer NOT NULL,
    title character varying(255),
    description text,
    icon character varying(255)
);


ALTER TABLE public.components_shared_trust_indicators OWNER TO momtaz_user;

--
-- Name: components_shared_trust_indicators_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.components_shared_trust_indicators_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.components_shared_trust_indicators_id_seq OWNER TO momtaz_user;

--
-- Name: components_shared_trust_indicators_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.components_shared_trust_indicators_id_seq OWNED BY public.components_shared_trust_indicators.id;


--
-- Name: files; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.files (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    alternative_text character varying(255),
    caption character varying(255),
    width integer,
    height integer,
    formats jsonb,
    hash character varying(255),
    ext character varying(255),
    mime character varying(255),
    size numeric(10,2),
    url character varying(255),
    preview_url character varying(255),
    provider character varying(255),
    provider_metadata jsonb,
    folder_path character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.files OWNER TO momtaz_user;

--
-- Name: files_folder_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.files_folder_lnk (
    id integer NOT NULL,
    file_id integer,
    folder_id integer,
    file_ord double precision
);


ALTER TABLE public.files_folder_lnk OWNER TO momtaz_user;

--
-- Name: files_folder_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.files_folder_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.files_folder_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: files_folder_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.files_folder_lnk_id_seq OWNED BY public.files_folder_lnk.id;


--
-- Name: files_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.files_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.files_id_seq OWNER TO momtaz_user;

--
-- Name: files_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.files_id_seq OWNED BY public.files.id;


--
-- Name: files_related_mph; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.files_related_mph (
    id integer NOT NULL,
    file_id integer,
    related_id integer,
    related_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.files_related_mph OWNER TO momtaz_user;

--
-- Name: files_related_mph_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.files_related_mph_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.files_related_mph_id_seq OWNER TO momtaz_user;

--
-- Name: files_related_mph_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.files_related_mph_id_seq OWNED BY public.files_related_mph.id;


--
-- Name: homepages; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.homepages (
    id integer NOT NULL,
    document_id character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.homepages OWNER TO momtaz_user;

--
-- Name: homepages_cmps; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.homepages_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.homepages_cmps OWNER TO momtaz_user;

--
-- Name: homepages_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.homepages_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.homepages_cmps_id_seq OWNER TO momtaz_user;

--
-- Name: homepages_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.homepages_cmps_id_seq OWNED BY public.homepages_cmps.id;


--
-- Name: homepages_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.homepages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.homepages_id_seq OWNER TO momtaz_user;

--
-- Name: homepages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.homepages_id_seq OWNED BY public.homepages.id;


--
-- Name: i18n_locale; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.i18n_locale (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    code character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.i18n_locale OWNER TO momtaz_user;

--
-- Name: i18n_locale_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.i18n_locale_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.i18n_locale_id_seq OWNER TO momtaz_user;

--
-- Name: i18n_locale_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.i18n_locale_id_seq OWNED BY public.i18n_locale.id;


--
-- Name: strapi_api_token_permissions; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_api_token_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_api_token_permissions OWNER TO momtaz_user;

--
-- Name: strapi_api_token_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_api_token_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_api_token_permissions_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_api_token_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_api_token_permissions_id_seq OWNED BY public.strapi_api_token_permissions.id;


--
-- Name: strapi_api_token_permissions_token_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_api_token_permissions_token_lnk (
    id integer NOT NULL,
    api_token_permission_id integer,
    api_token_id integer,
    api_token_permission_ord double precision
);


ALTER TABLE public.strapi_api_token_permissions_token_lnk OWNER TO momtaz_user;

--
-- Name: strapi_api_token_permissions_token_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_api_token_permissions_token_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_api_token_permissions_token_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_api_token_permissions_token_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_api_token_permissions_token_lnk_id_seq OWNED BY public.strapi_api_token_permissions_token_lnk.id;


--
-- Name: strapi_api_tokens; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_api_tokens (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    description character varying(255),
    type character varying(255),
    access_key character varying(255),
    encrypted_key text,
    last_used_at timestamp(6) without time zone,
    expires_at timestamp(6) without time zone,
    lifespan bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_api_tokens OWNER TO momtaz_user;

--
-- Name: strapi_api_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_api_tokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_api_tokens_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_api_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_api_tokens_id_seq OWNED BY public.strapi_api_tokens.id;


--
-- Name: strapi_core_store_settings; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_core_store_settings (
    id integer NOT NULL,
    key character varying(255),
    value text,
    type character varying(255),
    environment character varying(255),
    tag character varying(255)
);


ALTER TABLE public.strapi_core_store_settings OWNER TO momtaz_user;

--
-- Name: strapi_core_store_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_core_store_settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_core_store_settings_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_core_store_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_core_store_settings_id_seq OWNED BY public.strapi_core_store_settings.id;


--
-- Name: strapi_database_schema; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_database_schema (
    id integer NOT NULL,
    schema json,
    "time" timestamp without time zone,
    hash character varying(255)
);


ALTER TABLE public.strapi_database_schema OWNER TO momtaz_user;

--
-- Name: strapi_database_schema_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_database_schema_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_database_schema_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_database_schema_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_database_schema_id_seq OWNED BY public.strapi_database_schema.id;


--
-- Name: strapi_history_versions; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_history_versions (
    id integer NOT NULL,
    content_type character varying(255) NOT NULL,
    related_document_id character varying(255),
    locale character varying(255),
    status character varying(255),
    data jsonb,
    schema jsonb,
    created_at timestamp(6) without time zone,
    created_by_id integer
);


ALTER TABLE public.strapi_history_versions OWNER TO momtaz_user;

--
-- Name: strapi_history_versions_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_history_versions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_history_versions_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_history_versions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_history_versions_id_seq OWNED BY public.strapi_history_versions.id;


--
-- Name: strapi_migrations; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_migrations (
    id integer NOT NULL,
    name character varying(255),
    "time" timestamp without time zone
);


ALTER TABLE public.strapi_migrations OWNER TO momtaz_user;

--
-- Name: strapi_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_migrations_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_migrations_id_seq OWNED BY public.strapi_migrations.id;


--
-- Name: strapi_migrations_internal; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_migrations_internal (
    id integer NOT NULL,
    name character varying(255),
    "time" timestamp without time zone
);


ALTER TABLE public.strapi_migrations_internal OWNER TO momtaz_user;

--
-- Name: strapi_migrations_internal_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_migrations_internal_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_migrations_internal_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_migrations_internal_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_migrations_internal_id_seq OWNED BY public.strapi_migrations_internal.id;


--
-- Name: strapi_release_actions; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_release_actions (
    id integer NOT NULL,
    document_id character varying(255),
    type character varying(255),
    content_type character varying(255),
    entry_document_id character varying(255),
    locale character varying(255),
    is_entry_valid boolean,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer
);


ALTER TABLE public.strapi_release_actions OWNER TO momtaz_user;

--
-- Name: strapi_release_actions_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_release_actions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_release_actions_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_release_actions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_release_actions_id_seq OWNED BY public.strapi_release_actions.id;


--
-- Name: strapi_release_actions_release_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_release_actions_release_lnk (
    id integer NOT NULL,
    release_action_id integer,
    release_id integer,
    release_action_ord double precision
);


ALTER TABLE public.strapi_release_actions_release_lnk OWNER TO momtaz_user;

--
-- Name: strapi_release_actions_release_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_release_actions_release_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_release_actions_release_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_release_actions_release_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_release_actions_release_lnk_id_seq OWNED BY public.strapi_release_actions_release_lnk.id;


--
-- Name: strapi_releases; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_releases (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    released_at timestamp(6) without time zone,
    scheduled_at timestamp(6) without time zone,
    timezone character varying(255),
    status character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_releases OWNER TO momtaz_user;

--
-- Name: strapi_releases_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_releases_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_releases_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_releases_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_releases_id_seq OWNED BY public.strapi_releases.id;


--
-- Name: strapi_transfer_token_permissions; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_transfer_token_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_transfer_token_permissions OWNER TO momtaz_user;

--
-- Name: strapi_transfer_token_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_transfer_token_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_transfer_token_permissions_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_transfer_token_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_transfer_token_permissions_id_seq OWNED BY public.strapi_transfer_token_permissions.id;


--
-- Name: strapi_transfer_token_permissions_token_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_transfer_token_permissions_token_lnk (
    id integer NOT NULL,
    transfer_token_permission_id integer,
    transfer_token_id integer,
    transfer_token_permission_ord double precision
);


ALTER TABLE public.strapi_transfer_token_permissions_token_lnk OWNER TO momtaz_user;

--
-- Name: strapi_transfer_token_permissions_token_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_transfer_token_permissions_token_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_transfer_token_permissions_token_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_transfer_token_permissions_token_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_transfer_token_permissions_token_lnk_id_seq OWNED BY public.strapi_transfer_token_permissions_token_lnk.id;


--
-- Name: strapi_transfer_tokens; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_transfer_tokens (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    description character varying(255),
    access_key character varying(255),
    last_used_at timestamp(6) without time zone,
    expires_at timestamp(6) without time zone,
    lifespan bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_transfer_tokens OWNER TO momtaz_user;

--
-- Name: strapi_transfer_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_transfer_tokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_transfer_tokens_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_transfer_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_transfer_tokens_id_seq OWNED BY public.strapi_transfer_tokens.id;


--
-- Name: strapi_webhooks; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_webhooks (
    id integer NOT NULL,
    name character varying(255),
    url text,
    headers jsonb,
    events jsonb,
    enabled boolean
);


ALTER TABLE public.strapi_webhooks OWNER TO momtaz_user;

--
-- Name: strapi_webhooks_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_webhooks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_webhooks_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_webhooks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_webhooks_id_seq OWNED BY public.strapi_webhooks.id;


--
-- Name: strapi_workflows; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_workflows (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    content_types jsonb,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_workflows OWNER TO momtaz_user;

--
-- Name: strapi_workflows_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_workflows_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_workflows_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_workflows_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_workflows_id_seq OWNED BY public.strapi_workflows.id;


--
-- Name: strapi_workflows_stage_required_to_publish_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_workflows_stage_required_to_publish_lnk (
    id integer NOT NULL,
    workflow_id integer,
    workflow_stage_id integer
);


ALTER TABLE public.strapi_workflows_stage_required_to_publish_lnk OWNER TO momtaz_user;

--
-- Name: strapi_workflows_stage_required_to_publish_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_workflows_stage_required_to_publish_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_workflows_stage_required_to_publish_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_workflows_stage_required_to_publish_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_workflows_stage_required_to_publish_lnk_id_seq OWNED BY public.strapi_workflows_stage_required_to_publish_lnk.id;


--
-- Name: strapi_workflows_stages; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_workflows_stages (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    color character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_workflows_stages OWNER TO momtaz_user;

--
-- Name: strapi_workflows_stages_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_workflows_stages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_workflows_stages_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_workflows_stages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_workflows_stages_id_seq OWNED BY public.strapi_workflows_stages.id;


--
-- Name: strapi_workflows_stages_permissions_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_workflows_stages_permissions_lnk (
    id integer NOT NULL,
    workflow_stage_id integer,
    permission_id integer,
    permission_ord double precision
);


ALTER TABLE public.strapi_workflows_stages_permissions_lnk OWNER TO momtaz_user;

--
-- Name: strapi_workflows_stages_permissions_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_workflows_stages_permissions_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_workflows_stages_permissions_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_workflows_stages_permissions_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_workflows_stages_permissions_lnk_id_seq OWNED BY public.strapi_workflows_stages_permissions_lnk.id;


--
-- Name: strapi_workflows_stages_workflow_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.strapi_workflows_stages_workflow_lnk (
    id integer NOT NULL,
    workflow_stage_id integer,
    workflow_id integer,
    workflow_stage_ord double precision
);


ALTER TABLE public.strapi_workflows_stages_workflow_lnk OWNER TO momtaz_user;

--
-- Name: strapi_workflows_stages_workflow_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.strapi_workflows_stages_workflow_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.strapi_workflows_stages_workflow_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: strapi_workflows_stages_workflow_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.strapi_workflows_stages_workflow_lnk_id_seq OWNED BY public.strapi_workflows_stages_workflow_lnk.id;


--
-- Name: up_permissions; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.up_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.up_permissions OWNER TO momtaz_user;

--
-- Name: up_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.up_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.up_permissions_id_seq OWNER TO momtaz_user;

--
-- Name: up_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.up_permissions_id_seq OWNED BY public.up_permissions.id;


--
-- Name: up_permissions_role_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.up_permissions_role_lnk (
    id integer NOT NULL,
    permission_id integer,
    role_id integer,
    permission_ord double precision
);


ALTER TABLE public.up_permissions_role_lnk OWNER TO momtaz_user;

--
-- Name: up_permissions_role_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.up_permissions_role_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.up_permissions_role_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: up_permissions_role_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.up_permissions_role_lnk_id_seq OWNED BY public.up_permissions_role_lnk.id;


--
-- Name: up_roles; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.up_roles (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    description character varying(255),
    type character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.up_roles OWNER TO momtaz_user;

--
-- Name: up_roles_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.up_roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.up_roles_id_seq OWNER TO momtaz_user;

--
-- Name: up_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.up_roles_id_seq OWNED BY public.up_roles.id;


--
-- Name: up_users; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.up_users (
    id integer NOT NULL,
    document_id character varying(255),
    username character varying(255),
    email character varying(255),
    provider character varying(255),
    password character varying(255),
    reset_password_token character varying(255),
    confirmation_token character varying(255),
    confirmed boolean,
    blocked boolean,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.up_users OWNER TO momtaz_user;

--
-- Name: up_users_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.up_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.up_users_id_seq OWNER TO momtaz_user;

--
-- Name: up_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.up_users_id_seq OWNED BY public.up_users.id;


--
-- Name: up_users_role_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.up_users_role_lnk (
    id integer NOT NULL,
    user_id integer,
    role_id integer,
    user_ord double precision
);


ALTER TABLE public.up_users_role_lnk OWNER TO momtaz_user;

--
-- Name: up_users_role_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.up_users_role_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.up_users_role_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: up_users_role_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.up_users_role_lnk_id_seq OWNED BY public.up_users_role_lnk.id;


--
-- Name: upload_folders; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.upload_folders (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    path_id integer,
    path character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.upload_folders OWNER TO momtaz_user;

--
-- Name: upload_folders_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.upload_folders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.upload_folders_id_seq OWNER TO momtaz_user;

--
-- Name: upload_folders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.upload_folders_id_seq OWNED BY public.upload_folders.id;


--
-- Name: upload_folders_parent_lnk; Type: TABLE; Schema: public; Owner: momtaz_user
--

CREATE TABLE public.upload_folders_parent_lnk (
    id integer NOT NULL,
    folder_id integer,
    inv_folder_id integer,
    folder_ord double precision
);


ALTER TABLE public.upload_folders_parent_lnk OWNER TO momtaz_user;

--
-- Name: upload_folders_parent_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: momtaz_user
--

CREATE SEQUENCE public.upload_folders_parent_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.upload_folders_parent_lnk_id_seq OWNER TO momtaz_user;

--
-- Name: upload_folders_parent_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: momtaz_user
--

ALTER SEQUENCE public.upload_folders_parent_lnk_id_seq OWNED BY public.upload_folders_parent_lnk.id;


--
-- Name: admin_permissions id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_permissions ALTER COLUMN id SET DEFAULT nextval('public.admin_permissions_id_seq'::regclass);


--
-- Name: admin_permissions_role_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_permissions_role_lnk ALTER COLUMN id SET DEFAULT nextval('public.admin_permissions_role_lnk_id_seq'::regclass);


--
-- Name: admin_roles id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_roles ALTER COLUMN id SET DEFAULT nextval('public.admin_roles_id_seq'::regclass);


--
-- Name: admin_users id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_users ALTER COLUMN id SET DEFAULT nextval('public.admin_users_id_seq'::regclass);


--
-- Name: admin_users_roles_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_users_roles_lnk ALTER COLUMN id SET DEFAULT nextval('public.admin_users_roles_lnk_id_seq'::regclass);


--
-- Name: components_sections_company_logos id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_company_logos ALTER COLUMN id SET DEFAULT nextval('public.components_sections_company_logos_id_seq'::regclass);


--
-- Name: components_sections_company_logos_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_company_logos_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_sections_company_logos_cmps_id_seq'::regclass);


--
-- Name: components_sections_domain_search id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_domain_search ALTER COLUMN id SET DEFAULT nextval('public.components_sections_domain_search_id_seq'::regclass);


--
-- Name: components_sections_domain_search_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_domain_search_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_sections_domain_search_cmps_id_seq'::regclass);


--
-- Name: components_sections_enhanced_ctas id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_enhanced_ctas ALTER COLUMN id SET DEFAULT nextval('public.components_sections_enhanced_ctas_id_seq'::regclass);


--
-- Name: components_sections_enhanced_ctas_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_enhanced_ctas_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_sections_enhanced_ctas_cmps_id_seq'::regclass);


--
-- Name: components_sections_google_workspace id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_google_workspace ALTER COLUMN id SET DEFAULT nextval('public.components_sections_google_workspace_id_seq'::regclass);


--
-- Name: components_sections_google_workspace_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_google_workspace_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_sections_google_workspace_cmps_id_seq'::regclass);


--
-- Name: components_sections_hero_sections id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_hero_sections ALTER COLUMN id SET DEFAULT nextval('public.components_sections_hero_sections_id_seq'::regclass);


--
-- Name: components_sections_hero_sections_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_hero_sections_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_sections_hero_sections_cmps_id_seq'::regclass);


--
-- Name: components_sections_pricing_sections id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_pricing_sections ALTER COLUMN id SET DEFAULT nextval('public.components_sections_pricing_sections_id_seq'::regclass);


--
-- Name: components_sections_pricing_sections_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_pricing_sections_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_sections_pricing_sections_cmps_id_seq'::regclass);


--
-- Name: components_sections_services_sections id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_services_sections ALTER COLUMN id SET DEFAULT nextval('public.components_sections_services_sections_id_seq'::regclass);


--
-- Name: components_sections_services_sections_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_services_sections_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_sections_services_sections_cmps_id_seq'::regclass);


--
-- Name: components_sections_testimonials id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_testimonials ALTER COLUMN id SET DEFAULT nextval('public.components_sections_testimonials_id_seq'::regclass);


--
-- Name: components_sections_testimonials_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_testimonials_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_sections_testimonials_cmps_id_seq'::regclass);


--
-- Name: components_sections_why_choose_us id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_why_choose_us ALTER COLUMN id SET DEFAULT nextval('public.components_sections_why_choose_us_id_seq'::regclass);


--
-- Name: components_sections_why_choose_us_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_why_choose_us_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_sections_why_choose_us_cmps_id_seq'::regclass);


--
-- Name: components_shared_avatars id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_avatars ALTER COLUMN id SET DEFAULT nextval('public.components_shared_avatars_id_seq'::regclass);


--
-- Name: components_shared_buttons id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_buttons ALTER COLUMN id SET DEFAULT nextval('public.components_shared_buttons_id_seq'::regclass);


--
-- Name: components_shared_company_logos id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_company_logos ALTER COLUMN id SET DEFAULT nextval('public.components_shared_company_logos_id_seq'::regclass);


--
-- Name: components_shared_feature_cards id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_feature_cards ALTER COLUMN id SET DEFAULT nextval('public.components_shared_feature_cards_id_seq'::regclass);


--
-- Name: components_shared_feature_items id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_feature_items ALTER COLUMN id SET DEFAULT nextval('public.components_shared_feature_items_id_seq'::regclass);


--
-- Name: components_shared_final_ctas id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_final_ctas ALTER COLUMN id SET DEFAULT nextval('public.components_shared_final_ctas_id_seq'::regclass);


--
-- Name: components_shared_final_ctas_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_final_ctas_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_shared_final_ctas_cmps_id_seq'::regclass);


--
-- Name: components_shared_overall_ratings id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_overall_ratings ALTER COLUMN id SET DEFAULT nextval('public.components_shared_overall_ratings_id_seq'::regclass);


--
-- Name: components_shared_pricing_plans id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_pricing_plans ALTER COLUMN id SET DEFAULT nextval('public.components_shared_pricing_plans_id_seq'::regclass);


--
-- Name: components_shared_pricing_plans_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_pricing_plans_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_shared_pricing_plans_cmps_id_seq'::regclass);


--
-- Name: components_shared_seos id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_seos ALTER COLUMN id SET DEFAULT nextval('public.components_shared_seos_id_seq'::regclass);


--
-- Name: components_shared_service_cards id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_service_cards ALTER COLUMN id SET DEFAULT nextval('public.components_shared_service_cards_id_seq'::regclass);


--
-- Name: components_shared_social_proofs id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_social_proofs ALTER COLUMN id SET DEFAULT nextval('public.components_shared_social_proofs_id_seq'::regclass);


--
-- Name: components_shared_social_proofs_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_social_proofs_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_shared_social_proofs_cmps_id_seq'::regclass);


--
-- Name: components_shared_stat_items id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_stat_items ALTER COLUMN id SET DEFAULT nextval('public.components_shared_stat_items_id_seq'::regclass);


--
-- Name: components_shared_stats_sections id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_stats_sections ALTER COLUMN id SET DEFAULT nextval('public.components_shared_stats_sections_id_seq'::regclass);


--
-- Name: components_shared_stats_sections_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_stats_sections_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_shared_stats_sections_cmps_id_seq'::regclass);


--
-- Name: components_shared_testimonials id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_testimonials ALTER COLUMN id SET DEFAULT nextval('public.components_shared_testimonials_id_seq'::regclass);


--
-- Name: components_shared_testimonials_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_testimonials_cmps ALTER COLUMN id SET DEFAULT nextval('public.components_shared_testimonials_cmps_id_seq'::regclass);


--
-- Name: components_shared_tld_options id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_tld_options ALTER COLUMN id SET DEFAULT nextval('public.components_shared_tld_options_id_seq'::regclass);


--
-- Name: components_shared_trust_indicators id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_trust_indicators ALTER COLUMN id SET DEFAULT nextval('public.components_shared_trust_indicators_id_seq'::regclass);


--
-- Name: files id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files ALTER COLUMN id SET DEFAULT nextval('public.files_id_seq'::regclass);


--
-- Name: files_folder_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files_folder_lnk ALTER COLUMN id SET DEFAULT nextval('public.files_folder_lnk_id_seq'::regclass);


--
-- Name: files_related_mph id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files_related_mph ALTER COLUMN id SET DEFAULT nextval('public.files_related_mph_id_seq'::regclass);


--
-- Name: homepages id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.homepages ALTER COLUMN id SET DEFAULT nextval('public.homepages_id_seq'::regclass);


--
-- Name: homepages_cmps id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.homepages_cmps ALTER COLUMN id SET DEFAULT nextval('public.homepages_cmps_id_seq'::regclass);


--
-- Name: i18n_locale id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.i18n_locale ALTER COLUMN id SET DEFAULT nextval('public.i18n_locale_id_seq'::regclass);


--
-- Name: strapi_api_token_permissions id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_token_permissions ALTER COLUMN id SET DEFAULT nextval('public.strapi_api_token_permissions_id_seq'::regclass);


--
-- Name: strapi_api_token_permissions_token_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_token_permissions_token_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_api_token_permissions_token_lnk_id_seq'::regclass);


--
-- Name: strapi_api_tokens id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_tokens ALTER COLUMN id SET DEFAULT nextval('public.strapi_api_tokens_id_seq'::regclass);


--
-- Name: strapi_core_store_settings id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_core_store_settings ALTER COLUMN id SET DEFAULT nextval('public.strapi_core_store_settings_id_seq'::regclass);


--
-- Name: strapi_database_schema id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_database_schema ALTER COLUMN id SET DEFAULT nextval('public.strapi_database_schema_id_seq'::regclass);


--
-- Name: strapi_history_versions id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_history_versions ALTER COLUMN id SET DEFAULT nextval('public.strapi_history_versions_id_seq'::regclass);


--
-- Name: strapi_migrations id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_migrations ALTER COLUMN id SET DEFAULT nextval('public.strapi_migrations_id_seq'::regclass);


--
-- Name: strapi_migrations_internal id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_migrations_internal ALTER COLUMN id SET DEFAULT nextval('public.strapi_migrations_internal_id_seq'::regclass);


--
-- Name: strapi_release_actions id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_release_actions ALTER COLUMN id SET DEFAULT nextval('public.strapi_release_actions_id_seq'::regclass);


--
-- Name: strapi_release_actions_release_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_release_actions_release_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_release_actions_release_lnk_id_seq'::regclass);


--
-- Name: strapi_releases id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_releases ALTER COLUMN id SET DEFAULT nextval('public.strapi_releases_id_seq'::regclass);


--
-- Name: strapi_transfer_token_permissions id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions ALTER COLUMN id SET DEFAULT nextval('public.strapi_transfer_token_permissions_id_seq'::regclass);


--
-- Name: strapi_transfer_token_permissions_token_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions_token_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_transfer_token_permissions_token_lnk_id_seq'::regclass);


--
-- Name: strapi_transfer_tokens id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_tokens ALTER COLUMN id SET DEFAULT nextval('public.strapi_transfer_tokens_id_seq'::regclass);


--
-- Name: strapi_webhooks id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_webhooks ALTER COLUMN id SET DEFAULT nextval('public.strapi_webhooks_id_seq'::regclass);


--
-- Name: strapi_workflows id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows ALTER COLUMN id SET DEFAULT nextval('public.strapi_workflows_id_seq'::regclass);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stage_required_to_publish_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_workflows_stage_required_to_publish_lnk_id_seq'::regclass);


--
-- Name: strapi_workflows_stages id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages ALTER COLUMN id SET DEFAULT nextval('public.strapi_workflows_stages_id_seq'::regclass);


--
-- Name: strapi_workflows_stages_permissions_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages_permissions_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_workflows_stages_permissions_lnk_id_seq'::regclass);


--
-- Name: strapi_workflows_stages_workflow_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages_workflow_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_workflows_stages_workflow_lnk_id_seq'::regclass);


--
-- Name: up_permissions id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_permissions ALTER COLUMN id SET DEFAULT nextval('public.up_permissions_id_seq'::regclass);


--
-- Name: up_permissions_role_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_permissions_role_lnk ALTER COLUMN id SET DEFAULT nextval('public.up_permissions_role_lnk_id_seq'::regclass);


--
-- Name: up_roles id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_roles ALTER COLUMN id SET DEFAULT nextval('public.up_roles_id_seq'::regclass);


--
-- Name: up_users id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_users ALTER COLUMN id SET DEFAULT nextval('public.up_users_id_seq'::regclass);


--
-- Name: up_users_role_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_users_role_lnk ALTER COLUMN id SET DEFAULT nextval('public.up_users_role_lnk_id_seq'::regclass);


--
-- Name: upload_folders id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders ALTER COLUMN id SET DEFAULT nextval('public.upload_folders_id_seq'::regclass);


--
-- Name: upload_folders_parent_lnk id; Type: DEFAULT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders_parent_lnk ALTER COLUMN id SET DEFAULT nextval('public.upload_folders_parent_lnk_id_seq'::regclass);


--
-- Data for Name: admin_permissions; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.admin_permissions (id, document_id, action, action_parameters, subject, properties, conditions, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	br38z97n1j0dz0ly9m136jok	plugin::upload.read	{}	\N	{}	[]	2025-09-13 17:22:57.72	2025-09-13 17:22:57.72	2025-09-13 17:22:57.721	\N	\N	\N
2	kvi9s0mzpct7e2m9dfn06ooc	plugin::upload.configure-view	{}	\N	{}	[]	2025-09-13 17:22:57.734	2025-09-13 17:22:57.734	2025-09-13 17:22:57.734	\N	\N	\N
3	u7wfzfqku10ts3ts9oqoa1ym	plugin::upload.assets.create	{}	\N	{}	[]	2025-09-13 17:22:57.746	2025-09-13 17:22:57.746	2025-09-13 17:22:57.747	\N	\N	\N
4	insn5td9k6ripuv3k73uwayj	plugin::upload.assets.update	{}	\N	{}	[]	2025-09-13 17:22:57.759	2025-09-13 17:22:57.759	2025-09-13 17:22:57.759	\N	\N	\N
5	v37p9fupjojcn6ws2s4mki0v	plugin::upload.assets.download	{}	\N	{}	[]	2025-09-13 17:22:57.769	2025-09-13 17:22:57.769	2025-09-13 17:22:57.769	\N	\N	\N
6	jwspvi5ajxrd0nfx5hl71grd	plugin::upload.assets.copy-link	{}	\N	{}	[]	2025-09-13 17:22:57.78	2025-09-13 17:22:57.78	2025-09-13 17:22:57.78	\N	\N	\N
7	gg6arymtnj41gb6kko9oju16	plugin::upload.read	{}	\N	{}	["admin::is-creator"]	2025-09-13 17:22:57.793	2025-09-13 17:22:57.793	2025-09-13 17:22:57.793	\N	\N	\N
8	nkpi3lt5njacfjhgricojghg	plugin::upload.configure-view	{}	\N	{}	[]	2025-09-13 17:22:57.803	2025-09-13 17:22:57.803	2025-09-13 17:22:57.804	\N	\N	\N
9	hd0n2mt15wq7ojeu3d4z888x	plugin::upload.assets.create	{}	\N	{}	[]	2025-09-13 17:22:57.814	2025-09-13 17:22:57.814	2025-09-13 17:22:57.814	\N	\N	\N
10	op1repxzr2w64go5fhxdz2ax	plugin::upload.assets.update	{}	\N	{}	["admin::is-creator"]	2025-09-13 17:22:57.825	2025-09-13 17:22:57.825	2025-09-13 17:22:57.825	\N	\N	\N
11	w2qnxsu814h2915oh5yusitp	plugin::upload.assets.download	{}	\N	{}	[]	2025-09-13 17:22:57.836	2025-09-13 17:22:57.836	2025-09-13 17:22:57.836	\N	\N	\N
12	hmpfk4cq227i65s5dqwd2163	plugin::upload.assets.copy-link	{}	\N	{}	[]	2025-09-13 17:22:57.847	2025-09-13 17:22:57.847	2025-09-13 17:22:57.847	\N	\N	\N
13	bx9nfou1r6d5h2166gxaubk6	plugin::content-manager.explorer.create	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role"]}	[]	2025-09-13 17:22:57.894	2025-09-13 17:22:57.894	2025-09-13 17:22:57.895	\N	\N	\N
14	l90kp0gywty0jqjfsv4vxnm4	plugin::content-manager.explorer.read	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role"]}	[]	2025-09-13 17:22:57.907	2025-09-13 17:22:57.907	2025-09-13 17:22:57.908	\N	\N	\N
15	xixw2g9pkcf9cucdk38jdv09	plugin::content-manager.explorer.update	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role"]}	[]	2025-09-13 17:22:57.919	2025-09-13 17:22:57.919	2025-09-13 17:22:57.919	\N	\N	\N
16	lbbrrdrm8350ij5p8snkbqn4	plugin::content-manager.explorer.delete	{}	plugin::users-permissions.user	{}	[]	2025-09-13 17:22:57.929	2025-09-13 17:22:57.929	2025-09-13 17:22:57.929	\N	\N	\N
17	xqgsjue56re2425j25vjetmn	plugin::content-manager.explorer.publish	{}	plugin::users-permissions.user	{}	[]	2025-09-13 17:22:57.939	2025-09-13 17:22:57.939	2025-09-13 17:22:57.939	\N	\N	\N
18	ecrc8wxnmsp68izbmm91s5xq	plugin::content-manager.single-types.configure-view	{}	\N	{}	[]	2025-09-13 17:22:57.948	2025-09-13 17:22:57.948	2025-09-13 17:22:57.948	\N	\N	\N
19	q1l0un9hbwrjmxnz597pnzi7	plugin::content-manager.collection-types.configure-view	{}	\N	{}	[]	2025-09-13 17:22:57.958	2025-09-13 17:22:57.958	2025-09-13 17:22:57.958	\N	\N	\N
20	avnen65clghhv9pk1j4q474j	plugin::content-manager.components.configure-layout	{}	\N	{}	[]	2025-09-13 17:22:57.968	2025-09-13 17:22:57.968	2025-09-13 17:22:57.968	\N	\N	\N
21	t8fpyj0lu3bfwvgq6ohx8lof	plugin::content-type-builder.read	{}	\N	{}	[]	2025-09-13 17:22:57.978	2025-09-13 17:22:57.978	2025-09-13 17:22:57.978	\N	\N	\N
22	zhrim1cfjwc9g1nvk5p9hblq	plugin::email.settings.read	{}	\N	{}	[]	2025-09-13 17:22:57.99	2025-09-13 17:22:57.99	2025-09-13 17:22:57.99	\N	\N	\N
23	xh5cceiugb4fwuiwpxrznzhn	plugin::upload.read	{}	\N	{}	[]	2025-09-13 17:22:58.001	2025-09-13 17:22:58.001	2025-09-13 17:22:58.001	\N	\N	\N
24	q6uowfia5adumf6qazt1cg6f	plugin::upload.assets.create	{}	\N	{}	[]	2025-09-13 17:22:58.012	2025-09-13 17:22:58.012	2025-09-13 17:22:58.013	\N	\N	\N
25	glr9uksowuhr3liqnkxbzac7	plugin::upload.assets.update	{}	\N	{}	[]	2025-09-13 17:22:58.023	2025-09-13 17:22:58.023	2025-09-13 17:22:58.024	\N	\N	\N
26	dk0qpm9vhk5wek6zlqthpk80	plugin::upload.assets.download	{}	\N	{}	[]	2025-09-13 17:22:58.034	2025-09-13 17:22:58.034	2025-09-13 17:22:58.034	\N	\N	\N
27	tqc4odzqlcn89pj1h09znf9w	plugin::upload.assets.copy-link	{}	\N	{}	[]	2025-09-13 17:22:58.044	2025-09-13 17:22:58.044	2025-09-13 17:22:58.045	\N	\N	\N
28	lw7pqrygrk8kw1s1u5hu411f	plugin::upload.configure-view	{}	\N	{}	[]	2025-09-13 17:22:58.056	2025-09-13 17:22:58.056	2025-09-13 17:22:58.056	\N	\N	\N
29	acswus6b4kehyp9uo745pomj	plugin::upload.settings.read	{}	\N	{}	[]	2025-09-13 17:22:58.094	2025-09-13 17:22:58.094	2025-09-13 17:22:58.095	\N	\N	\N
30	ek799kb27un5hugimrbu73rm	plugin::i18n.locale.create	{}	\N	{}	[]	2025-09-13 17:22:58.107	2025-09-13 17:22:58.107	2025-09-13 17:22:58.108	\N	\N	\N
31	nhtuthgezr9ahcrfrze6xbqq	plugin::i18n.locale.read	{}	\N	{}	[]	2025-09-13 17:22:58.119	2025-09-13 17:22:58.119	2025-09-13 17:22:58.119	\N	\N	\N
32	nfihf91tdfuesejqkibsyqwf	plugin::i18n.locale.update	{}	\N	{}	[]	2025-09-13 17:22:58.13	2025-09-13 17:22:58.13	2025-09-13 17:22:58.13	\N	\N	\N
33	h6drw0j9294mt8l41oqqerkf	plugin::i18n.locale.delete	{}	\N	{}	[]	2025-09-13 17:22:58.142	2025-09-13 17:22:58.142	2025-09-13 17:22:58.143	\N	\N	\N
34	xgbk7str0yv2v0g3xfry2vn0	plugin::users-permissions.roles.create	{}	\N	{}	[]	2025-09-13 17:22:58.154	2025-09-13 17:22:58.154	2025-09-13 17:22:58.154	\N	\N	\N
35	xd4v7l0wpf22dovrxve1sbn5	plugin::users-permissions.roles.read	{}	\N	{}	[]	2025-09-13 17:22:58.165	2025-09-13 17:22:58.165	2025-09-13 17:22:58.165	\N	\N	\N
36	qujcrm3lsxozmpgq9o492egg	plugin::users-permissions.roles.update	{}	\N	{}	[]	2025-09-13 17:22:58.176	2025-09-13 17:22:58.176	2025-09-13 17:22:58.176	\N	\N	\N
37	jezza65b9ua3thvolf8odzc3	plugin::users-permissions.roles.delete	{}	\N	{}	[]	2025-09-13 17:22:58.186	2025-09-13 17:22:58.186	2025-09-13 17:22:58.186	\N	\N	\N
38	k0zh2ojl8n5o49752qh76b0h	plugin::users-permissions.providers.read	{}	\N	{}	[]	2025-09-13 17:22:58.197	2025-09-13 17:22:58.197	2025-09-13 17:22:58.197	\N	\N	\N
39	tvsy5540g3cvlwc85wu4rof0	plugin::users-permissions.providers.update	{}	\N	{}	[]	2025-09-13 17:22:58.233	2025-09-13 17:22:58.233	2025-09-13 17:22:58.234	\N	\N	\N
40	kv6q0y4bzti5x3njcfa6xnbd	plugin::users-permissions.email-templates.read	{}	\N	{}	[]	2025-09-13 17:22:58.253	2025-09-13 17:22:58.253	2025-09-13 17:22:58.253	\N	\N	\N
41	r93gy7c6f76dgc4yn3pk5am9	plugin::users-permissions.email-templates.update	{}	\N	{}	[]	2025-09-13 17:22:58.265	2025-09-13 17:22:58.265	2025-09-13 17:22:58.265	\N	\N	\N
42	ibfk4bpbjbqfgissq3813zcn	plugin::users-permissions.advanced-settings.read	{}	\N	{}	[]	2025-09-13 17:22:58.279	2025-09-13 17:22:58.279	2025-09-13 17:22:58.28	\N	\N	\N
43	qoojoso2ws0nfy28ddp09eix	plugin::users-permissions.advanced-settings.update	{}	\N	{}	[]	2025-09-13 17:22:58.291	2025-09-13 17:22:58.291	2025-09-13 17:22:58.292	\N	\N	\N
44	z79sw82bkosieu9u6ynrynor	admin::marketplace.read	{}	\N	{}	[]	2025-09-13 17:22:58.303	2025-09-13 17:22:58.303	2025-09-13 17:22:58.303	\N	\N	\N
45	bj4ayeh8b4aoowd223mnypc2	admin::webhooks.create	{}	\N	{}	[]	2025-09-13 17:22:58.315	2025-09-13 17:22:58.315	2025-09-13 17:22:58.315	\N	\N	\N
46	zvio6nff9g21ne971qtekjnl	admin::webhooks.read	{}	\N	{}	[]	2025-09-13 17:22:58.328	2025-09-13 17:22:58.328	2025-09-13 17:22:58.328	\N	\N	\N
47	rmakmyp6dup4j02jjp9fjkwa	admin::webhooks.update	{}	\N	{}	[]	2025-09-13 17:22:58.339	2025-09-13 17:22:58.339	2025-09-13 17:22:58.339	\N	\N	\N
48	lhved3283r92cpfwelo3tpn4	admin::webhooks.delete	{}	\N	{}	[]	2025-09-13 17:22:58.351	2025-09-13 17:22:58.351	2025-09-13 17:22:58.351	\N	\N	\N
49	dd5plkf2m9dlacz0kb4ikzwn	admin::users.create	{}	\N	{}	[]	2025-09-13 17:22:58.362	2025-09-13 17:22:58.362	2025-09-13 17:22:58.362	\N	\N	\N
50	acpu2vz0rkxixknbioitwend	admin::users.read	{}	\N	{}	[]	2025-09-13 17:22:58.373	2025-09-13 17:22:58.373	2025-09-13 17:22:58.373	\N	\N	\N
51	iz18lypzisbtehoaj4sf1u0h	admin::users.update	{}	\N	{}	[]	2025-09-13 17:22:58.384	2025-09-13 17:22:58.384	2025-09-13 17:22:58.384	\N	\N	\N
52	m8bayx7mtoaa7zg4joh5cqsr	admin::users.delete	{}	\N	{}	[]	2025-09-13 17:22:58.396	2025-09-13 17:22:58.396	2025-09-13 17:22:58.396	\N	\N	\N
53	ygmd18dr6bvgfcsko6v8kbbz	admin::roles.create	{}	\N	{}	[]	2025-09-13 17:22:58.408	2025-09-13 17:22:58.408	2025-09-13 17:22:58.408	\N	\N	\N
54	pi56kqikglac7hkqclwezuz4	admin::roles.read	{}	\N	{}	[]	2025-09-13 17:22:58.42	2025-09-13 17:22:58.42	2025-09-13 17:22:58.42	\N	\N	\N
55	czqkkovsh5wmntmyonusvqsh	admin::roles.update	{}	\N	{}	[]	2025-09-13 17:22:58.432	2025-09-13 17:22:58.432	2025-09-13 17:22:58.432	\N	\N	\N
56	k3j0kvkaoom7lb7f8gspmmud	admin::roles.delete	{}	\N	{}	[]	2025-09-13 17:22:58.442	2025-09-13 17:22:58.442	2025-09-13 17:22:58.443	\N	\N	\N
57	ad8l8xw3j445lvzf7kums3ov	admin::api-tokens.access	{}	\N	{}	[]	2025-09-13 17:22:58.453	2025-09-13 17:22:58.453	2025-09-13 17:22:58.454	\N	\N	\N
58	gqazkib5i5osfmbd43e8jzzp	admin::api-tokens.create	{}	\N	{}	[]	2025-09-13 17:22:58.464	2025-09-13 17:22:58.464	2025-09-13 17:22:58.464	\N	\N	\N
59	v8pcreewxb3klc451ae8m9ez	admin::api-tokens.read	{}	\N	{}	[]	2025-09-13 17:22:58.475	2025-09-13 17:22:58.475	2025-09-13 17:22:58.475	\N	\N	\N
60	pxdcmka8ckpq3m0ueqb09948	admin::api-tokens.update	{}	\N	{}	[]	2025-09-13 17:22:58.486	2025-09-13 17:22:58.486	2025-09-13 17:22:58.486	\N	\N	\N
61	igfj15ua2d003h64qg91nib3	admin::api-tokens.regenerate	{}	\N	{}	[]	2025-09-13 17:22:58.497	2025-09-13 17:22:58.497	2025-09-13 17:22:58.497	\N	\N	\N
62	tl3vnbl72msku1xljo4brdt1	admin::api-tokens.delete	{}	\N	{}	[]	2025-09-13 17:22:58.509	2025-09-13 17:22:58.509	2025-09-13 17:22:58.509	\N	\N	\N
63	k8hlo7j3s35sm8s7868q5iek	admin::project-settings.update	{}	\N	{}	[]	2025-09-13 17:22:58.52	2025-09-13 17:22:58.52	2025-09-13 17:22:58.52	\N	\N	\N
64	qwffin26pprjdy5ts7a1rms7	admin::project-settings.read	{}	\N	{}	[]	2025-09-13 17:22:58.53	2025-09-13 17:22:58.53	2025-09-13 17:22:58.53	\N	\N	\N
65	zuldedn2gqhhi2gh4taxtxni	admin::transfer.tokens.access	{}	\N	{}	[]	2025-09-13 17:22:58.541	2025-09-13 17:22:58.541	2025-09-13 17:22:58.542	\N	\N	\N
66	vadlpfplxtkpts5nn5b2ui4x	admin::transfer.tokens.create	{}	\N	{}	[]	2025-09-13 17:22:58.552	2025-09-13 17:22:58.552	2025-09-13 17:22:58.552	\N	\N	\N
67	pxfl3ub67ibyni7j35mgc8kn	admin::transfer.tokens.read	{}	\N	{}	[]	2025-09-13 17:22:58.564	2025-09-13 17:22:58.564	2025-09-13 17:22:58.565	\N	\N	\N
68	gv5604u254uqtzts3svu7va4	admin::transfer.tokens.update	{}	\N	{}	[]	2025-09-13 17:22:58.574	2025-09-13 17:22:58.574	2025-09-13 17:22:58.575	\N	\N	\N
69	db3t1jn6htyby9890kvfo9bm	admin::transfer.tokens.regenerate	{}	\N	{}	[]	2025-09-13 17:22:58.585	2025-09-13 17:22:58.585	2025-09-13 17:22:58.585	\N	\N	\N
70	qfae57of092jwlflckv47z1t	admin::transfer.tokens.delete	{}	\N	{}	[]	2025-09-13 17:22:58.597	2025-09-13 17:22:58.597	2025-09-13 17:22:58.597	\N	\N	\N
74	aq5qb2tzm8dkto2g3311q84o	plugin::content-manager.explorer.delete	{}	api::homepage.homepage	{}	[]	2025-09-13 17:38:40.541	2025-09-13 17:38:40.541	2025-09-13 17:38:40.542	\N	\N	\N
75	uwht0b5tsmo0q4113oz7migx	plugin::content-manager.explorer.publish	{}	api::homepage.homepage	{}	[]	2025-09-13 17:38:40.557	2025-09-13 17:38:40.557	2025-09-13 17:38:40.558	\N	\N	\N
84	k8ps2zm1qn24sr2zih7ayk64	plugin::content-manager.explorer.create	{}	api::homepage.homepage	{"fields": ["heroSection.badge", "heroSection.heading", "heroSection.description", "heroSection.primaryCta.text", "heroSection.primaryCta.variant", "heroSection.primaryCta.size", "heroSection.primaryCta.href", "heroSection.primaryCta.onClick", "heroSection.primaryCta.icon", "heroSection.secondaryCta.text", "heroSection.secondaryCta.variant", "heroSection.secondaryCta.size", "heroSection.secondaryCta.href", "heroSection.secondaryCta.onClick", "heroSection.secondaryCta.icon", "heroSection.heroImage", "heroSection.socialProof.statNumber", "heroSection.socialProof.statLabel", "heroSection.socialProof.avatars.initials", "heroSection.socialProof.avatars.backgroundColor", "companyLogos.logos.name", "companyLogos.logos.logo", "domainSearch.heading", "domainSearch.description", "domainSearch.placeholder", "domainSearch.tlds.value", "domainSearch.tlds.label", "domainSearch.features.text", "domainSearch.features.icon", "servicesSection.heading", "servicesSection.description", "servicesSection.services.title", "servicesSection.services.description", "servicesSection.services.icon", "servicesSection.services.animationDelay", "pricingSection.heading", "pricingSection.description", "pricingSection.plans.name", "pricingSection.plans.description", "pricingSection.plans.price", "pricingSection.plans.period", "pricingSection.plans.features.text", "pricingSection.plans.features.icon", "pricingSection.plans.isPopular", "pricingSection.plans.badgeText", "pricingSection.plans.ctaButton.text", "pricingSection.plans.ctaButton.variant", "pricingSection.plans.ctaButton.size", "pricingSection.plans.ctaButton.href", "pricingSection.plans.ctaButton.onClick", "pricingSection.plans.ctaButton.icon", "pricingSection.ctaText", "pricingSection.ctaButton.text", "pricingSection.ctaButton.variant", "pricingSection.ctaButton.size", "pricingSection.ctaButton.href", "pricingSection.ctaButton.onClick", "pricingSection.ctaButton.icon", "whyChooseUs.heading", "whyChooseUs.description", "whyChooseUs.features.title", "whyChooseUs.features.description", "whyChooseUs.features.icon", "whyChooseUs.features.iconColor", "whyChooseUs.stats.stats.number", "whyChooseUs.stats.stats.label", "googleWorkspace.heading", "googleWorkspace.description", "googleWorkspace.image", "googleWorkspace.features.text", "googleWorkspace.features.icon", "googleWorkspace.primaryCta.text", "googleWorkspace.primaryCta.variant", "googleWorkspace.primaryCta.size", "googleWorkspace.primaryCta.href", "googleWorkspace.primaryCta.onClick", "googleWorkspace.primaryCta.icon", "googleWorkspace.secondaryCta.text", "googleWorkspace.secondaryCta.variant", "googleWorkspace.secondaryCta.size", "googleWorkspace.secondaryCta.href", "googleWorkspace.secondaryCta.onClick", "googleWorkspace.secondaryCta.icon", "testimonials.heading", "testimonials.description", "testimonials.testimonials.quote", "testimonials.testimonials.author", "testimonials.testimonials.position", "testimonials.testimonials.rating", "testimonials.testimonials.avatar.initials", "testimonials.testimonials.avatar.backgroundColor", "testimonials.overallRating.rating", "testimonials.overallRating.maxRating", "testimonials.overallRating.reviewCount", "testimonials.overallRating.description", "testimonials.overallRating.ctaText", "enhancedCta.heading", "enhancedCta.description", "enhancedCta.primaryCta.text", "enhancedCta.primaryCta.variant", "enhancedCta.primaryCta.size", "enhancedCta.primaryCta.href", "enhancedCta.primaryCta.onClick", "enhancedCta.primaryCta.icon", "enhancedCta.secondaryCta.text", "enhancedCta.secondaryCta.variant", "enhancedCta.secondaryCta.size", "enhancedCta.secondaryCta.href", "enhancedCta.secondaryCta.onClick", "enhancedCta.secondaryCta.icon", "enhancedCta.trustIndicators.title", "enhancedCta.trustIndicators.description", "enhancedCta.trustIndicators.icon", "enhancedCta.finalCta.heading", "enhancedCta.finalCta.description", "enhancedCta.finalCta.primaryCta.text", "enhancedCta.finalCta.primaryCta.variant", "enhancedCta.finalCta.primaryCta.size", "enhancedCta.finalCta.primaryCta.href", "enhancedCta.finalCta.primaryCta.onClick", "enhancedCta.finalCta.primaryCta.icon", "enhancedCta.finalCta.secondaryCta.text", "enhancedCta.finalCta.secondaryCta.variant", "enhancedCta.finalCta.secondaryCta.size", "enhancedCta.finalCta.secondaryCta.href", "enhancedCta.finalCta.secondaryCta.onClick", "enhancedCta.finalCta.secondaryCta.icon", "seo.metaTitle", "seo.metaDescription", "seo.keywords", "seo.ogTitle", "seo.ogDescription", "seo.ogImage"]}	[]	2025-09-14 10:29:35.188	2025-09-14 10:29:35.188	2025-09-14 10:29:35.189	\N	\N	\N
85	d5cwek2mu24g5ujb0wxvevps	plugin::content-manager.explorer.read	{}	api::homepage.homepage	{"fields": ["heroSection.badge", "heroSection.heading", "heroSection.description", "heroSection.primaryCta.text", "heroSection.primaryCta.variant", "heroSection.primaryCta.size", "heroSection.primaryCta.href", "heroSection.primaryCta.onClick", "heroSection.primaryCta.icon", "heroSection.secondaryCta.text", "heroSection.secondaryCta.variant", "heroSection.secondaryCta.size", "heroSection.secondaryCta.href", "heroSection.secondaryCta.onClick", "heroSection.secondaryCta.icon", "heroSection.heroImage", "heroSection.socialProof.statNumber", "heroSection.socialProof.statLabel", "heroSection.socialProof.avatars.initials", "heroSection.socialProof.avatars.backgroundColor", "companyLogos.logos.name", "companyLogos.logos.logo", "domainSearch.heading", "domainSearch.description", "domainSearch.placeholder", "domainSearch.tlds.value", "domainSearch.tlds.label", "domainSearch.features.text", "domainSearch.features.icon", "servicesSection.heading", "servicesSection.description", "servicesSection.services.title", "servicesSection.services.description", "servicesSection.services.icon", "servicesSection.services.animationDelay", "pricingSection.heading", "pricingSection.description", "pricingSection.plans.name", "pricingSection.plans.description", "pricingSection.plans.price", "pricingSection.plans.period", "pricingSection.plans.features.text", "pricingSection.plans.features.icon", "pricingSection.plans.isPopular", "pricingSection.plans.badgeText", "pricingSection.plans.ctaButton.text", "pricingSection.plans.ctaButton.variant", "pricingSection.plans.ctaButton.size", "pricingSection.plans.ctaButton.href", "pricingSection.plans.ctaButton.onClick", "pricingSection.plans.ctaButton.icon", "pricingSection.ctaText", "pricingSection.ctaButton.text", "pricingSection.ctaButton.variant", "pricingSection.ctaButton.size", "pricingSection.ctaButton.href", "pricingSection.ctaButton.onClick", "pricingSection.ctaButton.icon", "whyChooseUs.heading", "whyChooseUs.description", "whyChooseUs.features.title", "whyChooseUs.features.description", "whyChooseUs.features.icon", "whyChooseUs.features.iconColor", "whyChooseUs.stats.stats.number", "whyChooseUs.stats.stats.label", "googleWorkspace.heading", "googleWorkspace.description", "googleWorkspace.image", "googleWorkspace.features.text", "googleWorkspace.features.icon", "googleWorkspace.primaryCta.text", "googleWorkspace.primaryCta.variant", "googleWorkspace.primaryCta.size", "googleWorkspace.primaryCta.href", "googleWorkspace.primaryCta.onClick", "googleWorkspace.primaryCta.icon", "googleWorkspace.secondaryCta.text", "googleWorkspace.secondaryCta.variant", "googleWorkspace.secondaryCta.size", "googleWorkspace.secondaryCta.href", "googleWorkspace.secondaryCta.onClick", "googleWorkspace.secondaryCta.icon", "testimonials.heading", "testimonials.description", "testimonials.testimonials.quote", "testimonials.testimonials.author", "testimonials.testimonials.position", "testimonials.testimonials.rating", "testimonials.testimonials.avatar.initials", "testimonials.testimonials.avatar.backgroundColor", "testimonials.overallRating.rating", "testimonials.overallRating.maxRating", "testimonials.overallRating.reviewCount", "testimonials.overallRating.description", "testimonials.overallRating.ctaText", "enhancedCta.heading", "enhancedCta.description", "enhancedCta.primaryCta.text", "enhancedCta.primaryCta.variant", "enhancedCta.primaryCta.size", "enhancedCta.primaryCta.href", "enhancedCta.primaryCta.onClick", "enhancedCta.primaryCta.icon", "enhancedCta.secondaryCta.text", "enhancedCta.secondaryCta.variant", "enhancedCta.secondaryCta.size", "enhancedCta.secondaryCta.href", "enhancedCta.secondaryCta.onClick", "enhancedCta.secondaryCta.icon", "enhancedCta.trustIndicators.title", "enhancedCta.trustIndicators.description", "enhancedCta.trustIndicators.icon", "enhancedCta.finalCta.heading", "enhancedCta.finalCta.description", "enhancedCta.finalCta.primaryCta.text", "enhancedCta.finalCta.primaryCta.variant", "enhancedCta.finalCta.primaryCta.size", "enhancedCta.finalCta.primaryCta.href", "enhancedCta.finalCta.primaryCta.onClick", "enhancedCta.finalCta.primaryCta.icon", "enhancedCta.finalCta.secondaryCta.text", "enhancedCta.finalCta.secondaryCta.variant", "enhancedCta.finalCta.secondaryCta.size", "enhancedCta.finalCta.secondaryCta.href", "enhancedCta.finalCta.secondaryCta.onClick", "enhancedCta.finalCta.secondaryCta.icon", "seo.metaTitle", "seo.metaDescription", "seo.keywords", "seo.ogTitle", "seo.ogDescription", "seo.ogImage"]}	[]	2025-09-14 10:29:35.211	2025-09-14 10:29:35.211	2025-09-14 10:29:35.212	\N	\N	\N
86	ekpfqv6hbtdhau3uu9rrz9to	plugin::content-manager.explorer.update	{}	api::homepage.homepage	{"fields": ["heroSection.badge", "heroSection.heading", "heroSection.description", "heroSection.primaryCta.text", "heroSection.primaryCta.variant", "heroSection.primaryCta.size", "heroSection.primaryCta.href", "heroSection.primaryCta.onClick", "heroSection.primaryCta.icon", "heroSection.secondaryCta.text", "heroSection.secondaryCta.variant", "heroSection.secondaryCta.size", "heroSection.secondaryCta.href", "heroSection.secondaryCta.onClick", "heroSection.secondaryCta.icon", "heroSection.heroImage", "heroSection.socialProof.statNumber", "heroSection.socialProof.statLabel", "heroSection.socialProof.avatars.initials", "heroSection.socialProof.avatars.backgroundColor", "companyLogos.logos.name", "companyLogos.logos.logo", "domainSearch.heading", "domainSearch.description", "domainSearch.placeholder", "domainSearch.tlds.value", "domainSearch.tlds.label", "domainSearch.features.text", "domainSearch.features.icon", "servicesSection.heading", "servicesSection.description", "servicesSection.services.title", "servicesSection.services.description", "servicesSection.services.icon", "servicesSection.services.animationDelay", "pricingSection.heading", "pricingSection.description", "pricingSection.plans.name", "pricingSection.plans.description", "pricingSection.plans.price", "pricingSection.plans.period", "pricingSection.plans.features.text", "pricingSection.plans.features.icon", "pricingSection.plans.isPopular", "pricingSection.plans.badgeText", "pricingSection.plans.ctaButton.text", "pricingSection.plans.ctaButton.variant", "pricingSection.plans.ctaButton.size", "pricingSection.plans.ctaButton.href", "pricingSection.plans.ctaButton.onClick", "pricingSection.plans.ctaButton.icon", "pricingSection.ctaText", "pricingSection.ctaButton.text", "pricingSection.ctaButton.variant", "pricingSection.ctaButton.size", "pricingSection.ctaButton.href", "pricingSection.ctaButton.onClick", "pricingSection.ctaButton.icon", "whyChooseUs.heading", "whyChooseUs.description", "whyChooseUs.features.title", "whyChooseUs.features.description", "whyChooseUs.features.icon", "whyChooseUs.features.iconColor", "whyChooseUs.stats.stats.number", "whyChooseUs.stats.stats.label", "googleWorkspace.heading", "googleWorkspace.description", "googleWorkspace.image", "googleWorkspace.features.text", "googleWorkspace.features.icon", "googleWorkspace.primaryCta.text", "googleWorkspace.primaryCta.variant", "googleWorkspace.primaryCta.size", "googleWorkspace.primaryCta.href", "googleWorkspace.primaryCta.onClick", "googleWorkspace.primaryCta.icon", "googleWorkspace.secondaryCta.text", "googleWorkspace.secondaryCta.variant", "googleWorkspace.secondaryCta.size", "googleWorkspace.secondaryCta.href", "googleWorkspace.secondaryCta.onClick", "googleWorkspace.secondaryCta.icon", "testimonials.heading", "testimonials.description", "testimonials.testimonials.quote", "testimonials.testimonials.author", "testimonials.testimonials.position", "testimonials.testimonials.rating", "testimonials.testimonials.avatar.initials", "testimonials.testimonials.avatar.backgroundColor", "testimonials.overallRating.rating", "testimonials.overallRating.maxRating", "testimonials.overallRating.reviewCount", "testimonials.overallRating.description", "testimonials.overallRating.ctaText", "enhancedCta.heading", "enhancedCta.description", "enhancedCta.primaryCta.text", "enhancedCta.primaryCta.variant", "enhancedCta.primaryCta.size", "enhancedCta.primaryCta.href", "enhancedCta.primaryCta.onClick", "enhancedCta.primaryCta.icon", "enhancedCta.secondaryCta.text", "enhancedCta.secondaryCta.variant", "enhancedCta.secondaryCta.size", "enhancedCta.secondaryCta.href", "enhancedCta.secondaryCta.onClick", "enhancedCta.secondaryCta.icon", "enhancedCta.trustIndicators.title", "enhancedCta.trustIndicators.description", "enhancedCta.trustIndicators.icon", "enhancedCta.finalCta.heading", "enhancedCta.finalCta.description", "enhancedCta.finalCta.primaryCta.text", "enhancedCta.finalCta.primaryCta.variant", "enhancedCta.finalCta.primaryCta.size", "enhancedCta.finalCta.primaryCta.href", "enhancedCta.finalCta.primaryCta.onClick", "enhancedCta.finalCta.primaryCta.icon", "enhancedCta.finalCta.secondaryCta.text", "enhancedCta.finalCta.secondaryCta.variant", "enhancedCta.finalCta.secondaryCta.size", "enhancedCta.finalCta.secondaryCta.href", "enhancedCta.finalCta.secondaryCta.onClick", "enhancedCta.finalCta.secondaryCta.icon", "seo.metaTitle", "seo.metaDescription", "seo.keywords", "seo.ogTitle", "seo.ogDescription", "seo.ogImage"]}	[]	2025-09-14 10:29:35.227	2025-09-14 10:29:35.227	2025-09-14 10:29:35.227	\N	\N	\N
\.


--
-- Data for Name: admin_permissions_role_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.admin_permissions_role_lnk (id, permission_id, role_id, permission_ord) FROM stdin;
1	1	2	1
2	2	2	2
3	3	2	3
4	4	2	4
5	5	2	5
6	6	2	6
7	7	3	1
8	8	3	2
9	9	3	3
10	10	3	4
11	11	3	5
12	12	3	6
13	13	1	1
14	14	1	2
15	15	1	3
16	16	1	4
17	17	1	5
18	18	1	6
19	19	1	7
20	20	1	8
21	21	1	9
22	22	1	10
23	23	1	11
24	24	1	12
25	25	1	13
26	26	1	14
27	27	1	15
28	28	1	16
29	29	1	17
30	30	1	18
31	31	1	19
32	32	1	20
33	33	1	21
34	34	1	22
35	35	1	23
36	36	1	24
37	37	1	25
38	38	1	26
39	39	1	27
40	40	1	28
41	41	1	29
42	42	1	30
43	43	1	31
44	44	1	32
45	45	1	33
46	46	1	34
47	47	1	35
48	48	1	36
49	49	1	37
50	50	1	38
51	51	1	39
52	52	1	40
53	53	1	41
54	54	1	42
55	55	1	43
56	56	1	44
57	57	1	45
58	58	1	46
59	59	1	47
60	60	1	48
61	61	1	49
62	62	1	50
63	63	1	51
64	64	1	52
65	65	1	53
66	66	1	54
67	67	1	55
68	68	1	56
69	69	1	57
70	70	1	58
74	74	1	62
75	75	1	63
84	84	1	64
85	85	1	65
86	86	1	66
\.


--
-- Data for Name: admin_roles; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.admin_roles (id, document_id, name, code, description, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	ijbsb436ko6biwy85ydsa0p8	Super Admin	strapi-super-admin	Super Admins can access and manage all features and settings.	2025-09-13 17:22:57.693	2025-09-13 17:22:57.693	2025-09-13 17:22:57.693	\N	\N	\N
2	hhsmb502391nn4o0i9v970wb	Editor	strapi-editor	Editors can manage and publish contents including those of other users.	2025-09-13 17:22:57.705	2025-09-13 17:22:57.705	2025-09-13 17:22:57.705	\N	\N	\N
3	odq2qruvhkbalkxnvuytq0dd	Author	strapi-author	Authors can manage the content they have created.	2025-09-13 17:22:57.712	2025-09-13 17:22:57.712	2025-09-13 17:22:57.713	\N	\N	\N
\.


--
-- Data for Name: admin_users; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.admin_users (id, document_id, firstname, lastname, username, email, password, reset_password_token, registration_token, is_active, blocked, prefered_language, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	bwd8doan1ricouy4yrdj0ags	Atiqullah	Sadeqi	\N	atiqullahsadeqi11@gmail.com	$2a$10$jy/MFiwNCnpecSzRGysQsu/WK1GEpZDE9TCWH.WeHYRqc4rHZXPcK	\N	\N	t	f	\N	2025-09-13 17:23:24.58	2025-09-13 17:23:24.58	2025-09-13 17:23:24.58	\N	\N	\N
\.


--
-- Data for Name: admin_users_roles_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.admin_users_roles_lnk (id, user_id, role_id, role_ord, user_ord) FROM stdin;
1	1	1	1	1
\.


--
-- Data for Name: components_sections_company_logos; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_company_logos (id) FROM stdin;
1
13
\.


--
-- Data for Name: components_sections_company_logos_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_company_logos_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	1	shared.company-logo	logos	1
4	1	3	shared.company-logo	logos	2
5	1	4	shared.company-logo	logos	3
66	13	35	shared.company-logo	logos	1
67	13	36	shared.company-logo	logos	2
68	13	37	shared.company-logo	logos	3
\.


--
-- Data for Name: components_sections_domain_search; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_domain_search (id, heading, description, placeholder) FROM stdin;
\.


--
-- Data for Name: components_sections_domain_search_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_domain_search_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
\.


--
-- Data for Name: components_sections_enhanced_ctas; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_enhanced_ctas (id, heading, description) FROM stdin;
1	Ready to Get Started?	Join thousands of satisfied customers who trust Momtaz Host for their hosting needs. Get started today and experience the difference.
3	Ready to Get Started?	Join thousands of satisfied customers who trust Momtaz Host for their hosting needs. Get started today and experience the difference.
\.


--
-- Data for Name: components_sections_enhanced_ctas_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_enhanced_ctas_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
6	1	1	shared.final-cta	finalCta	4
1	1	84	shared.button	primaryCta	5
2	1	85	shared.button	secondaryCta	6
3	1	1	shared.trust-indicator	trustIndicators	1
4	1	2	shared.trust-indicator	trustIndicators	2
5	1	3	shared.trust-indicator	trustIndicators	3
19	3	110	shared.button	primaryCta	\N
20	3	111	shared.button	secondaryCta	\N
21	3	7	shared.trust-indicator	trustIndicators	1
22	3	8	shared.trust-indicator	trustIndicators	2
23	3	9	shared.trust-indicator	trustIndicators	3
24	3	3	shared.final-cta	finalCta	\N
\.


--
-- Data for Name: components_sections_google_workspace; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_google_workspace (id, heading, description) FROM stdin;
1	Professional Email &\nCollaboration - Powered by\nGoogle	As an official Google Workspace Partner, we help you set up and manage professional business email, cloud storage, and team collaboration tools like Gmail, Drive, Docs, Meet, and more — all under your custom domain.
5	Professional Email &\nCollaboration - Powered by\nGoogle	As an official Google Workspace Partner, we help you set up and manage professional business email, cloud storage, and team collaboration tools like Gmail, Drive, Docs, Meet, and more — all under your custom domain.
\.


--
-- Data for Name: components_sections_google_workspace_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_google_workspace_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
4	1	64	shared.button	primaryCta	4
5	1	65	shared.button	secondaryCta	5
1	1	57	shared.feature-item	features	1
2	1	58	shared.feature-item	features	2
3	1	59	shared.feature-item	features	3
36	5	133	shared.feature-item	features	1
37	5	134	shared.feature-item	features	2
38	5	135	shared.feature-item	features	3
39	5	108	shared.button	primaryCta	\N
40	5	109	shared.button	secondaryCta	\N
\.


--
-- Data for Name: components_sections_hero_sections; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_hero_sections (id, badge, heading, description) FROM stdin;
1	Professional Hosting Solutions	All in one Web hosting\nfor your business	Keep your website running smoothly with reliable hosting solutions. Manage domains, hosting, and applications quickly, easily & efficiently.
28	Professional Hosting Solutions	All in one Web hosting\nfor your business	Keep your website running smoothly with reliable hosting solutions. Manage domains, hosting, and applications quickly, easily & efficiently.
\.


--
-- Data for Name: components_sections_hero_sections_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_hero_sections_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	1	shared.button	primaryCta	\N
8	1	5	shared.button	secondaryCta	\N
13	1	1	shared.social-proof	socialProof	\N
146	28	101	shared.button	primaryCta	\N
147	28	102	shared.button	secondaryCta	\N
148	28	24	shared.social-proof	socialProof	\N
\.


--
-- Data for Name: components_sections_pricing_sections; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_pricing_sections (id, heading, description, cta_text) FROM stdin;
1	Choose Your Perfect Hosting Plan	From shared hosting to powerful VPS solutions, we have the perfect plan for your needs.	Need help choosing the right plan?
9	Choose Your Perfect Hosting Plan	From shared hosting to powerful VPS solutions, we have the perfect plan for your needs.	Need help choosing the right plan?
\.


--
-- Data for Name: components_sections_pricing_sections_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_pricing_sections_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
2	1	38	shared.button	ctaButton	4
1	1	1	shared.pricing-plan	plans	1
10	1	4	shared.pricing-plan	plans	2
11	1	5	shared.pricing-plan	plans	3
12	1	6	shared.pricing-plan	plans	4
64	9	27	shared.pricing-plan	plans	1
65	9	28	shared.pricing-plan	plans	2
66	9	29	shared.pricing-plan	plans	3
67	9	30	shared.pricing-plan	plans	4
68	9	107	shared.button	ctaButton	\N
\.


--
-- Data for Name: components_sections_services_sections; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_services_sections (id, heading, description) FROM stdin;
1	One Partner. All Your Digital Needs.	Explore our complete range of services tailored\nfor individuals, startups, and enterprises.
11	One Partner. All Your Digital Needs.	Explore our complete range of services tailored\nfor individuals, startups, and enterprises.
\.


--
-- Data for Name: components_sections_services_sections_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_services_sections_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	1	shared.service-card	services	1
4	1	3	shared.service-card	services	2
5	1	4	shared.service-card	services	3
6	1	5	shared.service-card	services	4
7	1	6	shared.service-card	services	5
8	1	7	shared.service-card	services	6
9	1	8	shared.service-card	services	7
10	1	9	shared.service-card	services	8
139	11	74	shared.service-card	services	1
140	11	75	shared.service-card	services	2
141	11	76	shared.service-card	services	3
142	11	77	shared.service-card	services	4
143	11	78	shared.service-card	services	5
144	11	79	shared.service-card	services	6
145	11	80	shared.service-card	services	7
146	11	81	shared.service-card	services	8
\.


--
-- Data for Name: components_sections_testimonials; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_testimonials (id, heading, description) FROM stdin;
1	What Our Customers Say	Don't just take our word for it. Here's what our satisfied customers have to say about their experience with Momtaz Host.
4	What Our Customers Say	Don't just take our word for it. Here's what our satisfied customers have to say about their experience with Momtaz Host.
\.


--
-- Data for Name: components_sections_testimonials_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_testimonials_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
2	1	1	shared.overall-rating	overallRating	2
1	1	1	shared.testimonial	testimonials	1
6	1	3	shared.testimonial	testimonials	2
7	1	4	shared.testimonial	testimonials	3
8	1	5	shared.testimonial	testimonials	4
9	1	6	shared.testimonial	testimonials	5
10	1	7	shared.testimonial	testimonials	6
26	4	14	shared.testimonial	testimonials	1
27	4	15	shared.testimonial	testimonials	2
28	4	16	shared.testimonial	testimonials	3
29	4	17	shared.testimonial	testimonials	4
30	4	18	shared.testimonial	testimonials	5
31	4	19	shared.testimonial	testimonials	6
32	4	4	shared.overall-rating	overallRating	\N
\.


--
-- Data for Name: components_sections_why_choose_us; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_why_choose_us (id, heading, description) FROM stdin;
1	Why Choose Momtaz Host?	We're committed to providing the best hosting experience with unmatched reliability, security, and support.
6	Why Choose Momtaz Host?	We're committed to providing the best hosting experience with unmatched reliability, security, and support.
\.


--
-- Data for Name: components_sections_why_choose_us_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_sections_why_choose_us_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
7	1	1	shared.stats-section	stats	7
1	1	1	shared.feature-card	features	1
2	1	2	shared.feature-card	features	2
3	1	3	shared.feature-card	features	3
4	1	4	shared.feature-card	features	4
5	1	5	shared.feature-card	features	5
6	1	6	shared.feature-card	features	6
64	6	31	shared.feature-card	features	1
65	6	32	shared.feature-card	features	2
66	6	33	shared.feature-card	features	3
67	6	34	shared.feature-card	features	4
68	6	35	shared.feature-card	features	5
69	6	36	shared.feature-card	features	6
70	6	6	shared.stats-section	stats	\N
\.


--
-- Data for Name: components_shared_avatars; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_avatars (id, initials, background_color) FROM stdin;
1	S	primary
8	M	secondary
9	R	secondary
52	A	primary
57	S	secondary
58	M	accent
59	F	primary
60	H	accent
61	N	primary
71	S	primary
72	M	secondary
73	R	secondary
74	A	primary
75	S	secondary
76	M	accent
77	F	primary
78	H	accent
79	N	primary
\.


--
-- Data for Name: components_shared_buttons; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_buttons (id, text, variant, size, href, on_click, icon) FROM stdin;
1	Get Started	default	default	/contact	\N	\N
5	View Pricing	secondary	default	\N	\N	\N
42	Get Started	default	default	/contact	\N	\N
47	Get Started	default	default	/contact	\N	\N
48	Get Started	default	default	/contact	\N	\N
49	Get Started	default	default	/contact	\N	\N
38	Contact our Experts	default	default	/contact	\N	\N
64	Get Started	default	default	/contact	\N	\N
65	View Pricing	secondary	default	/contact	\N	\N
84	Get Started Now	default	default	/contact	\N	\N
85	Contact Sales	secondary	default	/contact	\N	\N
86	Get Free Consultation	default	default	/contact	\N	\N
87	View FAQ	secondary	default	/contact	\N	\N
101	Get Started	default	default	/contact	\N	\N
102	View Pricing	secondary	default	\N	\N	\N
103	Get Started	default	default	/contact	\N	\N
104	Get Started	default	default	/contact	\N	\N
105	Get Started	default	default	/contact	\N	\N
106	Get Started	default	default	/contact	\N	\N
107	Contact our Experts	default	default	/contact	\N	\N
108	Get Started	default	default	/contact	\N	\N
109	View Pricing	secondary	default	/contact	\N	\N
110	Get Started Now	default	default	/contact	\N	\N
111	Contact Sales	secondary	default	/contact	\N	\N
112	Get Free Consultation	default	default	/contact	\N	\N
113	View FAQ	secondary	default	/contact	\N	\N
\.


--
-- Data for Name: components_shared_company_logos; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_company_logos (id, name) FROM stdin;
1	Novinsimia
3	Misfa
4	Madanyat Media
35	Novinsimia
36	Misfa
37	Madanyat Media
\.


--
-- Data for Name: components_shared_feature_cards; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_feature_cards (id, title, description, icon, icon_color) FROM stdin;
1	99.9% Uptime Guarantee	Your website stays online with our industry-leading uptime guarantee. We monitor our servers 24/7 to ensure maximum availability.	CheckCircle	green-600
2	24/7 Expert Support	ur experienced support team is available around the clock to help you with any hosting-related questions or issues.	Support	green-600
3	Free SSL Certificates	Secure your website with free SSL certificates. All our hosting plans include automatic SSL installation and renewal.	Shield	green-600
4	Lightning Fast Speed	Experience blazing-fast website loading times with our SSD storage, CDN integration, and optimized server configurations.	Zap	green-600
5	Free Website Migration	Moving from another host? Our experts will migrate your website for free with zero downtime and no data loss.	Download	green-600
6	30-Day Money Back	Not satisfied? Get a full refund within 30 days. We're confident you'll love our hosting services.	ShieldCheck	green-600
31	99.9% Uptime Guarantee	Your website stays online with our industry-leading uptime guarantee. We monitor our servers 24/7 to ensure maximum availability.	CheckCircle	green-600
32	24/7 Expert Support	ur experienced support team is available around the clock to help you with any hosting-related questions or issues.	Support	green-600
33	Free SSL Certificates	Secure your website with free SSL certificates. All our hosting plans include automatic SSL installation and renewal.	Shield	green-600
34	Lightning Fast Speed	Experience blazing-fast website loading times with our SSD storage, CDN integration, and optimized server configurations.	Zap	green-600
35	Free Website Migration	Moving from another host? Our experts will migrate your website for free with zero downtime and no data loss.	Download	green-600
36	30-Day Money Back	Not satisfied? Get a full refund within 30 days. We're confident you'll love our hosting services.	ShieldCheck	green-600
\.


--
-- Data for Name: components_shared_feature_items; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_feature_items (id, text, icon) FROM stdin;
1	10GB SSD Storage	\N
2	Unlimited Bandwidth	\N
3	Free SSL Certificate	\N
4	24/7 Support	\N
13	50GB SSD Storage	\N
14	2GB RAM	\N
15	Root Access	\N
16	Free Migration	\N
17	100GB SSD Storage	\N
18	4GB RAM	\N
19	Auto Scaling	\N
20	CDN Included	\N
21	75GB SSD Storage	\N
22	3GB RAM	\N
23	IIS 10 Support	\N
24	SQL Server	\N
57	Business-grade Gmail with your domain name	\N
58	Secure cloud storage and file sharing	\N
59	Calendar, Meet, and Docs for seamless teamwork	\N
117	10GB SSD Storage	\N
118	Unlimited Bandwidth	\N
119	Free SSL Certificate	\N
120	24/7 Support	\N
121	50GB SSD Storage	\N
122	2GB RAM	\N
123	Root Access	\N
124	Free Migration	\N
125	100GB SSD Storage	\N
126	4GB RAM	\N
127	Auto Scaling	\N
128	CDN Included	\N
129	75GB SSD Storage	\N
130	3GB RAM	\N
131	IIS 10 Support	\N
132	SQL Server	\N
133	Business-grade Gmail with your domain name	\N
134	Secure cloud storage and file sharing	\N
135	Calendar, Meet, and Docs for seamless teamwork	\N
\.


--
-- Data for Name: components_shared_final_ctas; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_final_ctas (id, heading, description) FROM stdin;
1	Still Have Questions?	Our team of experts is here to help you choose the perfect hosting solution for your needs.
3	Still Have Questions?	Our team of experts is here to help you choose the perfect hosting solution for your needs.
\.


--
-- Data for Name: components_shared_final_ctas_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_final_ctas_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	86	shared.button	primaryCta	\N
2	1	87	shared.button	secondaryCta	\N
7	3	112	shared.button	primaryCta	\N
8	3	113	shared.button	secondaryCta	\N
\.


--
-- Data for Name: components_shared_overall_ratings; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_overall_ratings (id, rating, max_rating, review_count, description, cta_text) FROM stdin;
1	4.90	5	1,247 reviews	from satisfied customers	Read More Reviews
4	4.90	5	1,247 reviews	from satisfied customers	Read More Reviews
\.


--
-- Data for Name: components_shared_pricing_plans; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_pricing_plans (id, name, description, price, period, is_popular, badge_text) FROM stdin;
1	Shared Hosting	Perfect for small websites	$2.99	/month	f	Most Popular
4	VPS Hosting	Scalable virtual servers	$19.99	/month	t	Most Popular
5	Cloud Hosting	High-performance cloud	$39.99	/month	f	Most Popular
6	Windows Hosting	ASP.NET & Windows apps	$29.99	/month	f	Most Popular
27	Shared Hosting	Perfect for small websites	$2.99	/month	f	Most Popular
28	VPS Hosting	Scalable virtual servers	$19.99	/month	t	Most Popular
29	Cloud Hosting	High-performance cloud	$39.99	/month	f	Most Popular
30	Windows Hosting	ASP.NET & Windows apps	$29.99	/month	f	Most Popular
\.


--
-- Data for Name: components_shared_pricing_plans_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_pricing_plans_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
13	1	42	shared.button	ctaButton	5
31	4	47	shared.button	ctaButton	5
32	5	48	shared.button	ctaButton	5
33	6	49	shared.button	ctaButton	5
1	1	1	shared.feature-item	features	1
2	1	2	shared.feature-item	features	2
3	1	3	shared.feature-item	features	3
4	1	4	shared.feature-item	features	4
19	4	13	shared.feature-item	features	1
20	4	14	shared.feature-item	features	2
21	4	15	shared.feature-item	features	3
22	4	16	shared.feature-item	features	4
23	5	17	shared.feature-item	features	1
24	5	18	shared.feature-item	features	2
25	5	19	shared.feature-item	features	3
26	5	20	shared.feature-item	features	4
27	6	21	shared.feature-item	features	1
28	6	22	shared.feature-item	features	2
29	6	23	shared.feature-item	features	3
30	6	24	shared.feature-item	features	4
239	27	117	shared.feature-item	features	1
240	27	118	shared.feature-item	features	2
241	27	119	shared.feature-item	features	3
242	27	120	shared.feature-item	features	4
243	28	121	shared.feature-item	features	1
244	28	122	shared.feature-item	features	2
245	28	123	shared.feature-item	features	3
246	28	124	shared.feature-item	features	4
247	29	125	shared.feature-item	features	1
248	29	126	shared.feature-item	features	2
249	29	127	shared.feature-item	features	3
250	29	128	shared.feature-item	features	4
251	30	129	shared.feature-item	features	1
252	30	130	shared.feature-item	features	2
253	30	131	shared.feature-item	features	3
254	30	132	shared.feature-item	features	4
255	27	103	shared.button	ctaButton	\N
256	28	104	shared.button	ctaButton	\N
257	29	105	shared.button	ctaButton	\N
258	30	106	shared.button	ctaButton	\N
\.


--
-- Data for Name: components_shared_seos; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_seos (id, meta_title, meta_description, keywords, og_title, og_description) FROM stdin;
\.


--
-- Data for Name: components_shared_service_cards; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_service_cards (id, title, description, icon, animation_delay) FROM stdin;
1	Web Hosting	Fast, secure, and scalable hosting solutions.	Server	0.1s
3	Domain Registration	Find and secure your perfect domain name.	Globe	0.2s
4	Google Workspace	Official Google Partner – Seamless business email and collaboration tools.	Mail	0.3s
5	Web Design & Development	Beautiful, responsive websites that deliver results.	Code	0.4s
6	Search Engine Optimization (SEO) & Branding	Rank higher, attract more traffic, grow faster with your unique tailored brand.	Search	0.5s
7	Web & Database Applications	Custom-built software tailored to your business logic.	Database	0.6s
8	Mobile App Development	iOS and Android apps with seamless performance.	Smartphone	0.7s
9	Digital Marketing	Comprehensive marketing strategies to grow your online presence.	Heart	0.8s
74	Web Hosting	Fast, secure, and scalable hosting solutions.	Server	0.1s
75	Domain Registration	Find and secure your perfect domain name.	Globe	0.2s
76	Google Workspace	Official Google Partner – Seamless business email and collaboration tools.	Mail	0.3s
77	Web Design & Development	Beautiful, responsive websites that deliver results.	Code	0.4s
78	Search Engine Optimization (SEO) & Branding	Rank higher, attract more traffic, grow faster with your unique tailored brand.	Search	0.5s
79	Web & Database Applications	Custom-built software tailored to your business logic.	Database	0.6s
80	Mobile App Development	iOS and Android apps with seamless performance.	Smartphone	0.7s
81	Digital Marketing	Comprehensive marketing strategies to grow your online presence.	Heart	0.8s
\.


--
-- Data for Name: components_shared_social_proofs; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_social_proofs (id, stat_number, stat_label) FROM stdin;
1	12k+	Trusted by businesses worldwide
24	12k+	Trusted by businesses worldwide
\.


--
-- Data for Name: components_shared_social_proofs_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_social_proofs_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	1	shared.avatar	avatars	1
14	1	8	shared.avatar	avatars	2
15	1	9	shared.avatar	avatars	3
112	24	71	shared.avatar	avatars	1
113	24	72	shared.avatar	avatars	2
114	24	73	shared.avatar	avatars	3
\.


--
-- Data for Name: components_shared_stat_items; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_stat_items (id, number, label) FROM stdin;
1	1,000+	Happy Customers
2	99.9%	Uptime Gurantee
3	24/7	Expert Support
4	24+	Years of Experience
21	1,000+	Happy Customers
22	99.9%	Uptime Gurantee
23	24/7	Expert Support
24	24+	Years of Experience
\.


--
-- Data for Name: components_shared_stats_sections; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_stats_sections (id) FROM stdin;
1
6
\.


--
-- Data for Name: components_shared_stats_sections_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_stats_sections_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	1	shared.stat-item	stats	1
2	1	2	shared.stat-item	stats	2
3	1	3	shared.stat-item	stats	3
4	1	4	shared.stat-item	stats	4
37	6	21	shared.stat-item	stats	1
38	6	22	shared.stat-item	stats	2
39	6	23	shared.stat-item	stats	3
40	6	24	shared.stat-item	stats	4
\.


--
-- Data for Name: components_shared_testimonials; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_testimonials (id, quote, author, "position", rating) FROM stdin;
1	Momtaz Host has been incredible for our business. The uptime is excellent, and their support team is always there when we need them. Highly recommended!	Ahmad Zahir	CEO, Tech Solution	4
3	The migration process was seamless, and our website has never been faster. The VPS hosting plan is perfect for our growing e-commerce business.	Sara Mohammadi	Founder, Online Store	5
4	Outstanding service! The 24/7 support is amazing, and they helped us set up our domain and hosting in no time. Great value for money.	Mohammad Karimi	Web Developer	5
5	The cloud hosting solution is perfect for our startup. Auto-scaling and CDN integration have improved our site performance significantly.	Fatima Amiri	CTO, StartCo	5
6	Excellent Windows hosting for our ASP.NET applications. The SQL Server integration and IIS support are top-notch. Highly professional service.	Hassan Rezaie	Software Engineer	5
7	The free migration service was incredible. They moved our entire website without any downtime. The team is knowledgeable and very responsive.	Nargis Hashemi	Marketing Director	5
14	Momtaz Host has been incredible for our business. The uptime is excellent, and their support team is always there when we need them. Highly recommended!	Ahmad Zahir	CEO, Tech Solution	4
15	The migration process was seamless, and our website has never been faster. The VPS hosting plan is perfect for our growing e-commerce business.	Sara Mohammadi	Founder, Online Store	5
16	Outstanding service! The 24/7 support is amazing, and they helped us set up our domain and hosting in no time. Great value for money.	Mohammad Karimi	Web Developer	5
17	The cloud hosting solution is perfect for our startup. Auto-scaling and CDN integration have improved our site performance significantly.	Fatima Amiri	CTO, StartCo	5
18	Excellent Windows hosting for our ASP.NET applications. The SQL Server integration and IIS support are top-notch. Highly professional service.	Hassan Rezaie	Software Engineer	5
19	The free migration service was incredible. They moved our entire website without any downtime. The team is knowledgeable and very responsive.	Nargis Hashemi	Marketing Director	5
\.


--
-- Data for Name: components_shared_testimonials_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_testimonials_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	52	shared.avatar	avatar	\N
3	3	57	shared.avatar	avatar	\N
4	4	58	shared.avatar	avatar	\N
5	5	59	shared.avatar	avatar	\N
6	6	60	shared.avatar	avatar	\N
7	7	61	shared.avatar	avatar	\N
21	14	74	shared.avatar	avatar	\N
22	15	75	shared.avatar	avatar	\N
23	16	76	shared.avatar	avatar	\N
24	17	77	shared.avatar	avatar	\N
25	18	78	shared.avatar	avatar	\N
26	19	79	shared.avatar	avatar	\N
\.


--
-- Data for Name: components_shared_tld_options; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_tld_options (id, value, label) FROM stdin;
\.


--
-- Data for Name: components_shared_trust_indicators; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.components_shared_trust_indicators (id, title, description, icon) FROM stdin;
1	Quick Setup	Get your website online in minutes with our easy setup process	Settings2
2	Secure & Reliable	99.9% uptime guarantee with enterprise-grade security	Fingerprint
3	24/7 Support	Expert support team available around the clock to help you	Headset
7	Quick Setup	Get your website online in minutes with our easy setup process	Settings2
8	Secure & Reliable	99.9% uptime guarantee with enterprise-grade security	Fingerprint
9	24/7 Support	Expert support team available around the clock to help you	Headset
\.


--
-- Data for Name: files; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.files (id, document_id, name, alternative_text, caption, width, height, formats, hash, ext, mime, size, url, preview_url, provider, provider_metadata, folder_path, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	ozizd4w72vdg5bxmzlxs2u44	Hero-Right-Side-Image.webp	\N	\N	640	480	{"small": {"ext": ".webp", "url": "/uploads/small_Hero_Right_Side_Image_613b546dae.webp", "hash": "small_Hero_Right_Side_Image_613b546dae", "mime": "image/webp", "name": "small_Hero-Right-Side-Image.webp", "path": null, "size": 37.2, "width": 500, "height": 375, "sizeInBytes": 37198}, "thumbnail": {"ext": ".webp", "url": "/uploads/thumbnail_Hero_Right_Side_Image_613b546dae.webp", "hash": "thumbnail_Hero_Right_Side_Image_613b546dae", "mime": "image/webp", "name": "thumbnail_Hero-Right-Side-Image.webp", "path": null, "size": 9.34, "width": 208, "height": 156, "sizeInBytes": 9336}}	Hero_Right_Side_Image_613b546dae	.webp	image/webp	61.08	/uploads/Hero_Right_Side_Image_613b546dae.webp	\N	local	\N	/	2025-09-13 17:46:02.255	2025-09-13 17:46:02.255	2025-09-13 17:46:02.256	1	1	\N
2	j8rwlcqs0gzuhljaaehddm1v	logo-transparent.png	\N	\N	969	257	{"small": {"ext": ".png", "url": "/uploads/small_logo_transparent_af5f64f77d.png", "hash": "small_logo_transparent_af5f64f77d", "mime": "image/png", "name": "small_logo-transparent.png", "path": null, "size": 51.81, "width": 500, "height": 133, "sizeInBytes": 51810}, "medium": {"ext": ".png", "url": "/uploads/medium_logo_transparent_af5f64f77d.png", "hash": "medium_logo_transparent_af5f64f77d", "mime": "image/png", "name": "medium_logo-transparent.png", "path": null, "size": 97.41, "width": 750, "height": 199, "sizeInBytes": 97405}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_logo_transparent_af5f64f77d.png", "hash": "thumbnail_logo_transparent_af5f64f77d", "mime": "image/png", "name": "thumbnail_logo-transparent.png", "path": null, "size": 18.44, "width": 245, "height": 65, "sizeInBytes": 18438}}	logo_transparent_af5f64f77d	.png	image/png	38.34	/uploads/logo_transparent_af5f64f77d.png	\N	local	\N	/	2025-09-14 09:50:41.25	2025-09-14 09:50:41.25	2025-09-14 09:50:41.254	1	1	\N
3	uyu4uh9foyjzgeoit5wd07km	MISFA-logo.jpg	\N	\N	523	240	{"small": {"ext": ".jpg", "url": "/uploads/small_MISFA_logo_1d044f6a8f.jpg", "hash": "small_MISFA_logo_1d044f6a8f", "mime": "image/jpeg", "name": "small_MISFA-logo.jpg", "path": null, "size": 16.1, "width": 500, "height": 229, "sizeInBytes": 16097}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_MISFA_logo_1d044f6a8f.jpg", "hash": "thumbnail_MISFA_logo_1d044f6a8f", "mime": "image/jpeg", "name": "thumbnail_MISFA-logo.jpg", "path": null, "size": 6.38, "width": 245, "height": 112, "sizeInBytes": 6377}}	MISFA_logo_1d044f6a8f	.jpg	image/jpeg	16.15	/uploads/MISFA_logo_1d044f6a8f.jpg	\N	local	\N	/	2025-09-14 09:52:29.531	2025-09-14 09:52:29.531	2025-09-14 09:52:29.534	1	1	\N
4	fwbyvzpl5ca53qsys50nt1bh	Logo-2018-1.png	\N	\N	2448	1355	{"large": {"ext": ".png", "url": "/uploads/large_Logo_2018_1_57923dcb5a.png", "hash": "large_Logo_2018_1_57923dcb5a", "mime": "image/png", "name": "large_Logo-2018-1.png", "path": null, "size": 115.84, "width": 1000, "height": 554, "sizeInBytes": 115841}, "small": {"ext": ".png", "url": "/uploads/small_Logo_2018_1_57923dcb5a.png", "hash": "small_Logo_2018_1_57923dcb5a", "mime": "image/png", "name": "small_Logo-2018-1.png", "path": null, "size": 41.69, "width": 500, "height": 277, "sizeInBytes": 41687}, "medium": {"ext": ".png", "url": "/uploads/medium_Logo_2018_1_57923dcb5a.png", "hash": "medium_Logo_2018_1_57923dcb5a", "mime": "image/png", "name": "medium_Logo-2018-1.png", "path": null, "size": 73.94, "width": 750, "height": 415, "sizeInBytes": 73939}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Logo_2018_1_57923dcb5a.png", "hash": "thumbnail_Logo_2018_1_57923dcb5a", "mime": "image/png", "name": "thumbnail_Logo-2018-1.png", "path": null, "size": 16.07, "width": 245, "height": 136, "sizeInBytes": 16069}}	Logo_2018_1_57923dcb5a	.png	image/png	85.64	/uploads/Logo_2018_1_57923dcb5a.png	\N	local	\N	/	2025-09-14 09:53:55.821	2025-09-14 09:53:55.821	2025-09-14 09:53:55.822	1	1	\N
5	n19hwf1ge1bc55wy54s32xwm	google-workspace.webp	\N	\N	640	519	{"small": {"ext": ".webp", "url": "/uploads/small_google_workspace_9d3e52b882.webp", "hash": "small_google_workspace_9d3e52b882", "mime": "image/webp", "name": "small_google-workspace.webp", "path": null, "size": 8.96, "width": 500, "height": 405, "sizeInBytes": 8956}, "thumbnail": {"ext": ".webp", "url": "/uploads/thumbnail_google_workspace_9d3e52b882.webp", "hash": "thumbnail_google_workspace_9d3e52b882", "mime": "image/webp", "name": "thumbnail_google-workspace.webp", "path": null, "size": 3.12, "width": 192, "height": 156, "sizeInBytes": 3122}}	google_workspace_9d3e52b882	.webp	image/webp	12.26	/uploads/google_workspace_9d3e52b882.webp	\N	local	\N	/	2025-09-14 10:54:31.522	2025-09-14 10:54:31.522	2025-09-14 10:54:31.525	1	1	\N
\.


--
-- Data for Name: files_folder_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.files_folder_lnk (id, file_id, folder_id, file_ord) FROM stdin;
\.


--
-- Data for Name: files_related_mph; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.files_related_mph (id, file_id, related_id, related_type, field, "order") FROM stdin;
2	1	2	sections.hero-section	heroImage	1
4	1	3	sections.hero-section	heroImage	1
6	1	4	sections.hero-section	heroImage	1
8	1	5	sections.hero-section	heroImage	1
10	1	6	sections.hero-section	heroImage	1
96	1	25	sections.hero-section	heroImage	1
12	1	7	sections.hero-section	heroImage	1
14	1	8	sections.hero-section	heroImage	1
16	1	9	sections.hero-section	heroImage	1
18	1	10	sections.hero-section	heroImage	1
20	1	11	sections.hero-section	heroImage	1
22	1	12	sections.hero-section	heroImage	1
24	1	13	sections.hero-section	heroImage	1
26	1	14	sections.hero-section	heroImage	1
28	1	15	sections.hero-section	heroImage	1
30	1	16	sections.hero-section	heroImage	1
106	1	26	sections.hero-section	heroImage	1
33	1	17	sections.hero-section	heroImage	1
39	1	18	sections.hero-section	heroImage	1
116	1	27	sections.hero-section	heroImage	1
47	1	19	sections.hero-section	heroImage	1
121	1	1	sections.hero-section	heroImage	1
122	2	1	shared.company-logo	logo	1
123	3	3	shared.company-logo	logo	1
124	4	4	shared.company-logo	logo	1
125	5	1	sections.google-workspace	image	1
126	1	28	sections.hero-section	heroImage	1
55	1	20	sections.hero-section	heroImage	1
127	2	35	shared.company-logo	logo	1
128	3	36	shared.company-logo	logo	1
129	4	37	shared.company-logo	logo	1
130	5	5	sections.google-workspace	image	1
63	1	21	sections.hero-section	heroImage	1
71	1	22	sections.hero-section	heroImage	1
79	1	23	sections.hero-section	heroImage	1
87	1	24	sections.hero-section	heroImage	1
\.


--
-- Data for Name: homepages; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.homepages (id, document_id, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	dqwq04y9lv849k7o2fsukz2e	2025-09-13 17:46:09.144	2025-09-14 11:23:04.373	\N	1	1	\N
28	dqwq04y9lv849k7o2fsukz2e	2025-09-13 17:46:09.144	2025-09-14 11:23:04.373	2025-09-14 11:23:04.85	1	1	\N
\.


--
-- Data for Name: homepages_cmps; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.homepages_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	1	sections.hero-section	heroSection	\N
135	28	28	sections.hero-section	heroSection	\N
136	28	13	sections.company-logos	companyLogos	\N
137	28	11	sections.services-section	servicesSection	\N
138	28	9	sections.pricing-section	pricingSection	\N
139	28	6	sections.why-choose-us	whyChooseUs	\N
140	28	5	sections.google-workspace	googleWorkspace	\N
141	28	4	sections.testimonials	testimonials	\N
142	28	3	sections.enhanced-cta	enhancedCta	\N
32	1	1	sections.company-logos	companyLogos	\N
41	1	1	sections.services-section	servicesSection	\N
54	1	1	sections.pricing-section	pricingSection	\N
79	1	1	sections.why-choose-us	whyChooseUs	\N
90	1	1	sections.google-workspace	googleWorkspace	\N
103	1	1	sections.testimonials	testimonials	\N
118	1	1	sections.enhanced-cta	enhancedCta	\N
\.


--
-- Data for Name: i18n_locale; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.i18n_locale (id, document_id, name, code, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	x02ak8q2yp1gh6zzgf43p00v	English (en)	en	2025-09-13 17:22:57.53	2025-09-13 17:22:57.53	2025-09-13 17:22:57.531	\N	\N	\N
\.


--
-- Data for Name: strapi_api_token_permissions; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_api_token_permissions (id, document_id, action, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_api_token_permissions_token_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_api_token_permissions_token_lnk (id, api_token_permission_id, api_token_id, api_token_permission_ord) FROM stdin;
\.


--
-- Data for Name: strapi_api_tokens; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_api_tokens (id, document_id, name, description, type, access_key, encrypted_key, last_used_at, expires_at, lifespan, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	rfil35sazby7o3th2ahemgzj	Read Only	A default API token with read-only permissions, only used for accessing resources	read-only	ae183a308280857f40232576199043cab606a37a332469639f91d490db53ebb55e8a6783b612722f9a502795a0d6de097cca0429af9aced061a8702704ab4175	v1:f0183b9961bf0d26a40f495ee6e77090:0d1269c5e2468620d8f50e78e0e5c2c3bc28b0cbb344a4ba1aaf1a4f67dce4018c3da12b94b643d91b38f5017db7c486678949281963f87e1c675d502244583ad24e38a60a44fa4104547d15e5e6f221bcf55f1436a5b36d2581b2285c5553931927ce32ab9a910f7784328644296d0dbd6e8f81cffdbae5ed89676e80eee6b2ce61dd5742471bbeb6bd63c6db642ebce4f9db6c59c78e9cebb10f8b3c0ca03564de0eec635d854ae50a8afee140b1bae24f1501d81c452fda744f22866e68fc679ca01055078cf51fcdaecc4dbc19691fde865ce639d52e1db00ced6ba02d0b6637415aadf09406aecb343b5a430eddfed103ba9075083d3078238d55b6de28:0480eaa0b69d35e08e03cf9449a0b1f7	\N	\N	\N	2025-09-13 17:22:58.652	2025-09-13 17:22:58.652	2025-09-13 17:22:58.652	\N	\N	\N
2	stpkm4l42bckfnm3mf7iqi60	Full Access	A default API token with full access permissions, used for accessing or modifying resources	full-access	1757abd663d158ce10ee944858228b8b526438ece8853d97d532f5a3912cef3c297aea22179b896b257700ec65ac0d081fb2945838b8a1f96d22ae73eb0eb854	v1:ef9b690d6916bfd961318946037d9f53:673ba69e1f0efd33fecfdad37ad8136c46e2efcbb0f8e825d6aba53cb8c5d45dc5bfbd61b9b05f8f0e61aaa3622a203644850a11462374f5239e223cf2377360d6c4e886f994fb67c5eaf8e049c2824ab5efd5dcab6b7d413b784f3c99e5fb8db6220e906c7810312827cdf6dbd40c8442fa890b874eefe878fe6972547cf7667327c45a1837c6bff4718088dc384330a011e4d161af2220c249a69eea21ab447e80c5b7b5623a6a5ca3249a57957f0f8a83ff92af9459086d5cec28da57448c6f9933f8a02ed9c9b353666fa00f4f091c9f22e5e7abe060017fb975e94cd6297d2d0420890b8f42f6215ab3e2b3b10b3d8acd48f58a3b7869ecc6641938ee51:bfd85d1d5795d44f64d186e1f1075e20	\N	\N	\N	2025-09-13 17:22:58.666	2025-09-13 17:22:58.666	2025-09-13 17:22:58.666	\N	\N	\N
\.


--
-- Data for Name: strapi_core_store_settings; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_core_store_settings (id, key, value, type, environment, tag) FROM stdin;
2	plugin_content_manager_configuration_content_types::plugin::upload.file	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"alternativeText":{"edit":{"label":"alternativeText","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"alternativeText","searchable":true,"sortable":true}},"caption":{"edit":{"label":"caption","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"caption","searchable":true,"sortable":true}},"width":{"edit":{"label":"width","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"width","searchable":true,"sortable":true}},"height":{"edit":{"label":"height","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"height","searchable":true,"sortable":true}},"formats":{"edit":{"label":"formats","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"formats","searchable":false,"sortable":false}},"hash":{"edit":{"label":"hash","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"hash","searchable":true,"sortable":true}},"ext":{"edit":{"label":"ext","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ext","searchable":true,"sortable":true}},"mime":{"edit":{"label":"mime","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"mime","searchable":true,"sortable":true}},"size":{"edit":{"label":"size","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"size","searchable":true,"sortable":true}},"url":{"edit":{"label":"url","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"url","searchable":true,"sortable":true}},"previewUrl":{"edit":{"label":"previewUrl","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"previewUrl","searchable":true,"sortable":true}},"provider":{"edit":{"label":"provider","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"provider","searchable":true,"sortable":true}},"provider_metadata":{"edit":{"label":"provider_metadata","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"provider_metadata","searchable":false,"sortable":false}},"folder":{"edit":{"label":"folder","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"folder","searchable":true,"sortable":true}},"folderPath":{"edit":{"label":"folderPath","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"folderPath","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","alternativeText","caption"],"edit":[[{"name":"name","size":6},{"name":"alternativeText","size":6}],[{"name":"caption","size":6},{"name":"width","size":4}],[{"name":"height","size":4}],[{"name":"formats","size":12}],[{"name":"hash","size":6},{"name":"ext","size":6}],[{"name":"mime","size":6},{"name":"size","size":4}],[{"name":"url","size":6},{"name":"previewUrl","size":6}],[{"name":"provider","size":6}],[{"name":"provider_metadata","size":12}],[{"name":"folder","size":6},{"name":"folderPath","size":6}]]},"uid":"plugin::upload.file"}	object	\N	\N
3	plugin_content_manager_configuration_content_types::plugin::i18n.locale	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"code":{"edit":{"label":"code","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"code","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","code","createdAt"],"edit":[[{"name":"name","size":6},{"name":"code","size":6}]]},"uid":"plugin::i18n.locale"}	object	\N	\N
4	plugin_content_manager_configuration_content_types::plugin::upload.folder	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"pathId":{"edit":{"label":"pathId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"pathId","searchable":true,"sortable":true}},"parent":{"edit":{"label":"parent","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"parent","searchable":true,"sortable":true}},"children":{"edit":{"label":"children","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"children","searchable":false,"sortable":false}},"files":{"edit":{"label":"files","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"files","searchable":false,"sortable":false}},"path":{"edit":{"label":"path","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"path","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","pathId","parent"],"edit":[[{"name":"name","size":6},{"name":"pathId","size":4}],[{"name":"parent","size":6},{"name":"children","size":6}],[{"name":"files","size":6},{"name":"path","size":6}]]},"uid":"plugin::upload.folder"}	object	\N	\N
5	plugin_content_manager_configuration_content_types::plugin::content-releases.release	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"releasedAt":{"edit":{"label":"releasedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"releasedAt","searchable":true,"sortable":true}},"scheduledAt":{"edit":{"label":"scheduledAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"scheduledAt","searchable":true,"sortable":true}},"timezone":{"edit":{"label":"timezone","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"timezone","searchable":true,"sortable":true}},"status":{"edit":{"label":"status","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"status","searchable":true,"sortable":true}},"actions":{"edit":{"label":"actions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"contentType"},"list":{"label":"actions","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","releasedAt","scheduledAt"],"edit":[[{"name":"name","size":6},{"name":"releasedAt","size":6}],[{"name":"scheduledAt","size":6},{"name":"timezone","size":6}],[{"name":"status","size":6},{"name":"actions","size":6}]]},"uid":"plugin::content-releases.release"}	object	\N	\N
6	plugin_content_manager_configuration_content_types::plugin::content-releases.release-action	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"contentType","defaultSortBy":"contentType","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"contentType":{"edit":{"label":"contentType","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"contentType","searchable":true,"sortable":true}},"entryDocumentId":{"edit":{"label":"entryDocumentId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"entryDocumentId","searchable":true,"sortable":true}},"release":{"edit":{"label":"release","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"release","searchable":true,"sortable":true}},"isEntryValid":{"edit":{"label":"isEntryValid","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"isEntryValid","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","type","contentType","entryDocumentId"],"edit":[[{"name":"type","size":6},{"name":"contentType","size":6}],[{"name":"entryDocumentId","size":6},{"name":"release","size":6}],[{"name":"isEntryValid","size":4}]]},"uid":"plugin::content-releases.release-action"}	object	\N	\N
7	plugin_content_manager_configuration_content_types::plugin::review-workflows.workflow-stage	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"color":{"edit":{"label":"color","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"color","searchable":true,"sortable":true}},"workflow":{"edit":{"label":"workflow","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"workflow","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","color","workflow"],"edit":[[{"name":"name","size":6},{"name":"color","size":6}],[{"name":"workflow","size":6},{"name":"permissions","size":6}]]},"uid":"plugin::review-workflows.workflow-stage"}	object	\N	\N
8	plugin_content_manager_configuration_content_types::plugin::users-permissions.permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"role":{"edit":{"label":"role","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"role","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","role","createdAt"],"edit":[[{"name":"action","size":6},{"name":"role","size":6}]]},"uid":"plugin::users-permissions.permission"}	object	\N	\N
9	plugin_content_manager_configuration_content_types::plugin::users-permissions.role	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"users":{"edit":{"label":"users","description":"","placeholder":"","visible":true,"editable":true,"mainField":"username"},"list":{"label":"users","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","type"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"type","size":6},{"name":"permissions","size":6}],[{"name":"users","size":6}]]},"uid":"plugin::users-permissions.role"}	object	\N	\N
1	strapi_content_types_schema	{"api::homepage.homepage":{"kind":"singleType","collectionName":"homepages","info":{"singularName":"homepage","pluralName":"homepages","displayName":"Homepage","description":"Main homepage content and sections"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"heroSection":{"type":"component","component":"sections.hero-section","repeatable":false},"companyLogos":{"type":"component","component":"sections.company-logos","repeatable":false},"domainSearch":{"type":"component","component":"sections.domain-search","repeatable":false},"servicesSection":{"type":"component","component":"sections.services-section","repeatable":false},"pricingSection":{"type":"component","component":"sections.pricing-section","repeatable":false},"whyChooseUs":{"type":"component","component":"sections.why-choose-us","repeatable":false},"googleWorkspace":{"type":"component","component":"sections.google-workspace","repeatable":false},"testimonials":{"type":"component","component":"sections.testimonials","repeatable":false},"enhancedCta":{"type":"component","component":"sections.enhanced-cta","repeatable":false},"seo":{"type":"component","component":"shared.seo","repeatable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::homepage.homepage","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"homepages"}}},"apiName":"homepage","globalId":"Homepage","uid":"api::homepage.homepage","modelType":"contentType","__schema__":{"collectionName":"homepages","info":{"singularName":"homepage","pluralName":"homepages","displayName":"Homepage","description":"Main homepage content and sections"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"heroSection":{"type":"component","component":"sections.hero-section","repeatable":false},"companyLogos":{"type":"component","component":"sections.company-logos","repeatable":false},"domainSearch":{"type":"component","component":"sections.domain-search","repeatable":false},"servicesSection":{"type":"component","component":"sections.services-section","repeatable":false},"pricingSection":{"type":"component","component":"sections.pricing-section","repeatable":false},"whyChooseUs":{"type":"component","component":"sections.why-choose-us","repeatable":false},"googleWorkspace":{"type":"component","component":"sections.google-workspace","repeatable":false},"testimonials":{"type":"component","component":"sections.testimonials","repeatable":false},"enhancedCta":{"type":"component","component":"sections.enhanced-cta","repeatable":false},"seo":{"type":"component","component":"shared.seo","repeatable":false}},"kind":"singleType"},"modelName":"homepage","actions":{},"lifecycles":{}},"plugin::upload.file":{"collectionName":"files","info":{"singularName":"file","pluralName":"files","displayName":"File","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false,"required":true},"alternativeText":{"type":"string","configurable":false},"caption":{"type":"string","configurable":false},"width":{"type":"integer","configurable":false},"height":{"type":"integer","configurable":false},"formats":{"type":"json","configurable":false},"hash":{"type":"string","configurable":false,"required":true},"ext":{"type":"string","configurable":false},"mime":{"type":"string","configurable":false,"required":true},"size":{"type":"decimal","configurable":false,"required":true},"url":{"type":"string","configurable":false,"required":true},"previewUrl":{"type":"string","configurable":false},"provider":{"type":"string","configurable":false,"required":true},"provider_metadata":{"type":"json","configurable":false},"related":{"type":"relation","relation":"morphToMany","configurable":false},"folder":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"files","private":true},"folderPath":{"type":"string","minLength":1,"required":true,"private":true,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"files"}}},"indexes":[{"name":"upload_files_folder_path_index","columns":["folder_path"],"type":null},{"name":"upload_files_created_at_index","columns":["created_at"],"type":null},{"name":"upload_files_updated_at_index","columns":["updated_at"],"type":null},{"name":"upload_files_name_index","columns":["name"],"type":null},{"name":"upload_files_size_index","columns":["size"],"type":null},{"name":"upload_files_ext_index","columns":["ext"],"type":null}],"plugin":"upload","globalId":"UploadFile","uid":"plugin::upload.file","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"files","info":{"singularName":"file","pluralName":"files","displayName":"File","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false,"required":true},"alternativeText":{"type":"string","configurable":false},"caption":{"type":"string","configurable":false},"width":{"type":"integer","configurable":false},"height":{"type":"integer","configurable":false},"formats":{"type":"json","configurable":false},"hash":{"type":"string","configurable":false,"required":true},"ext":{"type":"string","configurable":false},"mime":{"type":"string","configurable":false,"required":true},"size":{"type":"decimal","configurable":false,"required":true},"url":{"type":"string","configurable":false,"required":true},"previewUrl":{"type":"string","configurable":false},"provider":{"type":"string","configurable":false,"required":true},"provider_metadata":{"type":"json","configurable":false},"related":{"type":"relation","relation":"morphToMany","configurable":false},"folder":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"files","private":true},"folderPath":{"type":"string","minLength":1,"required":true,"private":true,"searchable":false}},"kind":"collectionType"},"modelName":"file"},"plugin::upload.folder":{"collectionName":"upload_folders","info":{"singularName":"folder","pluralName":"folders","displayName":"Folder"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"required":true},"pathId":{"type":"integer","unique":true,"required":true},"parent":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"children"},"children":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","mappedBy":"parent"},"files":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","mappedBy":"folder"},"path":{"type":"string","minLength":1,"required":true},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"upload_folders"}}},"indexes":[{"name":"upload_folders_path_id_index","columns":["path_id"],"type":"unique"},{"name":"upload_folders_path_index","columns":["path"],"type":"unique"}],"plugin":"upload","globalId":"UploadFolder","uid":"plugin::upload.folder","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"upload_folders","info":{"singularName":"folder","pluralName":"folders","displayName":"Folder"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"required":true},"pathId":{"type":"integer","unique":true,"required":true},"parent":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"children"},"children":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","mappedBy":"parent"},"files":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","mappedBy":"folder"},"path":{"type":"string","minLength":1,"required":true}},"kind":"collectionType"},"modelName":"folder"},"plugin::i18n.locale":{"info":{"singularName":"locale","pluralName":"locales","collectionName":"locales","displayName":"Locale","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","min":1,"max":50,"configurable":false},"code":{"type":"string","unique":true,"configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::i18n.locale","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"i18n_locale"}}},"plugin":"i18n","collectionName":"i18n_locale","globalId":"I18NLocale","uid":"plugin::i18n.locale","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"i18n_locale","info":{"singularName":"locale","pluralName":"locales","collectionName":"locales","displayName":"Locale","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","min":1,"max":50,"configurable":false},"code":{"type":"string","unique":true,"configurable":false}},"kind":"collectionType"},"modelName":"locale"},"plugin::content-releases.release":{"collectionName":"strapi_releases","info":{"singularName":"release","pluralName":"releases","displayName":"Release"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true},"releasedAt":{"type":"datetime"},"scheduledAt":{"type":"datetime"},"timezone":{"type":"string"},"status":{"type":"enumeration","enum":["ready","blocked","failed","done","empty"],"required":true},"actions":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","mappedBy":"release"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_releases"}}},"plugin":"content-releases","globalId":"ContentReleasesRelease","uid":"plugin::content-releases.release","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_releases","info":{"singularName":"release","pluralName":"releases","displayName":"Release"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true},"releasedAt":{"type":"datetime"},"scheduledAt":{"type":"datetime"},"timezone":{"type":"string"},"status":{"type":"enumeration","enum":["ready","blocked","failed","done","empty"],"required":true},"actions":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","mappedBy":"release"}},"kind":"collectionType"},"modelName":"release"},"plugin::content-releases.release-action":{"collectionName":"strapi_release_actions","info":{"singularName":"release-action","pluralName":"release-actions","displayName":"Release Action"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"type":{"type":"enumeration","enum":["publish","unpublish"],"required":true},"contentType":{"type":"string","required":true},"entryDocumentId":{"type":"string"},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"release":{"type":"relation","relation":"manyToOne","target":"plugin::content-releases.release","inversedBy":"actions"},"isEntryValid":{"type":"boolean"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_release_actions"}}},"plugin":"content-releases","globalId":"ContentReleasesReleaseAction","uid":"plugin::content-releases.release-action","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_release_actions","info":{"singularName":"release-action","pluralName":"release-actions","displayName":"Release Action"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"type":{"type":"enumeration","enum":["publish","unpublish"],"required":true},"contentType":{"type":"string","required":true},"entryDocumentId":{"type":"string"},"locale":{"type":"string"},"release":{"type":"relation","relation":"manyToOne","target":"plugin::content-releases.release","inversedBy":"actions"},"isEntryValid":{"type":"boolean"}},"kind":"collectionType"},"modelName":"release-action"},"plugin::review-workflows.workflow":{"collectionName":"strapi_workflows","info":{"name":"Workflow","description":"","singularName":"workflow","pluralName":"workflows","displayName":"Workflow"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true,"unique":true},"stages":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToMany","mappedBy":"workflow"},"stageRequiredToPublish":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToOne","required":false},"contentTypes":{"type":"json","required":true,"default":"[]"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::review-workflows.workflow","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_workflows"}}},"plugin":"review-workflows","globalId":"ReviewWorkflowsWorkflow","uid":"plugin::review-workflows.workflow","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_workflows","info":{"name":"Workflow","description":"","singularName":"workflow","pluralName":"workflows","displayName":"Workflow"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true,"unique":true},"stages":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToMany","mappedBy":"workflow"},"stageRequiredToPublish":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToOne","required":false},"contentTypes":{"type":"json","required":true,"default":"[]"}},"kind":"collectionType"},"modelName":"workflow"},"plugin::review-workflows.workflow-stage":{"collectionName":"strapi_workflows_stages","info":{"name":"Workflow Stage","description":"","singularName":"workflow-stage","pluralName":"workflow-stages","displayName":"Stages"},"options":{"version":"1.1.0","draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false},"color":{"type":"string","configurable":false,"default":"#4945FF"},"workflow":{"type":"relation","target":"plugin::review-workflows.workflow","relation":"manyToOne","inversedBy":"stages","configurable":false},"permissions":{"type":"relation","target":"admin::permission","relation":"manyToMany","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::review-workflows.workflow-stage","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_workflows_stages"}}},"plugin":"review-workflows","globalId":"ReviewWorkflowsWorkflowStage","uid":"plugin::review-workflows.workflow-stage","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_workflows_stages","info":{"name":"Workflow Stage","description":"","singularName":"workflow-stage","pluralName":"workflow-stages","displayName":"Stages"},"options":{"version":"1.1.0"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false},"color":{"type":"string","configurable":false,"default":"#4945FF"},"workflow":{"type":"relation","target":"plugin::review-workflows.workflow","relation":"manyToOne","inversedBy":"stages","configurable":false},"permissions":{"type":"relation","target":"admin::permission","relation":"manyToMany","configurable":false}},"kind":"collectionType"},"modelName":"workflow-stage"},"plugin::users-permissions.permission":{"collectionName":"up_permissions","info":{"name":"permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"permissions","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_permissions"}}},"plugin":"users-permissions","globalId":"UsersPermissionsPermission","uid":"plugin::users-permissions.permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"up_permissions","info":{"name":"permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"permissions","configurable":false}},"kind":"collectionType"},"modelName":"permission","options":{"draftAndPublish":false}},"plugin::users-permissions.role":{"collectionName":"up_roles","info":{"name":"role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":3,"required":true,"configurable":false},"description":{"type":"string","configurable":false},"type":{"type":"string","unique":true,"configurable":false},"permissions":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","mappedBy":"role","configurable":false},"users":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","mappedBy":"role","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.role","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_roles"}}},"plugin":"users-permissions","globalId":"UsersPermissionsRole","uid":"plugin::users-permissions.role","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"up_roles","info":{"name":"role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":3,"required":true,"configurable":false},"description":{"type":"string","configurable":false},"type":{"type":"string","unique":true,"configurable":false},"permissions":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","mappedBy":"role","configurable":false},"users":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","mappedBy":"role","configurable":false}},"kind":"collectionType"},"modelName":"role","options":{"draftAndPublish":false}},"plugin::users-permissions.user":{"collectionName":"up_users","info":{"name":"user","description":"","singularName":"user","pluralName":"users","displayName":"User"},"options":{"timestamps":true,"draftAndPublish":false},"attributes":{"username":{"type":"string","minLength":3,"unique":true,"configurable":false,"required":true},"email":{"type":"email","minLength":6,"configurable":false,"required":true},"provider":{"type":"string","configurable":false},"password":{"type":"password","minLength":6,"configurable":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmed":{"type":"boolean","default":false,"configurable":false},"blocked":{"type":"boolean","default":false,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"users","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_users"}}},"config":{"attributes":{"resetPasswordToken":{"hidden":true},"confirmationToken":{"hidden":true},"provider":{"hidden":true}}},"plugin":"users-permissions","globalId":"UsersPermissionsUser","uid":"plugin::users-permissions.user","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"up_users","info":{"name":"user","description":"","singularName":"user","pluralName":"users","displayName":"User"},"options":{"timestamps":true},"attributes":{"username":{"type":"string","minLength":3,"unique":true,"configurable":false,"required":true},"email":{"type":"email","minLength":6,"configurable":false,"required":true},"provider":{"type":"string","configurable":false},"password":{"type":"password","minLength":6,"configurable":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmed":{"type":"boolean","default":false,"configurable":false},"blocked":{"type":"boolean","default":false,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"users","configurable":false}},"kind":"collectionType"},"modelName":"user"},"admin::permission":{"collectionName":"admin_permissions","info":{"name":"Permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"actionParameters":{"type":"json","configurable":false,"required":false,"default":{}},"subject":{"type":"string","minLength":1,"configurable":false,"required":false},"properties":{"type":"json","configurable":false,"required":false,"default":{}},"conditions":{"type":"json","configurable":false,"required":false,"default":[]},"role":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::role"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_permissions"}}},"plugin":"admin","globalId":"AdminPermission","uid":"admin::permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_permissions","info":{"name":"Permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"actionParameters":{"type":"json","configurable":false,"required":false,"default":{}},"subject":{"type":"string","minLength":1,"configurable":false,"required":false},"properties":{"type":"json","configurable":false,"required":false,"default":{}},"conditions":{"type":"json","configurable":false,"required":false,"default":[]},"role":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::role"}},"kind":"collectionType"},"modelName":"permission"},"admin::user":{"collectionName":"admin_users","info":{"name":"User","description":"","singularName":"user","pluralName":"users","displayName":"User"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"firstname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"lastname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"username":{"type":"string","unique":false,"configurable":false,"required":false},"email":{"type":"email","minLength":6,"configurable":false,"required":true,"unique":true,"private":true},"password":{"type":"password","minLength":6,"configurable":false,"required":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"registrationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"isActive":{"type":"boolean","default":false,"configurable":false,"private":true},"roles":{"configurable":false,"private":true,"type":"relation","relation":"manyToMany","inversedBy":"users","target":"admin::role","collectionName":"strapi_users_roles"},"blocked":{"type":"boolean","default":false,"configurable":false,"private":true},"preferedLanguage":{"type":"string","configurable":false,"required":false,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::user","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_users"}}},"config":{"attributes":{"resetPasswordToken":{"hidden":true},"registrationToken":{"hidden":true}}},"plugin":"admin","globalId":"AdminUser","uid":"admin::user","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_users","info":{"name":"User","description":"","singularName":"user","pluralName":"users","displayName":"User"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"firstname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"lastname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"username":{"type":"string","unique":false,"configurable":false,"required":false},"email":{"type":"email","minLength":6,"configurable":false,"required":true,"unique":true,"private":true},"password":{"type":"password","minLength":6,"configurable":false,"required":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"registrationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"isActive":{"type":"boolean","default":false,"configurable":false,"private":true},"roles":{"configurable":false,"private":true,"type":"relation","relation":"manyToMany","inversedBy":"users","target":"admin::role","collectionName":"strapi_users_roles"},"blocked":{"type":"boolean","default":false,"configurable":false,"private":true},"preferedLanguage":{"type":"string","configurable":false,"required":false,"searchable":false}},"kind":"collectionType"},"modelName":"user","options":{"draftAndPublish":false}},"admin::role":{"collectionName":"admin_roles","info":{"name":"Role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"code":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"description":{"type":"string","configurable":false},"users":{"configurable":false,"type":"relation","relation":"manyToMany","mappedBy":"roles","target":"admin::user"},"permissions":{"configurable":false,"type":"relation","relation":"oneToMany","mappedBy":"role","target":"admin::permission"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::role","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_roles"}}},"plugin":"admin","globalId":"AdminRole","uid":"admin::role","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_roles","info":{"name":"Role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"code":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"description":{"type":"string","configurable":false},"users":{"configurable":false,"type":"relation","relation":"manyToMany","mappedBy":"roles","target":"admin::user"},"permissions":{"configurable":false,"type":"relation","relation":"oneToMany","mappedBy":"role","target":"admin::permission"}},"kind":"collectionType"},"modelName":"role"},"admin::api-token":{"collectionName":"strapi_api_tokens","info":{"name":"Api Token","singularName":"api-token","pluralName":"api-tokens","displayName":"Api Token","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"type":{"type":"enumeration","enum":["read-only","full-access","custom"],"configurable":false,"required":true,"default":"read-only"},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true,"searchable":false},"encryptedKey":{"type":"text","minLength":1,"configurable":false,"required":false,"searchable":false},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::api-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::api-token","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_api_tokens"}}},"plugin":"admin","globalId":"AdminApiToken","uid":"admin::api-token","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_api_tokens","info":{"name":"Api Token","singularName":"api-token","pluralName":"api-tokens","displayName":"Api Token","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"type":{"type":"enumeration","enum":["read-only","full-access","custom"],"configurable":false,"required":true,"default":"read-only"},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true,"searchable":false},"encryptedKey":{"type":"text","minLength":1,"configurable":false,"required":false,"searchable":false},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::api-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false}},"kind":"collectionType"},"modelName":"api-token"},"admin::api-token-permission":{"collectionName":"strapi_api_token_permissions","info":{"name":"API Token Permission","description":"","singularName":"api-token-permission","pluralName":"api-token-permissions","displayName":"API Token Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::api-token"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::api-token-permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_api_token_permissions"}}},"plugin":"admin","globalId":"AdminApiTokenPermission","uid":"admin::api-token-permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_api_token_permissions","info":{"name":"API Token Permission","description":"","singularName":"api-token-permission","pluralName":"api-token-permissions","displayName":"API Token Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::api-token"}},"kind":"collectionType"},"modelName":"api-token-permission"},"admin::transfer-token":{"collectionName":"strapi_transfer_tokens","info":{"name":"Transfer Token","singularName":"transfer-token","pluralName":"transfer-tokens","displayName":"Transfer Token","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::transfer-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::transfer-token","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_transfer_tokens"}}},"plugin":"admin","globalId":"AdminTransferToken","uid":"admin::transfer-token","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_transfer_tokens","info":{"name":"Transfer Token","singularName":"transfer-token","pluralName":"transfer-tokens","displayName":"Transfer Token","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::transfer-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false}},"kind":"collectionType"},"modelName":"transfer-token"},"admin::transfer-token-permission":{"collectionName":"strapi_transfer_token_permissions","info":{"name":"Transfer Token Permission","description":"","singularName":"transfer-token-permission","pluralName":"transfer-token-permissions","displayName":"Transfer Token Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::transfer-token"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":false},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::transfer-token-permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_transfer_token_permissions"}}},"plugin":"admin","globalId":"AdminTransferTokenPermission","uid":"admin::transfer-token-permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_transfer_token_permissions","info":{"name":"Transfer Token Permission","description":"","singularName":"transfer-token-permission","pluralName":"transfer-token-permissions","displayName":"Transfer Token Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::transfer-token"}},"kind":"collectionType"},"modelName":"transfer-token-permission"}}	object	\N	\N
10	plugin_content_manager_configuration_content_types::plugin::users-permissions.user	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"username","defaultSortBy":"username","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"username":{"edit":{"label":"username","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"username","searchable":true,"sortable":true}},"email":{"edit":{"label":"email","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"email","searchable":true,"sortable":true}},"provider":{"edit":{"label":"provider","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"provider","searchable":true,"sortable":true}},"password":{"edit":{"label":"password","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"password","searchable":true,"sortable":true}},"resetPasswordToken":{"edit":{"label":"resetPasswordToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"resetPasswordToken","searchable":true,"sortable":true}},"confirmationToken":{"edit":{"label":"confirmationToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"confirmationToken","searchable":true,"sortable":true}},"confirmed":{"edit":{"label":"confirmed","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"confirmed","searchable":true,"sortable":true}},"blocked":{"edit":{"label":"blocked","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"blocked","searchable":true,"sortable":true}},"role":{"edit":{"label":"role","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"role","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","username","email","confirmed"],"edit":[[{"name":"username","size":6},{"name":"email","size":6}],[{"name":"password","size":6},{"name":"confirmed","size":4}],[{"name":"blocked","size":4},{"name":"role","size":6}]]},"uid":"plugin::users-permissions.user"}	object	\N	\N
11	plugin_content_manager_configuration_content_types::admin::permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"actionParameters":{"edit":{"label":"actionParameters","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"actionParameters","searchable":false,"sortable":false}},"subject":{"edit":{"label":"subject","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"subject","searchable":true,"sortable":true}},"properties":{"edit":{"label":"properties","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"properties","searchable":false,"sortable":false}},"conditions":{"edit":{"label":"conditions","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"conditions","searchable":false,"sortable":false}},"role":{"edit":{"label":"role","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"role","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","subject","role"],"edit":[[{"name":"action","size":6}],[{"name":"actionParameters","size":12}],[{"name":"subject","size":6}],[{"name":"properties","size":12}],[{"name":"conditions","size":12}],[{"name":"role","size":6}]]},"uid":"admin::permission"}	object	\N	\N
12	plugin_content_manager_configuration_content_types::admin::api-token-permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"token":{"edit":{"label":"token","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"token","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","token","createdAt"],"edit":[[{"name":"action","size":6},{"name":"token","size":6}]]},"uid":"admin::api-token-permission"}	object	\N	\N
22	plugin_i18n_default_locale	"en"	string	\N	\N
23	plugin_users-permissions_grant	{"email":{"icon":"envelope","enabled":true},"discord":{"icon":"discord","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/discord/callback","scope":["identify","email"]},"facebook":{"icon":"facebook-square","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/facebook/callback","scope":["email"]},"google":{"icon":"google","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/google/callback","scope":["email"]},"github":{"icon":"github","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/github/callback","scope":["user","user:email"]},"microsoft":{"icon":"windows","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/microsoft/callback","scope":["user.read"]},"twitter":{"icon":"twitter","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/twitter/callback"},"instagram":{"icon":"instagram","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/instagram/callback","scope":["user_profile"]},"vk":{"icon":"vk","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/vk/callback","scope":["email"]},"twitch":{"icon":"twitch","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/twitch/callback","scope":["user:read:email"]},"linkedin":{"icon":"linkedin","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/linkedin/callback","scope":["r_liteprofile","r_emailaddress"]},"cognito":{"icon":"aws","enabled":false,"key":"","secret":"","subdomain":"my.subdomain.com","callback":"api/auth/cognito/callback","scope":["email","openid","profile"]},"reddit":{"icon":"reddit","enabled":false,"key":"","secret":"","callback":"api/auth/reddit/callback","scope":["identity"]},"auth0":{"icon":"","enabled":false,"key":"","secret":"","subdomain":"my-tenant.eu","callback":"api/auth/auth0/callback","scope":["openid","email","profile"]},"cas":{"icon":"book","enabled":false,"key":"","secret":"","callback":"api/auth/cas/callback","scope":["openid email"],"subdomain":"my.subdomain.com/cas"},"patreon":{"icon":"","enabled":false,"key":"","secret":"","callback":"api/auth/patreon/callback","scope":["identity","identity[email]"]},"keycloak":{"icon":"","enabled":false,"key":"","secret":"","subdomain":"myKeycloakProvider.com/realms/myrealm","callback":"api/auth/keycloak/callback","scope":["openid","email","profile"]}}	object	\N	\N
24	plugin_users-permissions_email	{"reset_password":{"display":"Email.template.reset_password","icon":"sync","options":{"from":{"name":"Administration Panel","email":"no-reply@strapi.io"},"response_email":"","object":"Reset password","message":"<p>We heard that you lost your password. Sorry about that!</p>\\n\\n<p>But don’t worry! You can use the following link to reset your password:</p>\\n<p><%= URL %>?code=<%= TOKEN %></p>\\n\\n<p>Thanks.</p>"}},"email_confirmation":{"display":"Email.template.email_confirmation","icon":"check-square","options":{"from":{"name":"Administration Panel","email":"no-reply@strapi.io"},"response_email":"","object":"Account confirmation","message":"<p>Thank you for registering!</p>\\n\\n<p>You have to confirm your email address. Please click on the link below.</p>\\n\\n<p><%= URL %>?confirmation=<%= CODE %></p>\\n\\n<p>Thanks.</p>"}}}	object	\N	\N
25	plugin_users-permissions_advanced	{"unique_email":true,"allow_register":true,"email_confirmation":false,"email_reset_password":null,"email_confirmation_redirection":null,"default_role":"authenticated"}	object	\N	\N
13	plugin_content_manager_configuration_content_types::admin::transfer-token	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"accessKey":{"edit":{"label":"accessKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"accessKey","searchable":true,"sortable":true}},"lastUsedAt":{"edit":{"label":"lastUsedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastUsedAt","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"expiresAt":{"edit":{"label":"expiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"expiresAt","searchable":true,"sortable":true}},"lifespan":{"edit":{"label":"lifespan","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lifespan","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","accessKey"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"accessKey","size":6},{"name":"lastUsedAt","size":6}],[{"name":"permissions","size":6},{"name":"expiresAt","size":6}],[{"name":"lifespan","size":4}]]},"uid":"admin::transfer-token"}	object	\N	\N
26	core_admin_auth	{"providers":{"autoRegister":false,"defaultRole":null,"ssoLockedRoles":null}}	object	\N	\N
14	plugin_content_manager_configuration_content_types::plugin::review-workflows.workflow	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"stages":{"edit":{"label":"stages","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"stages","searchable":false,"sortable":false}},"stageRequiredToPublish":{"edit":{"label":"stageRequiredToPublish","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"stageRequiredToPublish","searchable":true,"sortable":true}},"contentTypes":{"edit":{"label":"contentTypes","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"contentTypes","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","stages","stageRequiredToPublish"],"edit":[[{"name":"name","size":6},{"name":"stages","size":6}],[{"name":"stageRequiredToPublish","size":6}],[{"name":"contentTypes","size":12}]]},"uid":"plugin::review-workflows.workflow"}	object	\N	\N
15	plugin_content_manager_configuration_content_types::admin::role	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"code":{"edit":{"label":"code","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"code","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"users":{"edit":{"label":"users","description":"","placeholder":"","visible":true,"editable":true,"mainField":"firstname"},"list":{"label":"users","searchable":false,"sortable":false}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","code","description"],"edit":[[{"name":"name","size":6},{"name":"code","size":6}],[{"name":"description","size":6},{"name":"users","size":6}],[{"name":"permissions","size":6}]]},"uid":"admin::role"}	object	\N	\N
16	plugin_content_manager_configuration_content_types::admin::user	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"firstname","defaultSortBy":"firstname","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"firstname":{"edit":{"label":"firstname","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"firstname","searchable":true,"sortable":true}},"lastname":{"edit":{"label":"lastname","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastname","searchable":true,"sortable":true}},"username":{"edit":{"label":"username","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"username","searchable":true,"sortable":true}},"email":{"edit":{"label":"email","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"email","searchable":true,"sortable":true}},"password":{"edit":{"label":"password","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"password","searchable":true,"sortable":true}},"resetPasswordToken":{"edit":{"label":"resetPasswordToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"resetPasswordToken","searchable":true,"sortable":true}},"registrationToken":{"edit":{"label":"registrationToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"registrationToken","searchable":true,"sortable":true}},"isActive":{"edit":{"label":"isActive","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"isActive","searchable":true,"sortable":true}},"roles":{"edit":{"label":"roles","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"roles","searchable":false,"sortable":false}},"blocked":{"edit":{"label":"blocked","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"blocked","searchable":true,"sortable":true}},"preferedLanguage":{"edit":{"label":"preferedLanguage","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"preferedLanguage","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","firstname","lastname","username"],"edit":[[{"name":"firstname","size":6},{"name":"lastname","size":6}],[{"name":"username","size":6},{"name":"email","size":6}],[{"name":"password","size":6},{"name":"isActive","size":4}],[{"name":"roles","size":6},{"name":"blocked","size":4}],[{"name":"preferedLanguage","size":6}]]},"uid":"admin::user"}	object	\N	\N
17	plugin_content_manager_configuration_content_types::admin::api-token	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"accessKey":{"edit":{"label":"accessKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"accessKey","searchable":true,"sortable":true}},"encryptedKey":{"edit":{"label":"encryptedKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"encryptedKey","searchable":true,"sortable":true}},"lastUsedAt":{"edit":{"label":"lastUsedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastUsedAt","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"expiresAt":{"edit":{"label":"expiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"expiresAt","searchable":true,"sortable":true}},"lifespan":{"edit":{"label":"lifespan","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lifespan","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","type"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"type","size":6},{"name":"accessKey","size":6}],[{"name":"encryptedKey","size":6},{"name":"lastUsedAt","size":6}],[{"name":"permissions","size":6},{"name":"expiresAt","size":6}],[{"name":"lifespan","size":4}]]},"uid":"admin::api-token"}	object	\N	\N
18	plugin_content_manager_configuration_content_types::admin::transfer-token-permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"token":{"edit":{"label":"token","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"token","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","token","createdAt"],"edit":[[{"name":"action","size":6},{"name":"token","size":6}]]},"uid":"admin::transfer-token-permission"}	object	\N	\N
19	plugin_upload_settings	{"sizeOptimization":true,"responsiveDimensions":true,"autoOrientation":false}	object	\N	\N
20	plugin_upload_view_configuration	{"pageSize":10,"sort":"createdAt:DESC"}	object	\N	\N
21	plugin_upload_metrics	{"weeklySchedule":"12 23 17 * * 6","lastWeeklyUpdate":1757767992025}	object	\N	\N
30	plugin_content_manager_configuration_components::shared.stat-item	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"number","defaultSortBy":"number","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"number":{"edit":{"label":"number","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"number","searchable":true,"sortable":true}},"label":{"edit":{"label":"label","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"label","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","number","label"],"edit":[[{"name":"number","size":6},{"name":"label","size":6}]]},"uid":"shared.stat-item","isComponent":true}	object	\N	\N
31	plugin_content_manager_configuration_components::shared.social-proof	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"statNumber","defaultSortBy":"statNumber","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"statNumber":{"edit":{"label":"statNumber","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"statNumber","searchable":true,"sortable":true}},"statLabel":{"edit":{"label":"statLabel","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"statLabel","searchable":true,"sortable":true}},"avatars":{"edit":{"label":"avatars","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"avatars","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","statNumber","statLabel","avatars"],"edit":[[{"name":"statNumber","size":6},{"name":"statLabel","size":6}],[{"name":"avatars","size":12}]]},"uid":"shared.social-proof","isComponent":true}	object	\N	\N
29	plugin_content_manager_configuration_components::shared.tld-option	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"value","defaultSortBy":"value","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"value":{"edit":{"label":"value","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"value","searchable":true,"sortable":true}},"label":{"edit":{"label":"label","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"label","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","value","label"],"edit":[[{"name":"value","size":6},{"name":"label","size":6}]]},"uid":"shared.tld-option","isComponent":true}	object	\N	\N
34	plugin_content_manager_configuration_components::shared.feature-item	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"text","defaultSortBy":"text","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"text":{"edit":{"label":"text","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"text","searchable":true,"sortable":true}},"icon":{"edit":{"label":"icon","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"icon","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","text","icon"],"edit":[[{"name":"text","size":6},{"name":"icon","size":6}]]},"uid":"shared.feature-item","isComponent":true}	object	\N	\N
43	plugin_content_manager_configuration_components::shared.feature-card	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"title","defaultSortBy":"title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"title":{"edit":{"label":"title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"title","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"icon":{"edit":{"label":"icon","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"icon","searchable":true,"sortable":true}},"iconColor":{"edit":{"label":"iconColor","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"iconColor","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","title","description","icon"],"edit":[[{"name":"title","size":6},{"name":"description","size":6}],[{"name":"icon","size":6},{"name":"iconColor","size":6}]]},"uid":"shared.feature-card","isComponent":true}	object	\N	\N
33	plugin_content_manager_configuration_components::shared.final-cta	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"heading","defaultSortBy":"heading","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"heading":{"edit":{"label":"heading","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heading","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"primaryCta":{"edit":{"label":"primaryCta","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"primaryCta","searchable":false,"sortable":false}},"secondaryCta":{"edit":{"label":"secondaryCta","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"secondaryCta","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","heading","description","primaryCta"],"edit":[[{"name":"heading","size":6},{"name":"description","size":6}],[{"name":"primaryCta","size":12}],[{"name":"secondaryCta","size":12}]]},"uid":"shared.final-cta","isComponent":true}	object	\N	\N
36	plugin_content_manager_configuration_components::shared.button	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"text","defaultSortBy":"text","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"text":{"edit":{"label":"text","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"text","searchable":true,"sortable":true}},"variant":{"edit":{"label":"variant","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"variant","searchable":true,"sortable":true}},"size":{"edit":{"label":"size","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"size","searchable":true,"sortable":true}},"href":{"edit":{"label":"href","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"href","searchable":true,"sortable":true}},"onClick":{"edit":{"label":"onClick","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"onClick","searchable":true,"sortable":true}},"icon":{"edit":{"label":"icon","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"icon","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","text","variant","size"],"edit":[[{"name":"text","size":6},{"name":"variant","size":6}],[{"name":"size","size":6},{"name":"href","size":6}],[{"name":"onClick","size":6},{"name":"icon","size":6}]]},"uid":"shared.button","isComponent":true}	object	\N	\N
48	plugin_content_manager_configuration_components::sections.domain-search	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"heading","defaultSortBy":"heading","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"heading":{"edit":{"label":"heading","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heading","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"placeholder":{"edit":{"label":"placeholder","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"placeholder","searchable":true,"sortable":true}},"tlds":{"edit":{"label":"tlds","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"tlds","searchable":false,"sortable":false}},"features":{"edit":{"label":"features","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"features","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","heading","description","placeholder"],"edit":[[{"name":"heading","size":6},{"name":"description","size":6}],[{"name":"placeholder","size":6}],[{"name":"tlds","size":12}],[{"name":"features","size":12}]]},"uid":"sections.domain-search","isComponent":true}	object	\N	\N
52	plugin_content_manager_configuration_content_types::api::homepage.homepage	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"documentId","defaultSortBy":"documentId","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"heroSection":{"edit":{"label":"heroSection","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heroSection","searchable":false,"sortable":false}},"companyLogos":{"edit":{"label":"companyLogos","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"companyLogos","searchable":false,"sortable":false}},"domainSearch":{"edit":{"label":"domainSearch","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"domainSearch","searchable":false,"sortable":false}},"servicesSection":{"edit":{"label":"servicesSection","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"servicesSection","searchable":false,"sortable":false}},"pricingSection":{"edit":{"label":"pricingSection","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"pricingSection","searchable":false,"sortable":false}},"whyChooseUs":{"edit":{"label":"whyChooseUs","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"whyChooseUs","searchable":false,"sortable":false}},"googleWorkspace":{"edit":{"label":"googleWorkspace","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"googleWorkspace","searchable":false,"sortable":false}},"testimonials":{"edit":{"label":"testimonials","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"testimonials","searchable":false,"sortable":false}},"enhancedCta":{"edit":{"label":"enhancedCta","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"enhancedCta","searchable":false,"sortable":false}},"seo":{"edit":{"label":"seo","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"seo","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","heroSection","companyLogos","domainSearch"],"edit":[[{"name":"heroSection","size":12}],[{"name":"companyLogos","size":12}],[{"name":"domainSearch","size":12}],[{"name":"servicesSection","size":12}],[{"name":"pricingSection","size":12}],[{"name":"whyChooseUs","size":12}],[{"name":"googleWorkspace","size":12}],[{"name":"testimonials","size":12}],[{"name":"enhancedCta","size":12}],[{"name":"seo","size":12}]]},"uid":"api::homepage.homepage"}	object	\N	\N
46	plugin_content_manager_configuration_components::sections.google-workspace	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"heading","defaultSortBy":"heading","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"heading":{"edit":{"label":"heading","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heading","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"image":{"edit":{"label":"image","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"image","searchable":false,"sortable":false}},"features":{"edit":{"label":"features","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"features","searchable":false,"sortable":false}},"primaryCta":{"edit":{"label":"primaryCta","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"primaryCta","searchable":false,"sortable":false}},"secondaryCta":{"edit":{"label":"secondaryCta","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"secondaryCta","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","heading","description","image"],"edit":[[{"name":"heading","size":6},{"name":"description","size":6}],[{"name":"image","size":6}],[{"name":"features","size":12}],[{"name":"primaryCta","size":12}],[{"name":"secondaryCta","size":12}]]},"uid":"sections.google-workspace","isComponent":true}	object	\N	\N
49	plugin_content_manager_configuration_components::shared.avatar	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"initials","defaultSortBy":"initials","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"initials":{"edit":{"label":"initials","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"initials","searchable":true,"sortable":true}},"backgroundColor":{"edit":{"label":"backgroundColor","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"backgroundColor","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","initials","backgroundColor"],"edit":[[{"name":"initials","size":6},{"name":"backgroundColor","size":6}]]},"uid":"shared.avatar","isComponent":true}	object	\N	\N
39	plugin_content_manager_configuration_components::shared.pricing-plan	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"price":{"edit":{"label":"price","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"price","searchable":true,"sortable":true}},"period":{"edit":{"label":"period","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"period","searchable":true,"sortable":true}},"features":{"edit":{"label":"features","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"features","searchable":false,"sortable":false}},"isPopular":{"edit":{"label":"isPopular","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"isPopular","searchable":true,"sortable":true}},"badgeText":{"edit":{"label":"badgeText","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"badgeText","searchable":true,"sortable":true}},"ctaButton":{"edit":{"label":"ctaButton","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ctaButton","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","price"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"price","size":6},{"name":"period","size":6}],[{"name":"features","size":12}],[{"name":"isPopular","size":4},{"name":"badgeText","size":6}],[{"name":"ctaButton","size":12}]]},"uid":"shared.pricing-plan","isComponent":true}	object	\N	\N
40	plugin_content_manager_configuration_components::shared.overall-rating	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"reviewCount","defaultSortBy":"reviewCount","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"rating":{"edit":{"label":"rating","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"rating","searchable":true,"sortable":true}},"maxRating":{"edit":{"label":"maxRating","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"maxRating","searchable":true,"sortable":true}},"reviewCount":{"edit":{"label":"reviewCount","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"reviewCount","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"ctaText":{"edit":{"label":"ctaText","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ctaText","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","rating","maxRating","reviewCount"],"edit":[[{"name":"rating","size":4},{"name":"maxRating","size":4}],[{"name":"reviewCount","size":6},{"name":"description","size":6}],[{"name":"ctaText","size":6}]]},"uid":"shared.overall-rating","isComponent":true}	object	\N	\N
47	plugin_content_manager_configuration_components::sections.enhanced-cta	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"heading","defaultSortBy":"heading","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"heading":{"edit":{"label":"heading","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heading","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"primaryCta":{"edit":{"label":"primaryCta","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"primaryCta","searchable":false,"sortable":false}},"secondaryCta":{"edit":{"label":"secondaryCta","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"secondaryCta","searchable":false,"sortable":false}},"trustIndicators":{"edit":{"label":"trustIndicators","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"trustIndicators","searchable":false,"sortable":false}},"finalCta":{"edit":{"label":"finalCta","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"finalCta","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","heading","description","primaryCta"],"edit":[[{"name":"heading","size":6},{"name":"description","size":6}],[{"name":"primaryCta","size":12}],[{"name":"secondaryCta","size":12}],[{"name":"trustIndicators","size":12}],[{"name":"finalCta","size":12}]]},"uid":"sections.enhanced-cta","isComponent":true}	object	\N	\N
41	plugin_content_manager_configuration_components::sections.why-choose-us	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"heading","defaultSortBy":"heading","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"heading":{"edit":{"label":"heading","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heading","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"features":{"edit":{"label":"features","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"features","searchable":false,"sortable":false}},"stats":{"edit":{"label":"stats","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"stats","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","heading","description","features"],"edit":[[{"name":"heading","size":6},{"name":"description","size":6}],[{"name":"features","size":12}],[{"name":"stats","size":12}]]},"uid":"sections.why-choose-us","isComponent":true}	object	\N	\N
42	plugin_content_manager_configuration_components::sections.testimonials	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"heading","defaultSortBy":"heading","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"heading":{"edit":{"label":"heading","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heading","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"testimonials":{"edit":{"label":"testimonials","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"testimonials","searchable":false,"sortable":false}},"overallRating":{"edit":{"label":"overallRating","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"overallRating","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","heading","description","testimonials"],"edit":[[{"name":"heading","size":6},{"name":"description","size":6}],[{"name":"testimonials","size":12}],[{"name":"overallRating","size":12}]]},"uid":"sections.testimonials","isComponent":true}	object	\N	\N
44	plugin_content_manager_configuration_components::sections.pricing-section	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"heading","defaultSortBy":"heading","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"heading":{"edit":{"label":"heading","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heading","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"plans":{"edit":{"label":"plans","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"plans","searchable":false,"sortable":false}},"ctaText":{"edit":{"label":"ctaText","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ctaText","searchable":true,"sortable":true}},"ctaButton":{"edit":{"label":"ctaButton","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ctaButton","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","heading","description","plans"],"edit":[[{"name":"heading","size":6},{"name":"description","size":6}],[{"name":"plans","size":12}],[{"name":"ctaText","size":6}],[{"name":"ctaButton","size":12}]]},"uid":"sections.pricing-section","isComponent":true}	object	\N	\N
27	plugin_content_manager_configuration_components::shared.trust-indicator	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"title","defaultSortBy":"title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"title":{"edit":{"label":"title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"title","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"icon":{"edit":{"label":"icon","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"icon","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","title","description","icon"],"edit":[[{"name":"title","size":6},{"name":"description","size":6}],[{"name":"icon","size":6}]]},"uid":"shared.trust-indicator","isComponent":true}	object	\N	\N
28	plugin_content_manager_configuration_components::shared.testimonial	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"author","defaultSortBy":"author","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"quote":{"edit":{"label":"quote","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"quote","searchable":true,"sortable":true}},"author":{"edit":{"label":"author","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"author","searchable":true,"sortable":true}},"position":{"edit":{"label":"position","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"position","searchable":true,"sortable":true}},"rating":{"edit":{"label":"rating","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"rating","searchable":true,"sortable":true}},"avatar":{"edit":{"label":"avatar","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"avatar","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","quote","author","position"],"edit":[[{"name":"quote","size":6},{"name":"author","size":6}],[{"name":"position","size":6},{"name":"rating","size":4}],[{"name":"avatar","size":12}]]},"uid":"shared.testimonial","isComponent":true}	object	\N	\N
38	plugin_content_manager_configuration_components::shared.stats-section	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"documentId","defaultSortBy":"documentId","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"stats":{"edit":{"label":"stats","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"stats","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","stats"],"edit":[[{"name":"stats","size":12}]]},"uid":"shared.stats-section","isComponent":true}	object	\N	\N
32	plugin_content_manager_configuration_components::shared.service-card	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"title","defaultSortBy":"title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"title":{"edit":{"label":"title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"title","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"icon":{"edit":{"label":"icon","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"icon","searchable":true,"sortable":true}},"animationDelay":{"edit":{"label":"animationDelay","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"animationDelay","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","title","description","icon"],"edit":[[{"name":"title","size":6},{"name":"description","size":6}],[{"name":"icon","size":6},{"name":"animationDelay","size":6}]]},"uid":"shared.service-card","isComponent":true}	object	\N	\N
35	plugin_content_manager_configuration_components::shared.company-logo	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"logo":{"edit":{"label":"logo","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"logo","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","logo"],"edit":[[{"name":"name","size":6},{"name":"logo","size":6}]]},"uid":"shared.company-logo","isComponent":true}	object	\N	\N
50	plugin_content_manager_configuration_components::sections.services-section	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"heading","defaultSortBy":"heading","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"heading":{"edit":{"label":"heading","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heading","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"services":{"edit":{"label":"services","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"services","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","heading","description","services"],"edit":[[{"name":"heading","size":6},{"name":"description","size":6}],[{"name":"services","size":12}]]},"uid":"sections.services-section","isComponent":true}	object	\N	\N
37	plugin_content_manager_configuration_components::shared.seo	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"metaTitle","defaultSortBy":"metaTitle","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"metaTitle":{"edit":{"label":"metaTitle","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"metaTitle","searchable":true,"sortable":true}},"metaDescription":{"edit":{"label":"metaDescription","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"metaDescription","searchable":true,"sortable":true}},"keywords":{"edit":{"label":"keywords","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"keywords","searchable":true,"sortable":true}},"ogTitle":{"edit":{"label":"ogTitle","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ogTitle","searchable":true,"sortable":true}},"ogDescription":{"edit":{"label":"ogDescription","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ogDescription","searchable":true,"sortable":true}},"ogImage":{"edit":{"label":"ogImage","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ogImage","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","metaTitle","metaDescription","keywords"],"edit":[[{"name":"metaTitle","size":6},{"name":"metaDescription","size":6}],[{"name":"keywords","size":6},{"name":"ogTitle","size":6}],[{"name":"ogDescription","size":6},{"name":"ogImage","size":6}]]},"uid":"shared.seo","isComponent":true}	object	\N	\N
51	plugin_content_manager_configuration_components::sections.company-logos	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"documentId","defaultSortBy":"documentId","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"logos":{"edit":{"label":"logos","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"logos","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","logos"],"edit":[[{"name":"logos","size":12}]]},"uid":"sections.company-logos","isComponent":true}	object	\N	\N
45	plugin_content_manager_configuration_components::sections.hero-section	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"badge","defaultSortBy":"badge","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"badge":{"edit":{"label":"badge","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"badge","searchable":true,"sortable":true}},"heading":{"edit":{"label":"heading","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heading","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"primaryCta":{"edit":{"label":"primaryCta","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"primaryCta","searchable":false,"sortable":false}},"secondaryCta":{"edit":{"label":"secondaryCta","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"secondaryCta","searchable":false,"sortable":false}},"heroImage":{"edit":{"label":"heroImage","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"heroImage","searchable":false,"sortable":false}},"socialProof":{"edit":{"label":"socialProof","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"socialProof","searchable":false,"sortable":false}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","badge","heading","description"],"edit":[[{"name":"badge","size":6},{"name":"heading","size":6}],[{"name":"description","size":6}],[{"name":"primaryCta","size":12}],[{"name":"secondaryCta","size":12}],[{"name":"heroImage","size":6}],[{"name":"socialProof","size":12}]]},"uid":"sections.hero-section","isComponent":true}	object	\N	\N
\.


--
-- Data for Name: strapi_database_schema; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_database_schema (id, schema, "time", hash) FROM stdin;
10	{"tables":[{"name":"homepages_cmps","indexes":[{"name":"homepages_field_idx","columns":["field"]},{"name":"homepages_component_type_idx","columns":["component_type"]},{"name":"homepages_entity_fk","columns":["entity_id"]},{"name":"homepages_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"homepages_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"homepages","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"homepages","indexes":[{"name":"homepages_documents_idx","columns":["document_id","locale","published_at"]},{"name":"homepages_created_by_id_fk","columns":["created_by_id"]},{"name":"homepages_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"homepages_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"homepages_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"files","indexes":[{"name":"upload_files_folder_path_index","columns":["folder_path"],"type":null},{"name":"upload_files_created_at_index","columns":["created_at"],"type":null},{"name":"upload_files_updated_at_index","columns":["updated_at"],"type":null},{"name":"upload_files_name_index","columns":["name"],"type":null},{"name":"upload_files_size_index","columns":["size"],"type":null},{"name":"upload_files_ext_index","columns":["ext"],"type":null},{"name":"files_documents_idx","columns":["document_id","locale","published_at"]},{"name":"files_created_by_id_fk","columns":["created_by_id"]},{"name":"files_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"files_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"files_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"alternative_text","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"caption","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"width","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"height","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"formats","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"hash","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"ext","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"mime","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"size","type":"decimal","args":[10,2],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"url","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"preview_url","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider_metadata","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"folder_path","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"upload_folders","indexes":[{"name":"upload_folders_path_id_index","columns":["path_id"],"type":"unique"},{"name":"upload_folders_path_index","columns":["path"],"type":"unique"},{"name":"upload_folders_documents_idx","columns":["document_id","locale","published_at"]},{"name":"upload_folders_created_by_id_fk","columns":["created_by_id"]},{"name":"upload_folders_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"upload_folders_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"upload_folders_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"path_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"path","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"i18n_locale","indexes":[{"name":"i18n_locale_documents_idx","columns":["document_id","locale","published_at"]},{"name":"i18n_locale_created_by_id_fk","columns":["created_by_id"]},{"name":"i18n_locale_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"i18n_locale_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"i18n_locale_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"code","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_releases","indexes":[{"name":"strapi_releases_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_releases_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_releases_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_releases_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_releases_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"released_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"scheduled_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"timezone","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_release_actions","indexes":[{"name":"strapi_release_actions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_release_actions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_release_actions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_release_actions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_release_actions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"entry_document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"is_entry_valid","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows","indexes":[{"name":"strapi_workflows_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_workflows_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_workflows_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_workflows_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_workflows_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"content_types","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_workflows_stages","indexes":[{"name":"strapi_workflows_stages_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_workflows_stages_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_workflows_stages_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_workflows_stages_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_workflows_stages_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"color","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_permissions","indexes":[{"name":"up_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"up_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_roles","indexes":[{"name":"up_roles_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_roles_created_by_id_fk","columns":["created_by_id"]},{"name":"up_roles_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_roles_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_roles_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_users","indexes":[{"name":"up_users_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_users_created_by_id_fk","columns":["created_by_id"]},{"name":"up_users_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_users_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_users_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"username","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"password","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"reset_password_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"confirmation_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"confirmed","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"blocked","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_permissions","indexes":[{"name":"admin_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action_parameters","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"subject","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"properties","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"conditions","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_users","indexes":[{"name":"admin_users_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_users_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_users_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_users_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_users_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"firstname","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lastname","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"username","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"password","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"reset_password_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"registration_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"is_active","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"blocked","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"prefered_language","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_roles","indexes":[{"name":"admin_roles_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_roles_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_roles_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_roles_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_roles_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"code","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_api_tokens","indexes":[{"name":"strapi_api_tokens_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_api_tokens_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_api_tokens_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_api_tokens_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_api_tokens_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"access_key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"encrypted_key","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"last_used_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lifespan","type":"bigInteger","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_api_token_permissions","indexes":[{"name":"strapi_api_token_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_api_token_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_api_token_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_api_token_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_api_token_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_transfer_tokens","indexes":[{"name":"strapi_transfer_tokens_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_transfer_tokens_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_transfer_tokens_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_transfer_tokens_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_transfer_tokens_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"access_key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"last_used_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lifespan","type":"bigInteger","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_transfer_token_permissions","indexes":[{"name":"strapi_transfer_token_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_transfer_token_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_transfer_token_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_transfer_token_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_transfer_token_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_trust_indicators","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"icon","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_tld_options","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"value","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"label","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_testimonials_cmps","indexes":[{"name":"components_shared_testimonials_field_idx","columns":["field"]},{"name":"components_shared_testimonials_component_type_idx","columns":["component_type"]},{"name":"components_shared_testimonials_entity_fk","columns":["entity_id"]},{"name":"components_shared_testimonials_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_shared_testimonials_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_shared_testimonials","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_shared_testimonials","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"quote","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"author","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"position","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"rating","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_stats_sections_cmps","indexes":[{"name":"components_shared_stats_sections_field_idx","columns":["field"]},{"name":"components_shared_stats_sections_component_type_idx","columns":["component_type"]},{"name":"components_shared_stats_sections_entity_fk","columns":["entity_id"]},{"name":"components_shared_stats_sections_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_shared_stats_sections_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_shared_stats_sections","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_shared_stats_sections","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false}]},{"name":"components_shared_stat_items","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"number","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"label","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_social_proofs_cmps","indexes":[{"name":"components_shared_social_proofs_field_idx","columns":["field"]},{"name":"components_shared_social_proofs_component_type_idx","columns":["component_type"]},{"name":"components_shared_social_proofs_entity_fk","columns":["entity_id"]},{"name":"components_shared_social_proofs_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_shared_social_proofs_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_shared_social_proofs","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_shared_social_proofs","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"stat_number","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"stat_label","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_service_cards","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"icon","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"animation_delay","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_seos","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"meta_title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"meta_description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"keywords","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"og_title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"og_description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_pricing_plans_cmps","indexes":[{"name":"components_shared_pricing_plans_field_idx","columns":["field"]},{"name":"components_shared_pricing_plans_component_type_idx","columns":["component_type"]},{"name":"components_shared_pricing_plans_entity_fk","columns":["entity_id"]},{"name":"components_shared_pricing_plans_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_shared_pricing_plans_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_shared_pricing_plans","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_shared_pricing_plans","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"price","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"period","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"is_popular","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"badge_text","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_overall_ratings","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"rating","type":"decimal","args":[10,2],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"max_rating","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"review_count","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"cta_text","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_final_ctas_cmps","indexes":[{"name":"components_shared_final_ctas_field_idx","columns":["field"]},{"name":"components_shared_final_ctas_component_type_idx","columns":["component_type"]},{"name":"components_shared_final_ctas_entity_fk","columns":["entity_id"]},{"name":"components_shared_final_ctas_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_shared_final_ctas_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_shared_final_ctas","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_shared_final_ctas","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"heading","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_feature_items","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"text","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"icon","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_feature_cards","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"icon","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"icon_color","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_company_logos","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_buttons","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"text","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"variant","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"size","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"href","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"on_click","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"icon","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_shared_avatars","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"initials","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"background_color","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_sections_why_choose_us_cmps","indexes":[{"name":"components_sections_why_choose_us_field_idx","columns":["field"]},{"name":"components_sections_why_choose_us_component_type_idx","columns":["component_type"]},{"name":"components_sections_why_choose_us_entity_fk","columns":["entity_id"]},{"name":"components_sections_why_choose_us_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_sections_why_choose_us_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_sections_why_choose_us","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_sections_why_choose_us","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"heading","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_sections_testimonials_cmps","indexes":[{"name":"components_sections_testimonials_field_idx","columns":["field"]},{"name":"components_sections_testimonials_component_type_idx","columns":["component_type"]},{"name":"components_sections_testimonials_entity_fk","columns":["entity_id"]},{"name":"components_sections_testimonials_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_sections_testimonials_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_sections_testimonials","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_sections_testimonials","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"heading","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_sections_services_sections_cmps","indexes":[{"name":"components_sections_services_sections_field_idx","columns":["field"]},{"name":"components_sections_services_se235d1_component_type_idx","columns":["component_type"]},{"name":"components_sections_services_sections_entity_fk","columns":["entity_id"]},{"name":"components_sections_services_sections_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_sections_services_sections_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_sections_services_sections","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_sections_services_sections","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"heading","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_sections_pricing_sections_cmps","indexes":[{"name":"components_sections_pricing_sections_field_idx","columns":["field"]},{"name":"components_sections_pricing_sections_component_type_idx","columns":["component_type"]},{"name":"components_sections_pricing_sections_entity_fk","columns":["entity_id"]},{"name":"components_sections_pricing_sections_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_sections_pricing_sections_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_sections_pricing_sections","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_sections_pricing_sections","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"heading","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"cta_text","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_sections_hero_sections_cmps","indexes":[{"name":"components_sections_hero_sections_field_idx","columns":["field"]},{"name":"components_sections_hero_sections_component_type_idx","columns":["component_type"]},{"name":"components_sections_hero_sections_entity_fk","columns":["entity_id"]},{"name":"components_sections_hero_sections_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_sections_hero_sections_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_sections_hero_sections","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_sections_hero_sections","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"badge","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"heading","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_sections_google_workspace_cmps","indexes":[{"name":"components_sections_google_workspace_field_idx","columns":["field"]},{"name":"components_sections_google_workspace_component_type_idx","columns":["component_type"]},{"name":"components_sections_google_workspace_entity_fk","columns":["entity_id"]},{"name":"components_sections_google_workspace_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_sections_google_workspace_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_sections_google_workspace","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_sections_google_workspace","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"heading","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_sections_enhanced_ctas_cmps","indexes":[{"name":"components_sections_enhanced_ctas_field_idx","columns":["field"]},{"name":"components_sections_enhanced_ctas_component_type_idx","columns":["component_type"]},{"name":"components_sections_enhanced_ctas_entity_fk","columns":["entity_id"]},{"name":"components_sections_enhanced_ctas_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_sections_enhanced_ctas_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_sections_enhanced_ctas","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_sections_enhanced_ctas","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"heading","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_sections_domain_search_cmps","indexes":[{"name":"components_sections_domain_search_field_idx","columns":["field"]},{"name":"components_sections_domain_search_component_type_idx","columns":["component_type"]},{"name":"components_sections_domain_search_entity_fk","columns":["entity_id"]},{"name":"components_sections_domain_search_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_sections_domain_search_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_sections_domain_search","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_sections_domain_search","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"heading","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"placeholder","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_sections_company_logos_cmps","indexes":[{"name":"components_sections_company_logos_field_idx","columns":["field"]},{"name":"components_sections_company_logos_component_type_idx","columns":["component_type"]},{"name":"components_sections_company_logos_entity_fk","columns":["entity_id"]},{"name":"components_sections_company_logos_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"components_sections_company_logos_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"components_sections_company_logos","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"components_sections_company_logos","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false}]},{"name":"strapi_core_store_settings","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"value","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"environment","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"tag","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_webhooks","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"url","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"headers","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"events","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"enabled","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_history_versions","indexes":[{"name":"strapi_history_versions_created_by_id_fk","columns":["created_by_id"]}],"foreignKeys":[{"name":"strapi_history_versions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"related_document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"data","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"schema","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"files_related_mph","indexes":[{"name":"files_related_mph_fk","columns":["file_id"]},{"name":"files_related_mph_oidx","columns":["order"]},{"name":"files_related_mph_idix","columns":["related_id"]}],"foreignKeys":[{"name":"files_related_mph_fk","columns":["file_id"],"referencedColumns":["id"],"referencedTable":"files","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"file_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"related_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"related_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"files_folder_lnk","indexes":[{"name":"files_folder_lnk_fk","columns":["file_id"]},{"name":"files_folder_lnk_ifk","columns":["folder_id"]},{"name":"files_folder_lnk_uq","columns":["file_id","folder_id"],"type":"unique"},{"name":"files_folder_lnk_oifk","columns":["file_ord"]}],"foreignKeys":[{"name":"files_folder_lnk_fk","columns":["file_id"],"referencedColumns":["id"],"referencedTable":"files","onDelete":"CASCADE"},{"name":"files_folder_lnk_ifk","columns":["folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"file_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"file_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"upload_folders_parent_lnk","indexes":[{"name":"upload_folders_parent_lnk_fk","columns":["folder_id"]},{"name":"upload_folders_parent_lnk_ifk","columns":["inv_folder_id"]},{"name":"upload_folders_parent_lnk_uq","columns":["folder_id","inv_folder_id"],"type":"unique"},{"name":"upload_folders_parent_lnk_oifk","columns":["folder_ord"]}],"foreignKeys":[{"name":"upload_folders_parent_lnk_fk","columns":["folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"},{"name":"upload_folders_parent_lnk_ifk","columns":["inv_folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"inv_folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"folder_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_release_actions_release_lnk","indexes":[{"name":"strapi_release_actions_release_lnk_fk","columns":["release_action_id"]},{"name":"strapi_release_actions_release_lnk_ifk","columns":["release_id"]},{"name":"strapi_release_actions_release_lnk_uq","columns":["release_action_id","release_id"],"type":"unique"},{"name":"strapi_release_actions_release_lnk_oifk","columns":["release_action_ord"]}],"foreignKeys":[{"name":"strapi_release_actions_release_lnk_fk","columns":["release_action_id"],"referencedColumns":["id"],"referencedTable":"strapi_release_actions","onDelete":"CASCADE"},{"name":"strapi_release_actions_release_lnk_ifk","columns":["release_id"],"referencedColumns":["id"],"referencedTable":"strapi_releases","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"release_action_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"release_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"release_action_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stage_required_to_publish_lnk","indexes":[{"name":"strapi_workflows_stage_required_to_publish_lnk_fk","columns":["workflow_id"]},{"name":"strapi_workflows_stage_required_to_publish_lnk_ifk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stage_required_to_publish_lnk_uq","columns":["workflow_id","workflow_stage_id"],"type":"unique"}],"foreignKeys":[{"name":"strapi_workflows_stage_required_to_publish_lnk_fk","columns":["workflow_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows","onDelete":"CASCADE"},{"name":"strapi_workflows_stage_required_to_publish_lnk_ifk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stages_workflow_lnk","indexes":[{"name":"strapi_workflows_stages_workflow_lnk_fk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stages_workflow_lnk_ifk","columns":["workflow_id"]},{"name":"strapi_workflows_stages_workflow_lnk_uq","columns":["workflow_stage_id","workflow_id"],"type":"unique"},{"name":"strapi_workflows_stages_workflow_lnk_oifk","columns":["workflow_stage_ord"]}],"foreignKeys":[{"name":"strapi_workflows_stages_workflow_lnk_fk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"},{"name":"strapi_workflows_stages_workflow_lnk_ifk","columns":["workflow_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_stage_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stages_permissions_lnk","indexes":[{"name":"strapi_workflows_stages_permissions_lnk_fk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stages_permissions_lnk_ifk","columns":["permission_id"]},{"name":"strapi_workflows_stages_permissions_lnk_uq","columns":["workflow_stage_id","permission_id"],"type":"unique"},{"name":"strapi_workflows_stages_permissions_lnk_ofk","columns":["permission_ord"]}],"foreignKeys":[{"name":"strapi_workflows_stages_permissions_lnk_fk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"},{"name":"strapi_workflows_stages_permissions_lnk_ifk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"admin_permissions","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"up_permissions_role_lnk","indexes":[{"name":"up_permissions_role_lnk_fk","columns":["permission_id"]},{"name":"up_permissions_role_lnk_ifk","columns":["role_id"]},{"name":"up_permissions_role_lnk_uq","columns":["permission_id","role_id"],"type":"unique"},{"name":"up_permissions_role_lnk_oifk","columns":["permission_ord"]}],"foreignKeys":[{"name":"up_permissions_role_lnk_fk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"up_permissions","onDelete":"CASCADE"},{"name":"up_permissions_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"up_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"up_users_role_lnk","indexes":[{"name":"up_users_role_lnk_fk","columns":["user_id"]},{"name":"up_users_role_lnk_ifk","columns":["role_id"]},{"name":"up_users_role_lnk_uq","columns":["user_id","role_id"],"type":"unique"},{"name":"up_users_role_lnk_oifk","columns":["user_ord"]}],"foreignKeys":[{"name":"up_users_role_lnk_fk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"up_users","onDelete":"CASCADE"},{"name":"up_users_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"up_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"admin_permissions_role_lnk","indexes":[{"name":"admin_permissions_role_lnk_fk","columns":["permission_id"]},{"name":"admin_permissions_role_lnk_ifk","columns":["role_id"]},{"name":"admin_permissions_role_lnk_uq","columns":["permission_id","role_id"],"type":"unique"},{"name":"admin_permissions_role_lnk_oifk","columns":["permission_ord"]}],"foreignKeys":[{"name":"admin_permissions_role_lnk_fk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"admin_permissions","onDelete":"CASCADE"},{"name":"admin_permissions_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"admin_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"admin_users_roles_lnk","indexes":[{"name":"admin_users_roles_lnk_fk","columns":["user_id"]},{"name":"admin_users_roles_lnk_ifk","columns":["role_id"]},{"name":"admin_users_roles_lnk_uq","columns":["user_id","role_id"],"type":"unique"},{"name":"admin_users_roles_lnk_ofk","columns":["role_ord"]},{"name":"admin_users_roles_lnk_oifk","columns":["user_ord"]}],"foreignKeys":[{"name":"admin_users_roles_lnk_fk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"admin_users","onDelete":"CASCADE"},{"name":"admin_users_roles_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"admin_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_api_token_permissions_token_lnk","indexes":[{"name":"strapi_api_token_permissions_token_lnk_fk","columns":["api_token_permission_id"]},{"name":"strapi_api_token_permissions_token_lnk_ifk","columns":["api_token_id"]},{"name":"strapi_api_token_permissions_token_lnk_uq","columns":["api_token_permission_id","api_token_id"],"type":"unique"},{"name":"strapi_api_token_permissions_token_lnk_oifk","columns":["api_token_permission_ord"]}],"foreignKeys":[{"name":"strapi_api_token_permissions_token_lnk_fk","columns":["api_token_permission_id"],"referencedColumns":["id"],"referencedTable":"strapi_api_token_permissions","onDelete":"CASCADE"},{"name":"strapi_api_token_permissions_token_lnk_ifk","columns":["api_token_id"],"referencedColumns":["id"],"referencedTable":"strapi_api_tokens","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"api_token_permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"api_token_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"api_token_permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_transfer_token_permissions_token_lnk","indexes":[{"name":"strapi_transfer_token_permissions_token_lnk_fk","columns":["transfer_token_permission_id"]},{"name":"strapi_transfer_token_permissions_token_lnk_ifk","columns":["transfer_token_id"]},{"name":"strapi_transfer_token_permissions_token_lnk_uq","columns":["transfer_token_permission_id","transfer_token_id"],"type":"unique"},{"name":"strapi_transfer_token_permissions_token_lnk_oifk","columns":["transfer_token_permission_ord"]}],"foreignKeys":[{"name":"strapi_transfer_token_permissions_token_lnk_fk","columns":["transfer_token_permission_id"],"referencedColumns":["id"],"referencedTable":"strapi_transfer_token_permissions","onDelete":"CASCADE"},{"name":"strapi_transfer_token_permissions_token_lnk_ifk","columns":["transfer_token_id"],"referencedColumns":["id"],"referencedTable":"strapi_transfer_tokens","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"transfer_token_permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"transfer_token_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"transfer_token_permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]}]}	2025-09-14 10:42:38.287	e75e1ff5441054ad9f3981e85a7017c31a51cca230077cf0c2292f5c20a0541a
\.


--
-- Data for Name: strapi_history_versions; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_history_versions (id, content_type, related_document_id, locale, status, data, schema, created_at, created_by_id) FROM stdin;
\.


--
-- Data for Name: strapi_migrations; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_migrations (id, name, "time") FROM stdin;
\.


--
-- Data for Name: strapi_migrations_internal; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_migrations_internal (id, name, "time") FROM stdin;
1	5.0.0-rename-identifiers-longer-than-max-length	2025-09-13 17:22:56.674
2	5.0.0-02-created-document-id	2025-09-13 17:22:56.715
3	5.0.0-03-created-locale	2025-09-13 17:22:56.751
4	5.0.0-04-created-published-at	2025-09-13 17:22:56.789
5	5.0.0-05-drop-slug-fields-index	2025-09-13 17:22:56.822
6	core::5.0.0-discard-drafts	2025-09-13 17:22:56.858
\.


--
-- Data for Name: strapi_release_actions; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_release_actions (id, document_id, type, content_type, entry_document_id, locale, is_entry_valid, created_at, updated_at, published_at, created_by_id, updated_by_id) FROM stdin;
\.


--
-- Data for Name: strapi_release_actions_release_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_release_actions_release_lnk (id, release_action_id, release_id, release_action_ord) FROM stdin;
\.


--
-- Data for Name: strapi_releases; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_releases (id, document_id, name, released_at, scheduled_at, timezone, status, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_transfer_token_permissions; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_transfer_token_permissions (id, document_id, action, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_transfer_token_permissions_token_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_transfer_token_permissions_token_lnk (id, transfer_token_permission_id, transfer_token_id, transfer_token_permission_ord) FROM stdin;
\.


--
-- Data for Name: strapi_transfer_tokens; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_transfer_tokens (id, document_id, name, description, access_key, last_used_at, expires_at, lifespan, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_webhooks; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_webhooks (id, name, url, headers, events, enabled) FROM stdin;
\.


--
-- Data for Name: strapi_workflows; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_workflows (id, document_id, name, content_types, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stage_required_to_publish_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_workflows_stage_required_to_publish_lnk (id, workflow_id, workflow_stage_id) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stages; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_workflows_stages (id, document_id, name, color, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stages_permissions_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_workflows_stages_permissions_lnk (id, workflow_stage_id, permission_id, permission_ord) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stages_workflow_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.strapi_workflows_stages_workflow_lnk (id, workflow_stage_id, workflow_id, workflow_stage_ord) FROM stdin;
\.


--
-- Data for Name: up_permissions; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.up_permissions (id, document_id, action, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	okhqfyqjd1uq4g0s1r43z545	plugin::users-permissions.user.me	2025-09-13 17:22:57.623	2025-09-13 17:22:57.623	2025-09-13 17:22:57.624	\N	\N	\N
2	mnyyktbyoo8k6q9ly66z8gs2	plugin::users-permissions.auth.changePassword	2025-09-13 17:22:57.624	2025-09-13 17:22:57.624	2025-09-13 17:22:57.624	\N	\N	\N
3	iaayxkft1zshr948ro4elf6v	plugin::users-permissions.auth.callback	2025-09-13 17:22:57.642	2025-09-13 17:22:57.642	2025-09-13 17:22:57.642	\N	\N	\N
4	futdioim52jux70zct1ytzut	plugin::users-permissions.auth.connect	2025-09-13 17:22:57.642	2025-09-13 17:22:57.642	2025-09-13 17:22:57.643	\N	\N	\N
6	majemens0mi6tex80cdfjlp0	plugin::users-permissions.auth.resetPassword	2025-09-13 17:22:57.642	2025-09-13 17:22:57.642	2025-09-13 17:22:57.643	\N	\N	\N
5	ll7fkt6nqfkzces6vpllczid	plugin::users-permissions.auth.forgotPassword	2025-09-13 17:22:57.642	2025-09-13 17:22:57.642	2025-09-13 17:22:57.643	\N	\N	\N
7	chrxlsl7fx8slsv996nopcxy	plugin::users-permissions.auth.register	2025-09-13 17:22:57.642	2025-09-13 17:22:57.642	2025-09-13 17:22:57.643	\N	\N	\N
8	it39oko0t8myexn2m97xvqmy	plugin::users-permissions.auth.emailConfirmation	2025-09-13 17:22:57.642	2025-09-13 17:22:57.642	2025-09-13 17:22:57.644	\N	\N	\N
9	bg06b3acjcip040yv6b0i08w	plugin::users-permissions.auth.sendEmailConfirmation	2025-09-13 17:22:57.642	2025-09-13 17:22:57.642	2025-09-13 17:22:57.644	\N	\N	\N
11	awpt9az7lduks2mww3so6jvr	api::homepage.homepage.find	2025-09-13 19:45:27.652	2025-09-13 19:45:27.652	2025-09-13 19:45:27.653	\N	\N	\N
\.


--
-- Data for Name: up_permissions_role_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.up_permissions_role_lnk (id, permission_id, role_id, permission_ord) FROM stdin;
1	1	1	1
2	2	1	1
3	3	2	1
4	4	2	1
5	8	2	2
6	6	2	2
7	7	2	2
8	5	2	2
9	9	2	2
11	11	2	3
\.


--
-- Data for Name: up_roles; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.up_roles (id, document_id, name, description, type, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	f8u906trofipjewf2gky2l8c	Authenticated	Default role given to authenticated user.	authenticated	2025-09-13 17:22:57.604	2025-09-13 17:22:57.604	2025-09-13 17:22:57.604	\N	\N	\N
2	fh1alhhtpkuofuhph4n7ha4r	Public	Default role given to unauthenticated user.	public	2025-09-13 17:22:57.611	2025-09-13 19:45:27.64	2025-09-13 17:22:57.612	\N	\N	\N
\.


--
-- Data for Name: up_users; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.up_users (id, document_id, username, email, provider, password, reset_password_token, confirmation_token, confirmed, blocked, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: up_users_role_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.up_users_role_lnk (id, user_id, role_id, user_ord) FROM stdin;
\.


--
-- Data for Name: upload_folders; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.upload_folders (id, document_id, name, path_id, path, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: upload_folders_parent_lnk; Type: TABLE DATA; Schema: public; Owner: momtaz_user
--

COPY public.upload_folders_parent_lnk (id, folder_id, inv_folder_id, folder_ord) FROM stdin;
\.


--
-- Name: admin_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.admin_permissions_id_seq', 86, true);


--
-- Name: admin_permissions_role_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.admin_permissions_role_lnk_id_seq', 86, true);


--
-- Name: admin_roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.admin_roles_id_seq', 3, true);


--
-- Name: admin_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.admin_users_id_seq', 1, true);


--
-- Name: admin_users_roles_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.admin_users_roles_lnk_id_seq', 1, true);


--
-- Name: components_sections_company_logos_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_company_logos_cmps_id_seq', 68, true);


--
-- Name: components_sections_company_logos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_company_logos_id_seq', 13, true);


--
-- Name: components_sections_domain_search_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_domain_search_cmps_id_seq', 1, false);


--
-- Name: components_sections_domain_search_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_domain_search_id_seq', 1, false);


--
-- Name: components_sections_enhanced_ctas_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_enhanced_ctas_cmps_id_seq', 24, true);


--
-- Name: components_sections_enhanced_ctas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_enhanced_ctas_id_seq', 3, true);


--
-- Name: components_sections_google_workspace_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_google_workspace_cmps_id_seq', 40, true);


--
-- Name: components_sections_google_workspace_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_google_workspace_id_seq', 5, true);


--
-- Name: components_sections_hero_sections_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_hero_sections_cmps_id_seq', 148, true);


--
-- Name: components_sections_hero_sections_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_hero_sections_id_seq', 28, true);


--
-- Name: components_sections_pricing_sections_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_pricing_sections_cmps_id_seq', 68, true);


--
-- Name: components_sections_pricing_sections_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_pricing_sections_id_seq', 9, true);


--
-- Name: components_sections_services_sections_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_services_sections_cmps_id_seq', 146, true);


--
-- Name: components_sections_services_sections_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_services_sections_id_seq', 11, true);


--
-- Name: components_sections_testimonials_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_testimonials_cmps_id_seq', 32, true);


--
-- Name: components_sections_testimonials_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_testimonials_id_seq', 4, true);


--
-- Name: components_sections_why_choose_us_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_why_choose_us_cmps_id_seq', 70, true);


--
-- Name: components_sections_why_choose_us_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_sections_why_choose_us_id_seq', 6, true);


--
-- Name: components_shared_avatars_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_avatars_id_seq', 79, true);


--
-- Name: components_shared_buttons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_buttons_id_seq', 113, true);


--
-- Name: components_shared_company_logos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_company_logos_id_seq', 37, true);


--
-- Name: components_shared_feature_cards_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_feature_cards_id_seq', 36, true);


--
-- Name: components_shared_feature_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_feature_items_id_seq', 135, true);


--
-- Name: components_shared_final_ctas_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_final_ctas_cmps_id_seq', 8, true);


--
-- Name: components_shared_final_ctas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_final_ctas_id_seq', 3, true);


--
-- Name: components_shared_overall_ratings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_overall_ratings_id_seq', 4, true);


--
-- Name: components_shared_pricing_plans_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_pricing_plans_cmps_id_seq', 258, true);


--
-- Name: components_shared_pricing_plans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_pricing_plans_id_seq', 30, true);


--
-- Name: components_shared_seos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_seos_id_seq', 1, false);


--
-- Name: components_shared_service_cards_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_service_cards_id_seq', 81, true);


--
-- Name: components_shared_social_proofs_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_social_proofs_cmps_id_seq', 114, true);


--
-- Name: components_shared_social_proofs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_social_proofs_id_seq', 24, true);


--
-- Name: components_shared_stat_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_stat_items_id_seq', 24, true);


--
-- Name: components_shared_stats_sections_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_stats_sections_cmps_id_seq', 40, true);


--
-- Name: components_shared_stats_sections_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_stats_sections_id_seq', 6, true);


--
-- Name: components_shared_testimonials_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_testimonials_cmps_id_seq', 26, true);


--
-- Name: components_shared_testimonials_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_testimonials_id_seq', 19, true);


--
-- Name: components_shared_tld_options_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_tld_options_id_seq', 1, false);


--
-- Name: components_shared_trust_indicators_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.components_shared_trust_indicators_id_seq', 9, true);


--
-- Name: files_folder_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.files_folder_lnk_id_seq', 1, false);


--
-- Name: files_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.files_id_seq', 5, true);


--
-- Name: files_related_mph_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.files_related_mph_id_seq', 130, true);


--
-- Name: homepages_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.homepages_cmps_id_seq', 142, true);


--
-- Name: homepages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.homepages_id_seq', 28, true);


--
-- Name: i18n_locale_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.i18n_locale_id_seq', 1, true);


--
-- Name: strapi_api_token_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_api_token_permissions_id_seq', 1, false);


--
-- Name: strapi_api_token_permissions_token_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_api_token_permissions_token_lnk_id_seq', 1, false);


--
-- Name: strapi_api_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_api_tokens_id_seq', 2, true);


--
-- Name: strapi_core_store_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_core_store_settings_id_seq', 53, true);


--
-- Name: strapi_database_schema_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_database_schema_id_seq', 10, true);


--
-- Name: strapi_history_versions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_history_versions_id_seq', 1, false);


--
-- Name: strapi_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_migrations_id_seq', 1, false);


--
-- Name: strapi_migrations_internal_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_migrations_internal_id_seq', 6, true);


--
-- Name: strapi_release_actions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_release_actions_id_seq', 1, false);


--
-- Name: strapi_release_actions_release_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_release_actions_release_lnk_id_seq', 1, false);


--
-- Name: strapi_releases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_releases_id_seq', 1, false);


--
-- Name: strapi_transfer_token_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_transfer_token_permissions_id_seq', 1, false);


--
-- Name: strapi_transfer_token_permissions_token_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_transfer_token_permissions_token_lnk_id_seq', 1, false);


--
-- Name: strapi_transfer_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_transfer_tokens_id_seq', 1, false);


--
-- Name: strapi_webhooks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_webhooks_id_seq', 1, false);


--
-- Name: strapi_workflows_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_workflows_id_seq', 1, false);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_workflows_stage_required_to_publish_lnk_id_seq', 1, false);


--
-- Name: strapi_workflows_stages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_workflows_stages_id_seq', 1, false);


--
-- Name: strapi_workflows_stages_permissions_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_workflows_stages_permissions_lnk_id_seq', 1, false);


--
-- Name: strapi_workflows_stages_workflow_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.strapi_workflows_stages_workflow_lnk_id_seq', 1, false);


--
-- Name: up_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.up_permissions_id_seq', 11, true);


--
-- Name: up_permissions_role_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.up_permissions_role_lnk_id_seq', 11, true);


--
-- Name: up_roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.up_roles_id_seq', 2, true);


--
-- Name: up_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.up_users_id_seq', 1, false);


--
-- Name: up_users_role_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.up_users_role_lnk_id_seq', 1, false);


--
-- Name: upload_folders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.upload_folders_id_seq', 1, false);


--
-- Name: upload_folders_parent_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: momtaz_user
--

SELECT pg_catalog.setval('public.upload_folders_parent_lnk_id_seq', 1, false);


--
-- Name: admin_permissions admin_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_permissions
    ADD CONSTRAINT admin_permissions_pkey PRIMARY KEY (id);


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_pkey PRIMARY KEY (id);


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_uq UNIQUE (permission_id, role_id);


--
-- Name: admin_roles admin_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_roles
    ADD CONSTRAINT admin_roles_pkey PRIMARY KEY (id);


--
-- Name: admin_users admin_users_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_users
    ADD CONSTRAINT admin_users_pkey PRIMARY KEY (id);


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_pkey PRIMARY KEY (id);


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_uq UNIQUE (user_id, role_id);


--
-- Name: components_sections_company_logos_cmps components_sections_company_logos_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_company_logos_cmps
    ADD CONSTRAINT components_sections_company_logos_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_sections_company_logos components_sections_company_logos_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_company_logos
    ADD CONSTRAINT components_sections_company_logos_pkey PRIMARY KEY (id);


--
-- Name: components_sections_company_logos_cmps components_sections_company_logos_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_company_logos_cmps
    ADD CONSTRAINT components_sections_company_logos_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_sections_domain_search_cmps components_sections_domain_search_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_domain_search_cmps
    ADD CONSTRAINT components_sections_domain_search_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_sections_domain_search components_sections_domain_search_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_domain_search
    ADD CONSTRAINT components_sections_domain_search_pkey PRIMARY KEY (id);


--
-- Name: components_sections_domain_search_cmps components_sections_domain_search_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_domain_search_cmps
    ADD CONSTRAINT components_sections_domain_search_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_sections_enhanced_ctas_cmps components_sections_enhanced_ctas_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_enhanced_ctas_cmps
    ADD CONSTRAINT components_sections_enhanced_ctas_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_sections_enhanced_ctas components_sections_enhanced_ctas_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_enhanced_ctas
    ADD CONSTRAINT components_sections_enhanced_ctas_pkey PRIMARY KEY (id);


--
-- Name: components_sections_enhanced_ctas_cmps components_sections_enhanced_ctas_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_enhanced_ctas_cmps
    ADD CONSTRAINT components_sections_enhanced_ctas_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_sections_google_workspace_cmps components_sections_google_workspace_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_google_workspace_cmps
    ADD CONSTRAINT components_sections_google_workspace_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_sections_google_workspace components_sections_google_workspace_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_google_workspace
    ADD CONSTRAINT components_sections_google_workspace_pkey PRIMARY KEY (id);


--
-- Name: components_sections_google_workspace_cmps components_sections_google_workspace_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_google_workspace_cmps
    ADD CONSTRAINT components_sections_google_workspace_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_sections_hero_sections_cmps components_sections_hero_sections_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_hero_sections_cmps
    ADD CONSTRAINT components_sections_hero_sections_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_sections_hero_sections components_sections_hero_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_hero_sections
    ADD CONSTRAINT components_sections_hero_sections_pkey PRIMARY KEY (id);


--
-- Name: components_sections_hero_sections_cmps components_sections_hero_sections_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_hero_sections_cmps
    ADD CONSTRAINT components_sections_hero_sections_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_sections_pricing_sections_cmps components_sections_pricing_sections_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_pricing_sections_cmps
    ADD CONSTRAINT components_sections_pricing_sections_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_sections_pricing_sections components_sections_pricing_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_pricing_sections
    ADD CONSTRAINT components_sections_pricing_sections_pkey PRIMARY KEY (id);


--
-- Name: components_sections_pricing_sections_cmps components_sections_pricing_sections_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_pricing_sections_cmps
    ADD CONSTRAINT components_sections_pricing_sections_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_sections_services_sections_cmps components_sections_services_sections_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_services_sections_cmps
    ADD CONSTRAINT components_sections_services_sections_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_sections_services_sections components_sections_services_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_services_sections
    ADD CONSTRAINT components_sections_services_sections_pkey PRIMARY KEY (id);


--
-- Name: components_sections_services_sections_cmps components_sections_services_sections_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_services_sections_cmps
    ADD CONSTRAINT components_sections_services_sections_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_sections_testimonials_cmps components_sections_testimonials_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_testimonials_cmps
    ADD CONSTRAINT components_sections_testimonials_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_sections_testimonials components_sections_testimonials_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_testimonials
    ADD CONSTRAINT components_sections_testimonials_pkey PRIMARY KEY (id);


--
-- Name: components_sections_testimonials_cmps components_sections_testimonials_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_testimonials_cmps
    ADD CONSTRAINT components_sections_testimonials_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_sections_why_choose_us_cmps components_sections_why_choose_us_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_why_choose_us_cmps
    ADD CONSTRAINT components_sections_why_choose_us_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_sections_why_choose_us components_sections_why_choose_us_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_why_choose_us
    ADD CONSTRAINT components_sections_why_choose_us_pkey PRIMARY KEY (id);


--
-- Name: components_sections_why_choose_us_cmps components_sections_why_choose_us_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_why_choose_us_cmps
    ADD CONSTRAINT components_sections_why_choose_us_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_shared_avatars components_shared_avatars_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_avatars
    ADD CONSTRAINT components_shared_avatars_pkey PRIMARY KEY (id);


--
-- Name: components_shared_buttons components_shared_buttons_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_buttons
    ADD CONSTRAINT components_shared_buttons_pkey PRIMARY KEY (id);


--
-- Name: components_shared_company_logos components_shared_company_logos_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_company_logos
    ADD CONSTRAINT components_shared_company_logos_pkey PRIMARY KEY (id);


--
-- Name: components_shared_feature_cards components_shared_feature_cards_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_feature_cards
    ADD CONSTRAINT components_shared_feature_cards_pkey PRIMARY KEY (id);


--
-- Name: components_shared_feature_items components_shared_feature_items_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_feature_items
    ADD CONSTRAINT components_shared_feature_items_pkey PRIMARY KEY (id);


--
-- Name: components_shared_final_ctas_cmps components_shared_final_ctas_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_final_ctas_cmps
    ADD CONSTRAINT components_shared_final_ctas_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_shared_final_ctas components_shared_final_ctas_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_final_ctas
    ADD CONSTRAINT components_shared_final_ctas_pkey PRIMARY KEY (id);


--
-- Name: components_shared_final_ctas_cmps components_shared_final_ctas_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_final_ctas_cmps
    ADD CONSTRAINT components_shared_final_ctas_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_shared_overall_ratings components_shared_overall_ratings_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_overall_ratings
    ADD CONSTRAINT components_shared_overall_ratings_pkey PRIMARY KEY (id);


--
-- Name: components_shared_pricing_plans_cmps components_shared_pricing_plans_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_pricing_plans_cmps
    ADD CONSTRAINT components_shared_pricing_plans_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_shared_pricing_plans components_shared_pricing_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_pricing_plans
    ADD CONSTRAINT components_shared_pricing_plans_pkey PRIMARY KEY (id);


--
-- Name: components_shared_pricing_plans_cmps components_shared_pricing_plans_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_pricing_plans_cmps
    ADD CONSTRAINT components_shared_pricing_plans_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_shared_seos components_shared_seos_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_seos
    ADD CONSTRAINT components_shared_seos_pkey PRIMARY KEY (id);


--
-- Name: components_shared_service_cards components_shared_service_cards_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_service_cards
    ADD CONSTRAINT components_shared_service_cards_pkey PRIMARY KEY (id);


--
-- Name: components_shared_social_proofs_cmps components_shared_social_proofs_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_social_proofs_cmps
    ADD CONSTRAINT components_shared_social_proofs_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_shared_social_proofs components_shared_social_proofs_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_social_proofs
    ADD CONSTRAINT components_shared_social_proofs_pkey PRIMARY KEY (id);


--
-- Name: components_shared_social_proofs_cmps components_shared_social_proofs_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_social_proofs_cmps
    ADD CONSTRAINT components_shared_social_proofs_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_shared_stat_items components_shared_stat_items_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_stat_items
    ADD CONSTRAINT components_shared_stat_items_pkey PRIMARY KEY (id);


--
-- Name: components_shared_stats_sections_cmps components_shared_stats_sections_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_stats_sections_cmps
    ADD CONSTRAINT components_shared_stats_sections_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_shared_stats_sections components_shared_stats_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_stats_sections
    ADD CONSTRAINT components_shared_stats_sections_pkey PRIMARY KEY (id);


--
-- Name: components_shared_stats_sections_cmps components_shared_stats_sections_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_stats_sections_cmps
    ADD CONSTRAINT components_shared_stats_sections_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_shared_testimonials_cmps components_shared_testimonials_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_testimonials_cmps
    ADD CONSTRAINT components_shared_testimonials_cmps_pkey PRIMARY KEY (id);


--
-- Name: components_shared_testimonials components_shared_testimonials_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_testimonials
    ADD CONSTRAINT components_shared_testimonials_pkey PRIMARY KEY (id);


--
-- Name: components_shared_testimonials_cmps components_shared_testimonials_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_testimonials_cmps
    ADD CONSTRAINT components_shared_testimonials_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: components_shared_tld_options components_shared_tld_options_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_tld_options
    ADD CONSTRAINT components_shared_tld_options_pkey PRIMARY KEY (id);


--
-- Name: components_shared_trust_indicators components_shared_trust_indicators_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_trust_indicators
    ADD CONSTRAINT components_shared_trust_indicators_pkey PRIMARY KEY (id);


--
-- Name: files_folder_lnk files_folder_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_pkey PRIMARY KEY (id);


--
-- Name: files_folder_lnk files_folder_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_uq UNIQUE (file_id, folder_id);


--
-- Name: files files_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT files_pkey PRIMARY KEY (id);


--
-- Name: files_related_mph files_related_mph_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files_related_mph
    ADD CONSTRAINT files_related_mph_pkey PRIMARY KEY (id);


--
-- Name: homepages_cmps homepages_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.homepages_cmps
    ADD CONSTRAINT homepages_cmps_pkey PRIMARY KEY (id);


--
-- Name: homepages homepages_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.homepages
    ADD CONSTRAINT homepages_pkey PRIMARY KEY (id);


--
-- Name: homepages_cmps homepages_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.homepages_cmps
    ADD CONSTRAINT homepages_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: i18n_locale i18n_locale_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.i18n_locale
    ADD CONSTRAINT i18n_locale_pkey PRIMARY KEY (id);


--
-- Name: strapi_api_token_permissions strapi_api_token_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_token_permissions
    ADD CONSTRAINT strapi_api_token_permissions_pkey PRIMARY KEY (id);


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_uq UNIQUE (api_token_permission_id, api_token_id);


--
-- Name: strapi_api_tokens strapi_api_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_tokens
    ADD CONSTRAINT strapi_api_tokens_pkey PRIMARY KEY (id);


--
-- Name: strapi_core_store_settings strapi_core_store_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_core_store_settings
    ADD CONSTRAINT strapi_core_store_settings_pkey PRIMARY KEY (id);


--
-- Name: strapi_database_schema strapi_database_schema_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_database_schema
    ADD CONSTRAINT strapi_database_schema_pkey PRIMARY KEY (id);


--
-- Name: strapi_history_versions strapi_history_versions_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_history_versions
    ADD CONSTRAINT strapi_history_versions_pkey PRIMARY KEY (id);


--
-- Name: strapi_migrations_internal strapi_migrations_internal_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_migrations_internal
    ADD CONSTRAINT strapi_migrations_internal_pkey PRIMARY KEY (id);


--
-- Name: strapi_migrations strapi_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_migrations
    ADD CONSTRAINT strapi_migrations_pkey PRIMARY KEY (id);


--
-- Name: strapi_release_actions strapi_release_actions_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_release_actions
    ADD CONSTRAINT strapi_release_actions_pkey PRIMARY KEY (id);


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_uq UNIQUE (release_action_id, release_id);


--
-- Name: strapi_releases strapi_releases_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_releases
    ADD CONSTRAINT strapi_releases_pkey PRIMARY KEY (id);


--
-- Name: strapi_transfer_token_permissions strapi_transfer_token_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions
    ADD CONSTRAINT strapi_transfer_token_permissions_pkey PRIMARY KEY (id);


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_uq UNIQUE (transfer_token_permission_id, transfer_token_id);


--
-- Name: strapi_transfer_tokens strapi_transfer_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_tokens
    ADD CONSTRAINT strapi_transfer_tokens_pkey PRIMARY KEY (id);


--
-- Name: strapi_webhooks strapi_webhooks_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_webhooks
    ADD CONSTRAINT strapi_webhooks_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows strapi_workflows_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows
    ADD CONSTRAINT strapi_workflows_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_uq UNIQUE (workflow_id, workflow_stage_id);


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_uq UNIQUE (workflow_stage_id, permission_id);


--
-- Name: strapi_workflows_stages strapi_workflows_stages_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages
    ADD CONSTRAINT strapi_workflows_stages_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_uq UNIQUE (workflow_stage_id, workflow_id);


--
-- Name: up_permissions up_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_permissions
    ADD CONSTRAINT up_permissions_pkey PRIMARY KEY (id);


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_pkey PRIMARY KEY (id);


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_uq UNIQUE (permission_id, role_id);


--
-- Name: up_roles up_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_roles
    ADD CONSTRAINT up_roles_pkey PRIMARY KEY (id);


--
-- Name: up_users up_users_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_users
    ADD CONSTRAINT up_users_pkey PRIMARY KEY (id);


--
-- Name: up_users_role_lnk up_users_role_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_pkey PRIMARY KEY (id);


--
-- Name: up_users_role_lnk up_users_role_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_uq UNIQUE (user_id, role_id);


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_pkey PRIMARY KEY (id);


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_uq UNIQUE (folder_id, inv_folder_id);


--
-- Name: upload_folders upload_folders_path_id_index; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders
    ADD CONSTRAINT upload_folders_path_id_index UNIQUE (path_id);


--
-- Name: upload_folders upload_folders_path_index; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders
    ADD CONSTRAINT upload_folders_path_index UNIQUE (path);


--
-- Name: upload_folders upload_folders_pkey; Type: CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders
    ADD CONSTRAINT upload_folders_pkey PRIMARY KEY (id);


--
-- Name: admin_permissions_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_permissions_created_by_id_fk ON public.admin_permissions USING btree (created_by_id);


--
-- Name: admin_permissions_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_permissions_documents_idx ON public.admin_permissions USING btree (document_id, locale, published_at);


--
-- Name: admin_permissions_role_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_permissions_role_lnk_fk ON public.admin_permissions_role_lnk USING btree (permission_id);


--
-- Name: admin_permissions_role_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_permissions_role_lnk_ifk ON public.admin_permissions_role_lnk USING btree (role_id);


--
-- Name: admin_permissions_role_lnk_oifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_permissions_role_lnk_oifk ON public.admin_permissions_role_lnk USING btree (permission_ord);


--
-- Name: admin_permissions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_permissions_updated_by_id_fk ON public.admin_permissions USING btree (updated_by_id);


--
-- Name: admin_roles_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_roles_created_by_id_fk ON public.admin_roles USING btree (created_by_id);


--
-- Name: admin_roles_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_roles_documents_idx ON public.admin_roles USING btree (document_id, locale, published_at);


--
-- Name: admin_roles_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_roles_updated_by_id_fk ON public.admin_roles USING btree (updated_by_id);


--
-- Name: admin_users_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_users_created_by_id_fk ON public.admin_users USING btree (created_by_id);


--
-- Name: admin_users_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_users_documents_idx ON public.admin_users USING btree (document_id, locale, published_at);


--
-- Name: admin_users_roles_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_users_roles_lnk_fk ON public.admin_users_roles_lnk USING btree (user_id);


--
-- Name: admin_users_roles_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_users_roles_lnk_ifk ON public.admin_users_roles_lnk USING btree (role_id);


--
-- Name: admin_users_roles_lnk_ofk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_users_roles_lnk_ofk ON public.admin_users_roles_lnk USING btree (role_ord);


--
-- Name: admin_users_roles_lnk_oifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_users_roles_lnk_oifk ON public.admin_users_roles_lnk USING btree (user_ord);


--
-- Name: admin_users_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX admin_users_updated_by_id_fk ON public.admin_users USING btree (updated_by_id);


--
-- Name: components_sections_company_logos_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_company_logos_component_type_idx ON public.components_sections_company_logos_cmps USING btree (component_type);


--
-- Name: components_sections_company_logos_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_company_logos_entity_fk ON public.components_sections_company_logos_cmps USING btree (entity_id);


--
-- Name: components_sections_company_logos_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_company_logos_field_idx ON public.components_sections_company_logos_cmps USING btree (field);


--
-- Name: components_sections_domain_search_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_domain_search_component_type_idx ON public.components_sections_domain_search_cmps USING btree (component_type);


--
-- Name: components_sections_domain_search_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_domain_search_entity_fk ON public.components_sections_domain_search_cmps USING btree (entity_id);


--
-- Name: components_sections_domain_search_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_domain_search_field_idx ON public.components_sections_domain_search_cmps USING btree (field);


--
-- Name: components_sections_enhanced_ctas_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_enhanced_ctas_component_type_idx ON public.components_sections_enhanced_ctas_cmps USING btree (component_type);


--
-- Name: components_sections_enhanced_ctas_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_enhanced_ctas_entity_fk ON public.components_sections_enhanced_ctas_cmps USING btree (entity_id);


--
-- Name: components_sections_enhanced_ctas_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_enhanced_ctas_field_idx ON public.components_sections_enhanced_ctas_cmps USING btree (field);


--
-- Name: components_sections_google_workspace_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_google_workspace_component_type_idx ON public.components_sections_google_workspace_cmps USING btree (component_type);


--
-- Name: components_sections_google_workspace_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_google_workspace_entity_fk ON public.components_sections_google_workspace_cmps USING btree (entity_id);


--
-- Name: components_sections_google_workspace_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_google_workspace_field_idx ON public.components_sections_google_workspace_cmps USING btree (field);


--
-- Name: components_sections_hero_sections_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_hero_sections_component_type_idx ON public.components_sections_hero_sections_cmps USING btree (component_type);


--
-- Name: components_sections_hero_sections_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_hero_sections_entity_fk ON public.components_sections_hero_sections_cmps USING btree (entity_id);


--
-- Name: components_sections_hero_sections_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_hero_sections_field_idx ON public.components_sections_hero_sections_cmps USING btree (field);


--
-- Name: components_sections_pricing_sections_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_pricing_sections_component_type_idx ON public.components_sections_pricing_sections_cmps USING btree (component_type);


--
-- Name: components_sections_pricing_sections_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_pricing_sections_entity_fk ON public.components_sections_pricing_sections_cmps USING btree (entity_id);


--
-- Name: components_sections_pricing_sections_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_pricing_sections_field_idx ON public.components_sections_pricing_sections_cmps USING btree (field);


--
-- Name: components_sections_services_se235d1_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_services_se235d1_component_type_idx ON public.components_sections_services_sections_cmps USING btree (component_type);


--
-- Name: components_sections_services_sections_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_services_sections_entity_fk ON public.components_sections_services_sections_cmps USING btree (entity_id);


--
-- Name: components_sections_services_sections_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_services_sections_field_idx ON public.components_sections_services_sections_cmps USING btree (field);


--
-- Name: components_sections_testimonials_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_testimonials_component_type_idx ON public.components_sections_testimonials_cmps USING btree (component_type);


--
-- Name: components_sections_testimonials_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_testimonials_entity_fk ON public.components_sections_testimonials_cmps USING btree (entity_id);


--
-- Name: components_sections_testimonials_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_testimonials_field_idx ON public.components_sections_testimonials_cmps USING btree (field);


--
-- Name: components_sections_why_choose_us_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_why_choose_us_component_type_idx ON public.components_sections_why_choose_us_cmps USING btree (component_type);


--
-- Name: components_sections_why_choose_us_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_why_choose_us_entity_fk ON public.components_sections_why_choose_us_cmps USING btree (entity_id);


--
-- Name: components_sections_why_choose_us_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_sections_why_choose_us_field_idx ON public.components_sections_why_choose_us_cmps USING btree (field);


--
-- Name: components_shared_final_ctas_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_final_ctas_component_type_idx ON public.components_shared_final_ctas_cmps USING btree (component_type);


--
-- Name: components_shared_final_ctas_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_final_ctas_entity_fk ON public.components_shared_final_ctas_cmps USING btree (entity_id);


--
-- Name: components_shared_final_ctas_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_final_ctas_field_idx ON public.components_shared_final_ctas_cmps USING btree (field);


--
-- Name: components_shared_pricing_plans_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_pricing_plans_component_type_idx ON public.components_shared_pricing_plans_cmps USING btree (component_type);


--
-- Name: components_shared_pricing_plans_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_pricing_plans_entity_fk ON public.components_shared_pricing_plans_cmps USING btree (entity_id);


--
-- Name: components_shared_pricing_plans_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_pricing_plans_field_idx ON public.components_shared_pricing_plans_cmps USING btree (field);


--
-- Name: components_shared_social_proofs_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_social_proofs_component_type_idx ON public.components_shared_social_proofs_cmps USING btree (component_type);


--
-- Name: components_shared_social_proofs_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_social_proofs_entity_fk ON public.components_shared_social_proofs_cmps USING btree (entity_id);


--
-- Name: components_shared_social_proofs_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_social_proofs_field_idx ON public.components_shared_social_proofs_cmps USING btree (field);


--
-- Name: components_shared_stats_sections_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_stats_sections_component_type_idx ON public.components_shared_stats_sections_cmps USING btree (component_type);


--
-- Name: components_shared_stats_sections_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_stats_sections_entity_fk ON public.components_shared_stats_sections_cmps USING btree (entity_id);


--
-- Name: components_shared_stats_sections_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_stats_sections_field_idx ON public.components_shared_stats_sections_cmps USING btree (field);


--
-- Name: components_shared_testimonials_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_testimonials_component_type_idx ON public.components_shared_testimonials_cmps USING btree (component_type);


--
-- Name: components_shared_testimonials_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_testimonials_entity_fk ON public.components_shared_testimonials_cmps USING btree (entity_id);


--
-- Name: components_shared_testimonials_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX components_shared_testimonials_field_idx ON public.components_shared_testimonials_cmps USING btree (field);


--
-- Name: files_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX files_created_by_id_fk ON public.files USING btree (created_by_id);


--
-- Name: files_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX files_documents_idx ON public.files USING btree (document_id, locale, published_at);


--
-- Name: files_folder_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX files_folder_lnk_fk ON public.files_folder_lnk USING btree (file_id);


--
-- Name: files_folder_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX files_folder_lnk_ifk ON public.files_folder_lnk USING btree (folder_id);


--
-- Name: files_folder_lnk_oifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX files_folder_lnk_oifk ON public.files_folder_lnk USING btree (file_ord);


--
-- Name: files_related_mph_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX files_related_mph_fk ON public.files_related_mph USING btree (file_id);


--
-- Name: files_related_mph_idix; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX files_related_mph_idix ON public.files_related_mph USING btree (related_id);


--
-- Name: files_related_mph_oidx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX files_related_mph_oidx ON public.files_related_mph USING btree ("order");


--
-- Name: files_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX files_updated_by_id_fk ON public.files USING btree (updated_by_id);


--
-- Name: homepages_component_type_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX homepages_component_type_idx ON public.homepages_cmps USING btree (component_type);


--
-- Name: homepages_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX homepages_created_by_id_fk ON public.homepages USING btree (created_by_id);


--
-- Name: homepages_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX homepages_documents_idx ON public.homepages USING btree (document_id, locale, published_at);


--
-- Name: homepages_entity_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX homepages_entity_fk ON public.homepages_cmps USING btree (entity_id);


--
-- Name: homepages_field_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX homepages_field_idx ON public.homepages_cmps USING btree (field);


--
-- Name: homepages_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX homepages_updated_by_id_fk ON public.homepages USING btree (updated_by_id);


--
-- Name: i18n_locale_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX i18n_locale_created_by_id_fk ON public.i18n_locale USING btree (created_by_id);


--
-- Name: i18n_locale_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX i18n_locale_documents_idx ON public.i18n_locale USING btree (document_id, locale, published_at);


--
-- Name: i18n_locale_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX i18n_locale_updated_by_id_fk ON public.i18n_locale USING btree (updated_by_id);


--
-- Name: strapi_api_token_permissions_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_api_token_permissions_created_by_id_fk ON public.strapi_api_token_permissions USING btree (created_by_id);


--
-- Name: strapi_api_token_permissions_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_api_token_permissions_documents_idx ON public.strapi_api_token_permissions USING btree (document_id, locale, published_at);


--
-- Name: strapi_api_token_permissions_token_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_api_token_permissions_token_lnk_fk ON public.strapi_api_token_permissions_token_lnk USING btree (api_token_permission_id);


--
-- Name: strapi_api_token_permissions_token_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_api_token_permissions_token_lnk_ifk ON public.strapi_api_token_permissions_token_lnk USING btree (api_token_id);


--
-- Name: strapi_api_token_permissions_token_lnk_oifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_api_token_permissions_token_lnk_oifk ON public.strapi_api_token_permissions_token_lnk USING btree (api_token_permission_ord);


--
-- Name: strapi_api_token_permissions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_api_token_permissions_updated_by_id_fk ON public.strapi_api_token_permissions USING btree (updated_by_id);


--
-- Name: strapi_api_tokens_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_api_tokens_created_by_id_fk ON public.strapi_api_tokens USING btree (created_by_id);


--
-- Name: strapi_api_tokens_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_api_tokens_documents_idx ON public.strapi_api_tokens USING btree (document_id, locale, published_at);


--
-- Name: strapi_api_tokens_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_api_tokens_updated_by_id_fk ON public.strapi_api_tokens USING btree (updated_by_id);


--
-- Name: strapi_history_versions_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_history_versions_created_by_id_fk ON public.strapi_history_versions USING btree (created_by_id);


--
-- Name: strapi_release_actions_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_release_actions_created_by_id_fk ON public.strapi_release_actions USING btree (created_by_id);


--
-- Name: strapi_release_actions_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_release_actions_documents_idx ON public.strapi_release_actions USING btree (document_id, locale, published_at);


--
-- Name: strapi_release_actions_release_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_release_actions_release_lnk_fk ON public.strapi_release_actions_release_lnk USING btree (release_action_id);


--
-- Name: strapi_release_actions_release_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_release_actions_release_lnk_ifk ON public.strapi_release_actions_release_lnk USING btree (release_id);


--
-- Name: strapi_release_actions_release_lnk_oifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_release_actions_release_lnk_oifk ON public.strapi_release_actions_release_lnk USING btree (release_action_ord);


--
-- Name: strapi_release_actions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_release_actions_updated_by_id_fk ON public.strapi_release_actions USING btree (updated_by_id);


--
-- Name: strapi_releases_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_releases_created_by_id_fk ON public.strapi_releases USING btree (created_by_id);


--
-- Name: strapi_releases_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_releases_documents_idx ON public.strapi_releases USING btree (document_id, locale, published_at);


--
-- Name: strapi_releases_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_releases_updated_by_id_fk ON public.strapi_releases USING btree (updated_by_id);


--
-- Name: strapi_transfer_token_permissions_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_transfer_token_permissions_created_by_id_fk ON public.strapi_transfer_token_permissions USING btree (created_by_id);


--
-- Name: strapi_transfer_token_permissions_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_transfer_token_permissions_documents_idx ON public.strapi_transfer_token_permissions USING btree (document_id, locale, published_at);


--
-- Name: strapi_transfer_token_permissions_token_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_transfer_token_permissions_token_lnk_fk ON public.strapi_transfer_token_permissions_token_lnk USING btree (transfer_token_permission_id);


--
-- Name: strapi_transfer_token_permissions_token_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_transfer_token_permissions_token_lnk_ifk ON public.strapi_transfer_token_permissions_token_lnk USING btree (transfer_token_id);


--
-- Name: strapi_transfer_token_permissions_token_lnk_oifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_transfer_token_permissions_token_lnk_oifk ON public.strapi_transfer_token_permissions_token_lnk USING btree (transfer_token_permission_ord);


--
-- Name: strapi_transfer_token_permissions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_transfer_token_permissions_updated_by_id_fk ON public.strapi_transfer_token_permissions USING btree (updated_by_id);


--
-- Name: strapi_transfer_tokens_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_transfer_tokens_created_by_id_fk ON public.strapi_transfer_tokens USING btree (created_by_id);


--
-- Name: strapi_transfer_tokens_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_transfer_tokens_documents_idx ON public.strapi_transfer_tokens USING btree (document_id, locale, published_at);


--
-- Name: strapi_transfer_tokens_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_transfer_tokens_updated_by_id_fk ON public.strapi_transfer_tokens USING btree (updated_by_id);


--
-- Name: strapi_workflows_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_created_by_id_fk ON public.strapi_workflows USING btree (created_by_id);


--
-- Name: strapi_workflows_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_documents_idx ON public.strapi_workflows USING btree (document_id, locale, published_at);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stage_required_to_publish_lnk_fk ON public.strapi_workflows_stage_required_to_publish_lnk USING btree (workflow_id);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stage_required_to_publish_lnk_ifk ON public.strapi_workflows_stage_required_to_publish_lnk USING btree (workflow_stage_id);


--
-- Name: strapi_workflows_stages_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stages_created_by_id_fk ON public.strapi_workflows_stages USING btree (created_by_id);


--
-- Name: strapi_workflows_stages_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stages_documents_idx ON public.strapi_workflows_stages USING btree (document_id, locale, published_at);


--
-- Name: strapi_workflows_stages_permissions_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stages_permissions_lnk_fk ON public.strapi_workflows_stages_permissions_lnk USING btree (workflow_stage_id);


--
-- Name: strapi_workflows_stages_permissions_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stages_permissions_lnk_ifk ON public.strapi_workflows_stages_permissions_lnk USING btree (permission_id);


--
-- Name: strapi_workflows_stages_permissions_lnk_ofk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stages_permissions_lnk_ofk ON public.strapi_workflows_stages_permissions_lnk USING btree (permission_ord);


--
-- Name: strapi_workflows_stages_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stages_updated_by_id_fk ON public.strapi_workflows_stages USING btree (updated_by_id);


--
-- Name: strapi_workflows_stages_workflow_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stages_workflow_lnk_fk ON public.strapi_workflows_stages_workflow_lnk USING btree (workflow_stage_id);


--
-- Name: strapi_workflows_stages_workflow_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stages_workflow_lnk_ifk ON public.strapi_workflows_stages_workflow_lnk USING btree (workflow_id);


--
-- Name: strapi_workflows_stages_workflow_lnk_oifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_stages_workflow_lnk_oifk ON public.strapi_workflows_stages_workflow_lnk USING btree (workflow_stage_ord);


--
-- Name: strapi_workflows_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX strapi_workflows_updated_by_id_fk ON public.strapi_workflows USING btree (updated_by_id);


--
-- Name: up_permissions_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_permissions_created_by_id_fk ON public.up_permissions USING btree (created_by_id);


--
-- Name: up_permissions_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_permissions_documents_idx ON public.up_permissions USING btree (document_id, locale, published_at);


--
-- Name: up_permissions_role_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_permissions_role_lnk_fk ON public.up_permissions_role_lnk USING btree (permission_id);


--
-- Name: up_permissions_role_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_permissions_role_lnk_ifk ON public.up_permissions_role_lnk USING btree (role_id);


--
-- Name: up_permissions_role_lnk_oifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_permissions_role_lnk_oifk ON public.up_permissions_role_lnk USING btree (permission_ord);


--
-- Name: up_permissions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_permissions_updated_by_id_fk ON public.up_permissions USING btree (updated_by_id);


--
-- Name: up_roles_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_roles_created_by_id_fk ON public.up_roles USING btree (created_by_id);


--
-- Name: up_roles_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_roles_documents_idx ON public.up_roles USING btree (document_id, locale, published_at);


--
-- Name: up_roles_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_roles_updated_by_id_fk ON public.up_roles USING btree (updated_by_id);


--
-- Name: up_users_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_users_created_by_id_fk ON public.up_users USING btree (created_by_id);


--
-- Name: up_users_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_users_documents_idx ON public.up_users USING btree (document_id, locale, published_at);


--
-- Name: up_users_role_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_users_role_lnk_fk ON public.up_users_role_lnk USING btree (user_id);


--
-- Name: up_users_role_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_users_role_lnk_ifk ON public.up_users_role_lnk USING btree (role_id);


--
-- Name: up_users_role_lnk_oifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_users_role_lnk_oifk ON public.up_users_role_lnk USING btree (user_ord);


--
-- Name: up_users_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX up_users_updated_by_id_fk ON public.up_users USING btree (updated_by_id);


--
-- Name: upload_files_created_at_index; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_files_created_at_index ON public.files USING btree (created_at);


--
-- Name: upload_files_ext_index; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_files_ext_index ON public.files USING btree (ext);


--
-- Name: upload_files_folder_path_index; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_files_folder_path_index ON public.files USING btree (folder_path);


--
-- Name: upload_files_name_index; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_files_name_index ON public.files USING btree (name);


--
-- Name: upload_files_size_index; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_files_size_index ON public.files USING btree (size);


--
-- Name: upload_files_updated_at_index; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_files_updated_at_index ON public.files USING btree (updated_at);


--
-- Name: upload_folders_created_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_folders_created_by_id_fk ON public.upload_folders USING btree (created_by_id);


--
-- Name: upload_folders_documents_idx; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_folders_documents_idx ON public.upload_folders USING btree (document_id, locale, published_at);


--
-- Name: upload_folders_parent_lnk_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_folders_parent_lnk_fk ON public.upload_folders_parent_lnk USING btree (folder_id);


--
-- Name: upload_folders_parent_lnk_ifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_folders_parent_lnk_ifk ON public.upload_folders_parent_lnk USING btree (inv_folder_id);


--
-- Name: upload_folders_parent_lnk_oifk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_folders_parent_lnk_oifk ON public.upload_folders_parent_lnk USING btree (folder_ord);


--
-- Name: upload_folders_updated_by_id_fk; Type: INDEX; Schema: public; Owner: momtaz_user
--

CREATE INDEX upload_folders_updated_by_id_fk ON public.upload_folders USING btree (updated_by_id);


--
-- Name: admin_permissions admin_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_permissions
    ADD CONSTRAINT admin_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_fk FOREIGN KEY (permission_id) REFERENCES public.admin_permissions(id) ON DELETE CASCADE;


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_ifk FOREIGN KEY (role_id) REFERENCES public.admin_roles(id) ON DELETE CASCADE;


--
-- Name: admin_permissions admin_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_permissions
    ADD CONSTRAINT admin_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_roles admin_roles_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_roles
    ADD CONSTRAINT admin_roles_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_roles admin_roles_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_roles
    ADD CONSTRAINT admin_roles_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_users admin_users_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_users
    ADD CONSTRAINT admin_users_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_fk FOREIGN KEY (user_id) REFERENCES public.admin_users(id) ON DELETE CASCADE;


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_ifk FOREIGN KEY (role_id) REFERENCES public.admin_roles(id) ON DELETE CASCADE;


--
-- Name: admin_users admin_users_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.admin_users
    ADD CONSTRAINT admin_users_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: components_sections_company_logos_cmps components_sections_company_logos_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_company_logos_cmps
    ADD CONSTRAINT components_sections_company_logos_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_sections_company_logos(id) ON DELETE CASCADE;


--
-- Name: components_sections_domain_search_cmps components_sections_domain_search_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_domain_search_cmps
    ADD CONSTRAINT components_sections_domain_search_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_sections_domain_search(id) ON DELETE CASCADE;


--
-- Name: components_sections_enhanced_ctas_cmps components_sections_enhanced_ctas_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_enhanced_ctas_cmps
    ADD CONSTRAINT components_sections_enhanced_ctas_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_sections_enhanced_ctas(id) ON DELETE CASCADE;


--
-- Name: components_sections_google_workspace_cmps components_sections_google_workspace_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_google_workspace_cmps
    ADD CONSTRAINT components_sections_google_workspace_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_sections_google_workspace(id) ON DELETE CASCADE;


--
-- Name: components_sections_hero_sections_cmps components_sections_hero_sections_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_hero_sections_cmps
    ADD CONSTRAINT components_sections_hero_sections_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_sections_hero_sections(id) ON DELETE CASCADE;


--
-- Name: components_sections_pricing_sections_cmps components_sections_pricing_sections_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_pricing_sections_cmps
    ADD CONSTRAINT components_sections_pricing_sections_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_sections_pricing_sections(id) ON DELETE CASCADE;


--
-- Name: components_sections_services_sections_cmps components_sections_services_sections_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_services_sections_cmps
    ADD CONSTRAINT components_sections_services_sections_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_sections_services_sections(id) ON DELETE CASCADE;


--
-- Name: components_sections_testimonials_cmps components_sections_testimonials_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_testimonials_cmps
    ADD CONSTRAINT components_sections_testimonials_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_sections_testimonials(id) ON DELETE CASCADE;


--
-- Name: components_sections_why_choose_us_cmps components_sections_why_choose_us_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_sections_why_choose_us_cmps
    ADD CONSTRAINT components_sections_why_choose_us_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_sections_why_choose_us(id) ON DELETE CASCADE;


--
-- Name: components_shared_final_ctas_cmps components_shared_final_ctas_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_final_ctas_cmps
    ADD CONSTRAINT components_shared_final_ctas_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_shared_final_ctas(id) ON DELETE CASCADE;


--
-- Name: components_shared_pricing_plans_cmps components_shared_pricing_plans_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_pricing_plans_cmps
    ADD CONSTRAINT components_shared_pricing_plans_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_shared_pricing_plans(id) ON DELETE CASCADE;


--
-- Name: components_shared_social_proofs_cmps components_shared_social_proofs_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_social_proofs_cmps
    ADD CONSTRAINT components_shared_social_proofs_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_shared_social_proofs(id) ON DELETE CASCADE;


--
-- Name: components_shared_stats_sections_cmps components_shared_stats_sections_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_stats_sections_cmps
    ADD CONSTRAINT components_shared_stats_sections_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_shared_stats_sections(id) ON DELETE CASCADE;


--
-- Name: components_shared_testimonials_cmps components_shared_testimonials_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.components_shared_testimonials_cmps
    ADD CONSTRAINT components_shared_testimonials_entity_fk FOREIGN KEY (entity_id) REFERENCES public.components_shared_testimonials(id) ON DELETE CASCADE;


--
-- Name: files files_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT files_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: files_folder_lnk files_folder_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_fk FOREIGN KEY (file_id) REFERENCES public.files(id) ON DELETE CASCADE;


--
-- Name: files_folder_lnk files_folder_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_ifk FOREIGN KEY (folder_id) REFERENCES public.upload_folders(id) ON DELETE CASCADE;


--
-- Name: files_related_mph files_related_mph_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files_related_mph
    ADD CONSTRAINT files_related_mph_fk FOREIGN KEY (file_id) REFERENCES public.files(id) ON DELETE CASCADE;


--
-- Name: files files_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT files_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: homepages homepages_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.homepages
    ADD CONSTRAINT homepages_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: homepages_cmps homepages_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.homepages_cmps
    ADD CONSTRAINT homepages_entity_fk FOREIGN KEY (entity_id) REFERENCES public.homepages(id) ON DELETE CASCADE;


--
-- Name: homepages homepages_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.homepages
    ADD CONSTRAINT homepages_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: i18n_locale i18n_locale_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.i18n_locale
    ADD CONSTRAINT i18n_locale_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: i18n_locale i18n_locale_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.i18n_locale
    ADD CONSTRAINT i18n_locale_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_token_permissions strapi_api_token_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_token_permissions
    ADD CONSTRAINT strapi_api_token_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_fk FOREIGN KEY (api_token_permission_id) REFERENCES public.strapi_api_token_permissions(id) ON DELETE CASCADE;


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_ifk FOREIGN KEY (api_token_id) REFERENCES public.strapi_api_tokens(id) ON DELETE CASCADE;


--
-- Name: strapi_api_token_permissions strapi_api_token_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_token_permissions
    ADD CONSTRAINT strapi_api_token_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_tokens strapi_api_tokens_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_tokens
    ADD CONSTRAINT strapi_api_tokens_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_tokens strapi_api_tokens_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_api_tokens
    ADD CONSTRAINT strapi_api_tokens_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_history_versions strapi_history_versions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_history_versions
    ADD CONSTRAINT strapi_history_versions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_release_actions strapi_release_actions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_release_actions
    ADD CONSTRAINT strapi_release_actions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_fk FOREIGN KEY (release_action_id) REFERENCES public.strapi_release_actions(id) ON DELETE CASCADE;


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_ifk FOREIGN KEY (release_id) REFERENCES public.strapi_releases(id) ON DELETE CASCADE;


--
-- Name: strapi_release_actions strapi_release_actions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_release_actions
    ADD CONSTRAINT strapi_release_actions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_releases strapi_releases_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_releases
    ADD CONSTRAINT strapi_releases_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_releases strapi_releases_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_releases
    ADD CONSTRAINT strapi_releases_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_token_permissions strapi_transfer_token_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions
    ADD CONSTRAINT strapi_transfer_token_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_fk FOREIGN KEY (transfer_token_permission_id) REFERENCES public.strapi_transfer_token_permissions(id) ON DELETE CASCADE;


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_ifk FOREIGN KEY (transfer_token_id) REFERENCES public.strapi_transfer_tokens(id) ON DELETE CASCADE;


--
-- Name: strapi_transfer_token_permissions strapi_transfer_token_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions
    ADD CONSTRAINT strapi_transfer_token_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_tokens strapi_transfer_tokens_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_tokens
    ADD CONSTRAINT strapi_transfer_tokens_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_tokens strapi_transfer_tokens_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_transfer_tokens
    ADD CONSTRAINT strapi_transfer_tokens_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows strapi_workflows_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows
    ADD CONSTRAINT strapi_workflows_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_fk FOREIGN KEY (workflow_id) REFERENCES public.strapi_workflows(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_ifk FOREIGN KEY (workflow_stage_id) REFERENCES public.strapi_workflows_stages(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages strapi_workflows_stages_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages
    ADD CONSTRAINT strapi_workflows_stages_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_fk FOREIGN KEY (workflow_stage_id) REFERENCES public.strapi_workflows_stages(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_ifk FOREIGN KEY (permission_id) REFERENCES public.admin_permissions(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages strapi_workflows_stages_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages
    ADD CONSTRAINT strapi_workflows_stages_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_fk FOREIGN KEY (workflow_stage_id) REFERENCES public.strapi_workflows_stages(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_ifk FOREIGN KEY (workflow_id) REFERENCES public.strapi_workflows(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows strapi_workflows_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.strapi_workflows
    ADD CONSTRAINT strapi_workflows_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_permissions up_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_permissions
    ADD CONSTRAINT up_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_fk FOREIGN KEY (permission_id) REFERENCES public.up_permissions(id) ON DELETE CASCADE;


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_ifk FOREIGN KEY (role_id) REFERENCES public.up_roles(id) ON DELETE CASCADE;


--
-- Name: up_permissions up_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_permissions
    ADD CONSTRAINT up_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_roles up_roles_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_roles
    ADD CONSTRAINT up_roles_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_roles up_roles_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_roles
    ADD CONSTRAINT up_roles_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_users up_users_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_users
    ADD CONSTRAINT up_users_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_users_role_lnk up_users_role_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_fk FOREIGN KEY (user_id) REFERENCES public.up_users(id) ON DELETE CASCADE;


--
-- Name: up_users_role_lnk up_users_role_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_ifk FOREIGN KEY (role_id) REFERENCES public.up_roles(id) ON DELETE CASCADE;


--
-- Name: up_users up_users_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.up_users
    ADD CONSTRAINT up_users_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: upload_folders upload_folders_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders
    ADD CONSTRAINT upload_folders_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_fk FOREIGN KEY (folder_id) REFERENCES public.upload_folders(id) ON DELETE CASCADE;


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_ifk FOREIGN KEY (inv_folder_id) REFERENCES public.upload_folders(id) ON DELETE CASCADE;


--
-- Name: upload_folders upload_folders_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: momtaz_user
--

ALTER TABLE ONLY public.upload_folders
    ADD CONSTRAINT upload_folders_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

