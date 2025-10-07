-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 12, 2024 at 07:46 AM
-- Server version: 10.11.9-MariaDB
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u149605981_tms_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `emails`
--

CREATE TABLE `emails` (
  `ID` int(10) NOT NULL,
  `GARDEN NAME` varchar(256) NOT NULL,
  `MAIL I'D` varchar(256) NOT NULL,
  `CONTACT NO` varchar(10) DEFAULT NULL,
  `CONTACT PERSON` varchar(256) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emails`
--

INSERT INTO `emails` (`ID`, `GARDEN NAME`, `MAIL I'D`, `CONTACT NO`, `CONTACT PERSON`) VALUES
(2, 'MADHOKULI', 'madhokuli@gmail.com', '', ''),
(3, 'ANANDABARICLONAL', 'sahariaashish@gmail.com,SAHARIAGROUPS@gmail.com,vishalkdesai5@gmail.com, guw.gautam@gmail.com,', '', ''),
(4, 'ANJALI', 'CHUNGIBARIE@gmail.com', '', ''),
(5, 'MELENGBARIE', 'anjanitea2020@gmail.com', '', ''),
(6, 'DERGAONGREEN', 'aniruddhateacompany@gmail.com', '', ''),
(7, 'KHATKHATI', 'anupamgogoiofficial@gmail.com', '', ''),
(8, 'AMBORSIA & AISHWINI', 'accounts@sumonibarie.com', '', ''),
(9, 'LEHARCHAI', 'assamgold.tsk@gmail.com', '', ''),
(10, 'Mritunjoy', 'athabariteaindustries@gmail.com', '', ''),
(11, 'PURBAPUR', 'auroteaco@gmail.com', '', ''),
(12, 'BUNDOOKMARA', 'bguptatea@gmail.com', '', ''),
(13, 'BHAGATPUR', 'bhagatpur.tulsi@gmail.com', '', ''),
(14, 'USRI', 'BUDHAMSAI@YAHOO.COM', '', ''),
(15, 'BAJALBARI', 'balajeetea@gmail.com', '', ''),
(16, 'AMARNATH', 'balijan_2003@hotmail.com', '', ''),
(17, 'Aenakhall & LUCKYNAGAR', 'BTTC1@rediffmail.com', '', ''),
(18, 'BIjulee', 'rajeshbawriglt@gmail.com', '', ''),
(20, 'Borholla', 'gautamberia2@gmail.com', '', ''),
(21, 'SIJUBARICLONAL', 'msbalajibeveragedib1@gmail.com', '', ''),
(22, 'COURIER', 'receivables@bluedart.com', '', ''),
(23, 'GHILAMARA', 'sales@meghatea.com,db@meghatea.com,ho@meghatea.com', '', ''),
(24, 'BAANSBAREE', 'bohagitea@gmail.com,vishalkdesai5@gmail.com, guw.gautam@gmail.com', '', ''),
(25, 'Dahingeahills', 'sltcjor@gmail.com', '', ''),
(26, 'DAHINGEABARIE', 'dahingeabarietea@gmail.com', '', ''),
(27, 'SINGRI', 'Bokaholasales@gmail.com', '', ''),
(28, 'KRISHNAJULI', '', '', ''),
(29, 'DIKSHUBARI', 'balajeetea@gmail.com', '', ''),
(30, 'NAHORJAN', 'brijbariteaco@gmail.com', '', ''),
(31, 'CHOIBARI', 'choibari.testate@gmail.com', '', ''),
(32, 'Cinnatolliah', 'cinnatolliahtg30@gmail.com', '', ''),
(33, 'LALUNG/RAMJULI/KALIBARI', 'sandeepagarwal.1079@rediffmail.com', '', ''),
(34, 'DHULAPADUNG', 'chandrateafactory@gmail.com', '', ''),
(35, 'Dhullie', 'dhullietea@gmail.com', '', ''),
(36, 'DHOLAI', 'dholaitea@gmail.com', '', ''),
(37, 'GOLAIJAN', 'saikiasangeeta@yahoo.com', '', ''),
(38, 'Shree Krishna', 'sales@lekhapanitea.com', '', ''),
(39, 'SINGHASONPARBAT', 'durgatea@malpanitea.com', '', ''),
(40, 'Dekhari', 'jodhpurtea@rediffmail.com', '', ''),
(41, 'GOHAINBAREE', 'dineshginoria@gmail.com', '', ''),
(42, 'ISHWAR GOLD', 'fusion.industries123@gmail.com', '', ''),
(43, 'Dhoolie', 'dhooliete@gmail.com', '', ''),
(44, 'GANGABARI', 'gangabari@yahoo.com', '', ''),
(45, 'Gauripur', 'admin@gauripurtea.com', '', ''),
(46, 'Atulyabari', 'gautambaritinsukia@gmail.com', '', ''),
(47, 'Burrapahar', 'TEAS@merichai.in', '', ''),
(48, 'khatubari', 'agroinputs123@gmail.com', '', ''),
(49, 'Chandraprabha', 'chandraprabhatea@gmail.com', '', ''),
(50, 'GONESGBARI', 'info@mokalbaritea.in', '', ''),
(51, 'IRINGMARA', 'princetulsian@gmail.com,greenline_tea@yahoo.com,iringmara.tea@gmail', '', ''),
(52, 'HINGARAJAN', 'shreeshyamteacompany@gmail.com', '', ''),
(53, 'SILVER TIPS', 'iatcpl@gmail.com', '', ''),
(54, 'MAHANAGAR', 'ajay.kanoi88@gmail.com', '', ''),
(55, 'JODHPURCL', 'jodhpurdibrugarh@rediffmail.com', '', ''),
(56, 'BAGHJANBARI', 'prashant.sharma15019@gmail.com', '', ''),
(57, 'TITABAR', 'balajeetea@gmail.com', '', ''),
(58, 'USHABRI', 'KAMARBANDHATEAFACTORY@gmail.com', '', ''),
(59, 'NASONIBARI', 'niranjanagarwal526@gmail.com', '', ''),
(60, 'JORABARIE', 'kamakhyateaindustryjrt@gmail.com', '', ''),
(61, 'KATHALONI/HASOTIE/KAMTIGHAT', 'ramizdbr@gmail.com', '', ''),
(62, 'LALMATI', 'kazirangateaco@gmail.com', '', ''),
(63, 'PURVANYA / SIDDHITEA', 'agroinputs123@gmail.com', '', ''),
(64, 'KOLONY', 'pranavgupta@kolonytea.com', '', ''),
(65, 'DHEMAJI', 'arvindgarodia2008@gmail.com', '', ''),
(66, 'KRISHNABEHARI', 'krishnabeharikol@gmail.com', '', ''),
(67, 'BORELLI', 'borellitea@gmail.com', '', ''),
(68, 'LAXMIBARI', 'laxmiteaglt@gmail.com', '', ''),
(69, 'MANNATEAGOLD', 'lohitvalleytea@gmail.com', '', ''),
(70, 'SHIVAMGURI', 'binod@somanitea.com', '', ''),
(72, 'STAR', 'lalungte@rediffmail.com', '', ''),
(73, 'KHAKRAJAN', 'mdchaijorhat@gmail.com', '', ''),
(74, 'LEELABARI', 'maatea04@gmail.com', '', ''),
(75, 'BIRJHORAHIGROWN', 'gautamberia2@gmail.com,sunilagarwal574@gmail.com,vishalkdesai5@gmail.com,guw.gautam@gmail.com', '', ''),
(76, 'TINGALIHILLS', 'gautamberia2@gmail.com', '', ''),
(77, 'SAINAGAR', 'mahabir.100@gmail.com', '', ''),
(78, 'NARENDRAPURCHABAGAN', 'manish@sirohia.com', '', ''),
(79, 'MAYURI', 'Aparajandroid@gmail.com', '', ''),
(80, 'KARTICKBARI', 'durgatea@malpanitea.com', '', ''),
(81, 'MERANGKONG', 'irshadrehman13@gmail.com', '', ''),
(82, 'Demow', 'sales@meghatea.com,db@meghatea.com,ho@meghatea.com', '', ''),
(83, 'MOUSUMIBARI', 'laxmiteaglt@gmail.com', '', ''),
(84, 'MONAKA', 'MONAKATEACOMPANY@gmail.com', '', ''),
(85, 'MOKALBARI', 'info@mokalbaritea.in', '', ''),
(86, 'SHIVKALYANI', 'muraritea_tsk@yahoo.com', '', ''),
(87, 'DIKRONG', 'nagahattea@gmail.com', '', ''),
(88, 'NALAPARA', 'nalaparatea@rediffmail.com', '', ''),
(89, 'NALTOLI, GARIKURI', 'somani01anand@gmail.com', '', ''),
(90, 'MAHESHPUR', 'sanjaymonit@gmail.com', '', ''),
(91, 'NAUPUKHURI', 'asktsk@hotmail.com', '', ''),
(92, 'ARYAN', 'nefaatea@gmail.com', '', ''),
(93, 'SITARA', 'green_nhtc@hotmail.com', '', ''),
(94, 'COURIER', 'tukadiyahanraj@gmail.com', '', ''),
(95, 'OKAYTI', 'sales@okayti.com', '', ''),
(96, 'UDARBAND', 'saraft51@yahoo.com', '', ''),
(97, 'PANBARI(BORCHOLA)', 'bokaholasales@gmail.com', '', ''),
(98, 'JODHABARI', 'royaltea.chotahapjan@gmail.com', '', ''),
(99, 'ANUPAM', 'kmpm2367@gmail.com', '', ''),
(100, 'KALIONIBARI', 'kpremierteaindustries@yahoo.com', '', ''),
(101, 'DIGHALIBARI', 'patkaiteaco.pvt.ltd@gmail.com', '', ''),
(102, 'PABHOI', 'pabhoi@hotmail.com', '', ''),
(103, 'RK CHAI', 'rktea2016@gmail.com', '', ''),
(104, 'MOUKHOWAH', 'radhateafactory@gmail.com', '', ''),
(105, 'HARIBAGH', 'radhabariteaco@gmail.com', '', ''),
(106, 'DIGHALBARI', 'rajguptathephotographer@gmail.com', '', ''),
(107, 'RANGDOI', 'rangdoichai.assam@gmail.com', '', ''),
(108, 'DIGHLAPATHAR', 'rajguptathephotographer@gmail.com', '', ''),
(109, 'KAKATIBAREE/RATANPUR', 'ratanpurtea@gmail.com', '', ''),
(110, 'LALUK', 'ashoksaboo8@gmail.com', '', ''),
(111, 'RIDDHI', 'royalteaco.mrg@gmail.com', '', ''),
(112, 'Anjali', 'digontasarmah@gmail.com', '', ''),
(113, 'ASSAMICA', 'gautamberia2@gmail.com', '', ''),
(114, 'MANKAGOLD', 'samlongteaestate@gmail.com', '', ''),
(115, 'REKHAPAHAR', 'rekhapahartea@gmail.com', '', ''),
(116, 'GABROO', 'acountsgst@gmail.com', '', ''),
(117, 'SELENG', 'TEAS@merichai.in', '', ''),
(118, 'SESSAM', 'chandrateafactory@gmail.com', '', ''),
(119, 'SEWUJPUR/RAJAPUKHURI', 'sewujpurtea@gmail.com', '', ''),
(120, 'CHAIBARI', 'gautamberia2@gmail.com,sunilagarwal574@gmail.com,Rohitmoran@gmail.com', '', ''),
(121, 'NEMUPATHAR', 'arvindgarodia2008@gmail.com', '', ''),
(122, 'SUNHARI', 'shreeshyamteacompany@gmail.com', '', ''),
(123, 'MONARCH/BORDHUMSA', 'kolkata@archidply.com', '', ''),
(124, 'NAKACHARI', 'riteshtezawat@gmail.com', '', ''),
(125, 'TIRUAL PREMIUM', 'riteshtezawat@gmail.com', '', ''),
(126, 'KANHAJULI', 'sunilagarwal574@gmail.com,gautamberia2@gmail.com,vishalkdesai5@gmail.com,guw.gautam@gmail.com', '', ''),
(127, 'DEHAJAAN', 'arvindgarodia2008@gmail.com', '', ''),
(128, 'GORAJAN', 'shyamteaplantations@gmail.com', '', ''),
(129, 'SONAJULI', 'sanjaymonit@gmail.com', '', ''),
(130, 'GELAKEYBARI', 'sonaliteaind@gmail.com', '', ''),
(131, 'SONALI', 'sonalitea.rupai@gmail.com', '', ''),
(132, 'Sookerating', 'head.office@sookerating.com', '', ''),
(133, 'NAMCHI', 'ho@meghatea.com', '', ''),
(134, 'BOISAHABI', 'ashok.trivedi@sskexports.com', '', ''),
(135, 'CHIVAS', 'Stellarteaindustry@gmail.com,vishalkdesai5@gmail.com, guw.gautam@gmail.com', '', ''),
(136, 'PADMAMUKHI', 'sanjeevanitalap@gmail.com', '', ''),
(137, 'RUPKALIA', 'balajitea@yahoo.co.in', '', ''),
(138, 'MORONGIBARI', 'tanaytea88@gmail.com,vishalkdesai5@gmail.com,guw.gautam@gmail.com', '', ''),
(139, 'TEJAWAT', 'riteshtezawat@gmail.com', '', ''),
(140, 'JALALNAGAR/BALLACHERRA', 'corporatecare@aittcl.com', '', ''),
(141, 'BICRAMPORE/SILCOORIE', 'info.nwctc@gmail.com', '', ''),
(142, 'TINKHARIA', 'kundu.suman81@gmail.com', '', ''),
(143, 'TULIP/BAGULAMARI', 'ttcl2014@gmail.com', '', ''),
(144, 'HUTTIGOLD', 'pinaksarmah0@gmail.com', '', ''),
(145, 'DULLABCEHERRA', 'gattaniravi@hotmail.com', '', ''),
(146, 'VODAR ESTATE', 'accounts.mouchak@vodargroup.com', '', ''),
(147, 'NAGABARI', 'shyamteaplantations@gmail.com', '', ''),
(148, 'MARTYCHEERA', 'grobtea@rawalwasia.co.in', '', ''),
(149, 'PATHEMARA', 'grobtea@rawalwasia.co.in', '', ''),
(150, 'KANU', 'grobtea@rawalwasia.co.in', '', ''),
(151, 'TEENALI', 'grobtea@rawalwasia.co.in', '', ''),
(152, 'DESSOIE', 'grobtea@rawalwasia.co.in', '', ''),
(153, 'DOYANG', 'grobtea@rawalwasia.co.in', '', ''),
(154, 'PENGAREE', 'debasisb@dpgtea.com', '', ''),
(155, 'Hitansh', 'hitanshpparikh@gmail.com, hitanshpppparikh@gmail.com', '', ''),
(156, 'KUSHAL', 'hitanshparikh2005@gmail.com', '', ''),
(157, 'Kushal1', 'Kushal.desaiofficial@gmail.com', '', ''),
(158, 'techtitan', 'techtitan2005@gmail.com', '', ''),
(159, 'techtitan', 'techtitan2005@gmail.com', '', ''),
(160, 'BAMUNBARI', 'db@meghatea.com,ho@meghatea.com,sales@meghatea.com', '', ''),
(161, 'AGBANDHA', 'royalteaco.mrg@gmail.com', '', ''),
(162, 'RUNGLITING', 'gautamberia2@gmail.com, sunilagarwal574@gmail.com, vishalkdesai5@gmail.com, guw.gautam@gmail.com', '', ''),
(163, 'ENVYTEA', 'radhateafactory@gmail.com', '', ''),
(164, 'MORONGIBARIGOLD', 'tanaytea88@gmail.com, vishalkdesai5@gmail.com, guw.gautam@gmail.com', '', ''),
(165, 'RAGHUPUR', 'Sales@meghatea.com, db@meghatea.com, ho@meghatea.com', '', ''),
(166, 'GABROOPURBAT', 'teas@merichai.com,vishalkdesai5@gmail.com,guw.gautam@gmail.com', '', ''),
(167, 'CAMBRIC ', 'nefaatea@gmail.com', '', ''),
(168, 'Sessam', 'chandrateafactory@gmail.com', '', ''),
(169, 'Dhulapadung', 'chandrateafactory@gmail.com', '', ''),
(170, 'Dhulapadung', 'chandrateafactory@gmail.com', '', ''),
(171, 'Star', 'chandrateafactory@gmail.com', '', ''),
(172, 'Kamdhenu', 'chandrateafactory@gmail.com', '', ''),
(173, 'LAKHIMIPAM', 'riteshtezawat@gmail.com,lakhimipamparvatipur@gmail.com', '', ''),
(174, 'MALPANI', 'info@malpanitea.com,durgatea77@gmail.com,durgatea@malpanitea.com', '', ''),
(175, 'PARVATIPUR', 'riteshtezawat@gmail.com,lakhimipamparvatipur@gmail.com', '', ''),
(176, 'KARTICKBARI', 'info@malpanitea.com,durgatea77@gmail.com,durgatea@malpanitea.com', '', ''),
(177, 'RKCHAI', 'rktea2016@gmail.com', '', ''),
(178, 'RAJABARIPREMIUM', 'shreeshyamteacompany@gmail.com', '', ''),
(179, 'UDAIPURTEA', 'udaipurteaindustries@gmail.com', '', ''),
(180, 'BEJOPATHAR', 'bohagitea@gmail.com', '', ''),
(181, 'JOKAI', 'mahabir.100@gmail.com', '', ''),
(182, 'SAINAGAR', 'mahabir.100@gmail.com', '', ''),
(183, 'TILSIBARI', 'tulsibariteaindustries01@gmail.com', '', ''),
(184, 'TULSIBARIPREMIUM', 'tulsibariteaindustries01@gmail.com', '', ''),
(185, 'NAUPUKHURIGOLD', 'asktsk@hotmail.com', '', ''),
(186, 'STELLARTEA', 'Stellarteaindustry@gmail.com', '', ''),
(187, 'BAGULAMARI', 'ttcl2014@gmail.com', '', ''),
(188, 'TELAMBARICLONAL', 'ashirvadteaindustry@gmail.com', '', ''),
(189, 'LAKHIJURI', 'laxmiteaglt@gmail.com', '', ''),
(190, 'SELENGHAT', 'teas@merichai.com', '', ''),
(191, 'PANBARIBORCHOLA', 'Bokaholasales@gmail.com', '', ''),
(192, 'SINGRI', 'Bokaholasales@gmail.com', '', ''),
(193, 'SRIKESHRIRASS', 'JODHPURDIBRUGARH@rediffmail.com', '', ''),
(194, 'SRIKESHRI', 'JODHPURDIBRUGARH@rediffmail.com', '', ''),
(195, 'SINGLACHERRA', 'gtcpl_kolkata@yahoo.com,vishalkdesai5@gmail.com,guw.gautam@gmail.com', '', ''),
(196, 'ABHOYAPUR', 'ratanpurtea@gmail.com,vishalkdesai5@gmail.com, guw.gautam@gmail.com', '', ''),
(197, 'BAHONIPATHAR', 'sunilagarwal574@gmail.com,gautamberia2@gmail.com,vishalkdesai5@gmail.com,guw.gautam@gmail.com', NULL, NULL),
(198, 'DORIK', 'sunilagarwal574@gmail.com, gautamberia2@gmail.com, vishalkdesai5@gmail.com, guw.gautam@gmail.com', NULL, NULL),
(199, 'SINGRAJAN', 'sunilagarwal574@gmail.com, gautamberia2@gmail.com, vishalkdesai5@gmail.com, guw.gautam@gmail.com,rohitmoran@gmail.com', NULL, NULL),
(200, 'ANANDABARIROYAL', 'sahariaashish@gmail.com, SAHARIAGROUPS@gmail.com, vishalkdesai5@gmail.com, guw.gautam@gmail.com', NULL, NULL),
(201, 'UDARBUNDTEA', 'saraft51@yahoo.com,vishalkdesai5@gmail.com,guw.gautam@gmail.com', NULL, NULL),
(202, 'CHIVASHIGROWN', 'Stellarteaindustry@gmail.com', NULL, NULL),
(203, 'DULIABARI', 'shreeshyamteacompany@gmail.co,vishalkdesai5@gmail.com, guw.gautam@gmail.com', NULL, NULL),
(204, 'JOGIBHETA', 'agroinputs123@gmail.com,vishalkdesai5@gmail.com, guw.gautam@gmail.com', NULL, NULL),
(205, 'SIDDHITEA', 'agroinputs123@gmail.com,vishalkdesai5@gmail.com, guw.gautam@gmail.com', NULL, NULL),
(206, 'LADOIJAN', 'Umabariteaco@gmail.com,vishalkdesai5@gmail.com, guw.gautam@gmail.com', NULL, NULL),
(207, 'DIROIJAAN', 'arvindgarodia2008@gmail.com', NULL, NULL),
(208, 'HULLUNGBARI', 'NIMESH.AGARWAL@gmail.com', NULL, NULL),
(209, 'KAKONIPREMIUM', 'monakateacompany@gmail.com', NULL, NULL),
(210, 'KOLIAJANPREMIUM', 'kazirangateaco@gmail.com', NULL, NULL),
(211, 'KUJUPOTHAR', 'chandrateafactory@gmail.com', NULL, NULL),
(212, 'MOHINIBARI', 'jsktea23@gmail.com', NULL, NULL),
(213, 'MOUCHAK', 'priyam@vodargroup.com,vodartea@vodargroup.com,admin.mouchak@vodargroup.com', NULL, NULL),
(214, 'PRABHUTEA', 'laxmiteaglt@gmail.com', NULL, NULL),
(215, 'RAMIBAGH', 'niranjanagarwal526@gmail.com', NULL, NULL),
(216, 'SESAPUKHURI', 'arvindgarodia2008@gmail.com', NULL, NULL),
(217, 'SHREERADHEY', 'uniqueteacopltd@gmail.com', NULL, NULL),
(218, 'TULIP', 'ttcl2014@gmail.com', NULL, NULL),
(219, 'BHAKATPARA', 'maatea04@gmail.com,agarwalraj.tsk@gmail.com', NULL, NULL),
(220, 'MOHANPUR', 'maatea04@gmail.com,agarwalraj.tsk@gmail.com', NULL, NULL),
(221, 'GABROOHILLS', 'teas@merichai.com', NULL, NULL),
(222, 'JUTOLONI', 'kmpm2367@gmail.com', NULL, NULL),
(223, 'RADHABARI', 'radhabariteaco@gmail.com', NULL, NULL),
(224, 'DULLABCHERRA', 'gattaniravi@hotmail.com,chanda.vishnutea@gmail.com', NULL, NULL),
(225, 'ABUTANI', 'sahariaashish@gmail.com,SAHARIAGROUPS@gmail.com, abutanitea@gmail.com', NULL, NULL),
(226, 'BHAIRAVBAREE', 'bohagitea@gmail.com', NULL, NULL),
(227, 'DURIBAM', 'shreeshyamteacompany@gmail.com', NULL, NULL),
(228, 'ARYANCL', 'nefaatea@gmail.com', NULL, NULL),
(229, 'ASSAMICAHIGROWN', 'sunilagarwal574@gmail.com,gautamberia2@gmail.com,vishalkdesai5@gmail.com,guw.gautam@gmail.com', NULL, NULL),
(230, 'SAROJINIHIGROWN', 'sunilagarwal574@gmail.com,gautamberia2@gmail.com,vishalkdesai5@gmail.com,guw.gautam@gmail.com', NULL, NULL),
(231, 'BHUYANKHAT', 'nagahattea@gmail.com', NULL, NULL),
(232, 'BHUYANKHATHIGHGROWN', 'nagahattea@gmail.com', NULL, NULL),
(233, 'DIKRONGCLONAL', 'nagahattea@gmail.com', NULL, NULL),
(234, 'SANTI', 'nagahattea@gmail.com', NULL, NULL),
(235, 'SURABHI', 'Madhabpurteaindustries@gmail.com', NULL, NULL),
(236, 'SILVERTIPS', 'iatcpl@gmail.com', NULL, NULL),
(237, 'DULLABCHERRAGOLD', 'gattaniravi@hotmail.com,chanda.vishnutea@gmail.com', NULL, NULL),
(238, 'CHANDRAPRABHATEACL', 'chandraprabhatea@gmail.com', NULL, NULL),
(239, 'MAYANK', 'princeavs@reddifmail.com', NULL, NULL),
(240, 'MOHITTEA', 'athabariteaindustries@gmail.com,balajeetea@gmail.com', NULL, NULL),
(241, 'TIRUALPREMIUM', 'dashdelightfmcgsolutionsllp@gmail.com,riteshtezawat@gmail.com,tezawattea@gmail.com', NULL, NULL),
(242, 'USHABARI', 'kamarbandhateafactory@gmail.com,balajeetea@gmail.com', NULL, NULL),
(243, 'LOONPURIA', 'bagariahimanshu@gmail.com', NULL, NULL),
(244, 'MOIRONGTEA', 'laxmiteaglt@gmail.com', NULL, NULL),
(245, 'SANGAIPIYO', 'Sandeepvinayaktea@gmail.com', NULL, NULL),
(246, 'SANTOITEA', 'agroinputs123@gmail.com', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `project_list`
--

CREATE TABLE `project_list` (
  `id` int(30) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(2) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `manager_id` int(30) NOT NULL,
  `user_ids` text NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_list`
--

INSERT INTO `project_list` (`id`, `name`, `description`, `status`, `start_date`, `end_date`, `manager_id`, `user_ids`, `date_created`) VALUES
(1, 'Amit Thakkar', 'Admin', 0, '2024-01-01', '2025-12-31', 2, '1', '2024-09-18 12:50:23'),
(2, 'Project Manager', 'Add or assign tasks and check progress.', 0, '2024-01-01', '2025-12-31', 2, '2', '2024-09-18 12:53:22'),
(3, 'Vaibhavi Patel', 'All the Tasks for Vaibhavi Patel are here', 0, '2024-01-01', '2025-12-01', 2, '3', '2024-09-17 09:27:35'),
(4, 'Shrusti gajjar', '						All the tasks for Shrusti Gajjar are here.					', 0, '2024-01-01', '2025-12-01', 2, '4', '2024-09-17 09:32:21'),
(5, 'Abhishek Patel', '						All the tasks for Abhishek Patel are here.					', 0, '2024-01-01', '2025-12-01', 2, '5', '2024-09-17 09:33:57'),
(6, 'Pinal Hansora', '						All the tasks for Pinal Hansora are here.					', 0, '2024-01-01', '2025-12-01', 2, '6', '2024-09-17 09:38:44'),
(7, 'Avani Khokharia', 'All the tasks for Avani Khokharia are here.', 0, '2024-01-01', '2025-12-01', 2, '7', '2024-09-17 09:39:50'),
(8, 'Jigar Sarda', 'All the tasks for Jigar Sarda are here.', 0, '2024-01-01', '2025-12-01', 2, '8', '2024-09-17 09:40:47'),
(9, 'Harshul Yagnik', '						All the tasks for Harshul Yagnik are here.					', 0, '2024-01-11', '2025-12-01', 2, '9', '2024-09-17 09:42:43'),
(10, 'Hemang Thakar', '&lt;font color=&quot;#000000&quot; face=&quot;sans-serif&quot;&gt;&lt;span style=&quot;font-size: 13.12px; white-space-collapse: preserve;&quot;&gt;All the tasks for Hemang Thakar are here.&lt;/span&gt;&lt;/font&gt;											', 0, '2024-01-01', '2025-12-31', 2, '10', '2024-09-18 13:08:19'),
(11, 'Vidisha Pradhan', '&lt;font color=&quot;#444444&quot; face=&quot;sans-serif&quot;&gt;&lt;span style=&quot;font-size: 13.12px; white-space-collapse: preserve;&quot;&gt;All the tasks for Vidisha Pradhan are here.&lt;/span&gt;&lt;/font&gt;											', 0, '2024-01-01', '2025-12-31', 2, '11', '2024-09-18 13:09:16'),
(12, 'Dhara Solanki', 'All the tasks for Dhara Solanki are here.											', 0, '2024-01-01', '2025-12-31', 2, '12', '2024-09-18 13:10:11'),
(13, 'Akshita Kadam', '&lt;div&gt;All the tasks for Akshita&lt;/div&gt;&lt;div&gt;Kadam are here.&lt;/div&gt;											', 0, '2024-01-01', '2025-12-31', 2, '13', '2024-09-18 13:10:47');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `email` varchar(200) NOT NULL,
  `contact` varchar(20) NOT NULL,
  `address` text NOT NULL,
  `cover_img` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `name`, `email`, `contact`, `address`, `cover_img`) VALUES
(1, 'Task Management System', '23cs054@charusat.edu.in', 'none', 'Cspit Charusat', '');

-- --------------------------------------------------------

--
-- Table structure for table `task_list`
--

CREATE TABLE `task_list` (
  `id` int(30) NOT NULL,
  `project_id` int(30) NOT NULL,
  `task` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(4) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `uploaded_file` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `task_list`
--

INSERT INTO `task_list` (`id`, `project_id`, `task`, `description`, `status`, `date_created`, `uploaded_file`) VALUES
(17, 5, 'Testing', 'Work on this project', 2, '2024-11-08 08:48:48', ''),
(18, 3, 'testinggg', 'ggg', 2, '2024-11-08 09:42:26', ''),
(19, 3, 'eee', 'eee', 3, '2024-11-08 09:42:44', '');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(30) NOT NULL,
  `firstname` varchar(200) NOT NULL,
  `lastname` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` text NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 2 COMMENT '1 = admin, 2 = staff',
  `avatar` text NOT NULL DEFAULT 'no-image-available.png',
  `date_created` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `lastname`, `email`, `password`, `type`, `avatar`, `date_created`) VALUES
(1, 'Amit', 'Thakkar', 'amitthakkar.it@charusat.ac.in', '17d84f171d54c301fabae1391a125c4e', 1, '1.jpeg', '2020-11-26 10:57:04'),
(2, 'Task', 'Manager', 'manager@cse', 'd6fd0924e324f50669ae0295adf59567', 2, '2.jpg', '2024-09-17 09:26:28'),
(3, 'Vaibhavi', 'Patel', 'vaibhavipatel.cse@charusat.ac.in', '08f41e2b56730d87f1232d525303ba14', 3, '3.webp', '2024-09-17 09:17:34'),
(4, 'Srushti', 'Gajjar', 'srushtigajjar.cse@charusat.ac.in', '5dae429688af1c521ad87ac394192c6d', 3, '4.webp', '2024-09-17 09:18:35'),
(5, 'Abhishek', 'patel', 'abhishekpatel.cse@charusat.ac.in', '62c428533830d84fd8bc77bf402512fc', 3, '5.jpeg', '2024-09-17 09:20:05'),
(6, 'Pinal', 'Hansora', 'pinalhansora.cse@charusat.ac.in\r\n', 'da984e42a5899bbdac496ef0cbadcee2', 3, '6.jpeg', '2024-09-17 09:21:01'),
(7, 'avani', 'khokharia', 'avanikhokhariya.cse@charusat.ac.in', '17540aef7b8470cc3ea8b2b9046af3b6', 3, '7.jpeg', '2024-09-17 09:19:25'),
(8, 'Jigar', 'Sarda', 'jigarsarda.ee@charusat.ac.in', '32981a13284db7a021131df49e6cd203', 3, '8.jpeg', '2024-09-17 09:22:56'),
(9, 'harshul', 'yagnik', 'harshulyagnik.cse@charusat.ac.in\r\n', '035ed2311b96d2a65ec6a6fe71046c14', 3, '9.jpeg', '2024-09-17 09:21:55'),
(10, 'Hemang', 'Thakar', 'hemangthakar.cse@charusat.ac.in', 'eb5e48e74123cacc52761302ea4a7d22', 3, '10.webp', '2024-09-17 11:00:36'),
(11, 'Vidisha', 'Pradhan', 'vidishapradhan.cse@charusat.ac', '08f41e2b56730d87f1232d525303ba14', 3, '11.webp', '2024-09-17 11:02:32'),
(12, 'Dhara', 'Solanki', 'dharasolanki.cse@charusat.ac.in', '522748524ad010358705b6852b81be4c', 3, '12.webp', '2024-09-17 11:03:35'),
(13, 'Akshita', 'Kadam', 'akshitakadam.cse@charusat.ac.in', '17540aef7b8470cc3ea8b2b9046af3b6', 3, '13.webp', '2024-09-18 12:22:24'),
(25, 'admin', 'charusat', 'admin@123', '17d84f171d54c301fabae1391a125c4e', 1, '1728405660_download1.png', '2024-10-08 22:11:05'),
(26, 'hitansh', 'parikh', 'hitanshpparikh@gmail.com', 'Catcake@2024', 2, 'no-image-available.png', '2024-11-12 05:00:33');

-- --------------------------------------------------------

--
-- Table structure for table `user_productivity`
--

CREATE TABLE `user_productivity` (
  `id` int(30) NOT NULL,
  `project_id` int(30) NOT NULL,
  `task_id` int(30) NOT NULL,
  `comment` text NOT NULL,
  `subject` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `user_id` int(30) NOT NULL,
  `time_rendered` float NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_productivity`
--

INSERT INTO `user_productivity` (`id`, `project_id`, `task_id`, `comment`, `subject`, `date`, `start_time`, `end_time`, `user_id`, `time_rendered`, `date_created`) VALUES
(5, 3, 5, 'started working on it', 'started working', '2024-09-18', '10:33:00', '14:33:00', 6, 4, '2024-09-18 10:34:02');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `project_list`
--
ALTER TABLE `project_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `task_list`
--
ALTER TABLE `task_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_productivity`
--
ALTER TABLE `user_productivity`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `project_list`
--
ALTER TABLE `project_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `task_list`
--
ALTER TABLE `task_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `user_productivity`
--
ALTER TABLE `user_productivity`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
