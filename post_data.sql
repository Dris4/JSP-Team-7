CREATE TABLE `post_data` (
  `post_ID` int NOT NULL,
  `post_userID` varchar(50) NOT NULL,
  `post_title` varchar(255) NOT NULL,
  `post_content` text NOT NULL,
  `post_date` timestamp NOT NULL,
  `post_views` int NOT NULL,
  PRIMARY KEY (`post_ID`),
  UNIQUE KEY `post_ID_UNIQUE` (`post_ID`)
)
