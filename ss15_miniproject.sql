create database ss15_miniproject;
use ss15_miniproject;

create table users (
	user_id int PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL ,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
create table popost_idts (
	post_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    like_count INT DEFAULT 0,
    comment_count INT DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) references  users(user_id)
);
create table comments (
	comment_id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT,
    user_id INT, 
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) references posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) references users(user_id)
); 
create table friends (
	friendship_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    friend_id INT,
    status VARCHAR(20) CHECK (status IN ('pending', 'accepted')),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY (post_id) references posts(post_id),
    FOREIGN KEY (user_id) references users(user_id)

);
