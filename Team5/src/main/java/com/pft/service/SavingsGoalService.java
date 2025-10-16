package com.pft.service;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.SavingsGoalDAO;
import com.pft.model.BankAccount;
import com.pft.model.SavingsContribution;
import com.pft.model.SavingsGoal;

@Service
public class SavingsGoalService {
	@Autowired
	private TransactionService transactionService;

	@Autowired
	private SavingsGoalDAO savingsGoalDAO;
	@Autowired
	private BankAccountService bankAccountService;

	public void addSavingsGoal(SavingsGoal savingsGoal) {
		savingsGoalDAO.addSavingsGoal(savingsGoal);
	}

	public List<BankAccount> getBankAccounts(int userId) {
		return bankAccountService.getAccountsByUserId(userId);
	}

	public SavingsGoal getGoalById(int svgId) {
		return savingsGoalDAO.getGoalById(svgId); // Assuming repository is named like this
	}

	public List<SavingsGoal> getAllSavingsGoals(int userId) {
		return savingsGoalDAO.getAllSavingsGoals(userId);
	}

	public void deleteSavingsGoal(int svgId) {
		savingsGoalDAO.deleteSavingsGoal(svgId);
	}

	public void updateSavingsGoal(SavingsGoal savingsGoal) {
		savingsGoalDAO.updateSavingsGoal(savingsGoal);
	}

	// Add a new contribution to a savings goal
	public void addContribution(SavingsContribution savingsContribution, int userId) {
		savingsGoalDAO.addContribution(savingsContribution, userId);
	}

	// Get all contributions for a specific savings goal
	public List<SavingsContribution> getContributionsByGoalId(int svgId) {
		return savingsGoalDAO.getContributionsByGoalId(svgId);
	}

	// Get total contribution amount for a specific savings goal
	public BigDecimal getTotalContributionsByGoalId(int svgId) {
		return savingsGoalDAO.getTotalContributionsByGoalId(svgId);
	}

	// Delete a specific contribution
	public void deleteContribution(int svcId) {
		savingsGoalDAO.deleteContribution(svcId);
	}

	public void updateContribution(SavingsContribution contribution) {
		savingsGoalDAO.updateContribution(contribution);
	}

	public SavingsContribution getContributionById(int svcId) {
		savingsGoalDAO.getContributionById(svcId);
		return null;
	}

	public int getAmount(int svgId) {
		return savingsGoalDAO.getAmount(svgId);

	}

	public long getMonthlyCount(int savingGoalId) {
		return savingsGoalDAO.getMonthlyCount(savingGoalId);
	}

}
