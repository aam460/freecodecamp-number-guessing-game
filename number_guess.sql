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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (189, 62, 406);
INSERT INTO public.games VALUES (190, 62, 122);
INSERT INTO public.games VALUES (191, 63, 291);
INSERT INTO public.games VALUES (192, 63, 497);
INSERT INTO public.games VALUES (193, 62, 750);
INSERT INTO public.games VALUES (194, 62, 463);
INSERT INTO public.games VALUES (195, 62, 785);
INSERT INTO public.games VALUES (196, 64, 674);
INSERT INTO public.games VALUES (197, 64, 36);
INSERT INTO public.games VALUES (198, 65, 298);
INSERT INTO public.games VALUES (199, 65, 558);
INSERT INTO public.games VALUES (200, 64, 650);
INSERT INTO public.games VALUES (201, 64, 639);
INSERT INTO public.games VALUES (202, 64, 153);
INSERT INTO public.games VALUES (203, 66, 63);
INSERT INTO public.games VALUES (204, 66, 704);
INSERT INTO public.games VALUES (205, 67, 346);
INSERT INTO public.games VALUES (206, 67, 666);
INSERT INTO public.games VALUES (207, 66, 143);
INSERT INTO public.games VALUES (208, 66, 330);
INSERT INTO public.games VALUES (209, 66, 878);
INSERT INTO public.games VALUES (210, 68, 523);
INSERT INTO public.games VALUES (211, 68, 339);
INSERT INTO public.games VALUES (212, 69, 870);
INSERT INTO public.games VALUES (213, 69, 482);
INSERT INTO public.games VALUES (214, 68, 206);
INSERT INTO public.games VALUES (215, 68, 718);
INSERT INTO public.games VALUES (216, 68, 428);
INSERT INTO public.games VALUES (217, 70, 962);
INSERT INTO public.games VALUES (218, 70, 37);
INSERT INTO public.games VALUES (219, 71, 880);
INSERT INTO public.games VALUES (220, 71, 720);
INSERT INTO public.games VALUES (221, 70, 652);
INSERT INTO public.games VALUES (222, 70, 619);
INSERT INTO public.games VALUES (223, 70, 412);
INSERT INTO public.games VALUES (224, 72, 985);
INSERT INTO public.games VALUES (225, 72, 743);
INSERT INTO public.games VALUES (226, 73, 661);
INSERT INTO public.games VALUES (227, 73, 804);
INSERT INTO public.games VALUES (228, 72, 396);
INSERT INTO public.games VALUES (229, 72, 634);
INSERT INTO public.games VALUES (230, 72, 105);
INSERT INTO public.games VALUES (231, 74, 880);
INSERT INTO public.games VALUES (232, 74, 306);
INSERT INTO public.games VALUES (233, 75, 164);
INSERT INTO public.games VALUES (234, 75, 227);
INSERT INTO public.games VALUES (235, 74, 395);
INSERT INTO public.games VALUES (236, 74, 869);
INSERT INTO public.games VALUES (237, 74, 309);
INSERT INTO public.games VALUES (238, 76, 183);
INSERT INTO public.games VALUES (239, 76, 14);
INSERT INTO public.games VALUES (240, 77, 872);
INSERT INTO public.games VALUES (241, 77, 138);
INSERT INTO public.games VALUES (242, 76, 876);
INSERT INTO public.games VALUES (243, 76, 987);
INSERT INTO public.games VALUES (244, 76, 734);
INSERT INTO public.games VALUES (245, 78, 124);
INSERT INTO public.games VALUES (246, 78, 883);
INSERT INTO public.games VALUES (247, 79, 625);
INSERT INTO public.games VALUES (248, 79, 60);
INSERT INTO public.games VALUES (249, 78, 436);
INSERT INTO public.games VALUES (250, 78, 872);
INSERT INTO public.games VALUES (251, 78, 240);
INSERT INTO public.games VALUES (252, 80, 583);
INSERT INTO public.games VALUES (253, 80, 222);
INSERT INTO public.games VALUES (254, 81, 846);
INSERT INTO public.games VALUES (255, 81, 37);
INSERT INTO public.games VALUES (256, 80, 594);
INSERT INTO public.games VALUES (257, 80, 399);
INSERT INTO public.games VALUES (258, 80, 94);
INSERT INTO public.games VALUES (259, 82, 607);
INSERT INTO public.games VALUES (260, 82, 293);
INSERT INTO public.games VALUES (261, 83, 740);
INSERT INTO public.games VALUES (262, 83, 540);
INSERT INTO public.games VALUES (263, 82, 304);
INSERT INTO public.games VALUES (264, 82, 255);
INSERT INTO public.games VALUES (265, 82, 346);
INSERT INTO public.games VALUES (266, 84, 69);
INSERT INTO public.games VALUES (267, 84, 900);
INSERT INTO public.games VALUES (268, 85, 219);
INSERT INTO public.games VALUES (269, 85, 630);
INSERT INTO public.games VALUES (270, 84, 794);
INSERT INTO public.games VALUES (271, 84, 357);
INSERT INTO public.games VALUES (272, 84, 95);
INSERT INTO public.games VALUES (273, 86, 281);
INSERT INTO public.games VALUES (274, 86, 32);
INSERT INTO public.games VALUES (275, 87, 317);
INSERT INTO public.games VALUES (276, 87, 328);
INSERT INTO public.games VALUES (277, 86, 544);
INSERT INTO public.games VALUES (278, 86, 211);
INSERT INTO public.games VALUES (279, 86, 257);
INSERT INTO public.games VALUES (280, 88, 109);
INSERT INTO public.games VALUES (281, 88, 190);
INSERT INTO public.games VALUES (282, 89, 377);
INSERT INTO public.games VALUES (283, 89, 22);
INSERT INTO public.games VALUES (284, 88, 510);
INSERT INTO public.games VALUES (285, 88, 810);
INSERT INTO public.games VALUES (286, 88, 13);
INSERT INTO public.games VALUES (287, 90, 762);
INSERT INTO public.games VALUES (288, 90, 573);
INSERT INTO public.games VALUES (289, 91, 700);
INSERT INTO public.games VALUES (290, 91, 488);
INSERT INTO public.games VALUES (291, 90, 218);
INSERT INTO public.games VALUES (292, 90, 836);
INSERT INTO public.games VALUES (293, 90, 294);
INSERT INTO public.games VALUES (294, 92, 493);
INSERT INTO public.games VALUES (295, 92, 900);
INSERT INTO public.games VALUES (296, 93, 422);
INSERT INTO public.games VALUES (297, 93, 762);
INSERT INTO public.games VALUES (298, 92, 827);
INSERT INTO public.games VALUES (299, 92, 808);
INSERT INTO public.games VALUES (300, 92, 465);
INSERT INTO public.games VALUES (301, 94, 993);
INSERT INTO public.games VALUES (302, 94, 59);
INSERT INTO public.games VALUES (303, 95, 8);
INSERT INTO public.games VALUES (304, 95, 673);
INSERT INTO public.games VALUES (305, 94, 337);
INSERT INTO public.games VALUES (306, 94, 132);
INSERT INTO public.games VALUES (307, 94, 952);
INSERT INTO public.games VALUES (308, 96, 427);
INSERT INTO public.games VALUES (309, 96, 251);
INSERT INTO public.games VALUES (310, 97, 292);
INSERT INTO public.games VALUES (311, 97, 871);
INSERT INTO public.games VALUES (312, 96, 306);
INSERT INTO public.games VALUES (313, 96, 581);
INSERT INTO public.games VALUES (314, 96, 696);
INSERT INTO public.games VALUES (315, 98, 793);
INSERT INTO public.games VALUES (316, 98, 980);
INSERT INTO public.games VALUES (317, 99, 539);
INSERT INTO public.games VALUES (318, 99, 427);
INSERT INTO public.games VALUES (319, 98, 440);
INSERT INTO public.games VALUES (320, 98, 375);
INSERT INTO public.games VALUES (321, 98, 401);
INSERT INTO public.games VALUES (322, 100, 220);
INSERT INTO public.games VALUES (323, 100, 286);
INSERT INTO public.games VALUES (324, 101, 58);
INSERT INTO public.games VALUES (325, 101, 934);
INSERT INTO public.games VALUES (326, 100, 234);
INSERT INTO public.games VALUES (327, 100, 352);
INSERT INTO public.games VALUES (328, 100, 382);
INSERT INTO public.games VALUES (329, 102, 697);
INSERT INTO public.games VALUES (330, 102, 992);
INSERT INTO public.games VALUES (331, 103, 476);
INSERT INTO public.games VALUES (332, 103, 928);
INSERT INTO public.games VALUES (333, 102, 1000);
INSERT INTO public.games VALUES (334, 102, 614);
INSERT INTO public.games VALUES (335, 102, 400);
INSERT INTO public.games VALUES (336, 104, 757);
INSERT INTO public.games VALUES (337, 104, 303);
INSERT INTO public.games VALUES (338, 105, 644);
INSERT INTO public.games VALUES (339, 105, 176);
INSERT INTO public.games VALUES (340, 104, 833);
INSERT INTO public.games VALUES (341, 104, 7);
INSERT INTO public.games VALUES (342, 104, 832);
INSERT INTO public.games VALUES (343, 106, 328);
INSERT INTO public.games VALUES (344, 106, 65);
INSERT INTO public.games VALUES (345, 107, 408);
INSERT INTO public.games VALUES (346, 107, 542);
INSERT INTO public.games VALUES (347, 106, 143);
INSERT INTO public.games VALUES (348, 106, 826);
INSERT INTO public.games VALUES (349, 106, 955);
INSERT INTO public.games VALUES (350, 108, 911);
INSERT INTO public.games VALUES (351, 108, 249);
INSERT INTO public.games VALUES (352, 109, 839);
INSERT INTO public.games VALUES (353, 109, 544);
INSERT INTO public.games VALUES (354, 108, 229);
INSERT INTO public.games VALUES (355, 108, 324);
INSERT INTO public.games VALUES (356, 108, 973);
INSERT INTO public.games VALUES (357, 110, 706);
INSERT INTO public.games VALUES (358, 110, 305);
INSERT INTO public.games VALUES (359, 111, 295);
INSERT INTO public.games VALUES (360, 111, 495);
INSERT INTO public.games VALUES (361, 110, 83);
INSERT INTO public.games VALUES (362, 110, 249);
INSERT INTO public.games VALUES (363, 110, 300);
INSERT INTO public.games VALUES (364, 112, 48);
INSERT INTO public.games VALUES (365, 112, 292);
INSERT INTO public.games VALUES (366, 113, 802);
INSERT INTO public.games VALUES (367, 113, 213);
INSERT INTO public.games VALUES (368, 112, 899);
INSERT INTO public.games VALUES (369, 112, 108);
INSERT INTO public.games VALUES (370, 112, 282);
INSERT INTO public.games VALUES (371, 114, 392);
INSERT INTO public.games VALUES (372, 114, 517);
INSERT INTO public.games VALUES (373, 115, 768);
INSERT INTO public.games VALUES (374, 115, 187);
INSERT INTO public.games VALUES (375, 114, 891);
INSERT INTO public.games VALUES (376, 114, 732);
INSERT INTO public.games VALUES (377, 114, 321);
INSERT INTO public.games VALUES (378, 116, 86);
INSERT INTO public.games VALUES (379, 116, 44);
INSERT INTO public.games VALUES (380, 117, 657);
INSERT INTO public.games VALUES (381, 117, 128);
INSERT INTO public.games VALUES (382, 116, 279);
INSERT INTO public.games VALUES (383, 116, 63);
INSERT INTO public.games VALUES (384, 116, 353);
INSERT INTO public.games VALUES (385, 118, 59);
INSERT INTO public.games VALUES (386, 118, 353);
INSERT INTO public.games VALUES (387, 119, 47);
INSERT INTO public.games VALUES (388, 119, 703);
INSERT INTO public.games VALUES (389, 118, 766);
INSERT INTO public.games VALUES (390, 118, 333);
INSERT INTO public.games VALUES (391, 118, 970);
INSERT INTO public.games VALUES (392, 120, 493);
INSERT INTO public.games VALUES (393, 120, 908);
INSERT INTO public.games VALUES (394, 121, 788);
INSERT INTO public.games VALUES (395, 121, 909);
INSERT INTO public.games VALUES (396, 120, 162);
INSERT INTO public.games VALUES (397, 120, 317);
INSERT INTO public.games VALUES (398, 120, 197);
INSERT INTO public.games VALUES (399, 123, 413);
INSERT INTO public.games VALUES (400, 123, 746);
INSERT INTO public.games VALUES (401, 124, 232);
INSERT INTO public.games VALUES (402, 124, 816);
INSERT INTO public.games VALUES (403, 123, 416);
INSERT INTO public.games VALUES (404, 123, 999);
INSERT INTO public.games VALUES (405, 123, 80);
INSERT INTO public.games VALUES (406, 125, 143);
INSERT INTO public.games VALUES (407, 125, 816);
INSERT INTO public.games VALUES (408, 126, 653);
INSERT INTO public.games VALUES (409, 126, 752);
INSERT INTO public.games VALUES (410, 125, 175);
INSERT INTO public.games VALUES (411, 125, 403);
INSERT INTO public.games VALUES (412, 125, 768);
INSERT INTO public.games VALUES (413, 127, 625);
INSERT INTO public.games VALUES (414, 127, 465);
INSERT INTO public.games VALUES (415, 128, 500);
INSERT INTO public.games VALUES (416, 128, 784);
INSERT INTO public.games VALUES (417, 127, 38);
INSERT INTO public.games VALUES (418, 127, 859);
INSERT INTO public.games VALUES (419, 127, 703);
INSERT INTO public.games VALUES (420, 129, 750);
INSERT INTO public.games VALUES (421, 129, 451);
INSERT INTO public.games VALUES (422, 130, 471);
INSERT INTO public.games VALUES (423, 130, 388);
INSERT INTO public.games VALUES (424, 129, 124);
INSERT INTO public.games VALUES (425, 129, 103);
INSERT INTO public.games VALUES (426, 129, 529);
INSERT INTO public.games VALUES (427, 131, 860);
INSERT INTO public.games VALUES (428, 131, 783);
INSERT INTO public.games VALUES (429, 132, 460);
INSERT INTO public.games VALUES (430, 132, 373);
INSERT INTO public.games VALUES (431, 131, 209);
INSERT INTO public.games VALUES (432, 131, 497);
INSERT INTO public.games VALUES (433, 131, 24);
INSERT INTO public.games VALUES (434, 133, 211);
INSERT INTO public.games VALUES (435, 133, 344);
INSERT INTO public.games VALUES (436, 134, 524);
INSERT INTO public.games VALUES (437, 134, 344);
INSERT INTO public.games VALUES (438, 133, 719);
INSERT INTO public.games VALUES (439, 133, 555);
INSERT INTO public.games VALUES (440, 133, 12);
INSERT INTO public.games VALUES (441, 135, 484);
INSERT INTO public.games VALUES (442, 135, 137);
INSERT INTO public.games VALUES (443, 136, 723);
INSERT INTO public.games VALUES (444, 136, 987);
INSERT INTO public.games VALUES (445, 135, 665);
INSERT INTO public.games VALUES (446, 135, 603);
INSERT INTO public.games VALUES (447, 135, 268);
INSERT INTO public.games VALUES (448, 137, 389);
INSERT INTO public.games VALUES (449, 137, 6);
INSERT INTO public.games VALUES (450, 138, 89);
INSERT INTO public.games VALUES (451, 138, 889);
INSERT INTO public.games VALUES (452, 137, 254);
INSERT INTO public.games VALUES (453, 137, 380);
INSERT INTO public.games VALUES (454, 137, 810);
INSERT INTO public.games VALUES (455, 139, 256);
INSERT INTO public.games VALUES (456, 139, 81);
INSERT INTO public.games VALUES (457, 140, 140);
INSERT INTO public.games VALUES (458, 140, 866);
INSERT INTO public.games VALUES (459, 139, 159);
INSERT INTO public.games VALUES (460, 139, 967);
INSERT INTO public.games VALUES (461, 139, 228);
INSERT INTO public.games VALUES (462, 141, 839);
INSERT INTO public.games VALUES (463, 141, 34);
INSERT INTO public.games VALUES (464, 142, 345);
INSERT INTO public.games VALUES (465, 142, 491);
INSERT INTO public.games VALUES (466, 141, 289);
INSERT INTO public.games VALUES (467, 141, 347);
INSERT INTO public.games VALUES (468, 141, 495);
INSERT INTO public.games VALUES (469, 143, 620);
INSERT INTO public.games VALUES (470, 143, 448);
INSERT INTO public.games VALUES (471, 144, 225);
INSERT INTO public.games VALUES (472, 144, 845);
INSERT INTO public.games VALUES (473, 143, 533);
INSERT INTO public.games VALUES (474, 143, 818);
INSERT INTO public.games VALUES (475, 143, 613);
INSERT INTO public.games VALUES (476, 145, 850);
INSERT INTO public.games VALUES (477, 145, 889);
INSERT INTO public.games VALUES (478, 146, 109);
INSERT INTO public.games VALUES (479, 146, 665);
INSERT INTO public.games VALUES (480, 145, 168);
INSERT INTO public.games VALUES (481, 145, 240);
INSERT INTO public.games VALUES (482, 145, 20);
INSERT INTO public.games VALUES (483, 147, 664);
INSERT INTO public.games VALUES (484, 147, 572);
INSERT INTO public.games VALUES (485, 148, 199);
INSERT INTO public.games VALUES (486, 148, 263);
INSERT INTO public.games VALUES (487, 147, 376);
INSERT INTO public.games VALUES (488, 147, 621);
INSERT INTO public.games VALUES (489, 147, 698);
INSERT INTO public.games VALUES (490, 149, 266);
INSERT INTO public.games VALUES (491, 149, 813);
INSERT INTO public.games VALUES (492, 150, 521);
INSERT INTO public.games VALUES (493, 150, 743);
INSERT INTO public.games VALUES (494, 149, 370);
INSERT INTO public.games VALUES (495, 149, 109);
INSERT INTO public.games VALUES (496, 149, 83);
INSERT INTO public.games VALUES (497, 151, 910);
INSERT INTO public.games VALUES (498, 151, 614);
INSERT INTO public.games VALUES (499, 152, 926);
INSERT INTO public.games VALUES (500, 152, 287);
INSERT INTO public.games VALUES (501, 151, 847);
INSERT INTO public.games VALUES (502, 151, 473);
INSERT INTO public.games VALUES (503, 151, 236);
INSERT INTO public.games VALUES (504, 153, 359);
INSERT INTO public.games VALUES (505, 153, 447);
INSERT INTO public.games VALUES (506, 154, 526);
INSERT INTO public.games VALUES (507, 154, 815);
INSERT INTO public.games VALUES (508, 153, 47);
INSERT INTO public.games VALUES (509, 153, 991);
INSERT INTO public.games VALUES (510, 153, 510);
INSERT INTO public.games VALUES (511, 155, 718);
INSERT INTO public.games VALUES (512, 155, 807);
INSERT INTO public.games VALUES (513, 156, 602);
INSERT INTO public.games VALUES (514, 156, 819);
INSERT INTO public.games VALUES (515, 155, 776);
INSERT INTO public.games VALUES (516, 155, 799);
INSERT INTO public.games VALUES (517, 155, 849);
INSERT INTO public.games VALUES (518, 157, 526);
INSERT INTO public.games VALUES (519, 157, 111);
INSERT INTO public.games VALUES (520, 158, 646);
INSERT INTO public.games VALUES (521, 158, 717);
INSERT INTO public.games VALUES (522, 157, 679);
INSERT INTO public.games VALUES (523, 157, 536);
INSERT INTO public.games VALUES (524, 157, 741);
INSERT INTO public.games VALUES (525, 159, 677);
INSERT INTO public.games VALUES (526, 159, 933);
INSERT INTO public.games VALUES (527, 160, 328);
INSERT INTO public.games VALUES (528, 160, 810);
INSERT INTO public.games VALUES (529, 159, 541);
INSERT INTO public.games VALUES (530, 159, 639);
INSERT INTO public.games VALUES (531, 159, 601);
INSERT INTO public.games VALUES (532, 161, 212);
INSERT INTO public.games VALUES (533, 161, 598);
INSERT INTO public.games VALUES (534, 162, 29);
INSERT INTO public.games VALUES (535, 162, 475);
INSERT INTO public.games VALUES (536, 161, 860);
INSERT INTO public.games VALUES (537, 161, 203);
INSERT INTO public.games VALUES (538, 161, 496);
INSERT INTO public.games VALUES (539, 163, 818);
INSERT INTO public.games VALUES (540, 163, 305);
INSERT INTO public.games VALUES (541, 164, 874);
INSERT INTO public.games VALUES (542, 164, 582);
INSERT INTO public.games VALUES (543, 163, 410);
INSERT INTO public.games VALUES (544, 163, 524);
INSERT INTO public.games VALUES (545, 163, 935);
INSERT INTO public.games VALUES (546, 165, 222);
INSERT INTO public.games VALUES (547, 165, 546);
INSERT INTO public.games VALUES (548, 166, 653);
INSERT INTO public.games VALUES (549, 166, 787);
INSERT INTO public.games VALUES (550, 165, 90);
INSERT INTO public.games VALUES (551, 165, 805);
INSERT INTO public.games VALUES (552, 165, 99);
INSERT INTO public.games VALUES (553, 122, 14);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (62, 'user_1781185017150');
INSERT INTO public.users VALUES (63, 'user_1781185017149');
INSERT INTO public.users VALUES (64, 'user_1781185033803');
INSERT INTO public.users VALUES (65, 'user_1781185033802');
INSERT INTO public.users VALUES (66, 'user_1781185044070');
INSERT INTO public.users VALUES (67, 'user_1781185044069');
INSERT INTO public.users VALUES (68, 'user_1781185129980');
INSERT INTO public.users VALUES (69, 'user_1781185129979');
INSERT INTO public.users VALUES (70, 'user_1781185187149');
INSERT INTO public.users VALUES (71, 'user_1781185187148');
INSERT INTO public.users VALUES (72, 'user_1781185194568');
INSERT INTO public.users VALUES (73, 'user_1781185194567');
INSERT INTO public.users VALUES (74, 'user_1781185237060');
INSERT INTO public.users VALUES (75, 'user_1781185237059');
INSERT INTO public.users VALUES (76, 'user_1781185257687');
INSERT INTO public.users VALUES (77, 'user_1781185257686');
INSERT INTO public.users VALUES (78, 'user_1781185295646');
INSERT INTO public.users VALUES (79, 'user_1781185295645');
INSERT INTO public.users VALUES (80, 'user_1781185303504');
INSERT INTO public.users VALUES (81, 'user_1781185303503');
INSERT INTO public.users VALUES (82, 'user_1781185386222');
INSERT INTO public.users VALUES (83, 'user_1781185386221');
INSERT INTO public.users VALUES (84, 'user_1781185400000');
INSERT INTO public.users VALUES (85, 'user_1781185399999');
INSERT INTO public.users VALUES (86, 'user_1781185408000');
INSERT INTO public.users VALUES (87, 'user_1781185407999');
INSERT INTO public.users VALUES (88, 'user_1781185607847');
INSERT INTO public.users VALUES (89, 'user_1781185607846');
INSERT INTO public.users VALUES (90, 'user_1781185637598');
INSERT INTO public.users VALUES (91, 'user_1781185637597');
INSERT INTO public.users VALUES (92, 'user_1781185768034');
INSERT INTO public.users VALUES (93, 'user_1781185768033');
INSERT INTO public.users VALUES (94, 'user_1781185774664');
INSERT INTO public.users VALUES (95, 'user_1781185774663');
INSERT INTO public.users VALUES (96, 'user_1781185781779');
INSERT INTO public.users VALUES (97, 'user_1781185781778');
INSERT INTO public.users VALUES (98, 'user_1781185794935');
INSERT INTO public.users VALUES (99, 'user_1781185794934');
INSERT INTO public.users VALUES (100, 'user_1781185852601');
INSERT INTO public.users VALUES (101, 'user_1781185852600');
INSERT INTO public.users VALUES (102, 'user_1781185908628');
INSERT INTO public.users VALUES (103, 'user_1781185908627');
INSERT INTO public.users VALUES (104, 'user_1781185921586');
INSERT INTO public.users VALUES (105, 'user_1781185921585');
INSERT INTO public.users VALUES (106, 'user_1781185935299');
INSERT INTO public.users VALUES (107, 'user_1781185935298');
INSERT INTO public.users VALUES (108, 'user_1781185946386');
INSERT INTO public.users VALUES (109, 'user_1781185946385');
INSERT INTO public.users VALUES (110, 'user_1781185993391');
INSERT INTO public.users VALUES (111, 'user_1781185993390');
INSERT INTO public.users VALUES (112, 'user_1781186128696');
INSERT INTO public.users VALUES (113, 'user_1781186128695');
INSERT INTO public.users VALUES (114, 'user_1781186159787');
INSERT INTO public.users VALUES (115, 'user_1781186159786');
INSERT INTO public.users VALUES (116, 'user_1781186196929');
INSERT INTO public.users VALUES (117, 'user_1781186196928');
INSERT INTO public.users VALUES (118, 'user_1781186212782');
INSERT INTO public.users VALUES (119, 'user_1781186212781');
INSERT INTO public.users VALUES (120, 'user_1781186220607');
INSERT INTO public.users VALUES (121, 'user_1781186220606');
INSERT INTO public.users VALUES (122, 'Hunter');
INSERT INTO public.users VALUES (123, 'user_1781186435794');
INSERT INTO public.users VALUES (124, 'user_1781186435793');
INSERT INTO public.users VALUES (125, 'user_1781186540962');
INSERT INTO public.users VALUES (126, 'user_1781186540961');
INSERT INTO public.users VALUES (127, 'user_1781187701357');
INSERT INTO public.users VALUES (128, 'user_1781187701356');
INSERT INTO public.users VALUES (129, 'user_1781187723260');
INSERT INTO public.users VALUES (130, 'user_1781187723259');
INSERT INTO public.users VALUES (131, 'user_1781187759010');
INSERT INTO public.users VALUES (132, 'user_1781187759009');
INSERT INTO public.users VALUES (133, 'user_1781187783432');
INSERT INTO public.users VALUES (134, 'user_1781187783431');
INSERT INTO public.users VALUES (135, 'user_1781187837881');
INSERT INTO public.users VALUES (136, 'user_1781187837880');
INSERT INTO public.users VALUES (137, 'user_1781187845784');
INSERT INTO public.users VALUES (138, 'user_1781187845783');
INSERT INTO public.users VALUES (139, 'user_1781187893879');
INSERT INTO public.users VALUES (140, 'user_1781187893878');
INSERT INTO public.users VALUES (141, 'user_1781187907500');
INSERT INTO public.users VALUES (142, 'user_1781187907499');
INSERT INTO public.users VALUES (143, 'user_1781187922718');
INSERT INTO public.users VALUES (144, 'user_1781187922717');
INSERT INTO public.users VALUES (145, 'user_1781187933187');
INSERT INTO public.users VALUES (146, 'user_1781187933186');
INSERT INTO public.users VALUES (147, 'user_1781187943092');
INSERT INTO public.users VALUES (148, 'user_1781187943091');
INSERT INTO public.users VALUES (149, 'user_1781187950989');
INSERT INTO public.users VALUES (150, 'user_1781187950988');
INSERT INTO public.users VALUES (151, 'user_1781188056491');
INSERT INTO public.users VALUES (152, 'user_1781188056490');
INSERT INTO public.users VALUES (153, 'user_1781188063016');
INSERT INTO public.users VALUES (154, 'user_1781188063015');
INSERT INTO public.users VALUES (155, 'user_1781188069703');
INSERT INTO public.users VALUES (156, 'user_1781188069702');
INSERT INTO public.users VALUES (157, 'user_1781188104314');
INSERT INTO public.users VALUES (158, 'user_1781188104313');
INSERT INTO public.users VALUES (159, 'user_1781188110666');
INSERT INTO public.users VALUES (160, 'user_1781188110665');
INSERT INTO public.users VALUES (161, 'user_1781188116387');
INSERT INTO public.users VALUES (162, 'user_1781188116386');
INSERT INTO public.users VALUES (163, 'user_1781188120961');
INSERT INTO public.users VALUES (164, 'user_1781188120960');
INSERT INTO public.users VALUES (165, 'user_1781188125190');
INSERT INTO public.users VALUES (166, 'user_1781188125189');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 553, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 166, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_name_key UNIQUE (username);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

