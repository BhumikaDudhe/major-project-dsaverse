-- ============================================================================
-- Seed: Google Interview Questions (Reported by candidates)
-- Note: Verified is set to false. These are candidate-recalled questions.
-- TODO(me): verify all questions before final production release.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. CODING QUESTIONS (7 questions)
-- ----------------------------------------------------------------------------

-- google-001: Fruit Picker in Two Baskets (Arrays & strings, Medium)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'google-001',
  'google',
  'coding',
  'Fruit Picker in Two Baskets',
  'Arrays & strings',
  'medium',
  2023,
  'Candidate interview report',
  false, -- TODO(me): verify
  20,
  'You are visiting an orchard that has trees planted in an integer array where each tree produces a specific type of fruit. You have exactly two baskets, and each basket can only hold a single fruit type (no limit on count). Starting from any tree of your choice, you must pick exactly one fruit from every tree as you move continuously to the right. Determine the maximum total number of fruits you can collect before you are forced to stop.',
  '[{"input": "fruits = [1, 2, 1, 3, 2, 2]", "output": "3", "explanation": "Pick from tree indices 0, 1, 2 (types 1 and 2). Index 3 has type 3 which would exceed two baskets."}]'::jsonb,
  '1 <= fruits.length <= 10^5\n0 <= fruits[i] <= 10^5',
  '["This problem is equivalent to finding the length of the longest contiguous subarray containing at most two distinct elements.", "Use the sliding window technique with two pointers [L, R] and a frequency map.", "Expand R while unique elements <= 2. When a 3rd distinct fruit is encountered, shrink from L until unique elements return to 2."]'::jsonb,
  1
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints;

-- google-002: Logger Rate Limiter (Arrays & strings, Easy)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'google-002',
  'google',
  'coding',
  'Logger Rate Limiter',
  'Arrays & strings',
  'easy',
  2024,
  'Candidate interview report',
  false, -- TODO(me): verify
  10,
  'Design an event logging buffer that checks whether an incoming log message should be printed. A message is permitted to print if and only if it has not been printed within the past 10 seconds (i.e. timestamp difference < 10). Incoming timestamps arrive in non-decreasing chronological order. Implement shouldPrintMessage(timestamp, message).',
  '[{"input": "shouldPrint(1, ''foo''), shouldPrint(2, ''bar''), shouldPrint(3, ''foo''), shouldPrint(11, ''foo'')", "output": "true, true, false, true", "explanation": "''foo'' printed at t=1, rejected at t=3 (< 10 seconds), accepted at t=11 (11 - 1 >= 10)."}]'::jsonb,
  '0 <= timestamp <= 10^9\n1 <= message.length <= 30\nAt most 10^4 calls will be made.',
  '["Use a HashMap mapping each message string to its last successfully printed timestamp.", "When a message arrives, check if (timestamp - last_printed) >= 10.", "For memory optimization under millions of calls, consider a circular buffer or deque to purge entries older than 10 seconds."]'::jsonb,
  2
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints;

-- google-003: Split Array Largest Sum (Searching, Hard)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'google-003',
  'google',
  'coding',
  'Split Array Largest Sum',
  'Searching',
  'hard',
  2023,
  'Candidate interview report',
  false, -- TODO(me): verify
  30,
  'Given an array of non-negative integers nums and an integer k, split the array into k non-empty contiguous subarrays such that the largest sum among these subarrays is minimized. Return this minimized largest sum.',
  '[{"input": "nums = [7, 2, 5, 10, 8], k = 2", "output": "18", "explanation": "Optimal split is [7, 2, 5] and [10, 8]. Subarray sums are 14 and 18; max sum is 18."}]'::jsonb,
  '1 <= nums.length <= 1000\n0 <= nums[i] <= 10^6\n1 <= k <= min(50, nums.length)',
  '["The answer lies in a monotonic range: minimum possible sum is max(nums), maximum is sum(nums).", "Use Binary Search on the Answer Space within [max(nums), sum(nums)].", "Write a greedy feasibility check: can we partition the array into <= k subarrays each with sum <= mid?"]'::jsonb,
  3
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints;

-- google-004: Decode String Encoded with Repeats (Stacks & queues, Medium)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'google-004',
  'google',
  'coding',
  'Decode String Encoded with Repeats',
  'Stacks & queues',
  'medium',
  2024,
  'Candidate interview report',
  false, -- TODO(me): verify
  20,
  'Given an encoded string formatted as k[encoded_string], where the encoded_string inside the square brackets is repeated exactly k positive integer times, return the decoded expanded string. The encoding rule allows nested bracket structures.',
  '[{"input": "s = ''3[a]2[bc]''", "output": "''aaabcbc''"}, {"input": "s = ''3[a2[c]]''", "output": "''accaccacc''"}]'::jsonb,
  '1 <= s.length <= 300\ns consists of lowercase English letters, digits, and square brackets.\nNumbers k are between 1 and 300.',
  '["Use two stacks: one for repeating multipliers and one for preceding string segments.", "When encountering ''['', push the current accumulator and multiplier onto the stacks.", "When encountering '']'', pop the multiplier, duplicate the current string segment, and append it to the popped previous segment."]'::jsonb,
  4
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints;

-- google-005: Step-by-Step Directions Between Binary Tree Nodes (Trees & binary search trees, Medium)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'google-005',
  'google',
  'coding',
  'Step-by-Step Directions Between Binary Tree Nodes',
  'Trees & binary search trees',
  'medium',
  2023,
  'Candidate interview report',
  false, -- TODO(me): verify
  20,
  'You are given the root of a binary tree with n nodes containing unique integer values. Given a start value startValue and a destination value destValue, find the shortest path from startValue to destValue. Represent moves from a child to its parent as "U", from a parent to its left child as "L", and to its right child as "R".',
  '[{"input": "root = [5, 1, 2, 3, null, 6, 4], startValue = 3, destValue = 6", "output": "''UURL''", "explanation": "Path from 3 goes Up to 1, Up to 5, Right to 2, Left to 6."}]'::jsonb,
  '2 <= Number of nodes <= 10^5\nAll node values are unique.\nstartValue != destValue',
  '["Find the Lowest Common Ancestor (LCA) of start and destination nodes.", "Or more directly: find the root-to-start path (e.g. ''LL'') and root-to-dest path (e.g. ''RL'').", "Trim the shared common prefix from root; convert all remaining steps to start into ''U'', then concatenate the remaining steps to dest."]'::jsonb,
  5
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints;

-- google-006: Surrounded Network Gateway Capture (Graphs & traversals, Medium)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'google-006',
  'google',
  'coding',
  'Surrounded Network Gateway Capture',
  'Graphs & traversals',
  'medium',
  2024,
  'Candidate interview report',
  false, -- TODO(me): verify
  20,
  'Given an m x n grid of router cells labeled "O" (open) and "X" (firewall), capture all open regions that are completely surrounded by firewall cells in all 4 cardinal directions. An open cell is captured by flipping it to "X" unless it is connected to the perimeter boundary of the grid.',
  '[{"input": "grid = [[''X'',''X'',''X'',''X''],[''X'',''O'',''O'',''X''],[''X'',''X'',''O'',''X''],[''X'',''O'',''X'',''X'']]", "output": "[[''X'',''X'',''X'',''X''],[''X'',''X'',''X'',''X''],[''X'',''X'',''X'',''X''],[''X'',''O'',''X'',''X'']]", "explanation": "The ''O'' at [3,1] touches the bottom perimeter so it survives. All other ''O''s are fully enclosed and flipped to ''X''."}]'::jsonb,
  '1 <= m, n <= 200\ngrid[i][j] is either "X" or "O"',
  '["Instead of searching interior cells, flip your perspective and search from the boundary.", "Run BFS or DFS starting from every ''O'' on the outermost perimeter, marking reachable cells as safe (e.g. ''#'').", "Finally, flip all remaining unvisited ''O'' cells to ''X'', and restore ''#'' back to ''O''."]'::jsonb,
  6
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints;

-- google-007: Maximum Subarray with At Most One Deletion (Dynamic programming, Hard)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'google-007',
  'google',
  'coding',
  'Maximum Subarray with At Most One Deletion',
  'Dynamic programming',
  'hard',
  2023,
  'Candidate interview report',
  false, -- TODO(me): verify
  30,
  'Given an integer array arr, find the maximum possible sum of a non-empty contiguous subarray with the option to delete at most one element from the subarray. Note that the resulting subarray must contain at least one element.',
  '[{"input": "arr = [1, -2, 0, 3]", "output": "4", "explanation": "Delete -2 to obtain subarray [1, 0, 3] which has sum 4."}]'::jsonb,
  '1 <= arr.length <= 10^5\n-10^4 <= arr[i] <= 10^4',
  '["Use 1D Dynamic Programming with two state variables: max_without_del and max_with_del.", "max_without_del is standard Kadane''s algorithm: max(arr[i], max_without_del + arr[i]).", "max_with_del at index i is max of either: deleting arr[i] (which leaves previous max_without_del) OR carrying forward a previous deletion (max_with_del + arr[i])."]'::jsonb,
  7
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints;

-- ----------------------------------------------------------------------------
-- 2. MCQ QUESTIONS & ANSWERS (5 questions)
-- ----------------------------------------------------------------------------

-- google-008: Map-Reduce Shuffling Bottleneck
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'google-008',
  'google',
  'mcq',
  'Map-Reduce Shuffling Complexity',
  'Arrays & strings',
  'easy',
  2024,
  'Candidate interview report',
  false, -- TODO(me): verify
  10,
  'In distributed data pipelines (like MapReduce or BigQuery), m mappers produce key-value pairs that must be partitioned across r reducers. If the key distribution is severely skewed such that 90% of all pairs share the exact same key, which of the following is the most significant performance bottleneck?',
  '["Network bandwidth exhaustion between mappers", "A single reducer suffers from a straggler bottleneck (hotspotting)", "Mapper CPU usage will exceed limits while computing hash partitions", "The disk read I/O on mapper nodes will dead-lock"]'::jsonb,
  'When a single key dominates the distribution, the standard hash partition (hash(key) % r) routes almost all data to a single reducer node. This creates a classic straggler / hot-spotting problem where one worker performs 90% of the computation while other reducers sit idle.',
  8
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation;

insert into public.company_question_answers (question_id, correct_index)
values ('google-008', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- google-009: Consistent Hashing Ring Migration
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'google-009',
  'google',
  'mcq',
  'Consistent Hashing Ring Migration',
  'Searching',
  'easy',
  2023,
  'Candidate interview report',
  false, -- TODO(me): verify
  10,
  'A distributed caching cluster with n cache nodes uses a Consistent Hashing ring with virtual nodes. When a new cache server is added to the ring of n nodes with K total keys uniformly distributed, approximately how many keys must be reassigned and moved across the network on average?',
  '["K / (n + 1)", "K / n", "K * (n / (n + 1))", "All K keys must be re-hashed across the cluster"]'::jsonb,
  'In consistent hashing, adding an (n + 1)-th node only claims key ranges from its immediate successors on the ring. On average, only K / (n + 1) keys are relocated, compared to traditional hash mod (K % n) where nearly 100% of keys must move.',
  9
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation;

insert into public.company_question_answers (question_id, correct_index)
values ('google-009', 0)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- google-010: Trie Memory Layout Trade-offs
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'google-010',
  'google',
  'mcq',
  'Trie Memory Layout Trade-offs',
  'Trees & binary search trees',
  'easy',
  2024,
  'Candidate interview report',
  false, -- TODO(me): verify
  10,
  'When implementing a prefix tree (Trie) for a massive dictionary of 26 lowercase English letters with sparse branches, which child-pointer representation provides the most memory-efficient layout while maintaining acceptable lookup times?',
  '["Fixed array of 26 pointers per node: Node* children[26]", "Hash map per node: std::unordered_map<char, Node*>", "Bitmask of 26 bits plus dynamic array of existing child pointers", "A linked list storing all words sequentially"]'::jsonb,
  'A 26-pointer array consumes 26 * 8 = 208 bytes per node regardless of how many children exist, wasting enormous memory on sparse tries. A bitmask (4 bytes) combined with a compacted array of only instantiated children avoids hash map overhead while remaining extremely compact.',
  10
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation;

insert into public.company_question_answers (question_id, correct_index)
values ('google-010', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- google-011: Bidirectional BFS Search Space Reduction
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'google-011',
  'google',
  'mcq',
  'Bidirectional BFS Search Space Reduction',
  'Graphs & traversals',
  'easy',
  2023,
  'Candidate interview report',
  false, -- TODO(me): verify
  10,
  'In a graph with uniform branching factor b where the shortest path between start and target has length d, what is the asymptotic time complexity ratio of Bidirectional BFS compared to standard unidirectional BFS?',
  '["O(b^(d/2)) vs O(b^d) — an exponential reduction in explored nodes", "O(d * b) vs O(d^b) — a polynomial reduction", "O(b^d / 2) vs O(b^d) — saves exactly half the steps", "Both have the exact same time complexity with no asymptotical difference"]'::jsonb,
  'Standard BFS explores the full ball of radius d, which contains O(b^d) nodes. Bidirectional BFS expands two smaller frontiers of radius d/2 from start and target until they meet, visiting only 2 * O(b^(d/2)) = O(b^(d/2)) nodes. For b=10 and d=6, this reduces nodes explored from 1,000,000 down to ~2,000.',
  11
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation;

insert into public.company_question_answers (question_id, correct_index)
values ('google-011', 0)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- google-012: Dynamic Programming State Inversion
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'google-012',
  'google',
  'mcq',
  'Dynamic Programming State Inversion',
  'Dynamic programming',
  'easy',
  2024,
  'Candidate interview report',
  false, -- TODO(me): verify
  10,
  'Consider a 0/1 Knapsack variation with n items where the weight limit W is up to 10^9, but the sum of all item values V is at most 1,000 (with n <= 100). How should the DP state be formulated to avoid Memory/Time Limit Exceeded?',
  '["dp[i][w] = maximum value using first i items and weight capacity w", "dp[i][v] = minimum total weight needed to achieve exact value v", "Greedy sort by value-to-weight ratio in O(n log n)", "Meet-in-the-middle dividing n items into two halves of 50"]'::jsonb,
  'When capacity W is astronomical (10^9), standard DP of O(n * W) yields TLE/MLE. Since maximum total value V <= 1000, invert the state: let dp[v] be the minimum weight required to achieve value v. The complexity becomes O(n * V) = 100 * 1000 = 10^5 operations, which runs in milliseconds.',
  12
) on conflict (id) do update set
  title = excluded.title,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation;

insert into public.company_question_answers (question_id, correct_index)
values ('google-012', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;
