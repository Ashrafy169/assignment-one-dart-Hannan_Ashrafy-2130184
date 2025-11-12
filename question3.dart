void main() {
  // 4. Create 3 bank accounts and demonstrate functionality
  BankAccount account1 = BankAccount("12345", "Alice", "Savings");
  BankAccount account2 = BankAccount("67890", "Bob", "Checking");
  BankAccount account3 = BankAccount("54321", "Charlie", "Savings");

  // Demonstrate depositing money
  account1.deposit(2000);
  account2.deposit(1000);
  account3.deposit(500);

  // Demonstrate withdrawing money
  account1.withdraw(500);
  account2.withdraw(200);

  // Demonstrate displaying account info
  account1.displayAccountInfo();
  account2.displayAccountInfo();

  // Demonstrate handling insufficient funds
  account2.withdraw(1000.0);
  
  // Final state of account 2
  print("Final balance for account ${account2.accountNumber}: ${account2.getBalance()}");
}

class BankAccount {
  // 1. Properties
  String accountNumber;
  String accountHolder;
  double _balance; // Made private to control access
  String accountType;

  // 2. Constructor
  BankAccount(this.accountNumber, this.accountHolder, this.accountType) : _balance = 0.0;

  // Public getter for the private _balance.
  // This allows tests to read 'account.balance'
  double get balance => _balance;

  // 3. Methods
  
  // Add money to the account
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print("Deposited $amount into account $accountNumber. New balance: $_balance");
    } else {
      print("Deposit amount must be positive.");
    }
  }

  // Remove money from the account
  void withdraw(double amount) {
    if (amount <= 0) {
      print("Withdrawal amount must be positive.");
      return;
    }
    
    if (_balance >= amount) {
      _balance -= amount;
      print("Withdrew $amount from account $accountNumber. New balance: $_balance");
    } else {
      print("Insufficient funds for withdrawal of $amount from account $accountNumber");
    }
  }

  // Return the current balance
  double getBalance() {
    return _balance;
  }

  // Show all account details
  void displayAccountInfo() {
    print("Account: $accountNumber, Holder: $accountHolder, Type: $accountType, Balance: $_balance");
  }
}