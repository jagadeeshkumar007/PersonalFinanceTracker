package com.pft.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.pft.dao.BankAccountDAO;
import com.pft.model.BankAccount;

@Service
public class BankAccountService {
	@Autowired
	private BankAccountDAO bankAccountDAO;

	public void setBankAccountDAO(BankAccountDAO bankAccountDAO) {
		this.bankAccountDAO = bankAccountDAO;
	}

	public void addBankAccount(BankAccount account) {
		bankAccountDAO.addBankAccount(account);
	}

	public BankAccount getAccount(int accId) {
		return bankAccountDAO.getAccount(accId);
	}

	public List<BankAccount> getAllAccounts() {
		return bankAccountDAO.getAllAccounts();
	}

	public void updateBankAccount(BankAccount account) {
		bankAccountDAO.updateBankAccount(account);
	}

	public void deleteBankAccount(int accId) {
		bankAccountDAO.deleteBankAccount(accId);
	}

	public double getTotalBalance(int userId) {
		return bankAccountDAO.getTotalBalance(userId);
	}

	public Map<String, Double> getAccountNamesAndBalances(int userId) {
		return bankAccountDAO.getAccountNamesAndBalances(userId);
	}

	public List<BankAccount> getAccountsByUserId(int userId) {
		return bankAccountDAO.getAccountByUserId(userId);
	}

	@Transactional
	public boolean transferFunds(int fromAccountId, int toAccountId, double amount) {
		double fromBalance = bankAccountDAO.getAccountBalance(fromAccountId);
		if (fromBalance < amount) {
			return false;
		}
		bankAccountDAO.deductBalance(fromAccountId, amount);
		bankAccountDAO.addBalance(toAccountId, amount);
		return true;
	}

}
