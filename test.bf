  "1": {
    "name": "Koko Eating Bananas",
    "question": "Koko loves to eat bananas. There are n piles of bananas, the ith pile has piles[i] bananas. The guards have gone and will come back in h hours. Koko can decide her bananas-per-hour eating speed of k. Each hour, she chooses some pile of bananas and eats k bananas from that pile. If the pile has less than k bananas, she eats all of them instead and will not eat any more bananas during this hour. Koko likes to eat slowly but still wants to finish eating all the bananas before the guards return. Return the minimum integer k such that she can eat all the bananas within h hours.",
    "Example 1": {
      "Input": "n, piles = [3,6,7,11], h = 8",
      "Output": "4",
      "Explanation": "Koko can eat at least 4 bananas per hour to finish in 8 hours."
    },
    "Example 2": {
      "Input": "n, piles = [30,11,23,4,20], h = 5",
      "Output": "30",
      "Explanation": "Koko must eat 30 bananas per hour to finish in 5 hours."
    },
    "Constraints": {
      "1": "1 <= piles.length <= 10^4",
      "2": "piles.length <= h <= 10^9",
      "3": "1 <= piles[i] <= 10^9"
    },
    "Test Cases": {
      "1": {
        "Input": "piles = [3, 6, 7, 11], h = 8",
        "Output": "4",
        "stdin": "4"
      },
      "2": {
        "Input": "piles = [30, 11, 23, 4, 20], h = 5",
        "Output": "30",
        "stdin": "30"
      },
      "3": {
        "Input": "piles = [30, 11, 23, 4, 20], h = 6",
        "Output": "23",
        "stdin": "23"
      },
      "4": {
        "Input": "piles = [100, 50, 30], h = 10",
        "Output": "15",
        "stdin": "15"
      },
      "5": {
        "Input": "piles = [10, 10, 10, 10, 10], h = 5",
        "Output": "10",
        "stdin": "10"
      },
      "6": {
        "Input": "piles = [100, 200, 300], h = 6",
        "Output": "100",
        "stdin": "100"
      },
      "7": {
        "Input": "piles = [1, 2, 3, 4], h = 4",
        "Output": "2",
        "stdin": "2"
      },
      "8": {
        "Input": "piles = [1000000000], h = 2",
        "Output": "500000000",
        "stdin": "500000000"
      },
      "9": {
        "Input": "piles = [1000000, 1000000, 1000000], h = 3",
        "Output": "1000000",
        "stdin": "1000000"
      },
      "10": {
        "Input": "piles = [500, 800, 1000, 1200], h = 5",
        "Output": "500",
        "stdin": "500"
      }
    },
    "BoilerPlate": {
      "Cpp": "#include <iostream>\n#include <vector>\n#include <cmath>\nusing namespace std;\n\n// Function to find the minimum eating speed k\nint minEatingSpeed(vector<int>& piles, int h) {\n    // Fill your code here\n}\n\nint main() {\n    int n, h;\n    // Input number of piles and hours\n    cin >> n;\n    vector<int> piles(n);\n    \n    // Input pile sizes\n    for (int i = 0; i < n; i++) {\n        cin >> piles[i];\n    }\n    \n    // Input the number of hours\n    cin >> h;\n    \n    // Call the function and output the result\n    cout << minEatingSpeed(piles, h) << endl;\n    return 0;\n}\n",
      "Python": "import math\n\n# Function to find the minimum eating speed k\ndef minEatingSpeed(piles, h):\n    # Fill your code here\n    pass\n\nif _name_ == '_main_':\n    # Input number of piles\n    n = int(input())\n    piles = list(map(int, input().split()))\n    \n    # Input the number of hours\n    h = int(input())\n    \n    # Call the function and print the result\n    print(minEatingSpeed(piles, h))\n",
      "Java": "import java.util.*;\n\npublic class Main {\n\n    // Function to find the minimum eating speed k\n    public static int minEatingSpeed(int[] piles, int h) {\n        // Fill your code here\n        return 0;\n    }\n\n    public static void main(String[] args) {\n        Scanner sc = new Scanner(System.in);\n        \n        // Input number of piles\n        int n = sc.nextInt();\n        int[] piles = new int[n];\n        \n        // Input pile sizes\n        for (int i = 0; i < n; i++) {\n            piles[i] = sc.nextInt();\n        }\n        \n        // Input the number of hours\n        int h = sc.nextInt();\n        \n        // Call the function and output the result\n        System.out.println(minEatingSpeed(piles, h));\n        \n        sc.close();\n    }\n}\n",
      "Javascript": "// Function to find the minimum eating speed k\nfunction minEatingSpeed(piles, h) {\n    // Fill your code here\n}\n\n// Main function\nfunction main() {\n    // Input number of piles\n    const n = parseInt(prompt());\n    const piles = prompt().split(' ').map(Number);\n    \n    // Input the number of hours\n    const h = parseInt(prompt());\n    \n    // Call the function and output the result\n    console.log(minEatingSpeed(piles, h));\n}\n\n// Call the main function\nmain();\n"
    }
  }