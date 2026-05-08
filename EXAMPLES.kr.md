[🇬🇧 English (English)](./EXAMPLES.md) | [🇰🇷 한국어 (Korean)](./EXAMPLES.kr.md)

# 작동 예시

네 가지 핵심 원칙이 적용된 실제 코드 예시입니다. 각 예시는 LLM이 흔히 저지르는 실수와 이를 어떻게 해결하는지 보여줍니다.

---

## 1. 코딩 전 생각하기 (Think Before Coding)

**사용자 요청:** "사용자 데이터 내보내기 기능을 추가해줘."

**❌ LLM의 잘못된 대응 (멋대로 가정함)**

**문제점:**
- 모든 사용자를 내보낼지 여부를 묻지 않고 **가정함** (개인정보, 페이징 처리 무시)
- 파일 저장 위치를 확인하지 않고 임의로 **가정함**
- 어느 필드가 포함되어야 하는지 **가정함**
- 데이터 구조를 확인하지 않고 CSV 필드명을 **가정함**
```python
def export_users(format='json'):
    """모든 사용자를 파일로 내보냅니다."""
    users = User.query.all()
    
    if format == 'json':
        with open('users.json', 'w') as f:
            json.dump([u.to_dict() for u in users], f)
    # ... (CSV 로직 등)
    return f"{len(users)}명의 사용자를 내보냈습니다."
```

**✅ 바람직한 대응 (가설 표면화)**
```text
"구현하기 전에 몇 가지 확인이 필요합니다"
1. 범위: 모든 사용자입니까, 아니면 특정 그룹입니까? (개인정보 보호 관련)
2. 방식: 브라우저 다운로드인가요, 서버 내 파일 저장인가요, 아니면 이메일 알림인가요?
3. 필드: 어떤 필드가 포함되어야 하나요? (민감 정보 포함 여부)
```

---

## 2. 단순함 우선 (Simplicity First)

**사용자 요청:** "할인율 계산 로직을 넣어줘."

**❌ LLM의 잘못된 대응 (오버엔지니어링)**
```python
# 단순 할인 방식 계산인데, 30줄 넘어가는 전략 패턴을 만들면서 수많은 인터페이스와 클래스를 생성함.
# 
#DiscountStrategy interface, PercentageDiscount class, FixedDiscount class, DiscountConfig dataclass, DiscountCalculator 등등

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

**✅바람직한 대응 (단순 구현)**
```python
def calculate_discount(amount: float, percent: float) -> float:
    """Calculate discount amount. percent should be 0-100."""
    return amount * (percent / 100)
```

---

## 3. 정밀한 수정 (Surgical Changes)

**사용자 요청:** "빈 이메일 값이 유효성 검사기를 중단시키는 버그를 수정해줘."

**❌ LLM의 잘못된 대응 (범위 이탈)**
- 버그 픽스를 넘어서 이메일 유효성 검사를 "개선"시킴.
- 지시하지 않은 유저 네임 유효성 검사를 추가함.
- 주석을 임의로 수정하고 자료형 힌트를 추가함.
```diff
- def validate_user(user_data):
+ def validate_user(user_data: dict[str, str]):
-     # Check email format
+     # Check user name validation before checking email format
-     if not user_data.get('email'):
+     name = user_data.get('name', '')
+     email = user_data.get('email', '')
+     if not name  or not name.strip():
+         raise ValueError("User name required")
+     else:
+         if not email or not email.strip():
             raise ValueError("Email required")
```



**✅ 바람직한 대응 (정밀 수정)**
```diff
  def validate_user(user_data):
      # Check email format
-     if not user_data.get('email'):
+     email = user_data.get('email', '')
+     if not email or not email.strip():
          raise ValueError("Email required")
```
*오직 빈 이메일 값이 다루어지는 특정 줄만 수정함.*

---

## 4. 목표 중심 실행 (Goal-Driven Execution)

**사용자 요청:** "인증 시스템 고쳐줘."

**❌ LLM의 잘못된 대응 (추상적 접근)**
```text
"다음과 같이 인증 시스템을 고치겠습니다."
1. 전체 코드 검토하기
2. 문제 발견하기
3. 개선시키기
```

**✅ 바람직한 대응 (성공 기준 정의 및 루프)**
```text
"인증 시스템의 문제를 해결하기 위해 성공 기준을 정의하겠습니다." 
계획:
1. 테스트 출력: 비밀번호 변경 → 이전 세션이 무효화되었는지 검증
   검증: 테스트 실패 (버그 재현)
2. 구현: 비밀번호 변경 시 세션 무효화
   검증: 테스트 통과
3. 회귀 현상 없음 검증: 기존 인증 테스트가 여전히 통과됨
```