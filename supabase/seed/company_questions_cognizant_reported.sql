-- ============================================================================
-- Seed: Cognizant Reported Interview Questions
-- Note: Verified is set to false. These are compiled candidate interview experiences.
-- TODO(me): open each source and verify
-- ============================================================================

begin;

-- Clean up any existing Cognizant question rows
delete from public.company_questions where id between 'cognizant-001' and 'cognizant-015';

-- ----------------------------------------------------------------------------
-- 1. CODING QUESTIONS (8 questions: cognizant-001 through cognizant-008)
-- ----------------------------------------------------------------------------

-- cognizant-001: Print the Fibonacci series (Programming basics, Easy, 10 XP, Year: 2021)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'cognizant-001',
  'cognizant',
  'coding',
  'Print the Fibonacci series',
  'Programming basics',
  'easy',
  2021,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC interview experience, 20 Sep 2021", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-interview-experience-2021-4/"},
    {"label": "GenC on-campus experience", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-interview-experience-on-campus-2/"},
    {"label": "GenC category experience", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-interview-experience-genc-category/"}
  ]'::jsonb,
  false,
  10,
  'Given an integer n, generate and return the first n numbers of the Fibonacci sequence as an array of integers.' || E'\n\n' ||
  'The sequence begins with 0 and 1, and each subsequent number is the sum of the previous two numbers (F(0) = 0, F(1) = 1, F(i) = F(i - 1) + F(i - 2)). Both an iterative loop and a recursive solution are acceptable.',
  '[{"input": "n = 5", "output": "[0, 1, 1, 2, 3]", "explanation": "The first 5 Fibonacci numbers are 0, 1, 0+1=1, 1+1=2, 1+2=3."}, {"input": "n = 2", "output": "[0, 1]", "explanation": "The first 2 numbers are 0 and 1."}]'::jsonb,
  '1 <= n <= 45',
  '["Handle small edge cases: for n = 1 return [0], for n = 2 return [0, 1].", "Use an iterative loop with two variables a and b or append to an array where arr[i] = arr[i - 1] + arr[i - 2].", "For very large n, avoid plain recursion without memoization to prevent exponential O(2^n) time."]'::jsonb,
  1
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- cognizant-002: Reverse a string (Arrays and strings, Easy, 10 XP, Year: 2025)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'cognizant-002',
  'cognizant',
  'coding',
  'Reverse a string',
  'Arrays and strings',
  'easy',
  2025,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC interview experience, 20 Sep 2021", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-interview-experience-2021-4/"},
    {"label": "GenC hiring experience, Sep-Oct 2025", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-hiring-experience-for-genc-role/"}
  ]'::jsonb,
  false,
  10,
  'Given a string s, return the string reversed. Strive to use a two-pointer technique in place (or character swap logic) with O(1) auxiliary space.',
  '[{"input": "s = ''cognizant''", "output": "''tnazingoc''", "explanation": "Reversing characters of ''cognizant'' gives ''tnazingoc''."}, {"input": "s = ''hello''", "output": "''olleh''", "explanation": "Swapping first and last letters yields ''olleh''."}]'::jsonb,
  '1 <= s.length <= 10^5' || E'\n' || 's consists of printable ASCII characters.',
  '["Convert the string into a mutable character array if your language uses immutable strings.", "Initialize two pointers: left = 0 and right = length - 1.", "Swap characters at left and right, increment left, decrement right, and repeat while left < right."]'::jsonb,
  2
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- cognizant-003: Remove duplicates (Arrays and strings, Easy, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'cognizant-003',
  'cognizant',
  'coding',
  'Remove duplicates',
  'Arrays and strings',
  'easy',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC experience (remove duplicates, DDL/DML, ACID)", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-interview-experience-5/"},
    {"label": "GenC Next experience, selected 2024-25", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-next-interview-experience-selected-2024-25/"}
  ]'::jsonb,
  false,
  10,
  'Given a list of items (strings or numbers), filter out all duplicate occurrences and return only the unique elements while strictly preserving their first-appearance order.',
  '[{"input": "items = [''apple'', ''banana'', ''apple'', ''orange'', ''banana'']", "output": "[''apple'', ''banana'', ''orange'']", "explanation": "''apple'' and ''banana'' appear again later and are ignored; first-appearance order is retained."}, {"input": "items = [4, 5, 4, 1, 2, 5]", "output": "[4, 5, 1, 2]", "explanation": "4 and 5 are skipped on subsequent encounters."}]'::jsonb,
  '1 <= items.length <= 10^5',
  '["Maintain a hash set to track items that have already been seen in O(1) lookup time.", "Iterate through the array from left to right; if an item is not in the set, append it to your result list and add it to the set.", "This ensures O(n) linear runtime while preserving the exact original order of first encounter."]'::jsonb,
  3
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- cognizant-004: Count occurrences of each string (Hashing, Easy, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'cognizant-004',
  'cognizant',
  'coding',
  'Count occurrences of each string',
  'Hashing',
  'easy',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC Next experience, selected 2024-25", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-next-interview-experience-selected-2024-25/"}
  ]'::jsonb,
  false,
  10,
  'Given a list of strings, count the frequency of each unique string and return the counts formatted as key-value pairs (or an object mapping each string to its appearance count).',
  '[{"input": "words = [''cat'', ''dog'', ''cat'', ''bird'', ''cat'', ''dog'']", "output": "{\"cat\": 3, \"dog\": 2, \"bird\": 1}", "explanation": "''cat'' appears 3 times, ''dog'' 2 times, and ''bird'' once."}, {"input": "words = [''a'', ''b'', ''c'']", "output": "{\"a\": 1, \"b\": 1, \"c\": 1}", "explanation": "All elements are unique and each appears with frequency 1."}]'::jsonb,
  '1 <= words.length <= 10^5' || E'\n' || '1 <= words[i].length <= 50',
  '["Use a hash table / hash map (or dictionary in Python) mapping each distinct string to an integer count.", "Loop through every string in the list: if the string exists in the map, increment its count by 1; otherwise, insert it with count 1.", "Return or print the resulting frequency map."]'::jsonb,
  4
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- cognizant-005: Count even integers (Arrays and strings, Easy, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'cognizant-005',
  'cognizant',
  'coding',
  'Count even integers',
  'Arrays and strings',
  'easy',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC Next experience (count even integers)", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-interview-experience-genc-next/"}
  ]'::jsonb,
  false,
  10,
  'Given an array of integers arr, calculate and return the total count of numbers that are even (i.e. evenly divisible by 2).',
  '[{"input": "arr = [1, 2, 3, 4, 5, 6]", "output": "3", "explanation": "The even numbers in the array are 2, 4, and 6, giving a total count of 3."}, {"input": "arr = [7, 9, 11]", "output": "0", "explanation": "There are no even numbers in this array."}]'::jsonb,
  '1 <= arr.length <= 10^5' || E'\n' || '-10^9 <= arr[i] <= 10^9',
  '["Initialize an accumulator counter to 0.", "Iterate through each number in the array and test if num % 2 == 0.", "Alternatively, use bitwise AND (num & 1 == 0), which evaluates to true for all even numbers."]'::jsonb,
  5
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- cognizant-006: Odd numbers in reverse with sum (Programming basics, Easy, 10 XP, Year: 2022)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'cognizant-006',
  'cognizant',
  'coding',
  'Odd numbers in reverse with sum',
  'Programming basics',
  'easy',
  2022,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "Cognizant experience, Aug 2022 drive", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-interview-experience-2022/"}
  ]'::jsonb,
  false,
  10,
  'Given an inclusive integer range [a, b] where a <= b, find all odd numbers in the range, order them in descending order (from b down to a), and calculate their sum.' || E'\n\n' ||
  'Return a result containing both the descending array of odd numbers and their total sum.',
  '[{"input": "a = 1, b = 9", "output": "{\"odds\": [9, 7, 5, 3, 1], \"sum\": 25}", "explanation": "The odd numbers from 9 down to 1 are [9, 7, 5, 3, 1], and their sum is 9 + 7 + 5 + 3 + 1 = 25."}, {"input": "a = 4, b = 8", "output": "{\"odds\": [7, 5], \"sum\": 12}", "explanation": "The odd numbers in [4, 8] in descending order are [7, 5], and their sum is 12."}]'::jsonb,
  '1 <= a <= b <= 10^5',
  '["Start checking from the upper bound b and loop down to a with step -1.", "For each number i, check if i % 2 != 0. If odd, append it to your list and add i to your running sum.", "Return the collected descending list and the accumulated sum."]'::jsonb,
  6
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- cognizant-007: Split an array into chunks of size m (Arrays and strings, Medium, 20 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'cognizant-007',
  'cognizant',
  'coding',
  'Split an array into chunks of size m',
  'Arrays and strings',
  'medium',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC category experience", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-interview-experience-genc-category/"}
  ]'::jsonb,
  false,
  20,
  'Given an array arr of size n and an integer m representing chunk size, split arr into consecutive sub-arrays of size m. Note that if n is not evenly divisible by m, the final chunk will contain the remaining elements and may be shorter than m.',
  '[{"input": "arr = [1, 2, 3, 4, 5, 6, 7], m = 3", "output": "[[1, 2, 3], [4, 5, 6], [7]]", "explanation": "The first two chunks have size 3, and the remaining 1 element forms the last chunk [7]."}, {"input": "arr = [10, 20, 30, 40], m = 2", "output": "[[10, 20], [30, 40]]", "explanation": "The array divides evenly into two chunks of size 2."}]'::jsonb,
  '1 <= arr.length <= 10^5' || E'\n' || '1 <= m <= 10^5',
  '["Iterate through the array with an index jumping by m: for i = 0, i < n, i += m.", "Slice the sub-array from index i up to min(i + m, n).", "Append each slice into your list of chunks and return the result."]'::jsonb,
  7
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;

-- cognizant-008: Extract years from text (Arrays and strings, Medium, 20 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'cognizant-008',
  'cognizant',
  'coding',
  'Extract years from text',
  'Arrays and strings',
  'medium',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC Next on-campus experience", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-next-interview-experience-on-campus-2/"}
  ]'::jsonb,
  false,
  20,
  'Given a sentence or paragraph of text, extract and return every standalone 4-digit calendar year in the range 1900 to 2099 in the order they appear in the text.' || E'\n\n' ||
  'A year must be a standalone numeric token bounded by word boundaries or whitespace/punctuation, not part of a longer sequence of digits (e.g. 123456 or ID-19992).',
  '[{"input": "text = ''Founded in 1994, the company went public in 2004 and announced its vision for 2030.''", "output": "[\"1994\", \"2004\", \"2030\"]", "explanation": "All three tokens are standalone 4-digit years between 1900 and 2099."}, {"input": "text = ''Code 123456 and item 1899 are not valid target years.''", "output": "[]", "explanation": "123456 is not 4 digits, and 1899 is prior to the year 1900 boundary."}]'::jsonb,
  '1 <= text.length <= 10^4',
  '["You can use regular expressions with word boundary assertions: \\b(19\\d{2}|20\\d{2})\\b.", "Alternatively, split the text by whitespace/punctuation, clean non-digit characters, and verify if the token has length 4 and its numeric value falls between 1900 and 2099.", "Collect and return all matches in chronological order of their position in the text."]'::jsonb,
  8
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  examples = excluded.examples,
  constraints = excluded.constraints,
  hints = excluded.hints,
  sort_order = excluded.sort_order;


-- ----------------------------------------------------------------------------
-- 2. MCQ QUESTIONS & ANSWERS (7 questions: cognizant-009 through cognizant-015)
-- ----------------------------------------------------------------------------

-- cognizant-009: List vs tuple (Python basics, Easy, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'cognizant-009',
  'cognizant',
  'mcq',
  'List vs tuple',
  'Python basics',
  'easy',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC Next experience, selected 2024-25", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-next-interview-experience-selected-2024-25/"},
    {"label": "GenC experience (remove duplicates, DDL/DML, ACID)", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-interview-experience-5/"}
  ]'::jsonb,
  false,
  10,
  'Which statement correctly compares a Python list and a tuple?',
  '[
    "Lists cannot be changed after creation, but tuples can",
    "Lists can be changed after creation, but tuples cannot",
    "Both are immutable",
    "Tuples cannot hold values of different types"
  ]'::jsonb,
  'In Python, lists are mutable objects, meaning items can be appended, modified, or removed after creation. In contrast, tuples are immutable sequences whose elements cannot be altered or resized once constructed.',
  9
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('cognizant-009', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- cognizant-010: DELETE vs TRUNCATE (DBMS, Medium, 10 XP, Year: 2024)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'cognizant-010',
  'cognizant',
  'mcq',
  'DELETE vs TRUNCATE',
  'DBMS',
  'medium',
  2024,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC 2024 experience", "url": "https://www.geeksforgeeks.org/cognizant-genc-2024-interview-experience/"}
  ]'::jsonb,
  false,
  10,
  'Which statement about DELETE and TRUNCATE in SQL is correct?',
  '[
    "TRUNCATE accepts a WHERE clause to remove chosen rows",
    "DELETE removes the table definition along with its rows",
    "DELETE can remove selected rows using WHERE, while TRUNCATE removes all rows",
    "Both always remove the table structure"
  ]'::jsonb,
  'DELETE is a DML command that removes individual rows satisfying an optional WHERE clause, logging each row deletion. TRUNCATE is a DDL command that deallocates entire data pages, wiping all rows without accepting a WHERE filter while keeping the table schema intact.',
  10
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('cognizant-010', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- cognizant-011: DDL commands (DBMS, Easy, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'cognizant-011',
  'cognizant',
  'mcq',
  'DDL commands',
  'DBMS',
  'easy',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC experience (remove duplicates, DDL/DML, ACID)", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-interview-experience-5/"}
  ]'::jsonb,
  false,
  10,
  'Which of these is a DDL (data definition language) command?',
  '[
    "CREATE",
    "INSERT",
    "UPDATE",
    "DELETE"
  ]'::jsonb,
  'DDL (Data Definition Language) commands define and alter database schema structures; examples include CREATE, ALTER, DROP, and TRUNCATE. In contrast, INSERT, UPDATE, and DELETE are DML (Data Manipulation Language) commands used to modify row data within tables.',
  11
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('cognizant-011', 0)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- cognizant-012: ACID (DBMS, Easy, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'cognizant-012',
  'cognizant',
  'mcq',
  'ACID',
  'DBMS',
  'easy',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC experience (remove duplicates, DDL/DML, ACID)", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-interview-experience-5/"}
  ]'::jsonb,
  false,
  10,
  'In ACID, which property guarantees that a transaction either completes fully or has no effect at all?',
  '[
    "Isolation",
    "Durability",
    "Consistency",
    "Atomicity"
  ]'::jsonb,
  'Atomicity refers to the "all-or-nothing" principle: if any single operation within a database transaction fails, the entire transaction is rolled back and discarded, leaving the database unchanged as if the transaction had never begun.',
  12
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('cognizant-012', 3)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- cognizant-013: INNER JOIN (DBMS, Easy, 10 XP, Year: 2024)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'cognizant-013',
  'cognizant',
  'mcq',
  'INNER JOIN',
  'DBMS',
  'easy',
  2024,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC 2024 experience", "url": "https://www.geeksforgeeks.org/cognizant-genc-2024-interview-experience/"},
    {"label": "GenC experience (remove duplicates, DDL/DML, ACID)", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-interview-experience-5/"}
  ]'::jsonb,
  false,
  10,
  'Which join returns only the rows that have matching values in both tables?',
  '[
    "LEFT JOIN",
    "INNER JOIN",
    "FULL OUTER JOIN",
    "CROSS JOIN"
  ]'::jsonb,
  'An INNER JOIN combines records from two tables by comparing specified join columns and retains only those rows where a corresponding match exists in both participating tables. Unmatched rows from either table are excluded from the result.',
  13
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('cognizant-013', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- cognizant-014: Inheritance (OOP, Easy, 10 XP, Year: 2024)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'cognizant-014',
  'cognizant',
  'mcq',
  'Inheritance',
  'OOP',
  'easy',
  2024,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC 2024 experience", "url": "https://www.geeksforgeeks.org/cognizant-genc-2024-interview-experience/"},
    {"label": "Cognizant experience, Aug 2022 drive", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-interview-experience-2022/"},
    {"label": "GenC interview experience, 20 Sep 2021", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-genc-interview-experience-2021-4/"}
  ]'::jsonb,
  false,
  10,
  'Which statement correctly describes inheritance?',
  '[
    "A class reuses and extends the fields and methods of another class",
    "Fields are hidden behind private access",
    "One method name behaves differently for different argument types",
    "Unrelated functions are grouped into one file"
  ]'::jsonb,
  'Inheritance allows a new derived class (child) to inherit attributes and behaviors from an existing base class (parent), promoting code reusability and establishing hierarchical "is-a" relationships. Encapsulation handles data hiding, and polymorphism enables methods to behave differently for varied arguments.',
  14
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('cognizant-014', 0)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- cognizant-015: LIFO and FIFO (Stacks and queues, Easy, 10 XP, Year: 2025)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'cognizant-015',
  'cognizant',
  'mcq',
  'LIFO and FIFO',
  'Stacks and queues',
  'easy',
  2025,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "GenC hiring experience, Sep-Oct 2025", "url": "https://www.geeksforgeeks.org/interview-experiences/cognizant-hiring-experience-for-genc-role/"}
  ]'::jsonb,
  false,
  10,
  'Which pair is correct?',
  '[
    "Stack is FIFO and queue is LIFO",
    "Stack is LIFO and queue is FIFO",
    "Both are LIFO",
    "Both are FIFO"
  ]'::jsonb,
  'A Stack operates on the Last-In, First-Out (LIFO) principle, where the most recently pushed element is the first to be popped. A Queue follows the First-In, First-Out (FIFO) principle, where items exit in the exact order they entered.',
  15
) on conflict (id) do update set
  company = excluded.company,
  type = excluded.type,
  title = excluded.title,
  topic = excluded.topic,
  difficulty = excluded.difficulty,
  reported_year = excluded.reported_year,
  source = excluded.source,
  source_urls = excluded.source_urls,
  verified = excluded.verified,
  xp = excluded.xp,
  statement = excluded.statement,
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('cognizant-015', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

commit;
