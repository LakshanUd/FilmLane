-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: database
-- ------------------------------------------------------
-- Server version	8.0.40

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cards`
--

DROP TABLE IF EXISTS `cards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cards` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `card_number` varchar(20) NOT NULL,
  `cardholder_name` varchar(100) NOT NULL,
  `expiry_date` varchar(7) NOT NULL,
  `cvv` varchar(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `cards_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cards`
--

LOCK TABLES `cards` WRITE;
/*!40000 ALTER TABLE `cards` DISABLE KEYS */;
INSERT INTO `cards` VALUES (23,5,'1111 1111 1111 1111','1111111','11/11','111','2025-05-08 07:54:04');
/*!40000 ALTER TABLE `cards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `genres`
--

DROP TABLE IF EXISTS `genres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genres` (
  `genre_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `description` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`genre_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genres`
--

LOCK TABLES `genres` WRITE;
/*!40000 ALTER TABLE `genres` DISABLE KEYS */;
INSERT INTO `genres` VALUES (12,'Action','Features fast-paced scenes with fights, chases, and explosions, focusing on excitement and heroism.','2025-05-09 04:02:58','2025-05-09 04:02:58'),(13,'Horror','Designed to scare or unsettle viewers with suspense, fear, and supernatural elements.','2025-05-09 04:03:21','2025-05-09 04:03:21'),(14,'Comic','Based on comic books or graphic novels, often combining action, fantasy, and hero themes.','2025-05-09 04:03:43','2025-05-09 04:03:43'),(15,'Romance','Centers around love stories and emotional relationships, often with dramatic or happy endings.','2025-05-09 04:03:59','2025-05-09 04:03:59'),(16,'Comedy','Aims to entertain and make audiences laugh through humor and amusing situations.','2025-05-09 04:04:19','2025-05-09 04:04:19'),(17,'TV Series','A show with multiple episodes broadcast on television, usually released weekly and structured into seasons.','2025-05-09 04:04:37','2025-05-09 04:04:37'),(18,'Web Series','A show released on the internet, often with shorter episodes and flexible release schedules.','2025-05-09 04:04:51','2025-05-09 04:04:51');
/*!40000 ALTER TABLE `genres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movies`
--

DROP TABLE IF EXISTS `movies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movies` (
  `movie_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` text,
  `release_year` year DEFAULT NULL,
  `genre_id` int DEFAULT NULL,
  `poster_url` varchar(255) DEFAULT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `required_plan` varchar(255) NOT NULL DEFAULT 'Basic',
  PRIMARY KEY (`movie_id`),
  KEY `genre_id` (`genre_id`),
  CONSTRAINT `movies_ibfk_1` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`genre_id`)
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movies`
--

LOCK TABLES `movies` WRITE;
/*!40000 ALTER TABLE `movies` DISABLE KEYS */;
INSERT INTO `movies` VALUES (29,'Sinners','From Ryan Coogler-director of \"Black Panther\" and \"Creed\"-and starring Michael B. Jordan comes a new vision of fear: \"Sinners.\" Trying to leave their troubled lives behind, twin brothers (Jordan) return to their hometown to start again, only to discover that an even greater evil is waiting to welcome them back.',2025,12,'posters/sinners.jpg','sinners','2025-05-08 22:37:11','Premium'),(30,'From the World of John Wick: Ballerina','An assassin trained in the traditions of the Ruska Roma organization sets out to seek revenge after her father\'s death.',2025,12,'posters/ballerina.jpg','ballerina','2025-05-08 22:38:29','Standard'),(31,'Den of Thieves: Pantera','Butler returns as Big Nick (Butler), this time on the hunt in Europe for Donnie (Jackson Jr.) who is embroiled in the dangerous world of diamond thieves and the infamous Panther mafia as they plot a massive heist of the world\'s biggest diamond exchange.',2025,12,'posters/denofthieves.jpg','denofthieves','2025-05-08 22:39:35','Premium'),(32,'Fight or Flight','A mercenary takes on the job of tracking down a target on a plane but must protect her when they\'re surrounded by people trying to kill both of them.',2024,12,'posters/fightorflight.jpg','fightorfight','2025-05-08 22:40:24','Standard'),(33,'Alarum','After the CIA discovers the whereabouts of two rogue spies, who have not only gone off-grid but have become husband and wife, all hell is unleashed on their winter honeymoon cabin resort in the woods by a consortium of international spy organizations who are after a \'flight pill\', aka a hard drive, and all of whom suspect the two may have joined a network of rogue spies known as the Alarum,\" according to since removed post.',2025,12,'posters/alarum.jpg','alarum','2025-05-08 22:41:16','Standard'),(34,'The Adam Project','Adam Reed, age 12 and still grieving his father\'s sudden death the year before, walks into his garage one night to find a wounded pilot hiding there. This mysterious pilot turns out to be the older version of himself from the future, where time travel is in its infancy. He has risked everything to come back in time on a secret mission. Together they must embark on an adventure into the past to find their father, set things right, and save the world. As the three work together, both young and grown Adam come to terms with the loss of their father and have a chance to heal the wounds that have shaped them. Adding to the challenge of the mission, the two Adams discover that they really don\'t like each other much, and if they are to save the world, first they need to figure out how to get along.',2022,12,'posters/adamproject.png','adamproject','2025-05-08 22:42:23','Basic'),(35,'A Minecraft Movie','Four misfits find themselves struggling with ordinary problems when they are suddenly pulled through a mysterious portal into the Overworld, a bizarre, cubic wonderland that thrives on imagination. To get back home, they\'ll have to master this world while embarking on a magical quest with an unexpected, expert craftier. Together, their adventure will challenge all five to be bold and to reconnect with the qualities that make each of them uniquely creative-the very skills they need to thrive back in the real world.',2025,16,'posters/minecraft.jpg','minecraft','2025-05-08 22:44:18','Premium'),(36,'Death of a Unicorn','A father and daughter accidentally hit and kill a unicorn while en route to a weekend retreat, where his billionaire boss seeks to exploit the creature\'s miraculous curative properties.',2025,16,'posters/deathofaunicorn.jpg','deathofaunicorn','2025-05-08 22:47:07','Standard'),(37,'Drive-Away Dolls','The film follows Jamie, an uninhibited free spirit bemoaning yet another breakup with a girlfriend, and her demure friend Marian who desperately needs to loosen up. In search of a fresh start, the two embark on an impromptu road trip to Tallahassee, but things quickly go awry when they cross paths with a group of inept criminals along the way.',2024,16,'posters/driveawaydolls.jpg','driveawaydolls','2025-05-08 22:47:58','Premium'),(38,'Next Goal Wins','Story of the American Samoa soccer team, who suffered the worst loss in World Cup history, losing to Australia 31-0 in 2001. With the 2014 World Cup approaching, the team recruits a down on his luck, maverick coach (Fassbender) to help turn their fate around.',2023,16,'posters/nextgoalwins.jpg','nextgoalwins','2025-05-08 22:48:46','Standard'),(39,'Free Guy','In the extremely popular video game, Free City, a NPC named Guy learns the true nature of his existence when he meets the girl of his dreams, a human player. This player\'s interactions with Guy has massive affects on him, the game, and real world as they play it.',2021,16,'posters/freeguy.png','freegut','2025-05-08 22:49:20','Basic'),(40,'The Batman','Two years of nights have turned Bruce Wayne into a nocturnal animal. But as he continues to find his way as Gotham\'s dark knight Bruce is forced into a game of cat and mouse with his biggest threat so far, a manic killer known as \"The Riddler\" who is filled with rage and determined to expose the corrupt system whilst picking off all of Gotham\'s key political figures. Working with both established and new allies, Bruce must track down the killer and see him brought to justice, while investigating his father\'s true legacy and questioning the effect that he has had on Gotham so far as \"The Batman.\"',2022,14,'posters/batman.png','batman','2025-05-08 22:51:02','Premium'),(41,'The Fantastic Four: First Steps','Set against the vibrant backdrop of a 1960s-inspired, retro-futuristic world. [The film follows] Reed Richards, Sue Storm, Johnny Storm and Ben Grimm as they face their most daunting challenge yet. Forced to balance their roles as heroes with the strength of their family bond, they must defend Earth from a ravenous space god called Galactus (Ralph Ineson) and his enigmatic Herald, Silver Surfer (Julia Garner). And if Galactus\' plan to devour the entire planet and everyone on it weren\'t bad enough, it suddenly gets very personal.',2025,14,'posters/fantasticfour.jpg','fantasticfour','2025-05-08 22:51:43','Premium'),(42,'Thunderbolts','After finding themselves ensnared in a death trap, an unconventional team of antiheroes must embark on a dangerous mission that will force them to confront the darkest corners of their pasts.',2025,14,'posters/thunderbolts.jpg','thunderbolts','2025-05-08 22:52:32','Premium'),(43,'Captain America: Brave New World','Some time after the events of The Falcon and the Winter Soldier, Sam Wilson has now fully embraced his title as the new Captain America. Now Sam is summoned to the White House as the new president Ross wants to work with him on rebuilding the Avengers. But trouble ensues when Sam\'s friend Isaiah Bradley uncontrollably tries to assassinate the president and is framed for the attempt. Now Sam and his partner Joaquin Torres must race against time to uncover the true culprit and foil an evil plot that unwittingly involves President Ross',2025,14,'posters/captainamericabrave.jpg','captainamericabrave','2025-05-08 22:53:24','Standard'),(44,'Doctor Strange in the Multiverse of Madness','Following the events of Spider-Man No Way Home, Doctor Strange unwittingly casts a forbidden spell that accidentally opens up the multiverse. With help from Wong and Scarlet Witch, Strange confronts various versions of himself as well as teaming up with the young America Chavez while traveling through various realities and working to restore reality as he knows it. Along the way, Strange and his allies realize they must take on a powerful new adversary who seeks to take over the multiverse.',2022,14,'posters/drstrange.png','drstrange','2025-05-08 22:54:07','Basic'),(45,'Morbius','Dangerously ill with a rare blood disorder, and determined to save others suffering his same fate, Dr. Morbius attempts a desperate gamble. What at first appears to be a radical success soon reveals itself to be a remedy potentially worse than the disease.',2022,14,'posters/morbius.png','morbius','2025-05-08 22:54:45','Basic'),(46,'Final Destination: Bloodlines','A teenage girl has recurring nightmares of a tower collapse in the 1960s. She discovers that these nightmares are a premonition she inherited from her grandmother. The grandmother predicted the collapse of the building and saved a group of people from death. Decades later, the granddaughter begins to have visions of her family members dying. She realizes that there is a sequence and must fight to prevent Death from reclaiming her family\'s bloodline.',2025,13,'posters/finaldestination.jpg','finaldestination','2025-05-08 22:55:39','Premium'),(47,'Clown in a Cornfield','Quinn Maybrook and her father have moved to tiny, boring Kettle Springs, to find a fresh start, But what they don\'t know is that ever since the Baypen Corn Syrup Factory shut down, Kettle Springs has cracked in half. On one side are the adults, who are desperate to make Kettle Springs great again, and on the other are the kids, who want to have fun, make prank videos, and get out as quick as they can. Kettle Springs is caught in a battle between old and new, tradition and progress. It\'s a fight that looks like it will destroy the town. Until Frendo, the Baypen mascot, a creepy clown goes homicidal and decides that the only way for Kettle Springs to grow back is to cull the rotten crop of kids who live there now.\" Synopsis from Bloody Disgusting',2025,13,'posters/clowninacornfield.jpg','clowninacornfield','2025-05-08 22:56:24','Premium'),(48,'Butchers Bluff','When four college students set out to investigate the legend of the Hogman for their film thesis, they expect to uncover little more than small-town folklore. But as they dig deeper into the dark history of Emerald Falls, they realize the brutal killer may be more than just a myth. Wearing a grotesque hog mask, the Hogman is a relentless force of terror, hunting down anyone who crosses into his domain. As the students\' project turns into a desperate fight for survival, they must unravel the truth behind the blood-soaked legend before they become his next victims. Packed with gruesome kills, intense suspense, and a heavy dose of \'80s slasher nostalgia, Butcher\'s Bluff delivers a wild, gore-filled ride that horror fans won\'t want to miss.',2023,13,'posters/butchersbluff.jpg','butchersbluff','2025-05-08 22:57:02','Standard'),(49,'Bring Her Back','A brother and sister uncover a terrifying ritual at the secluded home of their new foster mother.',2025,13,'posters/bringherback.jpg','bringherback','2025-05-08 22:57:44','Standard'),(50,'Until Dawn','One year after her sister Melanie mysteriously disappeared, Clover and her friends head into the remote valley where she vanished in search of answers. Exploring an abandoned visitor center, they find themselves stalked by a masked killer and horrifically murdered one by one...only to wake up and find themselves back at the beginning of the same evening. Trapped in the valley, they\'re forced to relive the night again and again - only each time the killer threat is different, each more terrifying than the last. Hope dwindling, the group soon realizes they have a limited number of deaths left, and the only way to escape is to survive until dawn.',2025,13,'posters/untildawn.jpg','untildawn','2025-05-08 22:58:25','Basic'),(51,'Love Hurts','A realtor is pulled back into the life he left behind after his former partner-in-crime resurfaces with an ominous message. With his crime-lord brother also on his trail, he must confront his past and the history he never fully buried.',2025,15,'posters/lovehurts.jpg','lovehurts','2025-05-08 22:59:33','Basic'),(52,'Materialists','A matchmaker\'s lucrative business is complicated when she falls into a toxic love triangle that threatens her clients.',2025,15,'posters/materialists.jpg','materialists','2025-05-08 23:00:09','Standard'),(53,'The Life List','A woman revisits her childhood aspirations, endeavoring to achieve her old goals, only to discover that pursuing these lifelong dreams takes her on an unforeseen and surprising journey.',2025,15,'posters/lifelist.jpg','lifelist','2025-05-08 23:00:46','Standard'),(54,'Babygirl','Romy, the head of a large company, accustomed to managing people, becomes the plaything of young intern Samuel. The rules are simple: she obeys all his orders, and he keeps her secret. But the passion that escapes outside the office threatens to destroy them both.',2024,15,'posters/babygirl.jpg','babygirl','2025-05-08 23:01:27','Premium'),(55,'My Fault: London','An 18-year-old girl moves from America to London with her mother and wealthy stepfather. When she meets her stepbrother, an attraction sparks despite their efforts. Her estranged father also tracks her down after his release from prison.',2025,15,'posters/myfaultlondon.jpg','myfaultlondon','2025-05-08 23:02:11','Standard'),(56,'Prison Break','An innocent man is framed for the homicide of the Vice President\'s brother and scheduled to be executed at a super-max penitentiary, thus it\'s up to his younger brother to save him with his genius scheme: install himself in the same prison by holding up a bank and, as the final month ticks away, launch the escape plan step-by-step to break the both of them out, with his full-body tattoo acting as his guide; a tattoo which hides the layout of the prison facility and necessary clues vital to the escape.',2005,17,'posters/prisonbreak.jpg','prisonbreak','2025-05-09 05:05:06','Premium'),(57,'Daredevil: Born Again','Matt Murdock, a blind lawyer with heightened abilities is fighting for justice through his bustling law firm, while former mob boss Wilson Fisk pursues his own political endeavors in New York. When their past identities begin to emerge, both men find themselves on an inevitable collision course.',2025,17,'posters/daredevil.jpg','daredevil','2025-05-09 05:05:55','Premium'),(58,'Invincible','The son of Earth\'s most powerful superhero is about to become something greater than himself: something bold, something universal, something - Invincible. From the comics to the screen, Invincible follows Mark Grayson\'s journey of becoming Earth\'s next great defender after his father, Nolan Grayson: also known as Omni-Man.',2021,17,'posters/invincible.jpg','invincible','2025-05-09 05:06:38','Premium'),(59,'The Arrow','After many years in a sheltered rich-boy life, Oliver Queen is stranded on an island after his father\'s yacht crashes and must learn to survive on his own. Five years later he is found alive and well after he was presumed to be dead. After he returns to his hometown of Starling City, he begins his crusade to rid it of nasty villains, drug dealers, mob bosses, and criminals by becoming an arrow-shooting vigilante.',2012,17,'posters/arrow.jpg','arrow','2025-05-09 05:07:19','Standard'),(60,'Squid Game','A story of people who fail at life for various reasons, but suddenly receive a mysterious invitation to participate in a survival game to win more than 38 million US dollars. The game takes place on an isolated island and the participants are locked up until there is a final winner. The story incorporates popular Korean children\'s games from the 1970s and 1980s, such as squid game, the literal translation of its Korean name, which is a type of tag where offense and defense use a squid-shaped board drawn in the dirt.',2021,17,'posters/squidgame.jpg','squidgame','2025-05-09 05:08:05','Premium'),(61,'Supergirl','Years ago, Krypton was about to explode and Kal-El was sent to Earth to escape that fate. However, his older cousin Kara was also intended to accompany the infant as his protector. Unfortunately, Kara was accidentally diverted into the timeless Phantom Zone for years before finally arriving on Earth decades later and found by her cousin who had grown into Superman. Years later, Kara Danvers is a young professional adrift in a thankless job until a fateful crisis ignites a sense of purpose using Kryptonian powers she had long hidden. Inspired, Kara decides to emulate her cousin\'s superheroic ways, only to find her foster sister introducing her to the secret Department of Extra-Normal Operations, dedicated to fighting alien menaces including those Kara inadvertently led to Earth. Now with such help, the Maid of Might takes her place as Earth\'s newest champion with new friends and enemies challenging her world.',2015,17,'posters/supergirl.jpg','supergirl','2025-05-09 05:08:58','Basic'),(62,'Your Friendly Neighborhood Spider-Man','The animated series follows Peter Parker on his way to becoming Spider-Man in the MCU, with a journey unlike we\'ve ever seen and a style that celebrates the character\'s early comic book roots.',2025,17,'posters/spideman.jpg','spiderman','2025-05-09 05:09:31','Premium'),(63,'Sherlock & Daughter','Sherlock Holmes faces a sinister case risking friends\' lives. American Amelia joins, seeking her father after her mother\'s murder. Despite differences, they solve a conspiracy and her mother\'s case.',2025,17,'posters/sherlock.jpg','sherlock','2025-05-09 05:10:09','Standard'),(64,'Rick and Morty','An animated series on adult-swim about the infinite adventures of Rick, a genius alcoholic and careless scientist, with his grandson Morty, a 14 year-old anxious boy who is not so smart. Together, they explore the infinite universes; causing mayhem and running into trouble.',2013,17,'posters/rickandmorty.jpg','rickandmorty','2025-05-09 05:10:49','Basic'),(65,'Reacher','When retired Military Police Officer Jack Reacher is arrested for a murder he did not commit, he finds himself in the middle of a deadly conspiracy full of dirty cops, shady businessmen, and scheming politicians. With nothing but his wits, he must figure out what is happening in Margrave, Georgia.',2022,17,'posters/reacher.jpg','reacher','2025-05-09 05:11:22','Standard'),(66,'Moon Knight','The series follows Steven Grant, a mild- mannered gift-shop employee, who becomes plagued with blackouts and memories of another life. Steven discovers he has dissociative identity disorder and shares a body with mercenary Marc Spector. As Steven/Marc\'s enemies converge upon them, they must navigate their complex identities while thrust into a deadly mystery among the powerful gods of Egypt.',2022,17,'posters/moonknight.png','moonknight','2025-05-09 05:11:57','Basic'),(67,'Money Heist','To carry out the biggest heist in history, a mysterious man called The Professor recruits a band of eight robbers who have a single characteristic: none of them has anything to lose. Five months of seclusion memorizing every step, every detail, every probability culminate in eleven days locked up in the National Coinage and Stamp Factory of Spain, surrounded by police forces and with dozens of hostages in their power, to find out whether their suicide wager will lead to everything or nothing.',2017,17,'posters/moneyheist.png','moneyheist','2025-05-09 05:12:41','Standard'),(68,'The Last of Us','20 years after modern civilization has been destroyed, Joel, a hardened survivor, is hired to smuggle Ellie, a 14-year-old girl, out of an oppressive quarantine zone. What starts as a small job soon becomes a brutal heartbreaking journey as they both must traverse the U.S. and depend on each other for survival.',2023,17,'posters/lastofus.jpg','lastofus','2025-05-09 05:13:19','Standard'),(69,'Halo','In the 26th century, A genetically enhanced soldier leads an offensive against an evil theocratic movement of several alien races who are hellbent on eradicating humanity while also discovering the mysteries surrounding an artificial world.',2022,17,'posters/halo.png','halo','2025-05-09 05:13:56','Basic'),(70,'The Walking Dead: Dead City','The Walking Dead: Dead City is an American post-apocalyptic horror drama television series created by Eli JornÃ© for AMC, based on The Walking Dead characters Maggie and Negan. It is the first sequel to The Walking Dead television series, and the fifth series in The Walking Dead franchise, sharing continuity with the other television series. JornÃ© serves as showrunner.',2023,17,'posters/deadcity.jpg','deadcity','2025-05-09 05:14:35','Standard'),(71,'Cobra Kai','Thirty years after their final confrontation at the 1984 All Valley Karate Tournament, Johnny Lawrence is at rock-bottom as an unemployed handyman haunted by his wasted life. However, when Johnny rescues bullied kid Miguel from tormentors, he is inspired to restart the notorious Cobra Kai dojo. However, this revitalization of his life and related misunderstandings find Johnny restarting his old rivalry with Daniel LaRusso, a successful businessman who may be happily married, but is missing an essential balance in life since the death of his mentor, Mr. Miyagi. Even as this antipathy festers, it finds itself reflected in their protegees as Miguel and his comrades are gradually poisoned by Cobra Kai\'s thuggish philosophy. Meanwhile, while Daniel\'s daughter Samantha finds herself in the middle of this conflict amidst false friends, Johnny\'s estranged miscreant son Robby finds himself inadvertently coming under Daniel\'s wing and flourishes in ways worthy of Mr. Miyagi',2018,17,'posters/cobrakai.jpg','cobrakai','2025-05-09 05:15:26','Basic'),(72,'What If...?','Exploring pivotal moments from the Marvel Cinematic Universe and turning them on their head, leading the audience into uncharted territory.',2021,17,'posters/whatif.jpg','whatif','2025-05-09 05:16:03','Standard'),(73,'Sacred Games','Sartaj Singh, a Mumbai police officer, receives an anonymous phone call from a gangster who threatens to blow up the entire city. Amid the corrupt standards of Indian law enforcement begins a battle between a \'nobody\' cop and ruthless gangster who perceives (sometimes) himself to be a God.',2018,18,'posters/sacredgames.jpg','sacredgames','2025-05-09 05:19:18','Premium'),(74,'Mirzapur','The iron-fisted Akhandanand Tripathi is a millionaire carpet exporter and the mafia don of Mirzapur. His son, Munna, is an unworthy, power-hungry heir who will stop at nothing to inherit his father\'s legacy. An incident at a wedding procession forces him to cross paths with Ramakant Pandit, an upstanding lawyer, and his sons, Guddu and Bablu. It snowballs into a game of ambition, power and greed that threatens the fabric of this lawless city!',2018,18,'posters/mirzapur.jpg','mirzapur','2025-05-09 05:20:06','Premium'),(75,'Brinda','A police officer becomes a ray of hope in the darkness of injustice and crime. While investigating, she unfolds various mysteries which challenge the longstanding societal beliefs and rituals. A story about fighting for good against evil.',2024,18,'posters/brinda.jpg','brinda','2025-05-09 05:21:27','Premium'),(76,'Breathe','Breathe is an Indian drama that explores the lives of ordinary men faced with extraordinary circumstances. Kabir (Sadh), a brilliant but non-conventional officer of the Crime Branch, puts the pieces together of seemingly unconnected deaths that lead to an unlikely suspect - the affable Danny (R.Madhavan). Kabir will not stop till he cracks the case and delivers justice..',2018,18,'posters/breathe.jpg','breathe','2025-05-09 05:22:01','Premium'),(77,'Criminal Justice','The series revolves around Vikrant\'s character Aditya who was charged for murder. One night in Mumbai, a girl hired his taxi and ended up having a one night stand under the influence of drugs. When he woke up the girl was dead with a stab in her back and knife in Aditya\'s hand. This resulted him accused for murder and rejection of bail. The remaining plot is how he goes through the criminal justice system and prove his innocence.',2019,18,'posters/criminaljustice.jpg','criminaljustice','2025-05-09 05:22:53','Standard'),(78,'Delhi Crime','It is based on the true-life investigation about a brutal gang rape in India. The case had enormous impact, paving the way for the introduction of stricter laws so the victim\'s voice will finally be heard in this developing nation.',2019,18,'posters/delhicrime.jpg','delhicrime','2025-05-09 05:23:31','Standard'),(79,'The Family Man','\'The Family Man\' is an edgy action-drama series which tells the story of a middle-class man who works for a special cell of the National Investigation Agency. While he tries to protect the nation from terrorists, he also must protect his family from the impact of his secretive, high-pressure, and low-paying job.',2019,18,'posters/familyman.jpg','familyman','2025-05-09 05:24:09','Basic'),(80,'Ghoul','When a new prisoner (Ali Saieed) at a military detention center exhibits eerie behavior, a young interrogator\'s (Nida Rahim) search for the truth becomes a battle for survival. After exposing her father\'s anti-government activities, Nida Rahim is inducted as the newest interrogator at the remote Meghdoot 31 detention center. Flashes of the past begin to haunt Nida. When sect leader Saeed is brought for questioning, his unnerving answers lead her to suspect his motives. Nida learns of the ghoul inhabiting Saeed. Upon telling her fellow interrogators, she learns the alarming truth about what its presence reveals.',2018,18,'posters/ghoul.jpg','ghoul','2025-05-09 05:24:55','Standard'),(81,'Paatal Lok','A down-and-out police officer lands the case of a lifetime when four suspects are nabbed in the assassination attempt of a prime time journalist. The case turns out to be a devious maze where nothing is what it looks like. The pursuit of it leads him to the dark netherworld: the \'Paatal Lok\', and to shocking discoveries in the pasts of the four suspects.',2020,18,'posters/paatallok.jpg','paatallok','2025-05-09 05:25:35','Standard'),(82,'Farzi','An artist who gets pulled into the murky high stakes of a con job and a fiery task force officer on the mission to rid the country of his menaces in a fast-paced, edgy one-of-a-kind thriller.',2023,18,'posters/farzi2.jpg','farzi2','2025-05-09 05:26:13','Basic'),(83,'Model Family','A single-parent family moves into a seemingly perfect neighborhood, only to uncover dark secrets lurking behind closed doors. In this twisted community, nothing is as it seems.',2020,18,'posters/modelfamily.jpg','modelfamily','2025-05-09 05:26:45','Basic'),(84,'Special OPS','The series follows Himmat Singh of the Research and Analysis Wing, who draws similar patterns from terrorist attacks and is convinced a single person is behind all the attacks. His task force team of five agents living in various parts of the world aim to catch the mastermind. The story is based on an inspiration taken from nineteen years worth of national significant events.',2020,18,'posters/specialops.jpg','specialops','2025-05-09 05:27:19','Basic');
/*!40000 ALTER TABLE `movies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `movie_id` int DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `comment` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  KEY `user_id` (`user_id`),
  KEY `movie_id` (`movie_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`movie_id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_chk_1` CHECK ((`rating` between 1 and 10))
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subscriptions`
--

DROP TABLE IF EXISTS `subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscriptions` (
  `subscription_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `plan_name` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`subscription_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `subscriptions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscriptions`
--

LOCK TABLES `subscriptions` WRITE;
/*!40000 ALTER TABLE `subscriptions` DISABLE KEYS */;
INSERT INTO `subscriptions` VALUES (1,5,'Standard',14.99,'2025-05-04','2025-06-03',0),(2,5,'Standard',14.99,'2025-05-04','2025-06-03',0),(4,5,'Standard',14.99,'2025-05-04','2025-06-03',0),(5,5,'Standard',14.99,'2025-05-04','2025-06-03',0),(6,16,'Basic',9.99,'2025-05-04','2025-06-07',0),(7,5,'Standard',14.99,'2025-05-06','2025-06-05',0),(8,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(9,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(10,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(11,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(12,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(13,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(14,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(15,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(16,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(17,5,'Standard',14.99,'2025-05-06','2025-06-05',0),(18,5,'Standard',14.99,'2025-05-06','2025-06-05',0),(19,5,'Standard',14.99,'2025-05-06','2025-06-05',0),(20,5,'Standard',14.99,'2025-05-06','2025-06-05',0),(21,5,'Standard',14.99,'2025-05-06','2025-06-05',0),(22,5,'Standard',14.99,'2025-05-06','2025-06-05',0),(23,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(24,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(25,22,'Standard',14.99,'2025-05-06','2025-06-05',0),(26,22,'Standard',14.99,'2025-05-06','2025-06-05',0),(27,5,'Standard',14.99,'2025-05-06','2025-06-05',0),(28,5,'Standard',14.99,'2025-05-06','2025-06-05',0),(29,16,'Basic',9.99,'2025-05-06','2025-06-09',0),(30,5,'Standard',14.99,'2025-05-07','2025-06-06',0),(31,5,'Standard',14.99,'2025-05-08','2025-06-07',0),(32,5,'Standard',14.99,'2025-05-08','2025-06-07',1),(33,5,'Standard',14.99,'2025-05-08','2025-06-07',1);
/*!40000 ALTER TABLE `subscriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `role` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (4,'lakshana','dsadsasada@dsd','$2a$12$/bCL7TIBZCq6xkYF1aNBvuf0f7KpBUmIiDH.i1eWZ1GWPs.HDpDdG','dsada','viewer','2025-05-03 13:44:59'),(5,'A','A@A','$2a$12$XwbD1qfqTjkghHFL.LOSQOl/.iQW9uXLR8PdiJandVXmoSXXcfEDO','A','viewer','2025-05-03 13:46:22'),(16,'B','B@B','$2a$12$aEXLfFChaVepnLmc1gxEHe43/d5Ov5CAin1GWEJaJ/hsaWwiGaBAK','B','admin','2025-05-04 12:36:52'),(20,'C','C@C','$2a$12$gGZf30d55AJhBKBTrxhHg.ih1BkI2i6pU0XxUPyEwDFbk/HhLuEvK','C','viewer','2025-05-05 15:35:57'),(22,'Z','Z@Z','$2a$12$/OwGwyDcG8pVKxxpr9ia.exCMFZEKL3clZCgtAP9LwUNvo6uyHoUy','ZZ','moderator','2025-05-06 10:06:44');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `watchlist`
--

DROP TABLE IF EXISTS `watchlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `watchlist` (
  `watchlist_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `movie_id` int DEFAULT NULL,
  `added_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`watchlist_id`),
  UNIQUE KEY `user_id` (`user_id`,`movie_id`),
  KEY `movie_id` (`movie_id`),
  CONSTRAINT `watchlist_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `watchlist_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`movie_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `watchlist`
--

LOCK TABLES `watchlist` WRITE;
/*!40000 ALTER TABLE `watchlist` DISABLE KEYS */;
INSERT INTO `watchlist` VALUES (38,5,29,'2025-05-09 05:32:37');
/*!40000 ALTER TABLE `watchlist` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-09 11:19:20
