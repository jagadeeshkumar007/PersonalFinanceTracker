package com.pft.util;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import com.pft.model.Expense;
import com.pft.model.ExpenseTransaction;
import com.pft.model.Income;
import com.pft.model.IncomeTransaction;
import com.pft.model.RecurringExpense;
import com.pft.model.RecurringIncome;

public class TransactionUtil {
	public List<IncomeTransaction> combineIncomeLists(List<Income> incomeList,
			List<RecurringIncome> recurrentIncomeList, Integer categoryId // Nullable category ID for filtering
	) {
		List<IncomeTransaction> incomeTransactions = new ArrayList<>();

		// Combine and filter Income List
		for (Income income : incomeList) {
			if (categoryId == null || income.getCategoryId() == categoryId) {
				IncomeTransaction incomeTransaction = new IncomeTransaction();
				incomeTransaction.setId(income.getId());
				incomeTransaction.setUserId(income.getUserId());
				incomeTransaction.setCategoryId(income.getCategoryId());
				incomeTransaction.setAmount(income.getAmount());
				incomeTransaction.setType("Regular");
				incomeTransaction.setDate(income.getDate());
				incomeTransaction.setFrequency("Random");
				incomeTransaction.setDescription(income.getDescription());

				incomeTransactions.add(incomeTransaction);
			}
		}

		// Combine and filter RecurringIncome List
		for (RecurringIncome recurrentIncome : recurrentIncomeList) {
			if (categoryId == null || recurrentIncome.getCategoryId() == categoryId) {
				IncomeTransaction incomeTransaction = new IncomeTransaction();
				incomeTransaction.setId(recurrentIncome.getId());
				incomeTransaction.setUserId(recurrentIncome.getUserId());
				incomeTransaction.setCategoryId(recurrentIncome.getCategoryId());
				incomeTransaction.setAmount(recurrentIncome.getAmount());
				incomeTransaction.setType("Recurrent");
				incomeTransaction.setDate(recurrentIncome.getDate());
				incomeTransaction.setFrequency(recurrentIncome.getFrequency());
				incomeTransaction.setDescription(recurrentIncome.getDescription());

				incomeTransactions.add(incomeTransaction);
			}
		}

		return incomeTransactions;
	}

	public void sortIncomeByDate(List<IncomeTransaction> incomeTransactions) {
		Collections.sort(incomeTransactions, (t1, t2) -> t1.getDate().compareTo(t2.getDate()));
	}

	public List<ExpenseTransaction> combineExpenseLists(List<Expense> expenseList,
			List<RecurringExpense> recurrentExpenseList, Integer categoryId // Nullable category ID for filtering
	) {
		List<ExpenseTransaction> expenseTransactions = new ArrayList<>();

		// Combine and filter Income List
		for (Expense expense : expenseList) {
			if (categoryId == null || expense.getCategoryId() == categoryId) {
				ExpenseTransaction expenseTransaction = new ExpenseTransaction();
				expenseTransaction.setId(expense.getId());
				expenseTransaction.setUserId(expense.getUserId());
				expenseTransaction.setCategoryId(expense.getCategoryId());
				expenseTransaction.setAmount(expense.getAmount());
				expenseTransaction.setType("Regular");
				expenseTransaction.setDate(expense.getDate());
				expenseTransaction.setFrequency("Random");
				expenseTransaction.setDescription(expense.getDescription());

				expenseTransactions.add(expenseTransaction);
			}
		}

		// Combine and filter RecurringIncome List
		for (RecurringExpense recurrentExpense : recurrentExpenseList) {
			if (categoryId == null || recurrentExpense.getCategoryId() == categoryId) {
				ExpenseTransaction expenseTransaction = new ExpenseTransaction();
				expenseTransaction.setId(recurrentExpense.getId());
				expenseTransaction.setUserId(recurrentExpense.getUserId());
				expenseTransaction.setCategoryId(recurrentExpense.getCategoryId());
				expenseTransaction.setAmount(recurrentExpense.getAmount());
				expenseTransaction.setType("Recurrent");
				expenseTransaction.setDate(recurrentExpense.getDate());
				expenseTransaction.setFrequency(recurrentExpense.getFrequency());
				expenseTransaction.setDescription(recurrentExpense.getDescription());

				expenseTransactions.add(expenseTransaction);
			}
		}

		return expenseTransactions;
	}

	public void sortExpenseByDate(List<ExpenseTransaction> expenseTransactions) {
		Collections.sort(expenseTransactions, (t1, t2) -> t1.getDate().compareTo(t2.getDate()));
	}
}
