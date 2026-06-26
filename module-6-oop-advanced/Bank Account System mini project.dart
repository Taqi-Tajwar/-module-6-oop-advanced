import 'dart:math';

mixin BankOperationsValidator {
  bool isPositiveAmount(double amount) => amount > 0;

  bool hasSufficientBalance(double currentBalance, double withdrawAmount) {
    return currentBalance >= withdrawAmount;
  }
}

mixin TransactionLogger {
  void logTransaction(String accountId, String type, double amount, bool isSuccess) {
    String status = isSuccess ? "SUCCESS" : "FAILED";
    print("[TX_LOG] Account: $accountId | Type: $type | Amount: \$$amount | Status: $status");
  }
}

// STEP 11 & 12: BankAccount Class with Encapsulation

class BankAccount with BankOperationsValidator, TransactionLogger {
  final String accountId;

  double _balance;

  BankAccount(this.accountId, double initialBalance) : _balance = initialBalance >= 0 ? initialBalance : 0.0 {
    print("Account $accountId created with initial balance: \$${_balance.toStringAsFixed(2)}");
  }

  double get balance => _balance;

  void deposit(double amount) {
    if (isPositiveAmount(amount)) {
      _balance += amount;
      logTransaction(accountId, "DEPOSIT", amount, true);
      print("Deposit Successful. New Balance: \$${_balance.toStringAsFixed(2)}");
    } else {
      logTransaction(accountId, "DEPOSIT", amount, false);
      print("Error: Deposit amount must be positive.");
    }
  }

  // Step 12: Withdraw Method with validation
  void withdraw(double amount) {
    if (!isPositiveAmount(amount)) {
      logTransaction(accountId, "WITHDRAW", amount, false);
      print("Error: Withdrawal amount must be positive.");
      return;
    }

    if (hasSufficientBalance(_balance, amount)) {
      _balance -= amount;
      logTransaction(accountId, "WITHDRAW", amount, true);
      print("Withdrawal Successful. Remaining Balance: \$${_balance.toStringAsFixed(2)}");
    } else {
      logTransaction(accountId, "WITHDRAW", amount, false);
      print("Error: Insufficient funds. Available Balance: \$${_balance.toStringAsFixed(2)}");
    }
  }


  void displayAccountDetails() {
    print("---------------------------------------");
    print("Account ID   : $accountId");
    print("Current Balance : \$${_balance.toStringAsFixed(2)}");
    print("---------------------------------------");
  }
}

class Customer {
  final String name;
  final BankAccount account;

  Customer(this.name, this.account);

  void showProfile() {
    print("\n=== Customer Profile ===");
    print("Customer Name: $name");
    account.displayAccountDetails();
  }
}

// STEP 13: Testing the System (Main Function)

void main() {
  print("   BANK ACCOUNT SYSTEM INITIALIZATION  ");

  var savingsAccount = BankAccount("BA-99882", 1000.0);

  var customer = Customer("John Doe", savingsAccount);
  customer.showProfile();

  print("\n TEST CASE 1: Valid Deposit ");
  customer.account.deposit(500.0);

  print("\n TEST CASE 2: Invalid Deposit (Negative Amount)");
  customer.account.deposit(-50.0);

  print("\nTEST CASE 3: Valid Withdrawal");
  customer.account.withdraw(300.0);

  print("\nTEST CASE 4: Invalid Withdrawal (Insufficient Funds)");
  customer.account.withdraw(2000.0);

  print("\nTEST CASE 5: Invalid Withdrawal (Negative Amount)");
  customer.account.withdraw(-100.0);

  print("\nFINAL ACCOUNT STATUS ");
  customer.showProfile();
}