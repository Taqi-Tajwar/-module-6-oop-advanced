
// STEP 6: Using mixins for code reuse
mixin Logger {
  void logInfo(String message) {
    print("[LOG - ${DateTime.now()}]: $message");
  }
}

mixin Validator {
  bool isValidAmount(double amount) {
    return amount > 0;
  }
}

class BankAccount with Logger, Validator {
  // Step 2: Private variable using _ naming
  double _balance = 0.0;
  final String accountId;

  // Step 3: Static variable shared among all objects
  static int totalAccountsCreated = 0;

  // Standard Constructor
  BankAccount(this.accountId, double initialBalance) {
    if (initialBalance >= 0) {
      _balance = initialBalance;
    }
    // Step 3: Incrementing static counter when an object is created
    totalAccountsCreated++;
  }

  // Step 9: Copy Constructor implementation
  BankAccount.copy(BankAccount source)
      : this.accountId = "${source.accountId}_COPY",
        this._balance = source._balance;

  // Step 2: Public getter to read private value
  double get balance => _balance;

  // Step 2: Public setter to update values with validation
  set balance(double amount) {
    if (isValidAmount(amount)) {
      _balance = amount;
      logInfo("Balance updated successfully for Account: $accountId.");
    } else {
      logInfo("Validation Failed: Invalid balance amount ($amount).");
    }
  }

  // Step 8: Overriding toString() to print meaningful info
  @override
  String toString() {
    return "BankAccount(ID: $accountId, Balance: \$$_balance)";
  }

  // Step 8: Overriding == operator to compare objects properly
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BankAccount &&
        other.accountId == accountId &&
        other._balance == _balance;
  }

  @override
  int get hashCode => accountId.hashCode ^ _balance.hashCode;

  // Step 3: Static method called without creating an object
  static void displayTotalAccounts() {
    print("Total BankAccount objects created: $totalAccountsCreated");
  }
}

// STEP 4: Working with factory constructors
// STEP 5: Implementing the Singleton pattern

class DatabaseConnection {
  // Step 5: Private internal instance for Singleton
  static final DatabaseConnection _instance = DatabaseConnection._internal();

  // Step 5: Private named constructor
  DatabaseConnection._internal() {
    print("Database Connection Initialized (Only Once).");
  }

  // Step 4 & 5: Factory constructor returning existing instance

  factory DatabaseConnection() {
    return _instance;
  }

  void executeQuery(String sql) {
    print("Executing: $sql");
  }
}

// STEP 10: Practicing class composition ("has-a" relationship)

class Customer {
  String name;

  BankAccount account;

  Customer(this.name, this.account);

  void displayCustomerDetails() {
    print("Customer: $name owns $account");
  }
}

// STEP 7: Creating extensions

extension NumberFormatting on double {
  String toCurrency() {
    return "\$${this.toStringAsFixed(2)}";
  }
}

extension IntEvaluation on int {
  bool isEvenNumber() {
    return this % 2 == 0;
  }
}


void main() {
  print("    STEP 2: Encapsulation & STEP 6: Mixins ");
  var acc1 = BankAccount("ACC101", 500.0);
  print("Initial Balance: ${acc1.balance}");
  acc1.balance = 750.0;
  acc1.balance = -100.0;

  print("\n    STEP 3: Static Variables & Methods ");
  var acc2 = BankAccount("ACC102", 1000.0);
  BankAccount.displayTotalAccounts(); // Output: 2

  print("\n    STEP 4 & 5: Factory Constructor & Singleton ");
  var db1 = DatabaseConnection();
  var db2 = DatabaseConnection();
  print("Are both DB connections identical? ${identical(db1, db2)}");

  print("\n    STEP 7: Extensions ");
  double myMoney = 1250.5;
  print("Formatted Currency: ${myMoney.toCurrency()}");
  int testNum = 42;
  print("Is $testNum even? ${testNum.isEvenNumber()}");

  print("\n    STEP 8: Operator Overloading & toString ");
  var acc3 = BankAccount("ACC101", 750.0);
  print("Printing acc1 details: $acc1");
  print("Comparing acc1 and acc3 (same fields): ${acc1 == acc3}");

  print("\n   STEP 9: Copy Constructor ");
  var acc1Copy = BankAccount.copy(acc1);
  print("Original: $acc1");
  print("Copied: $acc1Copy");
  print("Are they independent objects? ${!identical(acc1, acc1Copy)}");

  print("\n   STEP 10: Class Composition ");
  var customer = Customer("Alice", acc2);
  customer.displayCustomerDetails();
}