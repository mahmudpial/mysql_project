-- //rename file to index.php and you will be able to run it in a PHP environment and show display all results your localhost

< ? php $connection = new mysqli (
    'localhost',
    'root',
    '',
    'blog'
);

$connection -> query ("CREATE DATABASE blog");

--// Table  structure for table `comments`

$connection -> query (
    'CREATE TABLE comments (
    id INT(20) NOT NULL,
    post_id INT(20) DEFAULT NULL,
    user_id INT(20) DEFAULT NULL,
    body TEXT,
    create_at timestamp NULL DEFAULT CURRENT_TIMESTAMP
    )'
);

--//  Dumping data for table `comments`

$sql = "INSERT INTO comments (id, post_id, user_id, body , create_at) VALUES (1, 1,3, 'Great post!', '2025-09-25 14:36:50'),
(2, 1,2, 'Thanks for sharing.', '2025-09-25 15:00:00'),
(3, 2,1, 'Very informative.', '2025-09-26 10:15:30'),
(4, 3,4, 'I learned a lot from this article.', '2025-09-26 11:20:45')";

if ($connection->query($sql) === TRUE) {
    echo "New records created successfully";

} else { echo "Error: " . $sql . "<br>" . $connection->error;

}

--// Table  structure for table `posts`
$connection -> query (
    'CREATE TABLE posts(
  id INT NOT NULL,
  title VARCHAR(255) DEFAULT NULL,
  slug VARCHAR(255) DEFAULT NULL,
  body TEXT,
  author_id INT DEFAULT NULL,
  created_at timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
)'
);

--//  Dumping data for table `posts`
$sql = "INSERT INTO posts (id, title, slug, body, author_id, created_at, updated_at) VALUES 
(1, 'First Post', 'first-post', 'This is the body of the first post.', 1, '2025-09-25 14:00:00', '2025-09-25 14:00:00'),
(2, 'Second Post', 'second-post', 'This is the body of the second post.', 2, '2025-09-26 10:00:00', '2025-09-26 10:00:00'),
(3, 'Third Post', 'third-post', 'This is the body of the third post.', 3, '2025-09-27 09:30:00', '2025-09-27 09:30:00')";

if ($connection->query($sql) === TRUE) {
    echo "New records created successfully";

} else { echo "Error: " . $sql . "<br>" . $connection->error;

}

--// Table  structure for table `post_tag`
$connection -> query (
    'CREATE TABLE post_tag (
  post_id INT NOT NULL,
  tag_id INT NOT NULL
)'
);

--//  Dumping data for table `post_tag`

$sql = "INSERT INTO post_tag (post_id, tag_id) VALUES 
(1, 1),
(1, 2),
(2, 2),
(2, 3)";

if ($connection->query($sql) === TRUE) {
    echo "New records created successfully";

} else { echo "Error: " . $sql . "<br>" . $connection->error;

}

--// Table structure for table `tags`

$connection -> query (
    'CREATE TABLE tags (
  id INT NOT NULL,
  name VARCHAR(50) DEFAULT NULL
)'
);

--//  Dumping data for table `tags`

$sql = "INSERT INTO tags (id, name) VALUES
(1, 'PHP'),
(2, 'Laravel'),
(3, 'SQL')";

if ($connection->query($sql) === TRUE) {
    echo "New records created successfully";

} else { echo "Error: " . $sql . "<br>" . $connection->error;

}

--// Table structure for table `users`

$connection -> query (
    'CREATE TABLE users(
  id INT NOT NULL,
  name VARCHAR(255) DEFAULT NULL,
  email VARCHAR(255) DEFAULT NULL,
  password VARCHAR(255) DEFAULT NULL,
  created_at timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
)'
);

--//  Dumping data for table `users`
$sql = "INSERT INTO users (id, name, email, password, created_at, updated_at) VALUES
(1, 'Alice', 'alice@example.com', 'pass1', '2025-09-25 14:36:49', '2025-09-25 14:36:49'),
(2, 'Bob', 'bob@example.com', 'pass2', '2025-09-25 14:36:49', '2025-09-25 14:36:49'),
(3, 'Charlie', 'charlie@example.com', 'pass3', '2025-09-25 14:36:49', '2025-09-25 14:36:49')";

if ($connection->query($sql) === TRUE) {
    echo "New records created successfully";

} else { echo "Error: " . $sql . "<br>" . $connection->error;

}

--// Indexes for table `comments`
$connection -> query (
    'ALTER TABLE comments
  ADD PRIMARY KEY (id),
  ADD KEY post_id (post_id),
  ADD KEY user_id (user_id)'
);

--// -- Indexes for table `posts`

$connection -> query (
    'ALTER TABLE posts
  ADD PRIMARY KEY (id),
  ADD KEY author_id (author_id)'
);

--//  Indexes for table `post_tag`
$connection -> query (
    'ALTER TABLE post_tag
  ADD PRIMARY KEY (post_id, tag_id),
  ADD KEY tag_id (tag_id)'
);

--// -- Indexes for table `tags`
$connection -> query ( 'ALTER TABLE tags ADD PRIMARY KEY (id)' );

--// -- Indexes for table `users`
$connection -> query (
    'ALTER TABLE users
  ADD PRIMARY KEY (id),
  ADD UNIQUE KEY email (email)'
);

--// AUTO_INCREMENT for table `comments`

$connection -> query (
    'ALTER TABLE comments
  MODIFY id INT(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4'
);

--// AUTO_INCREMENT for table `posts`
$connection -> query (
    'ALTER TABLE posts
  MODIFY id INT NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6'
);

--// AUTO_INCREMENT for table `tags`
$connection -> query (
    'ALTER TABLE tags
  MODIFY id INT NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4'
);

---// AUTO_INCREMENT for table `users`
$connection -> query (
    'ALTER TABLE users
  MODIFY id INT NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4'
);

--//Constraints for table `comments`
$connection -> query (
    'ALTER TABLE comments
  ADD CONSTRAINT comments_ibfk_1 FOREIGN KEY (post_id) REFERENCES posts (id),
  ADD CONSTRAINT comments_ibfk_2 FOREIGN KEY (user_id) REFERENCES users (id)'
);

--//Constraints for table `posts`
$connection -> query (
    'ALTER TABLE posts
  ADD CONSTRAINT posts_ibfk_1 FOREIGN KEY (author_id) REFERENCES users (id)'
);

--//Constraints for table `post_tag`
$connection -> query (
    'ALTER TABLE post_tag
  ADD CONSTRAINT post_tag_ibfk_1 FOREIGN KEY (post_id) REFERENCES posts (id),
  ADD CONSTRAINT post_tag_ibfk_2 FOREIGN KEY (tag_id) REFERENCES tags (id)'
);

--// ..........................................................................................

--// HERE ARE THE QUERIES: (1-9)

--//1. display all columns and all rows from the posts table
$result = $connection -> query ('SELECT * FROM posts');

while ($row = $result->fetch_assoc()) {
    echo 'ID: ' . $row['id'] . ' - Title: ' . $row['title'] . ' - Body: ' . $row['body'] . '<br>';

} echo "<br>";
--//2. show the post titles along with the corresponding author’s name
$result = $connection -> query (
    'SELECT posts.title, users.name AS author_name
FROM posts
JOIN users ON posts.author_id = users.id'
);

while ($row = $result->fetch_assoc()) {
    echo 'Title: ' . $row['title'] . ' - Author: ' . $row['author_name'] . '<br>';

} echo "<br>";

--//3. Inserts a new row into the posts table with the "My new value for user 2" values for author_id = 2
$connection -> query (
    "INSERT INTO posts (title, slug, body, author_id) VALUES ('My new post', 'my-new-post', 'This is the body of my new post.', 2)"
);

echo "New record created successfully";

echo "<br>";
--//4. change the title of the post with id = 1 to 'Updated First Post'
$connection -> query (
    "UPDATE posts SET title = 'Updated First Post' WHERE id = 1"
);

echo "Record updated successfully";

echo "<br>";

--//5. Find the number of posts written by each author
$result = $connection -> query (
    'SELECT users.name AS author_name, COUNT(posts.id) AS post_count
FROM users
LEFT JOIN posts ON users.id = posts.author_id
GROUP BY users.id, users.name'
);

while ($row = $result->fetch_assoc()) {
    echo 'Author: ' . $row['author_name'] . ' - Number of Posts: ' . $row['post_count'] . '<br>';

} echo "<br>";

--//6. display the newest posts first
$result = $connection -> query (
    'SELECT * FROM posts ORDER BY created_at DESC'
);

while ($row = $result->fetch_assoc()) {
    echo 'ID: ' . $row['id'] . ' - Title: ' . $row['title'] . ' - Created At: ' . $row['created_at'] . '<br>';

} echo "<br>";

--//7. display the newest two (02) posts
$result = $connection -> query (
    'SELECT * FROM posts ORDER BY created_at DESC LIMIT 2'
);

while ($row = $result->fetch_assoc()) {
    echo 'ID: ' . $row['id'] . ' - Title: ' . $row['title'] . ' - Created At: ' . $row['created_at'] . '<br>';

} echo "<br>";

--//8. show only those posts that have comments.
$result = $connection -> query (
    'SELECT DISTINCT posts.*
FROM posts
JOIN comments ON posts.id = comments.post_id'
);

while ($row = $result->fetch_assoc()) {
    echo 'ID: ' . $row['id'] . ' - Title: ' . $row['title'] . '<br>';

} echo "<br>";

--//9. display multiple tags of a single post as comma-separated values
$result = $connection -> query (
    'SELECT posts.title, GROUP_CONCAT(tags.name SEPARATOR \', \') AS tag_names
FROM posts
JOIN post_tag ON posts.id = post_tag.post_id
JOIN tags ON post_tag.tag_id = tags.id
GROUP BY posts.id, posts.title'
);

while ($row = $result->fetch_assoc()) {
    echo 'Title: ' . $row['title'] . ' - Tags: ' . $row['tag_names'] . '<br>';

}