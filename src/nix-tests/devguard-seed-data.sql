-- Loaded after the migrations ran, so data that migrations backfill for existing rows has to be part of this file.
-- Only add what the documentation tests need: a full dump breaks with every schema change and overwrites
-- the migration state of the database.

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

COPY public.organizations (id, created_at, updated_at, name, contact_phone_number, number_of_employees, country, industry, critical_infrastructure, iso27001, nist, grundschutz, slug, description, is_public, config_files, language, external_entity_provider_id, shares_vuln_information) FROM stdin;
17418ef5-e031-44d9-b886-94410e0fe365	2026-11-18 14:21:26.174544+00	2026-11-18 14:21:26.174544+00	testorg	\N	\N	\N	\N	f	f	f	f	testorg		f	null		\N	f
\.

COPY public.projects (id, created_at, updated_at, name, organization_id, slug, description, is_public, parent_id, type, repository_id, repository_name, config_files, external_entity_id, external_entity_provider_id, avatar, external_entity_parent_id, state) FROM stdin;
2cd89a74-819c-4b20-9e53-4144fe7c708f	2026-11-18 14:21:41.443159+00	2026-11-18 14:21:41.443159+00	testgroup	17418ef5-e031-44d9-b886-94410e0fe365	testgroup		f	\N	default	\N	\N	null	\N	\N	\N	\N	active
\.

COPY public.assets (id, created_at, updated_at, name, slug, project_id, description, type, importance, confidentiality_requirement, integrity_requirement, availability_requirement, repository_id, repository_name, last_secret_scan, last_sast_scan, last_sca_scan, last_iac_scan, last_container_scan, last_dast_scan, signing_pub_key, config_files, webhook_secret, external_entity_id, external_entity_provider_id, repository_provider, avatar, metadata, is_public, shares_information, state, modified_attack_vector, modified_attack_complexity, modified_privileges_required, modified_scope, modified_user_interaction, modified_confidentiality, modified_integrity, modified_availability) FROM stdin;
66006578-a562-4196-b0f3-ad175c2a243e	2026-11-18 14:21:45.25474+00	2026-11-18 14:21:45.25474+00	testrepo	testrepo	2cd89a74-819c-4b20-9e53-4144fe7c708f			1	medium	medium	medium	\N	\N	\N	\N	\N	\N	\N	\N	\N	null	ffbda64c-4b33-4e90-82e3-669293be63dd	\N	\N	github	\N	null	f	f	active	X	X	X	X	X	X	X	X
\.

COPY public.access_tokens (created_at, user_id, pub_key, description, id, fingerprint, last_used_at, scopes, expiry_date, bearer_token_hash, org_id, project_id, asset_id) FROM stdin;
2026-11-18 14:22:07.539453+00	\N	33a60f9716a51b9b8527590c795c1e2ed6fdd100a442b9e764a50bb484531f4e741abab8c57e5ac6c161e5b17c8456158c9c0183c26f25ef1656f678db96b40d		01e999f2-b4fd-4039-8025-d017dfef27c4	fdf961aeab1c1512a0d2efbfd9909e40099010ea93707d842cb40875b7e90516	\N	scan manage	2027-11-17 23:00:00+00	\N	\N	\N	66006578-a562-4196-b0f3-ad175c2a243e
\.

COPY public.casbin_rule (id, ptype, v0, v1, v2, v3, v4, v5) FROM stdin;
1	g	user::69018b75-87a4-4f2d-8535-1ee28e660c07	role::owner	domain::17418ef5-e031-44d9-b886-94410e0fe365			
2	g	role::owner	role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365			
3	g	role::admin	role::member	domain::17418ef5-e031-44d9-b886-94410e0fe365			
4	p	role::owner	domain::17418ef5-e031-44d9-b886-94410e0fe365	obj::organization	act::delete		
5	p	role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	obj::organization	act::update		
6	p	role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	obj::project	act::create		
7	p	role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	obj::project	act::read		
8	p	role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	obj::project	act::update		
9	p	role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	obj::project	act::delete		
10	p	role::member	domain::17418ef5-e031-44d9-b886-94410e0fe365	obj::organization	act::read		
23	g	role::admin	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365			
24	g	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::member	domain::17418ef5-e031-44d9-b886-94410e0fe365			
25	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::user	act::create		
26	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::user	act::delete		
27	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::user	act::update		
28	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::asset	act::create		
29	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::asset	act::delete		
30	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::asset	act::update		
31	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::project	act::delete		
32	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::project	act::update		
33	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::member	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::project	act::read		
34	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::member	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::asset	act::read		
35	g	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::admin	asset::66006578-a562-4196-b0f3-ad175c2a243e|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365			
36	g	asset::66006578-a562-4196-b0f3-ad175c2a243e|role::admin	asset::66006578-a562-4196-b0f3-ad175c2a243e|role::member	domain::17418ef5-e031-44d9-b886-94410e0fe365			
37	p	asset::66006578-a562-4196-b0f3-ad175c2a243e|role::member	domain::17418ef5-e031-44d9-b886-94410e0fe365	asset::66006578-a562-4196-b0f3-ad175c2a243e|obj::asset	act::read		
38	p	asset::66006578-a562-4196-b0f3-ad175c2a243e|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	asset::66006578-a562-4196-b0f3-ad175c2a243e|obj::asset	act::read		
39	p	asset::66006578-a562-4196-b0f3-ad175c2a243e|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	asset::66006578-a562-4196-b0f3-ad175c2a243e|obj::asset	act::update		
40	p	asset::66006578-a562-4196-b0f3-ad175c2a243e|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365	asset::66006578-a562-4196-b0f3-ad175c2a243e|obj::asset	act::delete		
41	g	user::69018b75-87a4-4f2d-8535-1ee28e660c07	asset::66006578-a562-4196-b0f3-ad175c2a243e|role::admin	domain::17418ef5-e031-44d9-b886-94410e0fe365			
42	p	role::member	domain::17418ef5-e031-44d9-b886-94410e0fe365	obj::organization	act::write		
43	p	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|role::member	domain::17418ef5-e031-44d9-b886-94410e0fe365	project::2cd89a74-819c-4b20-9e53-4144fe7c708f|obj::project	act::write		
44	p	asset::66006578-a562-4196-b0f3-ad175c2a243e|role::member	domain::17418ef5-e031-44d9-b886-94410e0fe365	asset::66006578-a562-4196-b0f3-ad175c2a243e|obj::asset	act::write		
\.

INSERT INTO public.components (id, component_type) VALUES
    ('DEFAULT', 'library'),
    ('sbom:DEFAULT', 'library'),
    ('ROOT', '')
ON CONFLICT (id) DO NOTHING;

SELECT pg_catalog.setval('public.casbin_rule_id_seq', 44, true);
