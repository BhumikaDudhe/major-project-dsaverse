-- ============================================================================
-- Seed: TCS Reported Interview Questions
-- Note: Verified is set to false. These are compiled candidate interview experiences.
-- TODO(me): open each source and verify
-- ============================================================================

begin;

-- Clean up any existing TCS question rows
delete from public.company_questions where id between 'tcs-001' and 'tcs-015';

-- ----------------------------------------------------------------------------
-- 1. CODING QUESTIONS (7 questions: tcs-001 through tcs-007)
-- ----------------------------------------------------------------------------

-- tcs-001: Check for a prime number (Programming basics, Easy, 10 XP, Year: 2018)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'tcs-001',
  'tcs',
  'coding',
  'Check for a prime number',
  'Programming basics',
  'easy',
  2018,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS on-campus interview experience, 2018", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-on-campus-interview-experience-2018/"}
  ]'::jsonb,
  false,
  10,
  'Given a positive integer n, determine whether it is a prime number. Output "Prime" if n has exactly two distinct positive divisors (1 and itself), or "Not prime" otherwise.' || E'\n\n' ||
  'Note that integers less than or equal to 1 are not prime numbers.',
  '[{"input": "n = 7", "output": "\"Prime\"", "explanation": "7 is divisible only by 1 and 7, so it is a prime number."}, {"input": "n = 1", "output": "\"Not prime\"", "explanation": "1 has only one divisor and is not prime."}]'::jsonb,
  '1 <= n <= 10^9',
  '["A prime number is greater than 1 and has no positive divisors other than 1 and itself.", "Instead of checking divisors all the way up to n, you only need to test divisors up to floor(sqrt(n)). If no divisor is found up to sqrt(n), none exists beyond it.", "Handle 2 and 3 as early base cases, then skip even numbers to check 6k ± 1 candidates."]'::jsonb,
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

-- tcs-002: Reverse a number (Programming basics, Easy, 10 XP, Year: 2018)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'tcs-002',
  'tcs',
  'coding',
  'Reverse a number',
  'Programming basics',
  'easy',
  2018,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS on-campus interview experience, 2018", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-on-campus-interview-experience-2018/"}
  ]'::jsonb,
  false,
  10,
  'Given an integer n, reverse its decimal digits and return the resulting integer.' || E'\n\n' ||
  'If the reversed number has trailing zeros in its decimal representation (e.g. 120 -> 21), strip the leading zeros in the reversed output. If the input number is negative, preserve the negative sign in the reversed output.',
  '[{"input": "n = 12345", "output": "54321", "explanation": "Reversing digits of 12345 produces 54321."}, {"input": "n = -120", "output": "-21", "explanation": "Reversing -120 preserves the minus sign and drops leading zeros, resulting in -21."}]'::jsonb,
  '-2^31 <= n <= 2^31 - 1',
  '["Extract the sign first: remember if n < 0, then work with abs(n).", "Use a loop: in each step, extract the last digit with n % 10, then update reversed = reversed * 10 + digit, and divide n by 10.", "Re-apply the negative sign at the end if the original number was negative."]'::jsonb,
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

-- tcs-003: Reverse a string without a library function (Arrays and strings, Easy, 10 XP, Year: 2024)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'tcs-003',
  'tcs',
  'coding',
  'Reverse a string without a library function',
  'Arrays and strings',
  'easy',
  2024,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS on-campus interview experience, 2018", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-on-campus-interview-experience-2018/"},
    {"label": "TCS interview experience, Jan 2024 test (PRIME role)", "url": "https://geeksforgeeks.org/tcs-interview-experience-45"}
  ]'::jsonb,
  false,
  10,
  'Given a string s, reverse the characters in the string and return the reversed string.' || E'\n\n' ||
  'You must implement the reversal logic yourself using loops or a two-pointer approach without calling built-in language reverse helper functions (like reverse() or [::-1]).',
  '[{"input": "s = \"TCSDigital\"", "output": "\"latigiSDCT\"", "explanation": "Manual character reversal yields \"latigiSDCT\"."}, {"input": "s = \"code\"", "output": "\"edoc\"", "explanation": "Swapping characters from both ends gives \"edoc\"."}]'::jsonb,
  '1 <= s.length <= 10^5' || E'\n' || 's consists of printable ASCII characters.',
  '["Convert the string to a mutable character array if your programming language uses immutable strings.", "Use two index pointers: start at index 0 and end at length - 1.", "Swap characters at start and end, advance start forward and end backward until they cross."]'::jsonb,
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

-- tcs-004: Palindrome check (Arrays and strings, Easy, 10 XP, Year: 2018)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'tcs-004',
  'tcs',
  'coding',
  'Palindrome check',
  'Arrays and strings',
  'easy',
  2018,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS on-campus interview experience, 2018", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-on-campus-interview-experience-2018/"},
    {"label": "TCS Prime interview experience (on-campus)", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-prime-interview-experience-on-campus-1/"}
  ]'::jsonb,
  false,
  10,
  'Given a string s, determine if it is a palindrome. A string is considered a palindrome if it reads the exact same forwards and backwards after converting all uppercase letters to lowercase and removing all non-alphanumeric characters (letters and digits only).' || E'\n\n' ||
  'Return true if it is a palindrome, and false otherwise.',
  '[{"input": "s = \"A man, a plan, a canal: Panama\"", "output": "true", "explanation": "After filtering non-alphanumeric characters and converting to lowercase, we get \"amanaplanacanalpanama\", which is a palindrome."}, {"input": "s = \"race a car\"", "output": "false", "explanation": "\"raceacar\" is not a palindrome."}]'::jsonb,
  '1 <= s.length <= 2 * 10^5',
  '["You can use two pointers starting from the two ends of the string.", "Skip non-alphanumeric characters by advancing the left pointer or decrementing the right pointer.", "Compare the characters at left and right in lowercase; if they ever differ, return false immediately."]'::jsonb,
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

-- tcs-005: Can a word be formed from the letters of a string (Arrays and strings, Medium, 20 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'tcs-005',
  'tcs',
  'coding',
  'Can a word be formed from the letters of a string',
  'Arrays and strings',
  'medium',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS interview experience (on-campus)", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-interview-experience-on-campus-2/"}
  ]'::jsonb,
  false,
  20,
  'Given an available character pool string s and a target word w, determine whether the word w can be formed using the characters present in s.' || E'\n\n' ||
  'Each character in s can be used at most as many times as it appears in s. Return true if w can be completely constructed, and false otherwise.',
  '[{"input": "s = \"programming\", w = \"gram\"", "output": "true", "explanation": "s contains ''g'' (2 times), ''r'' (2 times), ''a'' (1 time), and ''m'' (2 times), which is more than enough to form \"gram\"."}, {"input": "s = \"hello\", w = \"world\"", "output": "false", "explanation": "s lacks characters ''w'', ''r'', and ''d'' needed to form \"world\"."}]'::jsonb,
  '1 <= s.length, w.length <= 10^5' || E'\n' || 's and w consist of lowercase English letters.',
  '["Count the frequency of each character available in string s using an array of size 26 or a hash map.", "Iterate through each character of target word w, decrementing its count from the frequency table.", "If any character in w is missing or its available count drops below 0, return false."]'::jsonb,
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

-- tcs-006: GCD (HCF) of two numbers (Programming basics, Easy, 10 XP, Year: 2018)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'tcs-006',
  'tcs',
  'coding',
  'GCD (HCF) of two numbers',
  'Programming basics',
  'easy',
  2018,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS on-campus interview experience, 2018", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-on-campus-interview-experience-2018/"}
  ]'::jsonb,
  false,
  10,
  'Given two positive integers a and b, compute and return their Greatest Common Divisor (GCD), also known as Highest Common Factor (HCF).' || E'\n\n' ||
  'The GCD is the largest positive integer that evenly divides both numbers without leaving a remainder.',
  '[{"input": "a = 24, b = 36", "output": "12", "explanation": "Common divisors of 24 and 36 are 1, 2, 3, 4, 6, and 12. The greatest common divisor is 12."}, {"input": "a = 17, b = 13", "output": "1", "explanation": "Both 17 and 13 are prime numbers with no common divisor other than 1."}]'::jsonb,
  '1 <= a, b <= 10^9',
  '["While testing all numbers from 1 to min(a, b) works for small inputs, it is too slow for numbers up to 10^9.", "Use the Euclidean Algorithm: gcd(a, b) = gcd(b, a % b).", "Repeat this reduction until b becomes 0; the remaining value of a is the GCD."]'::jsonb,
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

-- tcs-007: Print a star pattern (Programming basics, Easy, 10 XP, Year: 2020)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, examples, constraints, hints, sort_order
) values (
  'tcs-007',
  'tcs',
  'coding',
  'Print a star pattern',
  'Programming basics',
  'easy',
  2020,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS Digital interview experience, Oct 2020", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-digital-interview-experience-on-campus-2/"}
  ]'::jsonb,
  false,
  10,
  'Given a positive integer n, return a list of strings representing a right-angled triangle pattern of asterisks (*) with n rows.' || E'\n\n' ||
  'Row 1 contains 1 star, row 2 contains 2 stars, ..., and row n contains n stars without trailing whitespace.',
  '[{"input": "n = 4", "output": "[\"*\", \"**\", \"***\", \"****\"]", "explanation": "The triangle has 4 rows with 1, 2, 3, and 4 asterisks respectively."}, {"input": "n = 1", "output": "[\"*\"]", "explanation": "A pattern with 1 row contains exactly 1 asterisk."}]'::jsonb,
  '1 <= n <= 100',
  '["Use a loop that runs from row index i = 1 to n.", "For each row i, create a string consisting of i asterisks (e.g. repeat ''*'' i times).", "Append each row string to your result list and return it."]'::jsonb,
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


-- ----------------------------------------------------------------------------
-- 2. MCQ QUESTIONS & ANSWERS (8 questions: tcs-008 through tcs-015)
-- ----------------------------------------------------------------------------

-- tcs-008: DELETE, DROP, TRUNCATE (DBMS, Medium, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'tcs-008',
  'tcs',
  'mcq',
  'DELETE, DROP, TRUNCATE',
  'DBMS',
  'medium',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS interview experience (on-campus)", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-interview-experience-on-campus-2/"}
  ]'::jsonb,
  false,
  10,
  'Which statement correctly describes DELETE, DROP and TRUNCATE in SQL?',
  '[
    "DROP removes only some rows, TRUNCATE removes the table itself, and DELETE removes all columns",
    "DELETE removes chosen rows (using WHERE), TRUNCATE removes all rows but keeps the table, and DROP removes the whole table",
    "All three only remove rows and keep the table",
    "DELETE removes the table structure and DROP removes one row"
  ]'::jsonb,
  'DELETE is a DML command that removes specific rows based on a WHERE condition while logging each row deletion. TRUNCATE is a DDL command that deallocates all pages to empty the table quickly while keeping its schema. DROP is a DDL command that completely destroys both the table data and its schema definition.',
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
  options = excluded.options,
  explanation = excluded.explanation,
  sort_order = excluded.sort_order;

insert into public.company_question_answers (question_id, correct_index)
values ('tcs-008', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- tcs-009: Undo a transaction (DBMS, Easy, 10 XP, Year: 2024)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'tcs-009',
  'tcs',
  'mcq',
  'Undo a transaction',
  'DBMS',
  'easy',
  2024,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS interview experience, Jan 2024 test (PRIME role)", "url": "https://geeksforgeeks.org/tcs-interview-experience-45"}
  ]'::jsonb,
  false,
  10,
  'Which SQL command undoes the changes made by the current uncommitted transaction?',
  '[
    "SELECT",
    "GRANT",
    "ROLLBACK",
    "COMMIT"
  ]'::jsonb,
  'The ROLLBACK command reverts all modifications made in the current uncommitted transaction, restoring the database to its previous consistent savepoint or state. COMMIT permanently saves the changes, while GRANT manages access permissions.',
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
values ('tcs-009', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- tcs-010: Program vs process (Operating systems, Easy, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'tcs-010',
  'tcs',
  'mcq',
  'Program vs process',
  'Operating systems',
  'easy',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS interview experience (on-campus)", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-interview-experience-on-campus/"}
  ]'::jsonb,
  false,
  10,
  'Which statement correctly distinguishes a program from a process?',
  '[
    "A process is passive code on disk, and a program is a running instance",
    "A program and a process are identical",
    "A process is always smaller than a thread",
    "A program is passive code stored on disk, and a process is a running instance of it"
  ]'::jsonb,
  'A program is a passive entity containing executable machine instructions stored on disk (e.g. an executable binary file). A process is an active runtime instance loaded into memory with its own allocated program counter, stack, heap, and system resources.',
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
values ('tcs-010', 3)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- tcs-011: What threads share (Operating systems, Easy, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'tcs-011',
  'tcs',
  'mcq',
  'What threads share',
  'Operating systems',
  'easy',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS interview experience (on-campus)", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-interview-experience-on-campus/"}
  ]'::jsonb,
  false,
  10,
  'Which of these do threads of the same process share?',
  '[
    "Code and heap memory",
    "Program counter",
    "Stack",
    "CPU registers"
  ]'::jsonb,
  'Threads within the same process share the process''s code segment, data segment, open file handles, and shared heap memory. Each thread maintains its own private stack, register state, and program counter to execute independently.',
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
values ('tcs-011', 0)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- tcs-012: Compile-time error (Programming basics, Easy, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'tcs-012',
  'tcs',
  'mcq',
  'Compile-time error',
  'Programming basics',
  'easy',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS interview experience (on-campus)", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-interview-experience-on-campus/"}
  ]'::jsonb,
  false,
  10,
  'A missing semicolon at the end of a statement in C is reported as what kind of error?',
  '[
    "A runtime error",
    "A compile-time error",
    "A logical error",
    "No error at all"
  ]'::jsonb,
  'Syntax errors such as missing semicolons, unmatched parentheses, or incorrect keywords violate the grammar rules of the C language. The compiler detects these violations during syntax analysis and flags them as compile-time errors, preventing binary generation.',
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
values ('tcs-012', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- tcs-013: Static variable in C (Programming basics, Medium, 10 XP, Year: NULL)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'tcs-013',
  'tcs',
  'mcq',
  'Static variable in C',
  'Programming basics',
  'medium',
  null,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS interview experience, Set 18 (on-campus)", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-interview-experience-set-18-on-campus/"},
    {"label": "TCS interview questions overview", "url": "https://www.geeksforgeeks.org/blogs/tcs-interview-questions-2/"}
  ]'::jsonb,
  false,
  10,
  'In C, what is true of a static local variable declared inside a function?',
  '[
    "It is re-initialized on every call",
    "It is stored in a CPU register",
    "It cannot be modified",
    "It keeps its value between calls"
  ]'::jsonb,
  'A static local variable in C is initialized only once when program execution begins and is stored in the data segment rather than the call stack. As a result, it retains its modified value across multiple consecutive function calls throughout the program lifetime.',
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
values ('tcs-013', 3)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- tcs-014: Stack vs heap (Programming basics, Medium, 10 XP, Year: 2018)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'tcs-014',
  'tcs',
  'mcq',
  'Stack vs heap',
  'Programming basics',
  'medium',
  2018,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS on-campus interview experience, 2018", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-on-campus-interview-experience-2018/"}
  ]'::jsonb,
  false,
  10,
  'In C, where are the local variables of a function normally stored?',
  '[
    "Code segment",
    "Heap",
    "Stack",
    "Registers only"
  ]'::jsonb,
  'Local (automatic) variables defined inside a function are allocated on the call stack within the active stack frame. Their memory is automatically claimed upon function entry and released when the function execution returns.',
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
values ('tcs-014', 2)
on conflict (question_id) do update set correct_index = excluded.correct_index;

-- tcs-015: Virtual function (OOP, Medium, 10 XP, Year: 2023)
insert into public.company_questions (
  id, company, type, title, topic, difficulty, reported_year, source, source_urls, verified, xp, statement, options, explanation, sort_order
) values (
  'tcs-015',
  'tcs',
  'mcq',
  'Virtual function',
  'OOP',
  'medium',
  2023,
  'Candidate interview experiences on GeeksforGeeks',
  '[
    {"label": "TCS Digital interview experience (on-campus), 2023", "url": "https://www.geeksforgeeks.org/interview-experiences/tcs-digital-interview-experience-on-campus-2023-3/"}
  ]'::jsonb,
  false,
  10,
  'In C++, what does declaring a base-class function as virtual enable?',
  '[
    "The call is always resolved at compile time",
    "A derived-class override is called through a base-class pointer at run time",
    "The function becomes private",
    "The function can no longer be overridden"
  ]'::jsonb,
  'Marking a member function as virtual in C++ activates dynamic dispatch via the virtual method table (vtable). When invoked through a pointer or reference to the base class, the program resolves and executes the overriding implementation of the derived class at run time (run-time polymorphism).',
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
values ('tcs-015', 1)
on conflict (question_id) do update set correct_index = excluded.correct_index;

commit;
