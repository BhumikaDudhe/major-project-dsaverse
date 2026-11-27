-- ============================================================================
-- Seed: Accenture Interview Questions (Reported practice questions)
-- Note: Verified is set to false. These are compiled interview practice questions.
-- TODO(me): verify each question and answer
-- ============================================================================

begin;

-- ----------------------------------------------------------------------------
-- 1. CODING QUESTIONS (6 questions: accenture-001 through accenture-006)
-- ----------------------------------------------------------------------------

-- accenture-001: Kth smallest and kth largest element (Sorting algorithms, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'accenture-001',
  'accenture',
  'coding',
  'Kth smallest and kth largest element',
  'Sorting algorithms',
  'easy',
  null,
  'Coding Ninjas Accenture interview experiences',
  false,
  10,
  'Given an array arr of integers and a positive integer k, find and return both the kth smallest and kth largest elements in the array.' || E'\n\n' ||
  'Assume 1-based indexing for k, where k = 1 represents the minimum and maximum elements respectively.',
  '[{"input": "arr = [7, 10, 4, 3, 20, 15], k = 2", "output": "[4, 15]", "explanation": "Sorted array is [3, 4, 7, 10, 15, 20]. The 2nd smallest is 4 and 2nd largest is 15."}, {"input": "arr = [1, 2, 3, 4, 5], k = 1", "output": "[1, 5]", "explanation": "1st smallest element is 1, and 1st largest element is 5."}]'::jsonb,
  '1 <= arr.length <= 10^5' || E'\n' || '1 <= k <= arr.length' || E'\n' || '-10^5 <= arr[i] <= 10^5',
  '["The most straightforward approach is to sort the array in ascending order.", "After sorting, the kth smallest element is located at index k - 1.", "The kth largest element is located at index n - k, where n is the length of the array."]'::jsonb,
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

-- accenture-002: Largest number from array (Sorting algorithms, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'accenture-002',
  'accenture',
  'coding',
  'Largest number from array',
  'Sorting algorithms',
  'medium',
  null,
  'Coding Ninjas Accenture interview experiences',
  false,
  20,
  'Given an array of non-negative integers nums, arrange them in an order such that their concatenation results in the largest possible number. Return this combined value as a string.' || E'\n\n' ||
  'Since the answer can be extremely large, return it as a string rather than an integer.',
  '[{"input": "nums = [10, 2]", "output": "\"210\"", "explanation": "Concatenating 2 followed by 10 produces 210, which is larger than 102."}, {"input": "nums = [3, 30, 34, 5, 9]", "output": "\"9534330\"", "explanation": "Comparing pairs like (3, 30) yields \"330\" > \"303\", placing 3 ahead of 30. Sorting all numbers gives \"9534330\"."}]'::jsonb,
  '1 <= nums.length <= 100' || E'\n' || '0 <= nums[i] <= 10^9',
  '["Convert all numbers to their string representations first.", "Define a custom comparator between two strings a and b: sort a before b if (b + a) < (a + b).", "Handle the edge case where the largest number is 0 (e.g. [0, 0]), which should return \"0\" instead of \"00\"."]'::jsonb,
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

-- accenture-003: Permutations of a string (Recursion and backtracking, Medium, 20 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'accenture-003',
  'accenture',
  'coding',
  'Permutations of a string',
  'Recursion and backtracking',
  'medium',
  null,
  'Coding Ninjas Accenture interview experiences',
  false,
  20,
  'Given a string s consisting of distinct characters, generate and return all unique permutations of the string in lexicographically sorted order.',
  '[{"input": "s = ''ABC''", "output": "[\"ABC\", \"ACB\", \"BAC\", \"BCA\", \"CAB\", \"CBA\"]", "explanation": "All 3! = 6 unique permutations of distinct characters A, B, and C."}, {"input": "s = ''XY''", "output": "[\"XY\", \"YX\"]", "explanation": "2! = 2 distinct permutations exist for XY."}]'::jsonb,
  '1 <= s.length <= 8' || E'\n' || 'All characters in s are unique uppercase or lowercase English letters.',
  '["Use a recursive backtracking function that builds permutations character by character.", "Keep a boolean visited array (or swap characters in-place) to avoid using the same character multiple times in a single branch.", "When the current branch reaches the length of s, record it into your results list and backtrack."]'::jsonb,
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

-- accenture-004: Anagram check (Arrays and strings, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'accenture-004',
  'accenture',
  'coding',
  'Anagram check',
  'Arrays and strings',
  'easy',
  null,
  'Typical Accenture online-assessment pattern (not from a specific report)',
  false,
  10,
  'Given two strings s and t, determine whether string t is an anagram of string s. Return true if t is formed by rearranging the exact characters of s, and false otherwise.',
  '[{"input": "s = ''listen'', t = ''silent''", "output": "true", "explanation": "Both strings have length 6 and contain exactly the same letters: e, i, l, n, s, t."}, {"input": "s = ''rat'', t = ''car''", "output": "false", "explanation": "Character frequencies do not match between rat and car."}]'::jsonb,
  '1 <= s.length, t.length <= 5 * 10^4' || E'\n' || 's and t consist of lowercase English letters.',
  '["If the lengths of s and t are different, they cannot be anagrams.", "Count character frequencies using a fixed-size integer array of length 26 or a hash map.", "Increment counts for characters in s and decrement counts for characters in t. If all counts remain 0, the strings are anagrams."]'::jsonb,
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

-- accenture-005: Primes up to N (Programming basics, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'accenture-005',
  'accenture',
  'coding',
  'Primes up to N',
  'Programming basics',
  'easy',
  null,
  'Typical Accenture online-assessment pattern (not from a specific report)',
  false,
  10,
  'Given a positive integer N, find and return all prime numbers in the range from 2 to N inclusive in ascending order.',
  '[{"input": "N = 10", "output": "[2, 3, 5, 7]", "explanation": "The prime numbers between 2 and 10 are 2, 3, 5, and 7."}, {"input": "N = 2", "output": "[2]", "explanation": "2 is the only prime number in the range [2, 2]."}]'::jsonb,
  '2 <= N <= 10^5',
  '["A number p is prime if it has no divisors other than 1 and p.", "For large values of N, the Sieve of Eratosthenes is much faster than trial division.", "Create a boolean array of size N + 1 initialized to true. Iterate from i = 2 up to sqrt(N), and mark all multiples i * i, i * (i + 1), ... as false."]'::jsonb,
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

-- accenture-006: Second largest distinct element (Arrays and strings, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'accenture-006',
  'accenture',
  'coding',
  'Second largest distinct element',
  'Arrays and strings',
  'easy',
  null,
  'Typical Accenture online-assessment pattern (not from a specific report)',
  false,
  10,
  'Given an array of integers arr, find and return the second largest distinct value present in the array. If no distinct second largest element exists (e.g. all elements are identical or array size is less than 2), return -1.',
  '[{"input": "arr = [12, 35, 1, 10, 34, 1]", "output": "34", "explanation": "The largest distinct value is 35, and the second largest distinct value is 34."}, {"input": "arr = [10, 10, 10]", "output": "-1", "explanation": "All elements are equal to 10, so no distinct second largest element exists."}]'::jsonb,
  '2 <= arr.length <= 10^5' || E'\n' || '-10^6 <= arr[i] <= 10^6',
  '["You can solve this in a single pass of O(n) time and O(1) space.", "Maintain two variables: first_max and second_max, initialized to -infinity.", "When you encounter a number greater than first_max, update second_max = first_max and first_max = num. If num is strictly between first_max and second_max, update second_max = num."]'::jsonb,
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


-- ----------------------------------------------------------------------------
-- 2. MCQ QUESTIONS & ANSWERS (9 questions: accenture-007 through accenture-015)
-- ----------------------------------------------------------------------------

-- accenture-007: Age problem (Aptitude, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'accenture-007',
  'accenture',
  'mcq',
  'Age problem',
  'Aptitude',
  'easy',
  null,
  'Typical Accenture question types (original wording)',
  false,
  10,
  'The average age of a father and his daughter is 30 years, and their ages are in the ratio 4:1. How old is the father?',
  '[
    "36",
    "40",
    "45",
    "48"
  ]'::jsonb,
  'The total sum of their ages is 30 * 2 = 60 years. With the ratio of father to daughter given as 4:1, the total number of ratio parts is 4 + 1 = 5. Each part equals 60 / 5 = 12 years, making the father''s age 4 * 12 = 48 years.',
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
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('accenture-007', 3)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- accenture-008: Work and time (Aptitude, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'accenture-008',
  'accenture',
  'mcq',
  'Work and time',
  'Aptitude',
  'easy',
  null,
  'Typical Accenture question types (original wording)',
  false,
  10,
  'Worker A can finish a job in 12 days and worker B can finish it in 24 days. Working together, how many days do they need?',
  '[
    "6",
    "8",
    "9",
    "10"
  ]'::jsonb,
  'Worker A completes 1/12 of the job per day, and Worker B completes 1/24 per day. Working together, their combined daily rate is 1/12 + 1/24 = 2/24 + 1/24 = 3/24 = 1/8 of the job per day. Therefore, they need 8 full days to finish the job together.',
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
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('accenture-008', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- accenture-009: Loop output (Pseudo-code, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'accenture-009',
  'accenture',
  'mcq',
  'Loop output',
  'Pseudo-code',
  'easy',
  null,
  'Typical Accenture question types (original wording)',
  false,
  10,
  'What is printed by this pseudo-code?' || E'\n' ||
  's = 0' || E'\n' ||
  'for i from 1 to 10, increasing i by 3 each time:' || E'\n' ||
  '    s = s + i' || E'\n' ||
  'print s',
  '[
    "18",
    "25",
    "22",
    "27"
  ]'::jsonb,
  'The loop starts at i = 1 and increments by 3 on each iteration until i exceeds 10. The values assumed by i are 1, 4, 7, and 10. Adding these sequentially gives s = 1 + 4 + 7 + 10 = 22.',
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
values ('accenture-009', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- accenture-010: Immutable type (Python basics, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'accenture-010',
  'accenture',
  'mcq',
  'Immutable type',
  'Python basics',
  'easy',
  null,
  'Typical Accenture question types (original wording)',
  false,
  10,
  'Which of these built-in Python types is immutable?',
  '[
    "tuple",
    "list",
    "dictionary",
    "set"
  ]'::jsonb,
  'In Python, a tuple is an immutable sequence type, meaning its items and length cannot be modified, added, or removed after creation. In contrast, lists, dictionaries, and sets are mutable collections that can be updated in-place.',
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
values ('accenture-010', 0)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- accenture-011: Primary key (DBMS, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'accenture-011',
  'accenture',
  'mcq',
  'Primary key',
  'DBMS',
  'easy',
  null,
  'Typical Accenture question types (original wording)',
  false,
  10,
  'Which constraint uniquely identifies each row of a table and cannot contain NULL?',
  '[
    "Foreign key",
    "Unique key",
    "Primary key",
    "Check constraint"
  ]'::jsonb,
  'A Primary Key constraint enforces both uniqueness and non-nullability across table rows, uniquely identifying every record in a relational database table. While a UNIQUE constraint also ensures distinct values, it can accept a NULL value, whereas a PRIMARY KEY strictly disallows NULLs.',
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
values ('accenture-011', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- accenture-012: HAVING clause (DBMS, Medium, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'accenture-012',
  'accenture',
  'mcq',
  'HAVING clause',
  'DBMS',
  'medium',
  null,
  'Typical Accenture question types (original wording)',
  false,
  10,
  'Which SQL clause filters groups after rows have been grouped with GROUP BY?',
  '[
    "WHERE",
    "HAVING",
    "ORDER BY",
    "LIMIT"
  ]'::jsonb,
  'The HAVING clause filters aggregated result sets after rows have been categorized into groups using GROUP BY. By contrast, the WHERE clause filters individual records before grouping or aggregation takes place.',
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
values ('accenture-012', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- accenture-013: TCP (Computer networks, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'accenture-013',
  'accenture',
  'mcq',
  'TCP',
  'Computer networks',
  'easy',
  null,
  'Typical Accenture question types (original wording)',
  false,
  10,
  'Which protocol gives reliable, ordered delivery by first setting up a connection between sender and receiver?',
  '[
    "UDP",
    "ICMP",
    "TCP",
    "ARP"
  ]'::jsonb,
  'TCP (Transmission Control Protocol) is a connection-oriented transport layer protocol that establishes a session via a three-way handshake (SYN, SYN-ACK, ACK). It guarantees reliable in-order byte stream delivery through sequence numbers, acknowledgments, and automatic packet retransmissions.',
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
values ('accenture-013', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- accenture-014: Cloud service models (Cloud basics, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'accenture-014',
  'accenture',
  'mcq',
  'Cloud service models',
  'Cloud basics',
  'easy',
  null,
  'Typical Accenture question types (original wording)',
  false,
  10,
  'In cloud computing, which service model gives you virtual machines, storage and networking that you configure and manage yourself?',
  '[
    "SaaS",
    "PaaS",
    "FaaS",
    "IaaS"
  ]'::jsonb,
  'IaaS (Infrastructure as a Service) delivers foundational computing infrastructure—such as virtual servers, raw block storage, firewalls, and virtual networks. The cloud provider handles physical hardware while customers manage operating systems, middleware, and application stacks.',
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
values ('accenture-014', 3)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- accenture-015: CPU scheduling (Operating systems, Easy, 10 XP)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, verified, xp, statement, options, explanation, sort_order
) values (
  'accenture-015',
  'accenture',
  'mcq',
  'CPU scheduling',
  'Operating systems',
  'easy',
  null,
  'Typical Accenture question types (original wording)',
  false,
  10,
  'Which operating system component decides which ready process runs on the CPU next?',
  '[
    "Memory manager",
    "Scheduler",
    "File system",
    "Device driver"
  ]'::jsonb,
  'The CPU scheduler (specifically the short-term CPU scheduler or dispatcher) selects an executable process from the ready queue and allocates the CPU core to it based on scheduling policies like Round Robin, FCFS, or SJF.',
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
values ('accenture-015', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

commit;
