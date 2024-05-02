/*
SQLyog Ultimate v11.11 (64 bit)
MySQL - 5.5.5-10.4.22-MariaDB : Database - rajagiri_petproduct
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`rajagiri_petproduct` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `rajagiri_petproduct`;

/*Table structure for table `brand` */

DROP TABLE IF EXISTS `brand`;

CREATE TABLE `brand` (
  `brand_id` int(11) NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(100) DEFAULT NULL,
  `brand_desc` varchar(100) DEFAULT NULL,
  `brand_status` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`brand_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `brand` */

insert  into `brand`(`brand_id`,`brand_name`,`brand_desc`,`brand_status`) values (1,'qqqqqqqqqqqq','asdddddsdfsd','1'),(2,'fdegrasd','35egerdf','1');

/*Table structure for table `card` */

DROP TABLE IF EXISTS `card`;

CREATE TABLE `card` (
  `card_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `card_no` varchar(100) DEFAULT NULL,
  `card_name` varchar(100) DEFAULT NULL,
  `expiry_date` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`card_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `card` */

insert  into `card`(`card_id`,`customer_id`,`card_no`,`card_name`,`expiry_date`) values (1,1,'1234567890123456','dfsgsge','2023-08'),(2,1,'1234123412341234','anu','2023-03');

/*Table structure for table `category` */

DROP TABLE IF EXISTS `category`;

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) DEFAULT NULL,
  `category_description` varchar(100) DEFAULT NULL,
  `status` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `category` */

insert  into `category`(`category_id`,`category_name`,`category_description`,`status`) values (1,'bags','dddzds1','1'),(2,'jewllery','fghjkl','1'),(3,'sdfsd','dv','0');

/*Table structure for table `color` */

DROP TABLE IF EXISTS `color`;

CREATE TABLE `color` (
  `color_id` int(11) NOT NULL AUTO_INCREMENT,
  `color_name` varchar(100) DEFAULT NULL,
  `color_desc` varchar(100) DEFAULT NULL,
  `color_status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`color_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `color` */

/*Table structure for table `complaint` */

DROP TABLE IF EXISTS `complaint`;

CREATE TABLE `complaint` (
  `complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `complaint` varchar(100) DEFAULT NULL,
  `reply` varchar(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`complaint_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `complaint` */

insert  into `complaint`(`complaint_id`,`customer_id`,`complaint`,`reply`,`date`) values (1,1,'good','ok','2023-01-10'),(2,1,'sssssssss','pending','2023-02-21');

/*Table structure for table `courier` */

DROP TABLE IF EXISTS `courier`;

CREATE TABLE `courier` (
  `courier_id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `courier_name` varchar(100) DEFAULT NULL,
  `courier_building_name` varchar(100) DEFAULT NULL,
  `courier_street` varchar(100) DEFAULT NULL,
  `courier_city` varchar(100) DEFAULT NULL,
  `courier_state` varchar(100) DEFAULT NULL,
  `courier_pincode` varchar(100) DEFAULT NULL,
  `courier_phone` varchar(100) DEFAULT NULL,
  `courier_email` varchar(100) DEFAULT NULL,
  `date_added` varchar(100) DEFAULT NULL,
  `courier_status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`courier_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `courier` */

insert  into `courier`(`courier_id`,`staff_id`,`username`,`courier_name`,`courier_building_name`,`courier_street`,`courier_city`,`courier_state`,`courier_pincode`,`courier_phone`,`courier_email`,`date_added`,`courier_status`) values (1,0,'hai@gmail.com','user qwerty1','xfdsgdsg1','xfdsgdsg1','ddgdsgdsg1','dgdsgd1','123456','0234567890','student1@gmail.com','2023-01-21','0'),(2,0,'dcrfkd@ds','fs','dsg','dsg','sdg','szdg','741258','9874563210','dgdg@jdh','2023-02-22','1'),(3,0,'annu@gmail.com','dvfjb','ndkn','qdsknjh','nksdq','jnjdj','789456','8561264561',NULL,'2023-03-10','1');

/*Table structure for table `customer` */

DROP TABLE IF EXISTS `customer`;

CREATE TABLE `customer` (
  `customer_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) DEFAULT NULL,
  `customer_fname` varchar(100) DEFAULT NULL,
  `customer_lname` varchar(100) DEFAULT NULL,
  `customer_houser_name` varchar(100) DEFAULT NULL,
  `customer_street` varchar(100) DEFAULT NULL,
  `customer_city` varchar(100) DEFAULT NULL,
  `customer_state` varchar(100) DEFAULT NULL,
  `customer_pincode` varchar(100) DEFAULT NULL,
  `customer_phone` varchar(100) DEFAULT NULL,
  `customer_email` varchar(100) DEFAULT NULL,
  `customer_status` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `customer` */

insert  into `customer`(`customer_id`,`username`,`customer_fname`,`customer_lname`,`customer_houser_name`,`customer_street`,`customer_city`,`customer_state`,`customer_pincode`,`customer_phone`,`customer_email`,`customer_status`) values (1,'user@gmail.com','user','qwerty','xfdsgdsg','gsdgdsg','ddgdsgdsg','dgdsgd','123456','2345678907','student@gmail.com',1);

/*Table structure for table `delivery` */

DROP TABLE IF EXISTS `delivery`;

CREATE TABLE `delivery` (
  `delivery_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_master_id` int(11) DEFAULT NULL,
  `courier_id` int(11) DEFAULT NULL,
  `delivery_date` varchar(100) DEFAULT NULL,
  `status` varchar(41) DEFAULT NULL,
  PRIMARY KEY (`delivery_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `delivery` */

insert  into `delivery`(`delivery_id`,`order_master_id`,`courier_id`,`delivery_date`,`status`) values (1,3,1,'2023-01-10','Delivered'),(2,5,1,'2023-02-24','Delivered');

/*Table structure for table `login` */

DROP TABLE IF EXISTS `login`;

CREATE TABLE `login` (
  `username` varchar(100) NOT NULL,
  `password` varchar(100) DEFAULT NULL,
  `user_type` varchar(100) DEFAULT NULL,
  `status` varchar(4) DEFAULT NULL,
  PRIMARY KEY (`username`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `login` */

insert  into `login`(`username`,`password`,`user_type`,`status`) values ('admin@gmail.com','admin','admin','1'),('hai@gmail.com','hai','courier','1'),('courier@gmail.com','cou','courier','1'),('renuka@gmail.com','1234','staff','1'),('user@gmail.com','user','customer','1'),('rivin@mail','741852963','staff','1'),('dcrfkd@ds','1234','courier','1'),('amal@gmail.com','amal','staff','1'),('rahul@gmail.com','rahul','staff','1'),('annu@gmail.com','annu','courier','1');

/*Table structure for table `order_details` */

DROP TABLE IF EXISTS `order_details`;

CREATE TABLE `order_details` (
  `order_details_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_master_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(100) DEFAULT NULL,
  `total_price` int(100) DEFAULT NULL,
  PRIMARY KEY (`order_details_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

/*Data for the table `order_details` */

insert  into `order_details`(`order_details_id`,`order_master_id`,`product_id`,`quantity`,`total_price`) values (4,3,1,201,120600),(3,2,1,1,600),(5,4,2,11,2640),(6,5,1,2,1200),(7,6,1,2,1200),(8,6,4,3,816);

/*Table structure for table `order_master` */

DROP TABLE IF EXISTS `order_master`;

CREATE TABLE `order_master` (
  `order_master_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `total_amount` int(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL,
  `order_status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`order_master_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `order_master` */

insert  into `order_master`(`order_master_id`,`customer_id`,`total_amount`,`date`,`order_status`) values (2,1,600,'2023-01-10','Picked'),(3,1,120600,'2023-01-10','Delivered'),(4,1,2640,'2023-01-10','paid'),(5,1,1200,'2023-02-24','Delivered'),(6,1,2016,'2023-02-27','pending');

/*Table structure for table `payment` */

DROP TABLE IF EXISTS `payment`;

CREATE TABLE `payment` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_master_id` int(11) DEFAULT NULL,
  `amount` varchar(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`payment_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

/*Data for the table `payment` */

insert  into `payment`(`payment_id`,`order_master_id`,`amount`,`date`) values (1,2,'600','2023-01-10'),(2,3,'120600','2023-01-10'),(3,4,'2640','2023-02-21'),(4,5,'1200','2023-02-24');

/*Table structure for table `product` */

DROP TABLE IF EXISTS `product`;

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL AUTO_INCREMENT,
  `subcategory_id` int(11) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `product_description` varchar(100) DEFAULT NULL,
  `product_image` varchar(1000) DEFAULT NULL,
  `stock` int(11) unsigned zerofill DEFAULT NULL,
  `product_status` varchar(1) DEFAULT NULL,
  `profit_percentage` varchar(50) DEFAULT NULL,
  `expiry` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `product` */

insert  into `product`(`product_id`,`subcategory_id`,`product_name`,`product_description`,`product_image`,`stock`,`product_status`,`profit_percentage`,`expiry`) values (1,1,'80oty91','wertvc','static/image93ab001b-9eb5-47c0-aa14-bf4db290ea20wiggles.jpeg',00000005018,'1','20','2023-04-15'),(2,1,'uiuyiu','jiohjohy','static/image1416105b-42f1-4941-a15b-5e7eed64081ebackground-images-hd-1.webp',00000000000,'0','25','2023-04-15'),(3,2,'NAMEee','sdbcsdbksk789ds','static/imaged05b4a83-2de4-4c9a-8d01-2f83a1f9d91forijen.jpeg',00000000232,'1','10','2023-05-15'),(4,1,'dfw','fgbd','static/image25c0bc53-5ea4-4cba-b5dc-00aaa971cd5cw1.jpg',00000000065,'1','15','2023-06-15'),(5,2,'qwertyu','dbvjdsjd','static/imagee5803a52-ddb2-4009-ab4f-772a0ad990a3w5.webp',00000000100,'1','20','2023-06-15'),(6,0,'qwertyuyuijnhjdbrjh','nfvdjkerhdkfjrebv','static/image2b884917-4b7c-4b07-a458-8c99d1bdffe4w2.webp',00000000020,'1','20','2023-06-12');

/*Table structure for table `purchase_child` */

DROP TABLE IF EXISTS `purchase_child`;

CREATE TABLE `purchase_child` (
  `purchase_child_id` int(11) NOT NULL AUTO_INCREMENT,
  `purchase_master_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `cost_price` varchar(100) DEFAULT NULL,
  `selling_price` varchar(100) DEFAULT NULL,
  `quantity` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`purchase_child_id`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=latin1;

/*Data for the table `purchase_child` */

insert  into `purchase_child`(`purchase_child_id`,`purchase_master_id`,`product_id`,`cost_price`,`selling_price`,`quantity`) values (1,1,1,'100100','600','201'),(2,2,2,'600','240','3'),(3,3,2,'20000','2400','10'),(4,4,3,'60000','720','100'),(5,5,5,'30000','360','100'),(6,5,4,'30200','362','100'),(7,6,4,'6000','600','12'),(8,7,6,'4000','240','20'),(9,8,4,'4050','108','45'),(10,9,3,'2684','146','22'),(11,10,4,'5000','300.0','20'),(12,11,1,'2500','300.0','10'),(13,12,1,'2500','300.0','10'),(14,13,3,'1000','110.0','10');

/*Table structure for table `purchase_master` */

DROP TABLE IF EXISTS `purchase_master`;

CREATE TABLE `purchase_master` (
  `purchase_master_id` int(11) NOT NULL AUTO_INCREMENT,
  `vendor_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `total` varchar(100) DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`purchase_master_id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;

/*Data for the table `purchase_master` */

insert  into `purchase_master`(`purchase_master_id`,`vendor_id`,`staff_id`,`total`,`status`,`date`) values (1,1,0,'100100','purchased','2023-01-08'),(2,2,0,'600','purchased','2023-01-08'),(3,2,2,'20000','purchased','2023-02-21'),(4,3,0,'60000','purchased','2023-03-10'),(5,1,0,'60200','purchased','2023-03-11'),(6,1,0,'6000','purchased','2023-03-11'),(7,3,0,'4000','purchased','2023-03-11'),(8,1,0,'4050','purchased','2023-03-11'),(9,2,0,'2684','purchased','2023-03-11'),(10,1,0,'5000','purchased','2023-03-13'),(11,3,0,'2500','purchased','2023-03-13'),(12,2,0,'2500','purchased','2023-03-13'),(13,3,0,'1000','purchased','2023-03-13');

/*Table structure for table `staff` */

DROP TABLE IF EXISTS `staff`;

CREATE TABLE `staff` (
  `staff_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) DEFAULT NULL,
  `staff_fname` varchar(100) DEFAULT NULL,
  `staff_lname` varchar(100) DEFAULT NULL,
  `staff_house_name` varchar(100) DEFAULT NULL,
  `staff_street` varchar(100) DEFAULT NULL,
  `staff_city` varchar(100) DEFAULT NULL,
  `staff_state` varchar(100) DEFAULT NULL,
  `staff_pincode` varchar(100) DEFAULT NULL,
  `staff_phone` varchar(100) DEFAULT NULL,
  `staff_email` varchar(100) DEFAULT NULL,
  `staff_salary` varchar(100) DEFAULT NULL,
  `date_added` varchar(100) DEFAULT NULL,
  `staff_status` varchar(100) DEFAULT NULL,
  `staff_dist` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`staff_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `staff` */

insert  into `staff`(`staff_id`,`username`,`staff_fname`,`staff_lname`,`staff_house_name`,`staff_street`,`staff_city`,`staff_state`,`staff_pincode`,`staff_phone`,`staff_email`,`staff_salary`,`date_added`,`staff_status`,`staff_dist`) values (1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(2,'renuka@gmail.com','user1','qwerty1','xfdsgdsg1','gsdgdsg1','ddgdsgdsg1','sdnsadas1','123456','1234567890','student1@gmail.com','5001','2023-01-22','0',NULL),(3,'rivin@mail','Rivin','Ravi','wsdfs','dsg','zagdvaz','zagd','741852','9638527410','rivi@mail','10000','2023-02-22','1',NULL),(4,'amal@gmail.com','Amal','Das','aaaaaaaaaaaa','qqqqqqqqqqqqq','wwwwwwwwwwww','kerala','852369','9876543210',NULL,NULL,'Ekm','2023-03-10','disss'),(5,'rahul@gmail.com','Rahul','Raj','sadd','fve','fwsfews','fvesd','987456','9874563210',NULL,NULL,'2023-03-10','1','qeqd');

/*Table structure for table `subcategory` */

DROP TABLE IF EXISTS `subcategory`;

CREATE TABLE `subcategory` (
  `subcategory_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) DEFAULT NULL,
  `subcategory_name` varchar(100) DEFAULT NULL,
  `subcategory_description` varchar(100) DEFAULT NULL,
  `sub_status` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`subcategory_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `subcategory` */

insert  into `subcategory`(`subcategory_id`,`category_id`,`subcategory_name`,`subcategory_description`,`sub_status`) values (1,1,'bag','dfghjk1','1'),(2,2,'ring','fgfgfs','1'),(3,1,'wefw','gews','1');

/*Table structure for table `vendor` */

DROP TABLE IF EXISTS `vendor`;

CREATE TABLE `vendor` (
  `vendor_id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) DEFAULT NULL,
  `vendor_name` varchar(100) DEFAULT NULL,
  `vendor_building_name` varchar(100) DEFAULT NULL,
  `vendor_street` varchar(100) DEFAULT NULL,
  `vendor_city` varchar(100) DEFAULT NULL,
  `vendor_state` varchar(100) DEFAULT NULL,
  `vendor_pincode` varchar(100) DEFAULT NULL,
  `vendor_phone` varchar(100) DEFAULT NULL,
  `vendor_email` varchar(100) DEFAULT NULL,
  `date_added` varchar(100) DEFAULT NULL,
  `vendor_status` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`vendor_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `vendor` */

insert  into `vendor`(`vendor_id`,`staff_id`,`vendor_name`,`vendor_building_name`,`vendor_street`,`vendor_city`,`vendor_state`,`vendor_pincode`,`vendor_phone`,`vendor_email`,`date_added`,`vendor_status`) values (1,0,'user qwerty1','xfdsgdsg1','xfdsgdsg1','ddgdsgdsg1','dgdsgd1','123456','1234678901','student@gmail.com','2023-01-27','1'),(2,0,'ujkuyky1','kjukyh1','jjkyuk1','jkjhkhjm1','jkjhkhj1','123456','1234560987','mkh@gmail.com','2023-01-08','1'),(3,0,'rdg','fdb','dfbd','sdb','shbs','741258','7412589630','dsds@dskv','2023-02-22','1');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
