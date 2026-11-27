-- ============================================================================
-- Seed: Amazon Interview Questions (Reported in candidate interview rounds)
-- Note: Verified is set to false. These are compiled interview practice questions.
-- TODO(me): verify each question and answer
-- ============================================================================

begin;

-- ----------------------------------------------------------------------------
-- 1. CODING QUESTIONS (8 questions: amazon-001 through amazon-008)
-- ----------------------------------------------------------------------------

-- amazon-001: Min stack (Stacks and queues, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'amazon-001',
  'amazon',
  'coding',
  'Min stack',
  'Stacks and queues',
  'easy',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  10,
  'Design a custom stack data structure that supports push, pop, top, and retrieving the minimum element in constant time O(1).' || E'\n\n' ||
  'Implement the MinStack class:' || E'\n' ||
  '- push(val): Pushes the element val onto the stack.' || E'\n' ||
  '- pop(): Removes the element on the top of the stack.' || E'\n' ||
  '- top(): Gets the top element of the stack.' || E'\n' ||
  '- getMin(): Retrieves the minimum element in the stack.',
  '[{"input": "push(-2), push(0), push(-3), getMin(), pop(), top(), getMin()", "output": "null, null, null, -3, null, 0, -2", "explanation": "After popping -3, the top element is 0 and the current minimum reverts to -2."}, {"input": "push(5), push(3), getMin(), push(7), getMin()", "output": "null, null, 3, null, 3", "explanation": "Pushing 7 does not change the minimum since 3 <= 7."}]'::jsonb,
  '-2^31 <= val <= 2^31 - 1' || E'\n' || 'Methods pop, top, and getMin will always be called on non-empty stacks.' || E'\n' || 'At most 3 * 10^4 calls will be made to push, pop, top, and getMin.',
  '["Consider how you can keep track of the minimum value at every stage as items are added and removed.", "You can use an auxiliary secondary stack that stores the minimum value observed up to each element, pushing whenever a new minimum or equal value arrives.", "Alternatively, each element on the primary stack can store a pair (val, current_min) so retrieval is instant."]'::jsonb,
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

-- amazon-002: Sliding window maximum (Arrays and strings, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'amazon-002',
  'amazon',
  'coding',
  'Sliding window maximum',
  'Arrays and strings',
  'medium',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  20,
  'You are given an integer array nums and a sliding window of size k that moves from the very left of the array to the very right. You can only see the k numbers in the window at any one time. Each time the sliding window moves right by one position, determine the maximum value present in the current window and return the sequence of maximums.',
  '[{"input": "nums = [1, 3, -1, -3, 5, 3, 6, 7], k = 3", "output": "[3, 3, 5, 5, 6, 7]", "explanation": "The windows are [1, 3, -1] -> 3, [3, -1, -3] -> 3, [-1, -3, 5] -> 5, [-3, 5, 3] -> 5, [5, 3, 6] -> 6, [3, 6, 7] -> 7."}, {"input": "nums = [9, 11], k = 2", "output": "[11]", "explanation": "Only one window of size 2 exists with maximum 11."}]'::jsonb,
  '1 <= nums.length <= 10^5' || E'\n' || '-10^4 <= nums[i] <= 10^4' || E'\n' || '1 <= k <= nums.length',
  '["A brute-force approach evaluates max over k elements for each window in O(n*k). To reach O(n), we must avoid re-scanning elements.", "Use a doubly-ended queue (deque) that stores indices of elements and maintains them in monotonically decreasing order of value.", "Before inserting an index, discard all indices from the back whose values are smaller than the current number. Also discard indices from the front that have fallen outside the current window."]'::jsonb,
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

-- amazon-003: Smallest window containing all characters (Arrays and strings, Hard, 30 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'amazon-003',
  'amazon',
  'coding',
  'Smallest window containing all characters',
  'Arrays and strings',
  'hard',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  30,
  'Given two strings s and t, find the smallest substring of s that contains all the characters of t, including any duplicates. If no such substring exists that satisfies this condition, return an empty string "". If multiple such minimal substrings exist, any one is acceptable.',
  '[{"input": "s = ''ADOBECODEBANC'', t = ''ABC''", "output": "''BANC''", "explanation": "''BANC'' includes ''A'', ''B'', and ''C'' with length 4, which is the shortest possible valid window."}, {"input": "s = ''a'', t = ''aa''", "output": "''''", "explanation": "s contains only one ''a'', so it cannot contain the required two ''a''s from t."}]'::jsonb,
  '1 <= s.length, t.length <= 10^5' || E'\n' || 's and t consist of uppercase and lowercase English letters.',
  '["Count the frequency of each character needed from string t using a hash map or array.", "Use a two-pointer sliding window [left, right] over s. Expand right to include characters until the window satisfies all character counts of t.", "Once valid, advance the left pointer to shrink the window while maintaining validity, updating the minimum window length recorded."]'::jsonb,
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

-- amazon-004: Number of islands (Graphs, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'amazon-004',
  'amazon',
  'coding',
  'Number of islands',
  'Graphs',
  'medium',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  20,
  'Given an m x n 2D binary grid where ''1'' represents land and ''0'' represents water, count and return the total number of distinct islands. An island is surrounded by water and is formed by connecting adjacent land cells horizontally or vertically. Assume all four outer edges of the grid are completely surrounded by water.',
  '[{"input": "grid = [[''1'',''1'',''0'',''0'',''0''],[''1'',''1'',''0'',''0'',''0''],[''0'',''0'',''1'',''0'',''0''],[''0'',''0'',''0'',''1'',''1'']]", "output": "3", "explanation": "The top-left 2x2 group forms 1 island, [2,2] forms a second island, and the bottom-right forms a third island."}, {"input": "grid = [[''1'',''1'',''1''],[''0'',''1'',''0''],[''1'',''1'',''1'']]", "output": "1", "explanation": "All land cells are connected together into a single continuous shape."}]'::jsonb,
  '1 <= m, n <= 300' || E'\n' || 'grid[i][j] is either ''0'' or ''1''.',
  '["Iterate through every cell of the grid. When you encounter an unvisited ''1'', increment your island counter and trigger a traversal.", "Perform Breadth-First Search (BFS) or Depth-First Search (DFS) from that cell in all four cardinal directions to visit the entire connected component.", "To avoid extra memory for a visited set, you can mutate visited land cells in-place by marking them as ''0'' or ''#''."]'::jsonb,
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

-- amazon-005: Topological sort (Graphs, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'amazon-005',
  'amazon',
  'coding',
  'Topological sort',
  'Graphs',
  'medium',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  20,
  'Given a directed acyclic graph (DAG) with V vertices labeled from 0 to V - 1 and a list of directed edges, find a valid topological ordering of its vertices. In a topological ordering, for every directed edge u -> v, vertex u must appear strictly before vertex v.',
  '[{"input": "V = 6, edges = [[5, 2], [5, 0], [4, 0], [4, 1], [2, 3], [3, 1]]", "output": "[5, 4, 2, 3, 1, 0]", "explanation": "5 and 4 have in-degree 0 and precede their respective targets; 2 precedes 3, and 3 precedes 1."}, {"input": "V = 4, edges = [[1, 0], [2, 0], [3, 1], [3, 2]]", "output": "[3, 1, 2, 0]", "explanation": "Node 3 comes first, followed by 1 and 2, and finally 0."}]'::jsonb,
  '1 <= V <= 10^4' || E'\n' || '0 <= E <= 10^5' || E'\n' || 'The given graph is guaranteed to be a Directed Acyclic Graph (DAG).',
  '["Consider Kahn''s algorithm: calculate the in-degree (number of incoming edges) for every vertex.", "Push all vertices with in-degree 0 into a processing queue.", "While the queue is not empty, pop a vertex u, append it to your result, and decrement the in-degree of all adjacent nodes. If any adjacent node''s in-degree drops to 0, push it into the queue."]'::jsonb,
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

-- amazon-006: LRU cache (Linked lists, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'amazon-006',
  'amazon',
  'coding',
  'LRU cache',
  'Linked lists',
  'medium',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  20,
  'Design a Least Recently Used (LRU) Cache data structure that operates with a fixed positive capacity. Implement the LRUCache class with get(key) and put(key, value) functions such that both operations run in strictly O(1) average time complexity. When the cache reaches its capacity limit upon inserting a new key, it must invalidate and evict the least recently accessed item before storing the new entry.',
  '[{"input": "LRUCache(2), put(1, 1), put(2, 2), get(1), put(3, 3), get(2), put(4, 4), get(1), get(3), get(4)", "output": "null, null, null, 1, null, -1, null, -1, 3, 4", "explanation": "put(3,3) evicts key 2 because key 1 was recently fetched. get(2) returns -1 (not found)."}]'::jsonb,
  '1 <= capacity <= 3000' || E'\n' || '0 <= key <= 10^4' || E'\n' || '0 <= value <= 10^5' || E'\n' || 'At most 2 * 10^5 calls will be made to get and put.',
  '["To achieve O(1) lookups you need a Hash Map. To maintain element recency and reorder items in O(1) you need a Doubly Linked List.", "Let the Hash Map map each key to its corresponding Node in the Doubly Linked List.", "Use dummy head and tail nodes to eliminate edge cases when inserting at the front or removing from the back."]'::jsonb,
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

-- amazon-007: Diameter of a binary tree (Trees and BSTs, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'amazon-007',
  'amazon',
  'coding',
  'Diameter of a binary tree',
  'Trees and BSTs',
  'medium',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  20,
  'Given the root of a binary tree, compute and return the diameter of the tree. The diameter of a binary tree is the length of the longest path between any two nodes in the tree, measured as the number of edges along the path. Note that this longest path does not necessarily need to pass through the root node.',
  '[{"input": "root = [1, 2, 3, 4, 5]", "output": "3", "explanation": "The longest path is [4, 2, 1, 3] or [5, 2, 1, 3], containing 3 edges."}, {"input": "root = [1, 2]", "output": "1", "explanation": "The path between 1 and 2 has length 1 edge."}]'::jsonb,
  'The number of nodes in the tree is in the range [1, 10^4].' || E'\n' || '-100 <= Node.val <= 100',
  '["The longest path passing through any node as its highest point is equal to the maximum depth of its left subtree plus the maximum depth of its right subtree.", "Write a recursive post-order helper function that returns the height of a subtree rooted at node u.", "At each node, update a global diameter variable with (left_height + right_height), and return 1 + max(left_height, right_height) to the caller."]'::jsonb,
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

-- amazon-008: Minimum cost path in a matrix (Dynamic programming, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'amazon-008',
  'amazon',
  'coding',
  'Minimum cost path in a matrix',
  'Dynamic programming',
  'medium',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  20,
  'Given an m x n grid filled with non-negative integers representing traversal costs, find a path from the top-left cell (0, 0) to the bottom-right cell (m - 1, n - 1) that minimizes the sum of all costs along its route. At each step, you are only allowed to move either down or right.',
  '[{"input": "grid = [[1, 3, 1], [1, 5, 1], [4, 2, 1]]", "output": "7", "explanation": "The minimum cost path is 1 -> 3 -> 1 -> 1 -> 1 = 7."}, {"input": "grid = [[1, 2, 3], [4, 5, 6]]", "output": "12", "explanation": "The path is 1 -> 2 -> 3 -> 6 = 12."}]'::jsonb,
  '1 <= m, n <= 200' || E'\n' || '0 <= grid[i][j] <= 200',
  '["Since moves are strictly right or down, the state dp[i][j] only depends on the cells immediately above dp[i - 1][j] and immediately to the left dp[i][j - 1].", "Base cases: the first row can only be reached from the left, and the first column can only be reached from above.", "For any general cell (i, j): dp[i][j] = grid[i][j] + min(dp[i - 1][j], dp[i][j - 1]). You can optimize memory to O(n) using a single 1D row buffer."]'::jsonb,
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
-- 2. MCQ QUESTIONS & ANSWERS (7 questions: amazon-009 through amazon-015)
-- ----------------------------------------------------------------------------

-- amazon-009: HashMap collisions (Hashing, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'amazon-009',
  'amazon',
  'mcq',
  'HashMap collisions',
  'Hashing',
  'easy',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  10,
  'In a Java 8+ HashMap, two different keys land in the same bucket. What happens?',
  '[
    "The newer key overwrites the older one",
    "The put fails with an exception",
    "Both entries are kept in that bucket in a linked list, which can turn into a balanced tree if the bucket grows long",
    "The map always doubles in size immediately"
  ]'::jsonb,
  'In Java 8 and later, colliding entries in a hash bucket are initially stored as a singly linked list. When the number of collisions in a bucket exceeds a threshold (TREEIFY_THRESHOLD = 8) and table capacity is at least 64, the bin is converted into a balanced red-black tree to guarantee O(log n) worst-case search instead of O(n).',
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
values ('amazon-009', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- amazon-010: BFS vs DFS (Graphs, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'amazon-010',
  'amazon',
  'mcq',
  'BFS vs DFS',
  'Graphs',
  'easy',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  10,
  'Which traversal finds the path with the fewest edges between two nodes in an unweighted graph?',
  '[
    "BFS using a queue",
    "DFS using recursion",
    "DFS using an explicit stack",
    "Topological sort"
  ]'::jsonb,
  'Breadth-First Search (BFS) explores vertices in non-decreasing order of distance from the source node layer by layer. Because it exhaustively checks all paths of length k before inspecting any path of length k + 1, the first time it reaches the target node is guaranteed to be a path with the minimum number of edges.',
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
values ('amazon-010', 0)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- amazon-011: Floyd cycle detection (Linked lists, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'amazon-011',
  'amazon',
  'mcq',
  'Floyd cycle detection',
  'Linked lists',
  'easy',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  10,
  'In Floyd''s algorithm, the slow pointer moves one step and the fast pointer moves two. If they meet, what does it mean, and how much extra space is used?',
  '[
    "No cycle exists, O(1) space",
    "A cycle exists, O(n) space",
    "The list length is even, O(1) space",
    "A cycle exists, O(1) extra space"
  ]'::jsonb,
  'Floyd''s cycle-finding algorithm (the tortoise and hare method) relies on the fact that if a loop exists, the relative speed difference of one node per step ensures the fast pointer will eventually lap and meet the slow pointer inside the cycle. Since it only tracks two reference pointers without storing visited nodes, it uses strictly O(1) auxiliary space.',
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
values ('amazon-011', 3)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- amazon-012: Kth largest with a heap (Heaps, Medium, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'amazon-012',
  'amazon',
  'mcq',
  'Kth largest with a heap',
  'Heaps',
  'medium',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  10,
  'You find the kth largest of n elements by keeping a min-heap of size k. What is the time complexity?',
  '[
    "O(n)",
    "O(n log k)",
    "O(k log n)",
    "O(n²)"
  ]'::jsonb,
  'By maintaining a min-heap capped at size k, each of the n incoming elements is inserted into the heap. Whenever the heap size exceeds k, the minimum element is extracted in O(log k) time. Processing all n items with heap operations of size at most k yields an overall time complexity of O(n log k).',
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
values ('amazon-012', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- amazon-013: CAP theorem (System design, Medium, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'amazon-013',
  'amazon',
  'mcq',
  'CAP theorem',
  'System design',
  'medium',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  10,
  'During a network partition in a distributed system, what does the CAP theorem say you have to trade off?',
  '[
    "Speed and durability",
    "Consistency and partition tolerance",
    "Consistency and availability",
    "Availability and partition tolerance"
  ]'::jsonb,
  'The CAP theorem states that a distributed data store can simultaneously provide at most two out of three guarantees: Consistency, Availability, and Partition Tolerance. Because network partitions (P) are an unavoidable physical reality of distributed infrastructure, systems facing a partition must fundamentally choose between returning consistent data or remaining available to incoming requests.',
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
values ('amazon-013', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- amazon-014: Overloading vs overriding (OOP, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'amazon-014',
  'amazon',
  'mcq',
  'Overloading vs overriding',
  'OOP',
  'easy',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  10,
  'Which statement is correct?',
  '[
    "Overriding redefines a base class method in a derived class and gives run-time polymorphism",
    "Overloading needs inheritance between two classes",
    "Overriding is always resolved at compile time",
    "Overloading requires identical parameter lists"
  ]'::jsonb,
  'Method overriding occurs when a child subclass provides a specialized implementation for a method declared in its parent class with the exact same signature, enabling dynamic method dispatch (run-time polymorphism). In contrast, method overloading happens within the same class or hierarchy by altering parameter counts or types and is resolved statically at compile time.',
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
values ('amazon-014', 0)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- amazon-015: When to use DP (Dynamic programming, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'amazon-015',
  'amazon',
  'mcq',
  'When to use DP',
  'Dynamic programming',
  'easy',
  null,
  'GeeksforGeeks Amazon frequently asked questions (compiled list)',
  false,
  10,
  'Which two properties make a problem a good fit for dynamic programming?',
  '[
    "A greedy choice with no repeated work",
    "Sorted input with unique values",
    "A graph structure with recursion",
    "Overlapping subproblems and optimal substructure"
  ]'::jsonb,
  'Dynamic programming is effective when a problem exhibits optimal substructure (an optimal solution to the overall problem can be assembled from optimal solutions to its subproblems) and overlapping subproblems (the recursive formulation repeatedly solves the exact same smaller subproblems). Memoizing or tabulating these subproblem answers prevents exponential recomputation.',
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
values ('amazon-015', 3)
on conflict (question_id) do update set correct_index = excluded.correct_index;

commit;
