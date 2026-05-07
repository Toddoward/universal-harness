[🇰🇷 한국어 (Korean)](./EXAMPLES.kr.md) | [🇬🇧 English (English)](./EXAMPLES.md)

# Examples

Real-world code examples demonstrating the four principles. Each example shows what LLMs commonly do wrong and how to fix it.

---

## 1. Think Before Coding

**User Request:** "Add a feature to export user data"

**❌ What LLMs Do (Wrong Assumptions)**
- Assumed it should export ALL users (what about pagination? privacy?)
- Assumed file location without asking
- Assumed which fields to include
- Assumed CSV fieldnames without checking actual data structure

**Example**
```python
def export_users(format='json'):
    """Export all users as a file."""
    users = User.query.all()
    
    if format == 'json':
        with open('users.json', 'w') as f:
            json.dump([u.to_dict() for u in users], f)
    # ... (CSV logics, misc)
    return f"Exported {len(users)} users."
```

**✅ What Should Happen (Surface Assumptions)**
```text
Before implementing, I need to clarify:
1. Scope: Export all users or filtered subset? (privacy implications)
2. Format: Download file in browser? Background job? API endpoint?
3. Fields: Which user fields? (some might be sensitive)
What's your preference?
```

---

## 2. Simplicity First

**User Request:** "Add a function to calculate discount"

**❌ What LLMs Do (Overengineered)**
```python
# Creates DiscountStrategy interface, PercentageDiscount class,
# FixedDiscount class, DiscountConfig dataclass, and DiscountCalculator.
# Requires 30+ lines of setup for a simple calculation.

class DiscountStrategy(ABC):
   # ...
   @abstractmethod
   def calculate(self, amount): pass
      # ...

class PercentageDiscount(DiscountStrategy):
   # ...
   def __init__(self, percent): self.percent = percent
      # ...
   # ...
   def calculate(self, amount): return amount * (self.percent / 100)
      # ...

   # ...
```

**✅ What Should Happen (Simple)**
```python
def calculate_discount(amount: float, percent: float) -> float:
    """Calculate discount amount. percent should be 0-100."""
    return amount * (percent / 100)
```

--- 

## 3. Surgical Changes

**User Request:** "Fix the bug where empty emails crash the validator"

**❌ What LLMs Do (Too Much)**
- "Improved" email validation beyond the bug fix.
- Added username validation nobody asked for.
- Changed comments and added type hints.

**✅ What Should Happen (Surgical)**
```diff
  def validate_user(user_data):
      # Check email format
-     if not user_data.get('email'):
+     email = user_data.get('email', '')
+     if not email or not email.strip():
          raise ValueError("Email required")
```
*Only changed the specific lines that fix empty email handling.*

---

## 4. Goal-Driven Execution

**User Request:** "Fix the authentication system"

**❌ What LLMs Do (Vague Approach)**
```text
I'll fix the authentication system by:
1. Reviewing the code
2. Identifying issues
3. Making improvements
```

**✅ What Should Happen (Verifiable Goals)**
```text
To "fix authentication," I need to define success criteria. 
Plan:
1. Write test: Change password → verify old session invalidated
   Verify: Test fails (reproduces bug)
2. Implement: Invalidate sessions on password change
   Verify: Test passes
3. Verify no regression: Existing auth tests still pass
```