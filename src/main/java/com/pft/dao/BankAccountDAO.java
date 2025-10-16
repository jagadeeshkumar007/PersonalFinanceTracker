package com.pft.dao;

import java.util.List;
import java.util.Map;

import com.pft.model.BankAccount;

public interface BankAccountDAO {
	// Add a new bank account
	void addBankAccount(BankAccount account);

	// Retrieve a bank account by its ID
	BankAccount getAccount(int accId);

	// Retrieve all bank accounts
	List<BankAccount> getAllAccounts();

	// Update details of an existing bank account
	void updateBankAccount(BankAccount account);

	// Get the account ID using the account name
	Integer getBankAccountIdByName(String accName);

	// Get the total balance across all accounts
	double getTotalBalance(int userId);

	// Get a map of account names and their corresponding balances
	Map<String, Double> getAccountNamesAndBalances(int userId);

	// Get the balance of a specific account
	double getAccountBalance(int accountId);

	// Update the balance of a specific account
	void updateAccountBalance(int accountId, double newBalance);

	// Create a transaction record for a bank account
	void createTransaction(int userId, String txnType, double txnAmount, int txnRefId);

	// Retrieve all accounts belonging to a specific user
	List<BankAccount> getAccountByUserId(int userId);

	// Deduct a specific amount from an account
	void deductBalance(int accountId, double amount);

	// Add a specific amount to an account
	void addBalance(int accountId, double amount);

	// Delete a bank account by its ID
	void deleteBankAccount(int accId);
}