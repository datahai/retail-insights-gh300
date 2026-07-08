# How to Work Through This Solution

This repository is designed to help you study for the Microsoft **GH-300 GitHub Copilot certification** by practicing realistic development workflows with GitHub Copilot.

The goal is not just to generate code, but to learn how to:
- prompt effectively
- review AI-generated output critically
- refine solutions iteratively
- use Copilot responsibly in a real repository workflow

---

## 1. Understand the purpose of this repository

This repo is a **practice environment** for:
- writing and improving code with Copilot
- generating explanations and documentation
- creating tests
- debugging and refactoring
- practicing GitHub workflows such as branches, commits, and pull requests

You are using a small **retail insights** theme so your exercises feel like a real project instead of isolated examples.

---

## 2. Review the repository structure

Work through the repository in this order:

### `README.md`
Start by reading the main overview so you understand the goals of the repository.

### `docs/study-plan.md`
Use this file to guide your weekly and daily learning routine.

### `prompts/copilot-prompts.md`
Use these prompt examples when working with Copilot. Try them as written first, then improve them.

### `src/`
This folder contains the sample code you will build on, test, refactor, and debug.

### `exercises/`
This folder contains hands-on tasks. Treat each file like a mini lab.

---

## 3. Recommended workflow for each exercise

For every exercise, use the same repeatable process.

### Step 1: Read the task
Open the exercise file and make sure you understand:
- what problem you are solving
- what file(s) are involved
- what outcome you expect

### Step 2: Inspect the starting code
Read the existing code before asking Copilot to change it.

Ask yourself:
- What does the code currently do?
- What assumptions does it make?
- What edge cases are missing?
- What tests would prove it works?

### Step 3: Ask Copilot for explanation first
Before asking Copilot to generate or change code, ask it to explain the current implementation.

Example prompts:
- Explain this function in simple terms.
- Identify edge cases in this code.
- What inputs could break this function?
- What assumptions is this implementation making?

This helps you build understanding before making changes.

### Step 4: Ask Copilot to improve the code
Once you understand the starting point, ask Copilot to make one improvement at a time.

Examples:
- Add input validation.
- Refactor this function for readability.
- Improve error handling.
- Rewrite this to be easier to test.
- Optimize this for maintainability, not just brevity.

Do not ask for too much at once. Smaller prompts usually produce better results.

### Step 5: Review the generated result critically
Never accept Copilot output without checking it.

Review for:
- correctness
- readability
- edge cases
- naming quality
- unnecessary complexity
- security or logic issues

Ask:
- Is the code actually solving the task?
- Did Copilot add hidden assumptions?
- Is anything overengineered?
- Would I feel comfortable maintaining this?

### Step 6: Generate tests
Ask Copilot to create tests for the updated code.

Examples:
- Write unit tests for this function using pytest.
- Add tests for invalid input.
- Add edge case coverage.
- What test cases are missing?

Then review the tests too. Copilot can make mistakes in tests just as easily as in code.

### Step 7: Run and verify manually
If you are working locally, run the code and tests.

You should verify:
- valid inputs work
- invalid inputs fail appropriately
- edge cases behave as expected

For GH-300 study, this is important: **Copilot assists, but you remain responsible for validation**.

### Step 8: Reflect on the prompt quality
After each task, record:
- which prompt worked best
- which prompt was too vague
- whether Copilot needed follow-up clarification
- what you would ask differently next time

This is one of the most useful certification habits.

---

## 4. How to use the prompt file effectively

The prompts in `prompts/copilot-prompts.md` are starting points, not final versions.

Use a progression like this:

### Basic prompt
Create a Python function that calculates total revenue from a list of retail transactions.

### Better prompt
Create a Python function that calculates total revenue from a list of retail transactions. Each transaction contains `price` and `quantity`. Include input validation and a docstring.

### Stronger prompt
Create a Python function that calculates total revenue from a list of retail transactions. Each transaction is a dictionary with numeric `price` and integer `quantity`. Reject missing or invalid values with clear exceptions. Include type hints, a docstring, and keep the implementation easy to test.

This teaches an important GH-300 concept:
**better context usually leads to better AI output**.

---

## 5. How to progress through the sample code

Start with `src/revenue.py`.

### First pass
Ask Copilot to:
- explain the function
- identify risks or missing validation
- suggest improvements

### Second pass
Ask Copilot to:
- add input validation
- improve naming if needed
- add type hints
- write a docstring

### Third pass
Ask Copilot to:
- generate unit tests
- cover happy path and invalid input
- suggest edge cases

### Fourth pass
Ask Copilot to:
- refactor if the code became too complex
- explain tradeoffs in the new design

This lets you practice the full Copilot workflow:
**understand → generate → review → test → refine**.

---

## 6. How to work through the exercises folder

Treat each exercise as a lab.

For each exercise:
1. Read the objective
2. Open the related source file
3. Ask Copilot for explanation
4. Ask Copilot for an improvement
5. Review carefully
6. Ask Copilot for tests
7. Validate manually
8. Record what you learned

Good reflection questions:
- Did Copilot understand the task?
- What extra context improved the result?
- What mistakes did Copilot make?
- Did the generated tests actually validate the behavior?
- How much human review was still needed?

---

## 7. How this helps with GH-300 exam skills

This repository helps you practice key exam behaviors such as:

### Prompt engineering
You learn how specificity, constraints, and examples improve output.

### Responsible AI use
You practice reviewing, validating, and correcting Copilot output instead of trusting it blindly.

### Code generation
You learn how to guide Copilot toward useful implementations.

### Documentation and explanation
You use Copilot to summarize, explain, and improve code and notes.

### Testing
You practice generating and reviewing test coverage.

### Refactoring and debugging
You learn how to ask Copilot to improve existing code and diagnose issues.

### Developer workflow
You practice repository-based development instead of isolated chat examples.

---

## 8. Suggested study routine

### Option A: Short daily practice
Spend 20 to 30 minutes per day:
- 5 minutes reading the task
- 10 minutes prompting Copilot
- 10 minutes reviewing and refining
- 5 minutes reflecting on what worked

### Option B: Deep practice session
Spend 60 to 90 minutes:
- choose one exercise
- work through the full workflow
- generate tests
- refine prompts
- document lessons learned

---

## 9. What “good practice” looks like

You are using Copilot well when you:
- provide context
- ask focused questions
- refine prompts iteratively
- verify the output
- use Copilot for both implementation and understanding
- keep responsibility for the final result

You are using Copilot poorly when you:
- accept code without review
- ask vague questions and trust weak output
- skip testing
- ignore edge cases
- treat generated code as automatically correct

---

## 10. How to extend this repository

Once you finish the first exercise, expand the repository with:
- more retail analytics functions
- test files
- bug-fix scenarios
- refactoring exercises
- prompt comparison notes
- pull request practice

Examples of future tasks:
- calculate average basket value
- identify top-selling products
- summarize transactions by category
- detect invalid transaction records
- write tests for revenue edge cases
- refactor repeated logic into reusable helpers

---

## 11. Final advice

This repository is most useful if you treat it as a **practice lab**, not just a code dump.

Your objective is to build the GH-300 habits of:
- asking better prompts
- checking AI output carefully
- improving code iteratively
- documenting your learning
- using Copilot as a productivity assistant, not a replacement for judgment

If you do that consistently, this repo becomes a strong hands-on study tool for the certification.
