-- ============================================================================
-- Seed: Microsoft Interview Questions (Reported practice questions)
-- Note: Verified is set to false. These are compiled interview practice questions.
-- TODO(me): verify each question and answer
-- ============================================================================

begin;

-- ----------------------------------------------------------------------------
-- 1. CODING QUESTIONS (8 questions: microsoft-001 through microsoft-008)
-- ----------------------------------------------------------------------------

-- microsoft-001: Valid Parentheses (Stacks and queues, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'microsoft-001',
  'microsoft',
  'coding',
  'Valid Parentheses',
  'Stacks and queues',
  'easy',
  null,
  'LeetCode Microsoft company-tagged problems',
  false,
  10,
  'Given a string s containing only the characters ''('', '')'', ''{'', ''}'', ''['' and '']'', determine if the input string is valid.' || E'\n\n' ||
  'An input string is valid if:' || E'\n' ||
  '1. Open brackets must be closed by the same type of brackets.' || E'\n' ||
  '2. Open brackets must be closed in the correct order.' || E'\n' ||
  '3. Every close bracket has a corresponding open bracket of the same type.',
  '[{"input": "s = ''()[]{}''", "output": "true", "explanation": "Every opening bracket is properly paired and closed in sequence."}, {"input": "s = ''(]''", "output": "false", "explanation": "The opening parenthesis is closed by a mismatched square bracket."}]'::jsonb,
  '1 <= s.length <= 10^4' || E'\n' || 's consists of parentheses only: ''()[]{}''.',
  '["Use a stack to remember opening brackets as you scan the string from left to right.", "When you encounter a closing bracket, check whether the stack is non-empty and its top element matches the corresponding opening type.", "If it matches, pop the top element; otherwise, the string is invalid. At the end, the stack must be completely empty."]'::jsonb,
  1
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- microsoft-002: Add Two Numbers (linked lists) (Linked lists, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'microsoft-002',
  'microsoft',
  'coding',
  'Add Two Numbers (linked lists)',
  'Linked lists',
  'medium',
  null,
  'LeetCode Microsoft company-tagged problems',
  false,
  20,
  'You are given two non-empty linked lists representing two non-negative integers. The digits are stored in reverse order, meaning that the 1''s digit is located at the head of the list. Add the two numbers and return the sum as a linked list in the exact same reverse-digit format.' || E'\n\n' ||
  'You may assume the two numbers do not contain any leading zero, except the number 0 itself.',
  '[{"input": "l1 = [2, 4, 3], l2 = [5, 6, 4]", "output": "[7, 0, 8]", "explanation": "The lists represent 342 + 465 = 807, which is stored in reverse as [7, 0, 8]."}, {"input": "l1 = [9, 9], l2 = [1]", "output": "[0, 0, 1]", "explanation": "99 + 1 = 100, which is represented in reverse as [0, 0, 1]."}]'::jsonb,
  'The number of nodes in each linked list is in the range [1, 100].' || E'\n' || '0 <= Node.val <= 9' || E'\n' || 'It is guaranteed that the list represents a number that does not have leading zeros.',
  '["Traverse both lists simultaneously node by node, keeping track of an integer carry initialized to 0.", "At each step, calculate sum = val1 + val2 + carry. The new digit is sum % 10, and the updated carry is sum / 10.", "Do not forget to append an extra node if carry > 0 after both lists have been fully traversed."]'::jsonb,
  2
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- microsoft-003: Merge Intervals (Arrays and strings, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'microsoft-003',
  'microsoft',
  'coding',
  'Merge Intervals',
  'Arrays and strings',
  'medium',
  null,
  'LeetCode Microsoft company-tagged problems',
  false,
  20,
  'Given an array of intervals where intervals[i] = [start_i, end_i], merge all overlapping intervals and return an array of the non-overlapping intervals that cover all the intervals in the input.',
  '[{"input": "intervals = [[1, 3], [2, 6], [8, 10], [15, 18]]", "output": "[[1, 6], [8, 10], [15, 18]]", "explanation": "Since intervals [1, 3] and [2, 6] overlap, they merge together into [1, 6]."}, {"input": "intervals = [[1, 4], [4, 5]]", "output": "[[1, 5]]", "explanation": "Intervals [1, 4] and [4, 5] touch at 4 and are considered overlapping, merging into [1, 5]."}]'::jsonb,
  '1 <= intervals.length <= 10^4' || E'\n' || 'intervals[i].length == 2' || E'\n' || '0 <= start_i <= end_i <= 10^4',
  '["Sort the intervals by their start times in ascending order.", "Iterate through the sorted intervals. If the current interval overlaps with the last merged interval (current.start <= last.end), merge them by setting last.end = max(last.end, current.end).", "If there is no overlap, append the current interval as a new entry in your merged list."]'::jsonb,
  3
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- microsoft-004: Validate Binary Search Tree (Trees and BSTs, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'microsoft-004',
  'microsoft',
  'coding',
  'Validate Binary Search Tree',
  'Trees and BSTs',
  'medium',
  null,
  'LeetCode Microsoft company-tagged problems',
  false,
  20,
  'Given the root of a binary tree, determine if it is a valid binary search tree (BST).' || E'\n\n' ||
  'A valid BST is defined as follows:' || E'\n' ||
  '- The left subtree of a node contains only nodes with keys strictly less than the node''s key.' || E'\n' ||
  '- The right subtree of a node contains only nodes with keys strictly greater than the node''s key.' || E'\n' ||
  '- Both the left and right subtrees must also be binary search trees.',
  '[{"input": "root = [2, 1, 3]", "output": "true", "explanation": "The root value is 2, with left child 1 (< 2) and right child 3 (> 2), satisfying BST rules."}, {"input": "root = [5, 1, 4, null, null, 3, 6]", "output": "false", "explanation": "The root is 5, but its right child 4 has a left child 3, violating the BST rule because 4 is not greater than root 5."}]'::jsonb,
  'The number of nodes in the tree is in the range [1, 10^4].' || E'\n' || '-2^31 <= Node.val <= 2^31 - 1',
  '["Checking only parent-child relationships is insufficient; every node must satisfy upper and lower bounds established by all of its ancestors.", "Pass valid range boundaries (low, high) during recursion. Initially, the root is bounded by (-infinity, +infinity).", "When recursing left, update high = node.val; when recursing right, update low = node.val. Alternatively, an in-order traversal of a valid BST must yield strictly ascending values."]'::jsonb,
  4
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- microsoft-005: Generate Parentheses (Recursion and backtracking, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'microsoft-005',
  'microsoft',
  'coding',
  'Generate Parentheses',
  'Recursion and backtracking',
  'medium',
  null,
  'LeetCode Microsoft company-tagged problems',
  false,
  20,
  'Given an integer n, generate all combinations of well-formed parentheses containing exactly n pairs of opening and closing parentheses.',
  '[{"input": "n = 3", "output": "[\"((()))\", \"(()())\", \"(())()\", \"()(())\", \"()()()\"]", "explanation": "All 5 unique combinations of 3 balanced pairs are generated."}, {"input": "n = 1", "output": "[\"()\"]", "explanation": "Only one balanced pair exists for n = 1."}]'::jsonb,
  '1 <= n <= 8',
  '["Use backtracking to build strings character by character while keeping track of the count of open and close brackets used so far.", "You can add an opening bracket ''('' as long as the count of open brackets is less than n.", "You can add a closing bracket '')'' only if the count of close brackets is strictly less than the count of open brackets. Stop when string length reaches 2 * n."]'::jsonb,
  5
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- microsoft-006: Word Break (Dynamic programming, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'microsoft-006',
  'microsoft',
  'coding',
  'Word Break',
  'Dynamic programming',
  'medium',
  null,
  'LeetCode Microsoft company-tagged problems',
  false,
  20,
  'Given a string s and a dictionary of strings wordDict, return true if s can be segmented into a space-separated sequence of one or more dictionary words. Note that the same word in the dictionary may be reused multiple times in the segmentation.',
  '[{"input": "s = ''leetcode'', wordDict = [''leet'', ''code'']", "output": "true", "explanation": "Return true because ''leetcode'' can be segmented as ''leet code''."}, {"input": "s = ''catsandog'', wordDict = [''cats'', ''dog'', ''sand'', ''and'', ''cat'']", "output": "false", "explanation": "No combination of dictionary words can completely segment ''catsandog''."}]'::jsonb,
  '1 <= s.length <= 300' || E'\n' || '1 <= wordDict.length <= 1000' || E'\n' || '1 <= wordDict[i].length <= 20' || E'\n' || 's and wordDict[i] consist of only lowercase English letters.' || E'\n' || 'All strings in wordDict are unique.',
  '["Define a boolean array dp of size n + 1, where dp[i] represents whether prefix s[0...i-1] can be segmented using dictionary words.", "Base case: dp[0] = true (empty string can always be formed).", "For each index i from 1 to n, iterate over j from 0 to i - 1. If dp[j] is true and substring s[j...i-1] is present in wordDict, mark dp[i] = true and break."]'::jsonb,
  6
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- microsoft-007: Merge k Sorted Lists (Heaps and priority queues, Hard, 30 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'microsoft-007',
  'microsoft',
  'coding',
  'Merge k Sorted Lists',
  'Heaps and priority queues',
  'hard',
  null,
  'LeetCode Microsoft company-tagged problems',
  false,
  30,
  'You are given an array of k linked lists lists, each linked list is sorted in ascending order. Merge all the linked lists into one single sorted linked list and return its head.',
  '[{"input": "lists = [[1, 4, 5], [1, 3, 4], [2, 6]]", "output": "[1, 1, 2, 3, 4, 4, 5, 6]", "explanation": "Merging all 3 ascending lists produces a single consolidated ascending list."}, {"input": "lists = []", "output": "[]", "explanation": "An empty array of lists yields an empty merged linked list."}]'::jsonb,
  'k == lists.length' || E'\n' || '0 <= k <= 10^4' || E'\n' || '0 <= lists[i].length <= 500' || E'\n' || '-10^4 <= lists[i][j] <= 10^4' || E'\n' || 'lists[i] is sorted in ascending order.' || E'\n' || 'The sum of lists[i].length will not exceed 10^4.',
  '["A pairwise sequential merge takes O(k * N) time, which is inefficient. Consider using a min-heap (priority queue).", "Push the head node of each of the k non-empty linked lists into a min-heap.", "Repeatedly extract the minimum node from the heap, append it to your result list, and if that node has a next pointer, push node.next into the heap. This achieves O(N log k) overall time complexity."]'::jsonb,
  7
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- microsoft-008: Number of Islands (Graphs, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'microsoft-008',
  'microsoft',
  'coding',
  'Number of Islands',
  'Graphs',
  'medium',
  null,
  'LeetCode Microsoft company-tagged problems',
  false,
  20,
  'Given an m x n 2D binary grid grid which represents a map of ''1''s (land) and ''0''s (water), return the number of islands. An island is surrounded by water and is formed by connecting adjacent lands horizontally or vertically. You may assume all four edges of the grid are completely surrounded by water.',
  '[{"input": "grid = [[\"1\",\"1\",\"0\"],[\"1\",\"1\",\"0\"],[\"0\",\"0\",\"1\"]]", "output": "2", "explanation": "The top-left four 1s form one connected island, while the bottom-right 1 forms a second island."}, {"input": "grid = [[\"1\",\"0\"],[\"0\",\"1\"]]", "output": "2", "explanation": "Diagonal connections do not link islands, so the two land cells count as 2 distinct islands."}]'::jsonb,
  'm == grid.length' || E'\n' || 'n == grid[i].length' || E'\n' || '1 <= m, n <= 300' || E'\n' || 'grid[i][j] is ''0'' or ''1''.',
  '["Scan through each cell in the grid with a nested loop.", "Whenever you encounter a ''1'', increment your island counter and immediately initiate a graph traversal (BFS or DFS).", "During the traversal, visit all 4 adjacent neighbors and sink or mark visited land cells as ''0'' to prevent counting them more than once."]'::jsonb,
  8
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;


-- ----------------------------------------------------------------------------
-- 2. MCQ QUESTIONS & ANSWERS (7 questions: microsoft-009 through microsoft-015)
-- ----------------------------------------------------------------------------

-- microsoft-009: Getters and setters (OOP, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'microsoft-009',
  'microsoft',
  'mcq',
  'Getters and setters',
  'OOP',
  'easy',
  null,
  'GeeksforGeeks Microsoft theory questions (generic list)',
  false,
  10,
  'A class keeps its fields private and lets other code reach them only through getter and setter methods. Which OOP idea does this mainly show?',
  '[
    "Abstraction",
    "Encapsulation",
    "Inheritance",
    "Polymorphism"
  ]'::jsonb,
  'Encapsulation is the practice of bundling data attributes and the methods that operate on them inside a single unit while restricting direct external access to internal state. By declaring fields private and exposing getters and setters, a class controls how values are validated and accessed.',
  9
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('microsoft-009', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- microsoft-010: Load balancer (System design, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'microsoft-010',
  'microsoft',
  'mcq',
  'Load balancer',
  'System design',
  'easy',
  null,
  'GeeksforGeeks Microsoft theory questions (generic list)',
  false,
  10,
  'What is the main job of a load balancer placed in front of several application servers?',
  '[
    "Permanently store user sessions",
    "Encrypt the database at rest",
    "Convert long URLs into short codes",
    "Spread incoming requests across servers and avoid sending traffic to unhealthy ones"
  ]'::jsonb,
  'A load balancer sits between clients and a backend server pool to distribute incoming network traffic evenly using routing algorithms like round-robin or least-connections. It also regularly performs health checks to ensure traffic is only routed to responsive, healthy instances.',
  10
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('microsoft-010', 3)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- microsoft-011: Caching (System design, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'microsoft-011',
  'microsoft',
  'mcq',
  'Caching',
  'System design',
  'easy',
  null,
  'GeeksforGeeks Microsoft theory questions (generic list)',
  false,
  10,
  'Why do many systems put a cache in front of a database?',
  '[
    "To serve frequently requested data faster and reduce load on the database",
    "To guarantee that data is never out of date",
    "To remove the need for database backups",
    "To increase the database''s total storage capacity"
  ]'::jsonb,
  'Caches store copies of popular or computationally expensive data in high-speed volatile memory like RAM (e.g., Redis or Memcached). Serving reads directly from memory dramatically lowers latency for clients and protects the underlying database from read saturation.',
  11
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('microsoft-011', 0)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- microsoft-012: Sharding (System design, Medium, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'microsoft-012',
  'microsoft',
  'mcq',
  'Sharding',
  'System design',
  'medium',
  null,
  'GeeksforGeeks Microsoft theory questions (generic list)',
  false,
  10,
  'What is database sharding?',
  '[
    "Keeping identical copies of a database on several servers",
    "Adding an index to every column of a table",
    "Splitting data into smaller partitions, each stored on a different database server",
    "Compressing rarely used rows to save space"
  ]'::jsonb,
  'Database sharding is a horizontal partitioning technique where rows of a large dataset are partitioned into smaller distinct subsets (shards) across multiple database instances based on a shard key. This allows the system to scale storage and throughput horizontally beyond the limits of a single machine.',
  12
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('microsoft-012', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- microsoft-013: Replication (System design, Medium, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'microsoft-013',
  'microsoft',
  'mcq',
  'Replication',
  'System design',
  'medium',
  null,
  'GeeksforGeeks Microsoft theory questions (generic list)',
  false,
  10,
  'Which is a direct benefit of replicating a database across several servers?',
  '[
    "The total storage needed becomes smaller",
    "Reads can be spread across copies, and a copy can take over if the primary server fails",
    "Every write becomes faster because each server stores less",
    "Servers no longer need to communicate with each other"
  ]'::jsonb,
  'Database replication copies data across multiple servers (replicas), enabling high availability, fault tolerance, and read scalability. Read-heavy workloads can query read replicas, and if the primary leader node experiences hardware failure, a replica can be promoted to prevent downtime.',
  13
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('microsoft-013', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- microsoft-014: Scale-out vs scale-up (System design, Medium, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'microsoft-014',
  'microsoft',
  'mcq',
  'Scale-out vs scale-up',
  'System design',
  'medium',
  null,
  'GeeksforGeeks Microsoft theory questions (generic list)',
  false,
  10,
  'Adding more machines to handle more traffic, instead of upgrading one machine''s CPU and RAM, is called what?',
  '[
    "Vertical scaling",
    "Caching",
    "Horizontal scaling",
    "Normalization"
  ]'::jsonb,
  'Horizontal scaling (scaling out) refers to adding more node instances to a system pool to distribute work, whereas vertical scaling (scaling up) means upgrading a single server with more processing power, RAM, or disk. Horizontal scaling allows elastic expansion without reaching physical hardware limitations of a single host.',
  14
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('microsoft-014', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- microsoft-015: Message queues (System design, Medium, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'microsoft-015',
  'microsoft',
  'mcq',
  'Message queues',
  'System design',
  'medium',
  null,
  'GeeksforGeeks Microsoft theory questions (generic list)',
  false,
  10,
  'What is a key reason to place a message queue between two services?',
  '[
    "Services can communicate asynchronously, and the queue buffers requests during traffic spikes",
    "Both services are forced to run on the same server",
    "Messages are guaranteed to be delivered instantly",
    "Failed work never needs to be retried"
  ]'::jsonb,
  'Message queues (such as Kafka or RabbitMQ) decouple producers from consumers, enabling asynchronous communication. They act as shock absorbers during sudden surges of traffic by storing messages reliably until downstream consumer services have processing capacity to handle them.',
  15
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('microsoft-015', 0)
on conflict (question_id) do update set correct_index = excluded.correct_index;

commit;
