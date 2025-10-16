package com.pft.util;

import java.sql.Date;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.pft.model.Expense;
import com.pft.model.Income;
import com.pft.model.RecurringExpense;
import com.pft.model.RecurringIncome;

public class Combine {
	private Date date;
	private double amount;

	public Combine() {
	}

	public Combine(Date date, double amount) {
		this.date = date;
		this.amount = amount;

	}

	// Getters and Setters
	public Date getDate() {
		return date;
	}

	public void setDate(Date date) {
		this.date = date;
	}

	public double getAmount() {
		return amount;
	}

	public Map<String, Object> prepareChartData(List<Combine> combinedList) {
		List<String> labels = new ArrayList<>();
		List<Double> data = new ArrayList<>();

		for (Combine combinedIncome : combinedList) {
			labels.add(combinedIncome.getDate().toString()); // Convert Date to string for labels
			data.add(combinedIncome.getAmount()); // Get the amount for chart data
		}

		// Prepare chart data in a map
		Map<String, Object> chartData = new HashMap<>();
		chartData.put("labels", labels);
		chartData.put("data", data);

		return chartData;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	public List<Combine> combineAndSortIncome(List<Income> incomeList, List<RecurringIncome> recurringIncomeList) {
		List<Combine> combinedList = new ArrayList<>();

		// Convert Income list to Combine list
		for (Income income : incomeList) {
			combinedList.add(new Combine(income.getDate(), income.getAmount()));
		}

		// Convert RecurringIncome list to Combine list
		for (RecurringIncome recurringIncome : recurringIncomeList) {
			combinedList.add(new Combine(recurringIncome.getDate(), recurringIncome.getAmount()));
		}

		// Sort the combined list by date
		Collections.sort(combinedList, new Comparator<Combine>() {
			@Override
			public int compare(Combine ci1, Combine ci2) {
				return ci1.getDate().compareTo(ci2.getDate());
			}
		});

		return combinedList;
	}

	public List<Combine> combineAndSortExpense(List<Expense> expenseList, List<RecurringExpense> recurringExpenseList) {
		List<Combine> combinedList = new ArrayList<>();

		// Convert Income list to Combine list
		for (Expense expense : expenseList) {
			combinedList.add(new Combine(expense.getDate(), expense.getAmount()));
		}

		// Convert RecurringIncome list to Combine list
		for (RecurringExpense recurringExpense : recurringExpenseList) {
			combinedList.add(new Combine(recurringExpense.getDate(), recurringExpense.getAmount()));
		}

		// Sort the combined list by date
		Collections.sort(combinedList, new Comparator<Combine>() {
			@Override
			public int compare(Combine ci1, Combine ci2) {
				return ci1.getDate().compareTo(ci2.getDate());
			}
		});

		return combinedList;
	}
}
