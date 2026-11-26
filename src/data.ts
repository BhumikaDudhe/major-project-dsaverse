export type View = 'dashboard' | 'learn' | 'visualizer' | 'arena' | 'quests' | 'planner' | 'mentor' | 'gamezone' | 'grimoire'
export type Language = 'EN' | 'HI'

export interface TestCase {
  input: string
  expected: string
}

export interface LadderStep {
  step: number
  title: { en: string; hi: string }
  prompt: { en: string; hi: string }
  starterCode: string
  testCases: TestCase[]
  invarianceTestCase: TestCase // Secret test case to verify true concept understanding
  socraticHints: {
    tier1_concept: { en: string; hi: string }
    tier2_edgeCase: { en: string; hi: string }
    tier3_pseudocode: { en: string; hi: string }
  }
}

export interface ProblemChain {
  id: string
  track: string
  title: string
  difficulty: 'Easy' | 'Medium' | 'Hard'
  steps: LadderStep[]
}

// 4-STEP CONTINUOUS MICRO-LADDER: HASHMAP FREQUENCY MASTERY
export const activeChains: ProblemChain[] = [
  {
    id: 'hashmap-frequency',
    track: 'HASHMAPS & STRINGS',
    title: 'Frequency Mastery Ladder',
    difficulty: 'Easy',
    steps: [
      {
        step: 1,
        title: {
          en: 'Level 1: The Item Counter',
          hi: 'Level 1: Canteen Ka Order Counter'
        },
        prompt: {
          en: 'Given a list of order items, count the frequency of each item and return the frequency map.',
          hi: 'Orders ki list di gayi hai. Har item ka total count nikaal kar map/dict return karo.'
        },
        starterCode: `function countFrequencies(orders) {
  // Level 1: Count item occurrences
  const freqMap = {};
  
  // Your code here
  
  return freqMap;
}`,
        testCases: [
          { input: '["samosa", "chai", "samosa", "vada"]', expected: '{"samosa":2,"chai":1,"vada":1}' },
          { input: '["chai", "chai"]', expected: '{"chai":2}' }
        ],
        invarianceTestCase: {
          input: '["maggi", "coffee", "maggi", "maggi"]',
          expected: '{"maggi":3,"coffee":1}'
        },
        socraticHints: {
          tier1_concept: {
            en: 'What data structure allows key-value storage so we can increment counts in O(1) time?',
            hi: 'Kaunsa data structure use karein jisme key-value pair store karke count O(1) me update ho sake?'
          },
          tier2_edgeCase: {
            en: 'Check if the item already exists in the map. If not, initialize it to 0 before adding 1.',
            hi: 'Check karo kya item pehle se map me hai? Agar nahi, toh 0 se shuru karo phir 1 add karo.'
          },
          tier3_pseudocode: {
            en: 'For item in orders: freqMap[item] = (freqMap[item] || 0) + 1',
            hi: 'Loop chalao orders par: freqMap[item] = (freqMap[item] || 0) + 1'
          }
        }
      },
      {
        step: 2,
        title: {
          en: 'Level 2: The Odd Order Out',
          hi: 'Level 2: Odd Frequency Ka Samosa Chor'
        },
        prompt: {
          en: 'REFACTOR STEP 1: Using your Level 1 frequency map, return an array of items that appear an ODD number of times.',
          hi: 'LEVEL 1 KA CODE REUSE KARO: Frequency map banane ke baad, sirf un items ki list return karo jinki frequency ODD hai.'
        },
        starterCode: `// Your working code from Level 1 will carry over here automatically!`,
        testCases: [
          { input: '["samosa", "samosa", "chai", "vada", "vada"]', expected: '["chai"]' },
          { input: '["a", "b", "a", "b", "c"]', expected: '["c"]' }
        ],
        invarianceTestCase: {
          input: '["x", "x", "x", "y"]',
          expected: '["x","y"]'
        },
        socraticHints: {
          tier1_concept: {
            en: 'How do you check if a number is odd using an arithmetic operator?',
            hi: 'Odd number check karne ke liye kaunsa operator use hota hai?'
          },
          tier2_edgeCase: {
            en: 'Iterate over the keys of your freqMap and inspect each frequency count with count % 2 !== 0.',
            hi: 'freqMap ke keys par iterate karo aur check karo: count % 2 !== 0.'
          },
          tier3_pseudocode: {
            en: 'Result = []; For key in freqMap: if freqMap[key] % 2 !== 0 push key; return Result',
            hi: 'Result array banao. freqMap ke har key ke liye agar count odd hai, toh push karo.'
          }
        }
      }
    ]
  }
]

export interface LessonContent {
  id: string
  title: string
  hindiTitle?: string
  duration: string
  summary: {
    en: string
    hi: string
  }
  keyPoints: {
    en: string[]
    hi: string[]
  }
  codeSnippet: string
  language?: string
  complexity: {
    time: string
    space: string
  }
  interviewTip: {
    en: string
    hi: string
  }
}

export interface Topic {
  id: string
  title: string
  hindi: string
  unit: string
  level: 'Start here' | 'Foundation' | 'Core' | 'Advanced'
  time: string
  progress: number
  color: 'mint' | 'cyan' | 'violet' | 'amber' | 'rose'
  lessons: (string | LessonContent)[]
}

export const topics: Topic[] = [
  {
    id: 'basics',
    title: 'Programming basics',
    hindi: 'Programming ki basics',
    unit: '01',
    level: 'Start here',
    time: '2.5 hrs',
    progress: 100,
    color: 'mint',
    lessons: [
      {
        id: 'basics:variables-memory',
        title: 'Variables, memory & data types',
        hindiTitle: 'Variables, memory aur data types',
        duration: '10 min',
        summary: {
          en: 'How values are stored in binary, stack vs heap allocation, primitive types vs references, and avoiding integer overflow in competitive programming.',
          hi: 'Computer memory me values kaise store hoti hain, stack vs heap allocation, aur integer overflow se kaise bachein.'
        },
        keyPoints: {
          en: [
            'Primitive variables live directly on the call stack with fixed bit sizes (32-bit int, 64-bit long).',
            'References and dynamic objects live on the heap and require pointer dereferencing.',
            'When calculating midpoints, always use low + (high - low) / 2 to prevent 32-bit signed integer overflow (> 2^31 - 1).'
          ],
          hi: [
            'Primitive data types seedhe call stack me fixed bytes lete hain.',
            'Objects aur arrays heap memory me bante hain aur reference ke through access hote hain.',
            'Midpoint nikalte waqt hamesha low + (high - low) / 2 use karein taaki integer overflow na ho.'
          ]
        },
        codeSnippet: `// Safe midpoint calculation avoiding integer overflow
const low = 1_000_000_000;
const high = 2_000_000_000;

// WRONG: (low + high) / 2 overflows 32-bit signed int
// RIGHT:
const mid = low + Math.floor((high - low) / 2);
console.log('Safe mid:', mid);`,
        complexity: { time: 'O(1)', space: 'O(1)' },
        interviewTip: {
          en: 'Interviewers often test boundary constraints (e.g. integer ranges between -2^31 and 2^31 - 1). Always state if 64-bit integers are required.',
          hi: 'Interview me extreme boundary numbers dekar overflow check kiya jata hai. Pehle hi puchiye ki kya 64-bit int chahiye.'
        }
      },
      {
        id: 'basics:conditions-loops',
        title: 'Conditions, loops & dry run strategy',
        hindiTitle: 'Conditions, loops aur dry run strategy',
        duration: '12 min',
        summary: {
          en: 'Mastering loop invariants, avoiding off-by-one errors (< vs <=), and systematically tracing code state using dry run tables.',
          hi: 'Loop conditions, off-by-one errors se bachna, aur table banakar code ko step-by-step trace karna.'
        },
        keyPoints: {
          en: [
            'Every loop possesses an invariant: a condition guaranteed to be true before and after each iteration.',
            'Off-by-one bugs most frequently occur at index 0 and index N - 1.',
            'Before writing complex code, trace variables on paper for a small array of 3-4 elements.'
          ],
          hi: [
            'Har loop ka ek invariant hota hai jo har iteration ke pehle aur baad true rehta hai.',
            'Off-by-one errors aksar index 0 ya n - 1 boundary par aate hain.',
            'Code likhne se pehle 3-4 elements ke chhote input par dry run table banayein.'
          ]
        },
        codeSnippet: `// Systematic two-pointer boundary check pattern
function dryRunLoop(arr) {
  let left = 0;
  let right = arr.length - 1;

  // Invariant: left is always strictly less than right
  while (left < right) {
    console.log(\`Tracing: left=\${left}, right=\${right}\`);
    left++;
    right--;
  }
}`,
        complexity: { time: 'O(N)', space: 'O(1)' },
        interviewTip: {
          en: 'If you get stuck during an interview, stop writing code and perform a manual dry run table on the whiteboard.',
          hi: 'Agar interview me code atak jaye, toh whiteboard par ek variable trace table banakar interviewer ko samjhayein.'
        }
      },
      {
        id: 'basics:functions-complexity',
        title: 'Functions, step by step & Big-O notation',
        hindiTitle: 'Functions aur Big-O notation',
        duration: '15 min',
        summary: {
          en: 'Call stack frames, scope boundaries, and quantifying asymptotic execution time and space as N scales to infinity.',
          hi: 'Functions ka call stack, local vs global scope, aur code ki Time & Space complexity Big-O me nikalna.'
        },
        keyPoints: {
          en: [
            'O(1) < O(log N) < O(N) < O(N log N) < O(N^2) < O(2^N).',
            'Modern judges process ~10^8 operations per second. For N <= 10^5, your solution must be O(N) or O(N log N).',
            'Space complexity measures auxiliary memory used, excluding the space required to store the initial input.'
          ],
          hi: [
            'O(1) sabse fast hota hai, O(N^2) N <= 10^5 par Time Limit Exceeded (TLE) dega.',
            'Online judges 1 second me lagbhag 10^8 operations execute karte hain.',
            'Space complexity me sirf extra (auxiliary) memory count hoti hai, input size nahi.'
          ]
        },
        codeSnippet: `// Asymptotic performance rule of thumb:
// N <= 10^5 -> Need O(N) or O(N log N)
function linearScan(nums) {
  let maxVal = -Infinity;
  for (let i = 0; i < nums.length; i++) { // O(N) single pass
    if (nums[i] > maxVal) maxVal = nums[i];
  }
  return maxVal;
}`,
        complexity: { time: 'O(N)', space: 'O(1)' },
        interviewTip: {
          en: 'Always state time and space complexity unprompted immediately after explaining your logic.',
          hi: 'Apna solution batane ke turant baad bina interviewer ke puche Time aur Space complexity zaroor batayein.'
        }
      }
    ]
  },
  {
    id: 'arrays',
    title: 'Arrays & strings',
    hindi: 'Arrays aur strings',
    unit: '02',
    level: 'Foundation',
    time: '4.5 hrs',
    progress: 72,
    color: 'cyan',
    lessons: [
      {
        id: 'arrays:fundamentals',
        title: 'Array fundamentals & contiguous memory',
        hindiTitle: 'Array ki buniyaad aur memory layout',
        duration: '8 min',
        summary: {
          en: 'Sequential RAM storage, O(1) index calculation base_address + index * size, and in-place mutation patterns.',
          hi: 'Memory me elements bagal-bagal kaise store hote hain, O(1) random access, aur in-place updates.'
        },
        keyPoints: {
          en: [
            'Sequential memory layout grants unmatched CPU L1/L2 cache locality.',
            'Reading by index is O(1); inserting or deleting at index 0 shifts all elements in O(N).',
            'Dynamic arrays amortize append operations to O(1) by doubling capacity when full.'
          ],
          hi: [
            'Contiguous memory ki wajah se CPU cache fast read karta hai.',
            'Index access O(1) hota hai, lekin start me insert/delete karne par O(N) shift lagta hai.',
            'Dynamic vectors size double karke O(1) amortized append offer karte hain.'
          ]
        },
        codeSnippet: `// In-place deduplication in sorted array using slow/fast pointers
function removeDuplicates(nums) {
  if (nums.length === 0) return 0;
  let writeIdx = 1;
  for (let i = 1; i < nums.length; i++) {
    if (nums[i] !== nums[i - 1]) {
      nums[writeIdx] = nums[i];
      writeIdx++;
    }
  }
  return writeIdx;
}`,
        complexity: { time: 'O(N)', space: 'O(1)' },
        interviewTip: {
          en: 'When a problem forbids extra memory, think of a read-pointer and write-pointer running on the same array.',
          hi: 'Agar problem me O(1) space constraint ho, toh ek read pointer aur ek write pointer use karein.'
        }
      },
      {
        id: 'arrays:two-pointers',
        title: 'Two pointers & sliding window',
        hindiTitle: 'Two pointers aur sliding window',
        duration: '12 min',
        summary: {
          en: 'Collapsing O(N^2) brute force subsegment scans into linear O(N) by coordinating two moving boundary indices.',
          hi: 'Do pointers ko sath me chala kar O(N^2) brute force ko O(N) linear time me badalna.'
        },
        keyPoints: {
          en: [
            'Opposite-end pointers work on sorted inputs (Two Sum II, 3Sum, Container With Most Water).',
            'Sliding window maintains [L, R]; expand R to gather elements, shrink L when condition breaks.',
            'Because each element enters and exits the window at most once, total runtime is strictly O(N).'
          ],
          hi: [
            'Dono kinaro se aane wale pointers sorted arrays ke liye best hote hain.',
            'Sliding window me R se window badhao aur condition tootne par L se chhota karo.',
            'Har element zyada se zyada do baar process hota hai, isliye time O(N) rehta hai.'
          ]
        },
        codeSnippet: `// Longest Substring Without Repeating Characters (Sliding Window)
function lengthOfLongestSubstring(s) {
  const seen = new Set();
  let left = 0, maxLen = 0;
  for (let right = 0; right < s.length; right++) {
    while (seen.has(s[right])) {
      seen.delete(s[left]);
      left++;
    }
    seen.add(s[right]);
    maxLen = Math.max(maxLen, right - left + 1);
  }
  return maxLen;
}`,
        complexity: { time: 'O(N)', space: 'O(min(N, Alphabet))' },
        interviewTip: {
          en: 'Look for phrases like "longest contiguous subarray" or "minimum window containing all elements".',
          hi: 'Jab bhi "longest subarray" ya "minimum window" pucha ho, sliding window approach sochein.'
        }
      },
      {
        id: 'arrays:prefix-sum',
        title: 'Strings & frequency maps',
        hindiTitle: 'Strings aur frequency maps',
        duration: '10 min',
        summary: {
          en: 'Using HashMaps and frequency tables for O(1) lookups and combining Prefix Sums with HashMaps for subarray sum equals K.',
          hi: 'HashMaps aur frequency arrays ka use karke fast lookup karna aur subarray sum problems solve karna.'
        },
        keyPoints: {
          en: [
            'Prefix sum array P allows calculating sum(arr[i..j]) in O(1) as P[j] - P[i - 1].',
            'Subarray Sum Equals K uses a frequency map of prefix sums to find matching complements in O(N).',
            'For ASCII lowercase strings, an array of size 26 is much faster and lighter than a dynamic HashMap.'
          ],
          hi: [
            'Prefix sum se kisi bhi range ka sum O(1) time me P[j] - P[i-1] se mil jata hai.',
            'Subarray Sum Equals K me prefix sum + hashmap pattern O(N) me answer nikalta hai.',
            'Lowercase letters ke liye 26 size ka integer array Map se kaafi fast hota hai.'
          ]
        },
        codeSnippet: `// Subarray Sum Equals K using Prefix Sum + Map
function subarraySum(nums, k) {
  let count = 0, currentSum = 0;
  const prefixMap = new Map([[0, 1]]); // Base case: prefix sum of 0 appears once
  for (const x of nums) {
    currentSum += x;
    if (prefixMap.has(currentSum - k)) {
      count += prefixMap.get(currentSum - k);
    }
    prefixMap.set(currentSum, (prefixMap.get(currentSum) || 0) + 1);
  }
  return count;
}`,
        complexity: { time: 'O(N)', space: 'O(N)' },
        interviewTip: {
          en: 'Always remember to initialize the prefix sum map with map.set(0, 1) to handle subarrays starting from index 0.',
          hi: 'Prefix sum hashmap me map.set(0, 1) pehle se daalna na bhoolein, warna 0 se shuru hone wale subarrays chhoot jayenge.'
        }
      }
    ]
  },
  {
    id: 'search',
    title: 'Searching',
    hindi: 'Searching',
    unit: '03',
    level: 'Foundation',
    time: '3 hrs',
    progress: 38,
    color: 'violet',
    lessons: [
      {
        id: 'search:linear-vs-binary',
        title: 'Linear search & binary search intuition',
        hindiTitle: 'Linear aur binary search ka intuition',
        duration: '8 min',
        summary: {
          en: 'Why sorted search spaces allow halving candidate elements at each step, cutting 1,000,000 comparisons down to just 20.',
          hi: 'Sorted array me binary search har step par aadha search space discard karta hai, jisse log2(N) steps lagte hain.'
        },
        keyPoints: {
          en: [
            'Linear search scans sequentially in O(N); Binary search requires a monotonic (sorted) predicate.',
            'Check mid element and eliminate either left or right half based on whether target is smaller or greater.',
            'Logarithmic time complexity O(log N) means doubling array size only adds 1 extra operation.'
          ],
          hi: [
            'Linear search O(N) leta hai jabki Binary search O(log N) me dhundh leta hai.',
            'Binary search ke liye collection ka sorted ya monotonic hona zaroori hai.',
            'Agar 10 lakh elements hain, toh binary search sirf 20 comparisons me answer de dega.'
          ]
        },
        codeSnippet: `function binarySearch(nums, target) {
  let low = 0, high = nums.length - 1;
  while (low <= high) {
    const mid = low + Math.floor((high - low) / 2);
    if (nums[mid] === target) return mid;
    else if (nums[mid] < target) low = mid + 1;
    else high = mid - 1;
  }
  return -1;
}`,
        complexity: { time: 'O(log N)', space: 'O(1)' },
        interviewTip: {
          en: 'Be vigilant with loop termination: low <= high ensures arrays with 1 element are properly evaluated.',
          hi: 'Loop condition while (low <= high) use karein taaki single element ka array bhi sahi handle ho.'
        }
      },
      {
        id: 'search:boundaries',
        title: 'Search boundaries & duplicates',
        hindiTitle: 'Search boundaries aur lower/upper bound',
        duration: '12 min',
        summary: {
          en: 'Finding first and last positions of duplicates: Lower Bound (first index >= X) and Upper Bound (first index > X).',
          hi: 'Duplicate elements me pehla aur aakhri index dhoondhna: Lower Bound aur Upper Bound patterns.'
        },
        keyPoints: {
          en: [
            'When target is found, do not stop; push the boundary further left to find first occurrence.',
            'Lower bound gives the exact insertion point where target could be inserted without violating sort order.',
            'The total count of duplicates equals upper_bound(X) - lower_bound(X).'
          ],
          hi: [
            'Target milne par ruko mat; pehla index paane ke liye high = mid - 1 karke left me dhoondhte raho.',
            'Lower bound batata hai ki target ko array me kis position par insert kiya ja sakta hai.',
            'Duplicates ka total count nikalne ke liye: upper_bound - lower_bound.'
          ]
        },
        codeSnippet: `// Find First Occurrence of target in sorted array with duplicates
function findFirstOccurrence(nums, target) {
  let low = 0, high = nums.length - 1, firstIdx = -1;
  while (low <= high) {
    const mid = low + Math.floor((high - low) / 2);
    if (nums[mid] === target) {
      firstIdx = mid;
      high = mid - 1; // Keep looking on the left!
    } else if (nums[mid] < target) {
      low = mid + 1;
    } else {
      high = mid - 1;
    }
  }
  return firstIdx;
}`,
        complexity: { time: 'O(log N)', space: 'O(1)' },
        interviewTip: {
          en: 'Whenever an interview problem asks for "first position", "last position", or "number of occurrences in sorted array", write a modified boundary binary search.',
          hi: 'Pehla ya aakhri occurrence puchte hi modified binary search boundary pattern yaad karein.'
        }
      },
      {
        id: 'search:answer-space',
        title: 'Binary search on answer space',
        hindiTitle: 'Answer space par binary search',
        duration: '15 min',
        summary: {
          en: 'When the array itself is not sorted, but feasibility can be framed as a monotonic True/False condition (Koko Eating Bananas, Capacity to Ship Packages).',
          hi: 'Jab array sorted na ho par answer range sorted ho: monotonic predicate function bana kar minimum/maximum answer dhoondhna.'
        },
        keyPoints: {
          en: [
            'Define a boolean feasibility helper: canAccomplish(mid) that runs in O(N).',
            'If canAccomplish(mid) is true, binary search smaller or larger values depending on whether minimizing or maximizing.',
            'Minimum search range = lowest possible answer; maximum range = worst-case theoretical answer.'
          ],
          hi: [
            'Ek validator function canAccomplish(mid) banayein jo O(N) me check kare ki kya mid speed/capacity valid hai.',
            'Agar valid hai toh kya aur behtar (chhota) answer possible hai? high = mid - 1 karein.',
            'Problems like "Minimize maximum split" isi technique se solve hoti hain.'
          ]
        },
        codeSnippet: `// Koko Eating Bananas: Minimum eating speed K within H hours
function minEatingSpeed(piles, h) {
  let low = 1, high = Math.max(...piles);
  let best = high;
  while (low <= high) {
    const speed = low + Math.floor((high - low) / 2);
    const hours = piles.reduce((sum, p) => sum + Math.ceil(p / speed), 0);
    if (hours <= h) {
      best = speed;
      high = speed - 1; // Try slower speed
    } else {
      low = speed + 1; // Must go faster
    }
  }
  return best;
}`,
        complexity: { time: 'O(N log(max(Piles)))', space: 'O(1)' },
        interviewTip: {
          en: 'Problems asking "Find minimum X such that condition Y holds" or "Maximize the minimum distance" are almost always Binary Search on Answer Space.',
          hi: '"Minimize the maximum" ya "Maximize the minimum" phrases dikhte hi Answer Space Binary Search apply karein.'
        }
      }
    ]
  },
  {
    id: 'sorting',
    title: 'Sorting algorithms',
    hindi: 'Sorting algorithms',
    unit: '04',
    level: 'Foundation',
    time: '3.5 hrs',
    progress: 0,
    color: 'amber',
    lessons: [
      {
        id: 'sorting:elementary',
        title: 'Elementary sorts & stability',
        hindiTitle: 'Bubble, Selection aur Insertion sort',
        duration: '10 min',
        summary: {
          en: 'Understanding quadratic comparison sorts, adaptive sorting behavior on partially sorted data, and algorithmic stability.',
          hi: 'O(N^2) sorting algorithms, algorithm ki stability ka matlab, aur Insertion Sort kab fast hota hai.'
        },
        keyPoints: {
          en: [
            'Stability: duplicate items preserve their relative input order after sorting.',
            'Insertion sort runs in O(N) on nearly sorted data with very low constant overhead.',
            'Production engines (e.g. Timsort in Python/Java) switch to Insertion sort for small chunks (<= 32 elements).'
          ],
          hi: [
            'Stable sort me barabar elements ka aapas ka order change nahi hota.',
            'Insertion sort lagbhag sorted data par O(N) linear time me kaam karta hai.',
            'Real-world engines chhote subarrays ke liye Insertion sort hi use karte hain.'
          ]
        },
        codeSnippet: `// Insertion sort: adaptive O(N) on nearly sorted data
function insertionSort(arr) {
  for (let i = 1; i < arr.length; i++) {
    const key = arr[i];
    let j = i - 1;
    while (j >= 0 && arr[j] > key) {
      arr[j + 1] = arr[j];
      j--;
    }
    arr[j + 1] = key;
  }
  return arr;
}`,
        complexity: { time: 'O(N^2) worst, O(N) best', space: 'O(1)' },
        interviewTip: {
          en: 'Questions about multi-column sorting (e.g. sort by name, then by age) require a stable sorting algorithm.',
          hi: 'Multi-column sort me stability zaroori hoti hai taaki pehla sorting criteria break na ho.'
        }
      },
      {
        id: 'sorting:merge-sort',
        title: 'Divide & conquer: Merge sort',
        hindiTitle: 'Divide and conquer: Merge sort',
        duration: '14 min',
        summary: {
          en: 'Recursively bisecting arrays into singletons and merging sorted subarrays in O(N log N) guaranteed worst-case time.',
          hi: 'Array ko aade me divide karke sort karna aur phir merge karna, guaranteed O(N log N) time.'
        },
        keyPoints: {
          en: [
            'Guaranteed O(N log N) performance under all input arrangements, including worst-case reversed arrays.',
            'Merge sort is stable and the ideal algorithm for sorting singly linked lists in O(1) extra space.',
            'Requires O(N) auxiliary memory when sorting standard arrays.'
          ],
          hi: [
            'Har case me guaranteed O(N log N) time deta hai, koi worst-case trap nahi.',
            'Stable hota hai aur Linked List sort karne ke liye best choice hai.',
            'Arrays me O(N) extra temporary memory chahiye hoti hai.'
          ]
        },
        codeSnippet: `function mergeSort(arr) {
  if (arr.length <= 1) return arr;
  const mid = Math.floor(arr.length / 2);
  const left = mergeSort(arr.slice(0, mid));
  const right = mergeSort(arr.slice(mid));
  return merge(left, right);
}

function merge(left, right) {
  const result = [];
  let i = 0, j = 0;
  while (i < left.length && j < right.length) {
    if (left[i] <= right[j]) result.push(left[i++]);
    else result.push(right[j++]);
  }
  return result.concat(left.slice(i)).concat(right.slice(j));
}`,
        complexity: { time: 'O(N log N)', space: 'O(N)' },
        interviewTip: {
          en: 'Counting inversions in an array (how far an array is from sorted) is solved in O(N log N) by modifying Merge Sort.',
          hi: 'Array inversions count karne ka standard interview question Merge Sort ke merge step me solve hota hai.'
        }
      },
      {
        id: 'sorting:quick-sort',
        title: 'Partitioning: Quick sort & Quick select',
        hindiTitle: 'Quick sort aur Quick select algorithm',
        duration: '15 min',
        summary: {
          en: 'In-place partitioning around a pivot element and finding the K-th smallest/largest element in O(N) average time.',
          hi: 'Pivot chun kar array ko partition karna aur K-th largest/smallest element O(N) me nikalna.'
        },
        keyPoints: {
          en: [
            'In-place sorting with O(log N) stack space and outstanding cache performance.',
            'Worst case is O(N^2) if pivot selection is poor; mitigate using randomized pivots or median-of-three.',
            'QuickSelect discards one half of the partition, yielding average O(N) time for the K-th largest problem.'
          ],
          hi: [
            'Array me hi swap karta hai, isliye extra array memory nahi lagti.',
            'Random pivot chunne se worst-case O(N^2) se bacha ja sakta hai.',
            'QuickSelect se K-th largest element poore array ko bina sort kiye O(N) average time me mil jata hai.'
          ]
        },
        codeSnippet: `// QuickSelect: Find K-th Largest Element in O(N) average time
function quickSelect(nums, k) {
  const targetIdx = nums.length - k;
  function partition(left, right) {
    const pivot = nums[right];
    let pIdx = left;
    for (let i = left; i < right; i++) {
      if (nums[i] <= pivot) {
        [nums[pIdx], nums[i]] = [nums[i], nums[pIdx]];
        pIdx++;
      }
    }
    [nums[pIdx], nums[right]] = [nums[right], nums[pIdx]];
    return pIdx;
  }
  let l = 0, r = nums.length - 1;
  while (l <= r) {
    const p = partition(l, r);
    if (p === targetIdx) return nums[p];
    else if (p < targetIdx) l = p + 1;
    else r = p - 1;
  }
}`,
        complexity: { time: 'O(N) avg, O(N^2) worst', space: 'O(1)' },
        interviewTip: {
          en: 'QuickSelect is the optimal O(N) interview solution for "K-th Largest Element" compared to O(N log K) min-heap.',
          hi: '"K-th Largest" problem ke liye QuickSelect bolna interviewers ko kaafi impress karta hai kyunki ye O(1) space me hota hai.'
        }
      }
    ]
  },
  {
    id: 'linked_list',
    title: 'Linked lists',
    hindi: 'Linked lists',
    unit: '05',
    level: 'Core',
    time: '4 hrs',
    progress: 0,
    color: 'mint',
    lessons: [
      {
        id: 'linked_list:fundamentals',
        title: 'Node architecture & sentinel dummy nodes',
        hindiTitle: 'Node architecture aur sentinel dummy nodes',
        duration: '10 min',
        summary: {
          en: 'Non-contiguous heap-allocated nodes connected via pointers, and using dummy sentinel heads to eliminate edge case null checks.',
          hi: 'Pointers ke zariye jude hue nodes aur head deletion ke edge cases ko dummy node se aasan banana.'
        },
        keyPoints: {
          en: [
            'Insertion and deletion at a known pointer is O(1); finding the K-th node takes O(N) traversal.',
            'Always initialize dummy = new ListNode(0, head) whenever the head node might be deleted or swapped.',
            'Remember to clear dangling next pointers to avoid memory leaks or unintended circular loops.'
          ],
          hi: [
            'Pointer milne par insert/delete O(1) hota hai, lekin index access O(N) hota hai.',
            'Dummy node bana kar return dummy.next karein, isse head node ke special if-else cases khatam ho jate hain.',
            'Unused nodes ke next pointers break karna na bhoolein.'
          ]
        },
        codeSnippet: `class ListNode {
  constructor(val = 0, next = null) {
    this.val = val;
    this.next = next;
  }
}

// Remove elements by value using a Sentinel Dummy Node
function removeElements(head, val) {
  const dummy = new ListNode(0, head);
  let curr = dummy;
  while (curr.next) {
    if (curr.next.val === val) {
      curr.next = curr.next.next; // Bypass target
    } else {
      curr = curr.next;
    }
  }
  return dummy.next;
}`,
        complexity: { time: 'O(N)', space: 'O(1)' },
        interviewTip: {
          en: 'In 90% of linked list interview questions, starting with a dummy node cuts your code length in half.',
          hi: 'Linked list ke sawal me sabse pehle dummy node lagayein, code aadha ho jayega.'
        }
      },
      {
        id: 'linked_list:reversal',
        title: 'In-place pointer reversal',
        hindiTitle: 'Linked list ko in-place reverse karna',
        duration: '14 min',
        summary: {
          en: 'Iteratively redirecting node arrows in O(1) space using three moving pointers: prev, curr, and next_node.',
          hi: 'Bina extra memory ke teen pointers (prev, curr, next) se linked list ko ultana.'
        },
        keyPoints: {
          en: [
            'Save next = curr.next before breaking the current pointer arrow.',
            'Reverse: curr.next = prev.',
            'Advance: prev = curr; curr = next. When curr reaches null, prev is your new head node.'
          ],
          hi: [
            'Pehle aage ka rasta save karein: next = curr.next.',
            'Arrow ulta karein: curr.next = prev.',
            'Aage badhein: prev = curr aur curr = next. Loop ke baad prev naya head hoga.'
          ]
        },
        codeSnippet: `function reverseList(head) {
  let prev = null;
  let curr = head;
  while (curr) {
    const nextNode = curr.next; // Store next
    curr.next = prev;           // Reverse pointer
    prev = curr;                // Advance prev
    curr = nextNode;            // Advance curr
  }
  return prev;
}`,
        complexity: { time: 'O(N)', space: 'O(1)' },
        interviewTip: {
          en: 'This is the foundational building block for Palindrome Linked List, Reverse Nodes in K-Group, and Add Two Numbers.',
          hi: 'Ye pattern Palindrome Linked List aur Reverse in K-Groups jaise popular interview questions ka base hai.'
        }
      },
      {
        id: 'linked_list:fast-slow',
        title: 'Fast & slow pointers (Floyd’s cycle finding)',
        hindiTitle: 'Tortoise & Hare algorithm (cycle detection)',
        duration: '12 min',
        summary: {
          en: 'Detecting infinite loops and finding middle nodes using a slow pointer (1 step) and fast pointer (2 steps).',
          hi: 'Slow (1 step) aur fast (2 steps) pointers se cycle dhoondhna aur list ka midpoint nikalna.'
        },
        keyPoints: {
          en: [
            'Middle of list: when fast reaches the end, slow is positioned exactly at the midpoint.',
            'Cycle detection: if fast catches up to slow, a cycle is mathematically guaranteed to exist.',
            'Cycle entrance: reset one pointer to head; when they meet again taking 1 step each, that node is the cycle start.'
          ],
          hi: [
            'Jab fast end tak pahuchta hai, slow theek beech (middle) me hota hai.',
            'Agar fast aur slow aapas me mil jate hain, toh cycle maujood hai.',
            'Ek pointer ko head par wapas bhejo; dono jab dobara milenge wo cycle ka starting point hoga.'
          ]
        },
        codeSnippet: `// Floyd's Cycle Detection & Finding Cycle Entrance
function detectCycle(head) {
  let slow = head, fast = head;
  let hasCycle = false;
  while (fast && fast.next) {
    slow = slow.next;
    fast = fast.next.next;
    if (slow === fast) {
      hasCycle = true;
      break;
    }
  }
  if (!hasCycle) return null;
  
  // Phase 2: Find cycle start
  let ptr = head;
  while (ptr !== slow) {
    ptr = ptr.next;
    slow = slow.next;
  }
  return ptr;
}`,
        complexity: { time: 'O(N)', space: 'O(1)' },
        interviewTip: {
          en: 'This algorithm also solves the famous array interview question "Find the Duplicate Number" without modifying the array.',
          hi: 'Ye same algorithm "Find the Duplicate Number" array question me bina extra space ke lagti hai.'
        }
      }
    ]
  },
  {
    id: 'stack_queue',
    title: 'Stacks & queues',
    hindi: 'Stacks aur queues',
    unit: '06',
    level: 'Core',
    time: '3.5 hrs',
    progress: 0,
    color: 'cyan',
    lessons: [
      {
        id: 'stack_queue:lifo',
        title: 'Stack LIFO & expression evaluation',
        hindiTitle: 'Stack LIFO aur bracket validation',
        duration: '10 min',
        summary: {
          en: 'Last-In-First-Out access, compiler syntax verification, and matching nested structures like brackets and HTML tags.',
          hi: 'LIFO principle, valid parentheses check, aur nested tags validate karna.'
        },
        keyPoints: {
          en: [
            'Push and Pop operations are strictly O(1) constant time.',
            'When encountering opening tokens, push to stack; on closing tokens, verify match with stack top and pop.',
            'Used natively by CPUs to maintain recursive activation records.'
          ],
          hi: [
            'Push aur Pop hamesha O(1) time me hote hain.',
            'Opening brackets stack me daalo, closing aane par top se match karke nikaal lo.',
            'Function calls ka call stack bhi isi LIFO mechanism par chalta hai.'
          ]
        },
        codeSnippet: `function isValidParentheses(s) {
  const map = { ')': '(', '}': '{', ']': '[' };
  const stack = [];
  for (const char of s) {
    if (map[char]) {
      if (stack.pop() !== map[char]) return false;
    } else {
      stack.push(char);
    }
  }
  return stack.length === 0;
}`,
        complexity: { time: 'O(N)', space: 'O(N)' },
        interviewTip: {
          en: 'Always check if the stack is completely empty at the end — lingering opening brackets mean an invalid expression.',
          hi: 'Aakhri me stack.length === 0 check karna na bhoolein, warna extra opening brackets miss ho jayenge.'
        }
      },
      {
        id: 'stack_queue:monotonic',
        title: 'Monotonic stack (Next greater element)',
        hindiTitle: 'Monotonic stack aur next greater element',
        duration: '15 min',
        summary: {
          en: 'Maintaining elements in strictly increasing or decreasing order on the stack to resolve nearest larger/smaller elements in linear O(N) time.',
          hi: 'Stack me elements ko sorted order me maintain karke agla bada/chhota element O(N) me nikalna.'
        },
        keyPoints: {
          en: [
            'Eliminates nested O(N^2) searches by immediately resolving waiting candidates.',
            'Each element is pushed once and popped at most once, guaranteeing total O(N) amortized time.',
            'Powers Daily Temperatures, Stock Span, and Largest Rectangle in Histogram.'
          ],
          hi: [
            'Ye nested loop O(N^2) ko single pass O(N) me badal deta hai.',
            'Har element ek baar push aur ek baar pop hota hai, isliye amortized time O(N) hota hai.',
            'Daily Temperatures aur Largest Rectangle in Histogram ka core pattern hai.'
          ]
        },
        codeSnippet: `// Next Greater Element to the right
function nextGreaterElements(nums) {
  const res = new Array(nums.length).fill(-1);
  const stack = []; // stores indices
  for (let i = 0; i < nums.length; i++) {
    while (stack.length && nums[i] > nums[stack[stack.length - 1]]) {
      const topIdx = stack.pop();
      res[topIdx] = nums[i];
    }
    stack.push(i);
  }
  return res;
}`,
        complexity: { time: 'O(N)', space: 'O(N)' },
        interviewTip: {
          en: 'Whenever you see "find the next greater/smaller element for every position", reach immediately for a Monotonic Stack.',
          hi: '"Har element ke liye next greater dhoondo" sunte hi Monotonic Stack implement karein.'
        }
      },
      {
        id: 'stack_queue:queues-deque',
        title: 'Queues FIFO & circular double-ended deques',
        hindiTitle: 'Queue FIFO aur sliding window deque',
        duration: '12 min',
        summary: {
          en: 'First-In-First-Out access, ring buffers, BFS exploration queues, and monotonic deques for sliding window maximum.',
          hi: 'FIFO processing, BFS graph search queues, aur sliding window maximum ke liye deque use karna.'
        },
        keyPoints: {
          en: [
            'Standard arrays in JS have O(N) shift(); use linked queues or circular pointers for true O(1) dequeues.',
            'Double-Ended Queue (Deque) supports O(1) push and pop from both front and back.',
            'Sliding Window Maximum uses a decreasing deque to track the maximum element in O(N) total time.'
          ],
          hi: [
            'Array.shift() O(N) hota hai, production code me circular queue ya pointer use karein.',
            'Deque me dono taraf se O(1) me push/pop kiya ja sakta hai.',
            'Sliding Window Maximum problem me monotonic deque har window ka max O(1) me deta hai.'
          ]
        },
        codeSnippet: `// Conceptual Deque for Sliding Window Maximum
function maxSlidingWindow(nums, k) {
  const deque = []; // store indices
  const res = [];
  for (let i = 0; i < nums.length; i++) {
    // 1. Remove elements outside current window
    if (deque.length && deque[0] < i - k + 1) deque.shift();
    // 2. Remove smaller elements from back
    while (deque.length && nums[deque[deque.length - 1]] < nums[i]) {
      deque.pop();
    }
    deque.push(i);
    // 3. Record max when window is complete
    if (i >= k - 1) res.push(nums[deque[0]]);
  }
  return res;
}`,
        complexity: { time: 'O(N)', space: 'O(K)' },
        interviewTip: {
          en: 'Deques are the secret weapon for any sliding window problem where you need the minimum or maximum of each window.',
          hi: 'Sliding window me min ya max maintain karne ke liye Monotonic Deque sabse fast approach hai.'
        }
      }
    ]
  },
  {
    id: 'recursion',
    title: 'Recursion & backtracking',
    hindi: 'Recursion aur backtracking',
    unit: '07',
    level: 'Core',
    time: '4 hrs',
    progress: 0,
    color: 'rose',
    lessons: [
      {
        id: 'recursion:trees',
        title: 'Recursion trees & the base case invariant',
        hindiTitle: 'Recursion tree aur base case logic',
        duration: '12 min',
        summary: {
          en: 'Trusting the recursive leap of faith, formulating base cases, and visualizing call stack depth and tree branches.',
          hi: 'Recursive leap of faith, base case banana, aur call stack depth ko visualize karna.'
        },
        keyPoints: {
          en: [
            'Always identify the smallest irreducible subproblem as the base case before writing recursive logic.',
            'Recursive space complexity is determined by the maximum depth of the call stack, not total nodes.',
            'Trust that the recursive function works for subproblems of size N - 1.'
          ],
          hi: [
            'Sabse pehle base case likhein taaki Stack Overflow na ho.',
            'Space complexity recursion tree ki maximum height (depth) hoti hai.',
            'Maan ke chalein ki n - 1 ke liye function sahi answer le aayega.'
          ]
        },
        codeSnippet: `// Recursive power calculation in O(log N) using Divide & Conquer
function myPow(x, n) {
  if (n === 0) return 1;
  if (n < 0) {
    x = 1 / x;
    n = -n;
  }
  const half = myPow(x, Math.floor(n / 2));
  return n % 2 === 0 ? half * half : half * half * x;
}`,
        complexity: { time: 'O(log N)', space: 'O(log N) stack' },
        interviewTip: {
          en: 'Binary exponentiation is a frequent interview question testing recursion and integer division.',
          hi: 'x^n calculate karne ke liye linear loop ke bajaye divide & conquer recursion O(log N) deta hai.'
        }
      },
      {
        id: 'recursion:subsets',
        title: 'Backtracking: Subsets & permutations',
        hindiTitle: 'Backtracking: Subsets aur permutations',
        duration: '16 min',
        summary: {
          en: 'The 3-step decision tree paradigm: Choose, Explore, Un-choose (backtrack) to generate combinatorial spaces.',
          hi: 'Choose -> Explore -> Un-choose formula se permutations aur subsets generate karna.'
        },
        keyPoints: {
          en: [
            'Choose: add candidate to current partial solution.',
            'Explore: make recursive call to advance to the next state.',
            'Un-choose (Backtrack): pop the candidate to restore state for sibling branches.'
          ],
          hi: [
            'Candidate ko list me push karo (Choose).',
            'Next index par recursive call karo (Explore).',
            'List se pop karo taaki doosri branch clean state dekhe (Un-choose).'
          ]
        },
        codeSnippet: `// Generate All Subsets (Power Set)
function subsets(nums) {
  const result = [];
  const current = [];
  function backtrack(index) {
    if (index === nums.length) {
      result.push([...current]); // Snapshot copy
      return;
    }
    // Choice 1: Include nums[index]
    current.push(nums[index]);
    backtrack(index + 1);
    // Backtrack (un-choose)
    current.pop();
    // Choice 2: Exclude nums[index]
    backtrack(index + 1);
  }
  backtrack(0);
  return result;
}`,
        complexity: { time: 'O(2^N)', space: 'O(N) stack' },
        interviewTip: {
          en: 'Always push a shallow copy [...current] into your result array, otherwise future pops will mutate already saved solutions.',
          hi: 'Result me push karte waqt copy [...current] zaroor banayein, warna baad ke pop se purane results kharab ho jayenge.'
        }
      },
      {
        id: 'recursion:pruning',
        title: 'State space pruning (N-Queens, Sudoku)',
        hindiTitle: 'State space pruning (N-Queens aur Sudoku)',
        duration: '14 min',
        summary: {
          en: 'Cutting off invalid recursive branches early with constraint checking sets, avoiding billions of wasteful computations.',
          hi: 'Invalid branches ko shuru me hi reject (prune) karke impossible brute-force ko fast banana.'
        },
        keyPoints: {
          en: [
            'Pruning transforms theoretically impossible exponential searches into lightning-fast solvers.',
            'Use hash sets for columns, diagonals (r - c), and anti-diagonals (r + c) to validate N-Queens in O(1).'
          ],
          hi: [
            'Pruning se lakho unnecessary calculations bach jati hain.',
            'Diagonals ke liye r - c aur anti-diagonals ke liye r + c constant rehta hai.'
          ]
        },
        codeSnippet: `// N-Queens Diagonals Constraint Check:
const cols = new Set();
const diag1 = new Set(); // r - c is constant
const diag2 = new Set(); // r + c is constant

function isValidPlacement(r, c) {
  return !cols.has(c) && !diag1.has(r - c) && !diag2.has(r + c);
}`,
        complexity: { time: 'O(N!)', space: 'O(N)' },
        interviewTip: {
          en: 'Memorize the diagonal invariant: r - c identifies main diagonals, r + c identifies anti-diagonals.',
          hi: 'Chessboard problems me r - c aur r + c diagonal formulas yaad rakhein.'
        }
      }
    ]
  },
  {
    id: 'trees',
    title: 'Trees & binary search trees',
    hindi: 'Trees aur binary search trees',
    unit: '08',
    level: 'Core',
    time: '5 hrs',
    progress: 0,
    color: 'amber',
    lessons: [
      {
        id: 'trees:traversals',
        title: 'Tree traversals: DFS (Pre/In/Post) & BFS',
        hindiTitle: 'Tree traversals: In-order, Pre-order aur Level-order',
        duration: '14 min',
        summary: {
          en: 'Depth-First Search (Pre-Order, In-Order, Post-Order) via recursion and Breadth-First Search (Level-Order) using queues.',
          hi: 'DFS ke teeno orders aur BFS level-order traversal queue ke sath.'
        },
        keyPoints: {
          en: [
            'In-order traversal of a valid BST always yields elements in strictly sorted ascending order.',
            'Level-order traversal processes nodes layer by layer using a FIFO queue.',
            'Post-order is required when parent node computations depend on results from both subtrees (e.g. tree height, diameter).'
          ],
          hi: [
            'BST ka In-order traversal hamesha sorted order me data nikalta hai.',
            'Level-order traversal queue use karke floor-by-floor nodes process karta hai.',
            'Jab children ka answer aane ke baad parent calculate karna ho, tab Post-order use hota hai.'
          ]
        },
        codeSnippet: `// Level Order Traversal (BFS)
function levelOrder(root) {
  if (!root) return [];
  const result = [], queue = [root];
  while (queue.length > 0) {
    const levelSize = queue.length;
    const currentLevel = [];
    for (let i = 0; i < levelSize; i++) {
      const node = queue.shift();
      currentLevel.push(node.val);
      if (node.left) queue.push(node.left);
      if (node.right) queue.push(node.right);
    }
    result.push(currentLevel);
  }
  return result;
}`,
        complexity: { time: 'O(N)', space: 'O(W) where W is max tree width' },
        interviewTip: {
          en: 'Snapshots of levels require freezing levelSize = queue.length at the start of each while iteration.',
          hi: 'Har level ko alag array me store karne ke liye loop ke start me levelSize = queue.length freeze karein.'
        }
      },
      {
        id: 'trees:bst',
        title: 'Binary Search Tree properties & validation',
        hindiTitle: 'BST properties aur validation check',
        duration: '12 min',
        summary: {
          en: 'The invariant: all nodes in Left Subtree < Root < all nodes in Right Subtree. Validating BSTs with boundary intervals.',
          hi: 'BST invariant: Left chhota aur Right bada hona chahiye. Min/Max boundaries pass karke BST validate karna.'
        },
        keyPoints: {
          en: [
            'A common pitfall is checking only immediate child nodes; every descendant in the left subtree must be less than root.',
            'Pass valid range intervals (minVal, maxVal) down the recursive calls.',
            'Search, Insert, and Delete take O(H) where H is tree height (O(log N) balanced, O(N) skewed).'
          ],
          hi: [
            'Sirf direct child check karna galat hai; poora left subtree root se chhota hona chahiye.',
            'Recursion me (min, max) boundaries pass karke check karein.',
            'Balanced tree me search O(log N) hota hai, skewed tree me O(N).'
          ]
        },
        codeSnippet: `// Validate Binary Search Tree using interval bounds
function isValidBST(root, min = -Infinity, max = Infinity) {
  if (!root) return true;
  if (root.val <= min || root.val >= max) return false;
  return (
    isValidBST(root.left, min, root.val) &&
    isValidBST(root.right, root.val, max)
  );
}`,
        complexity: { time: 'O(N)', space: 'O(H)' },
        interviewTip: {
          en: 'Checking in-order traversal strictly increases is an alternate clean way to validate a BST in O(N).',
          hi: 'BST validate karne ka doosra tareeka: In-order traversal karo aur check karo ki elements strictly increasing hain ya nahi.'
        }
      },
      {
        id: 'trees:lca',
        title: 'Lowest common ancestor (LCA) & tree diameter',
        hindiTitle: 'Lowest common ancestor aur tree diameter',
        duration: '14 min',
        summary: {
          en: 'Bottom-up post-order aggregation to find the lowest shared parent node of two targets and compute the longest path in a tree.',
          hi: 'Do nodes ka sabse kareebi shared parent (LCA) dhoondhna aur tree ka diameter nikalna.'
        },
        keyPoints: {
          en: [
            'If the current node equals p or q, bubble it up.',
            'If left subtree returns one target and right returns the other, the current node is the LCA split point.',
            'Diameter of binary tree = maximum of (left_depth + right_depth) across all nodes.'
          ],
          hi: [
            'Agar current node p ya q hai, toh use upar return kar do.',
            'Agar left aur right dono se non-null mila, toh current node hi Lowest Common Ancestor hai.',
            'Diameter nikalne ke liye har node par left_height + right_height ka max track karein.'
          ]
        },
        codeSnippet: `function lowestCommonAncestor(root, p, q) {
  if (!root || root === p || root === q) return root;
  const left = lowestCommonAncestor(root.left, p, q);
  const right = lowestCommonAncestor(root.right, p, q);
  if (left && right) return root; // Split point
  return left ? left : right;
}`,
        complexity: { time: 'O(N)', space: 'O(H)' },
        interviewTip: {
          en: 'If the tree is a BST, LCA can be solved iteratively in O(H) time and O(1) space by checking values against root.',
          hi: 'Agar tree BST hai, toh LCA recursion ke bina sirf values compare karke O(1) space me mil jata hai.'
        }
      }
    ]
  },
  {
    id: 'heaps',
    title: 'Heaps & priority queues',
    hindi: 'Heaps aur priority queues',
    unit: '09',
    level: 'Advanced',
    time: '3.5 hrs',
    progress: 0,
    color: 'violet',
    lessons: [
      {
        id: 'heaps:invariants',
        title: 'Binary heap structure & array index math',
        hindiTitle: 'Binary heap structure aur array math',
        duration: '12 min',
        summary: {
          en: 'Complete binary trees packed flat into arrays: parent at (i-1)//2, children at 2i+1 and 2i+2. O(1) peek and O(log N) push/pop.',
          hi: 'Complete binary tree ko array me bina pointers ke store karna. Parent aur child index calculations.'
        },
        keyPoints: {
          en: [
            'Min-Heap invariant: parent node value is always <= both children.',
            'Building a heap from an unsorted array takes linear O(N) time using sift-down (Floyd’s algorithm).',
            'Extracting the minimum swaps the root with the last element and bubbles down.'
          ],
          hi: [
            'Min-heap me sabse chhota element hamesha top (index 0) par rehta hai.',
            'Unsorted array se heap banana O(N) time leta hai, O(N log N) nahi.',
            'Extract min me root ko aakhri element se swap karke sift-down kiya jata hai.'
          ]
        },
        codeSnippet: `// Array Index Math for Complete Binary Heap
const getParent = (i) => Math.floor((i - 1) / 2);
const getLeftChild = (i) => 2 * i + 1;
const getRightChild = (i) => 2 * i + 2;`,
        complexity: { time: 'Peek O(1), Push/Pop O(log N)', space: 'O(N)' },
        interviewTip: {
          en: 'Building a heap from N elements is O(N), but inserting N elements one-by-one is O(N log N).',
          hi: 'Poore array par heapify chalana O(N) hota hai, jabki ek-ek karke insert karna O(N log N) leta hai.'
        }
      },
      {
        id: 'heaps:top-k',
        title: 'Top-K elements & running medians',
        hindiTitle: 'Top-K elements aur continuous running median',
        duration: '15 min',
        summary: {
          en: 'Maintaining a Min-Heap of size K to find the K largest elements in O(N log K), and balancing two heaps for continuous stream medians.',
          hi: 'K largest elements ke liye size K ka Min-Heap use karna aur stream data ka median nikalna.'
        },
        keyPoints: {
          en: [
            'To find K LARGEST elements, use a MIN-HEAP of size K (the smallest among the largest stays at top).',
            'To find K SMALLEST elements, use a MAX-HEAP of size K.',
            'Find Median from Data Stream balances a Max-Heap (left half) and Min-Heap (right half).'
          ],
          hi: [
            'K sabse BADE elements nikalne ke liye MIN-HEAP of size K use hota hai.',
            'K sabse CHHOTE elements ke liye MAX-HEAP of size K use hota hai.',
            'Running median ke liye do heaps balance kiye jate hain (Max-heap for left, Min-heap for right).'
          ]
        },
        codeSnippet: `// Conceptual Top-K Elements with size-K Min-Heap
// Runtime: O(N log K) instead of O(N log N) sorting
function findKthLargest(nums, k) {
  // Maintain a min-heap of size k
  // Elements smaller than heap minimum are discarded
}`,
        complexity: { time: 'O(N log K)', space: 'O(K)' },
        interviewTip: {
          en: 'Remember: K Largest -> Min-Heap; K Smallest -> Max-Heap. This counter-intuitive rule is asked constantly.',
          hi: 'Counter-intuitive rule yaad rakhein: Largest chahiye toh Min-Heap, Smallest chahiye toh Max-Heap.'
        }
      }
    ]
  },
  {
    id: 'graphs',
    title: 'Graphs & traversals',
    hindi: 'Graphs aur traversals',
    unit: '10',
    level: 'Advanced',
    time: '5.5 hrs',
    progress: 0,
    color: 'mint',
    lessons: [
      {
        id: 'graphs:representations',
        title: 'Graph representations: Adjacency list vs matrix',
        hindiTitle: 'Graph representations: Adjacency list aur matrix',
        duration: '10 min',
        summary: {
          en: 'Modeling networks, directed vs undirected edges, and space/time trade-offs: O(V + E) sparse list vs O(V^2) dense matrix.',
          hi: 'Vertices aur edges model karna. Adjacency list O(V + E) space leti hai aur interviews me standard hai.'
        },
        keyPoints: {
          en: [
            'Adjacency lists are standard for 95% of interview questions because real-world graphs are sparse (E << V^2).',
            'Always verify if graph has cycles, multi-edges, or self-loops.'
          ],
          hi: [
            'Interviews me 95% sawalo me adjacency list Map<node, neighbors[]> banai jati hai.',
            'Check karein ki graph directed hai ya undirected, aur cyclic hai ya nahi.'
          ]
        },
        codeSnippet: `// Build Adjacency List for Undirected Graph
function buildGraph(numNodes, edges) {
  const adj = Array.from({ length: numNodes }, () => []);
  for (const [u, v] of edges) {
    adj[u].push(v);
    adj[v].push(u); // Both ways for undirected
  }
  return adj;
}`,
        complexity: { time: 'O(V + E)', space: 'O(V + E)' },
        interviewTip: {
          en: 'In matrix grid problems (e.g. Number of Islands), the grid itself is an implicit graph with 4 adjacent neighbors.',
          hi: 'Number of Islands jaise grid problems me poora 2D array hi graph hota hai jisme 4 directions neighbors hote hain.'
        }
      },
      {
        id: 'graphs:bfs-dfs',
        title: 'Breadth-first search & depth-first search',
        hindiTitle: 'BFS shortest path aur DFS cycle detection',
        duration: '16 min',
        summary: {
          en: 'BFS for unweighted shortest paths layer-by-layer; DFS for deep traversal, cycle detection, and connected components.',
          hi: 'Unweighted graph me shortest path ke liye BFS aur deep traversal/components ke liye DFS.'
        },
        keyPoints: {
          en: [
            'In unweighted graphs, BFS guarantees the minimum edge distance from source to destination.',
            'Always mark nodes as visited immediately upon pushing into BFS queue to avoid duplicate processing.',
            'DFS uses the call stack or manual stack to exhaust paths before backtracking.'
          ],
          hi: [
            'Unweighted graph me BFS hamesha shortest distance ki guarantee deta hai.',
            'Node ko queue me daalte hi visited mark karein, warna same node baar-baar add hoga.',
            'DFS ek raste par aakhri tak jata hai phir backtrack karta hai.'
          ]
        },
        codeSnippet: `// Shortest Path in Unweighted Graph via BFS
function shortestPathBFS(adj, start, target) {
  const visited = new Set([start]);
  const queue = [[start, 0]]; // [node, distance]
  while (queue.length > 0) {
    const [curr, dist] = queue.shift();
    if (curr === target) return dist;
    for (const neighbor of adj[curr]) {
      if (!visited.has(neighbor)) {
        visited.add(neighbor);
        queue.push([neighbor, dist + 1]);
      }
    }
  }
  return -1; // Unreachable
}`,
        complexity: { time: 'O(V + E)', space: 'O(V)' },
        interviewTip: {
          en: 'If edge weights are 1 or equal, do not use Dijkstra — BFS is faster and runs in linear O(V + E) time.',
          hi: 'Agar edges ka weight 1 ya barabar hai, toh Dijkstra ke bajaye seedhe BFS use karein.'
        }
      },
      {
        id: 'graphs:dijkstra',
        title: 'Dijkstra’s algorithm & topological sorting',
        hindiTitle: 'Dijkstra shortest path aur Kahn’s topological sort',
        duration: '18 min',
        summary: {
          en: 'Greedy shortest path in weighted graphs using priority queues, and Kahn’s indegree algorithm for course scheduling.',
          hi: 'Weighted graphs me Dijkstra shortest path aur task scheduling ke liye Topological Sort.'
        },
        keyPoints: {
          en: [
            'Dijkstra operates greedily by expanding the shortest known distance node using a Min-Heap.',
            'Does NOT work with negative edge weights (use Bellman-Ford for negative weights).',
            'Topological Sort on Directed Acyclic Graphs (DAGs) orders tasks such that prerequisites precede dependents.'
          ],
          hi: [
            'Dijkstra priority queue se har step par sabse kareebi node chunta hai.',
            'Negative weights par Dijkstra fail ho jata hai.',
            'Topological sort dependencies (Course Schedule) resolve karne ke liye use hota hai.'
          ]
        },
        codeSnippet: `// Kahn's Algorithm for Topological Sort (Course Schedule)
function canFinishCourses(numCourses, prerequisites) {
  const inDegree = new Array(numCourses).fill(0);
  const adj = Array.from({ length: numCourses }, () => []);
  for (const [course, pre] of prerequisites) {
    adj[pre].push(course);
    inDegree[course]++;
  }
  const queue = [];
  for (let i = 0; i < numCourses; i++) {
    if (inDegree[i] === 0) queue.push(i);
  }
  let processedCount = 0;
  while (queue.length > 0) {
    const curr = queue.shift();
    processedCount++;
    for (const next of adj[curr]) {
      inDegree[next]--;
      if (inDegree[next] === 0) queue.push(next);
    }
  }
  return processedCount === numCourses;
}`,
        complexity: { time: 'O(V + E)', space: 'O(V + E)' },
        interviewTip: {
          en: 'If processedCount < numCourses in Kahn’s algorithm, a cycle exists (deadlock / impossible prerequisite loop).',
          hi: 'Agar processedCount total courses se kam reh jaye, iska matlab graph me circular dependency (cycle) hai.'
        }
      }
    ]
  },
  {
    id: 'dp',
    title: 'Dynamic programming',
    hindi: 'Dynamic programming',
    unit: '11',
    level: 'Advanced',
    time: '6 hrs',
    progress: 0,
    color: 'rose',
    lessons: [
      {
        id: 'dp:patterns',
        title: 'Memoization vs tabulation & 1D DP',
        hindiTitle: 'Memoization vs Tabulation aur 1D DP',
        duration: '15 min',
        summary: {
          en: 'Identifying overlapping subproblems, Top-Down recursion with memo caches, and Bottom-Up array filling.',
          hi: 'Repeated subproblems ko store karna. Top-down memoization aur bottom-up table filling.'
        },
        keyPoints: {
          en: [
            '1. State definition: what does dp[i] represent in plain language?',
            '2. Recurrence relation: how does dp[i] transition from previous states?',
            '3. Base cases: what are the simplest answers (e.g. dp[0], dp[1])?',
            'Space optimization: if dp[i] only depends on dp[i-1] and dp[i-2], reduce space from O(N) to O(1) variables.'
          ],
          hi: [
            '1. State define karein: dp[i] ka matlab kya hai?',
            '2. Recurrence relation: dp[i] pichhle answers se kaise banega?',
            '3. Base case define karein.',
            'Agar sirf pichhle 2 values chahiye, toh poora array na bana kar 2 variables se O(1) space me karein.'
          ]
        },
        codeSnippet: `// House Robber: Space-Optimized O(1) DP
function rob(nums) {
  if (nums.length === 0) return 0;
  let prev2 = 0; // max profit excluding adjacent
  let prev1 = 0; // max profit including adjacent
  for (const num of nums) {
    const current = Math.max(prev1, prev2 + num);
    prev2 = prev1;
    prev1 = current;
  }
  return prev1;
}`,
        complexity: { time: 'O(N)', space: 'O(1)' },
        interviewTip: {
          en: 'Always start with the recursive formula first, then memoize it with an object/array, and finally optimize to bottom-up.',
          hi: 'Pehle recursive solution likhein, phir memoize karein, aur last me bottom-up array me convert karein.'
        }
      },
      {
        id: 'dp:knapsack-lcs',
        title: '0/1 Knapsack & longest common subsequence',
        hindiTitle: '0/1 Knapsack aur string subsequences (2D DP)',
        duration: '18 min',
        summary: {
          en: '2D DP tables: include vs exclude choices in Knapsack, and character matching transitions in string alignment.',
          hi: '2D DP: Item ko lena ya chhodna (Knapsack), aur do strings ke beech common characters match karna.'
        },
        keyPoints: {
          en: [
            'In 0/1 Knapsack, dp[i][w] = max(dp[i-1][w], val[i] + dp[i-1][w - weight[i]]).',
            'In Longest Common Subsequence: if s1[i] == s2[j], 1 + dp[i-1][j-1]; else max(dp[i-1][j], dp[i][j-1]).',
            'Can be space-optimized to a 1D rolling array by iterating capacities backwards.'
          ],
          hi: [
            'Knapsack me do choice hoti hain: item ko bag me daalo ya skip karo.',
            'LCS me characters match hone par diagonally 1 + dp[i-1][j-1] judta hai.',
            'Knapsack ko 1D array me ulta (capacity W se 0) loop chala kar O(W) space me optimize kiya ja sakta hai.'
          ]
        },
        codeSnippet: `// Longest Common Subsequence (2D DP)
function longestCommonSubsequence(text1, text2) {
  const m = text1.length, n = text2.length;
  const dp = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(0));
  for (let i = 1; i <= m; i++) {
    for (let j = 1; j <= n; j++) {
      if (text1[i - 1] === text2[j - 1]) {
        dp[i][j] = 1 + dp[i - 1][j - 1];
      } else {
        dp[i][j] = Math.max(dp[i - 1][j], dp[i][j - 1]);
      }
    }
  }
  return dp[m][n];
}`,
        complexity: { time: 'O(M * N)', space: 'O(M * N)' },
        interviewTip: {
          en: 'Edit Distance, Distinct Subsequences, and Target Sum all follow this identical 2D decision table structure.',
          hi: 'Edit Distance aur Target Sum jaise top interview questions isi 2D matrix structure par aate hain.'
        }
      }
    ]
  }
]

export const companies = ['TCS', 'Infosys', 'Cognizant', 'Accenture', 'Amazon', 'Microsoft', 'Google']